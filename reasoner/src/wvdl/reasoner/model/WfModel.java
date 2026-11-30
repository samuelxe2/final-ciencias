package wvdl.reasoner.model;

import java.util.ArrayList;
import java.util.List;

/**
 * Plain (MPS-independent) representation of a WVDL workflow.
 * The MPS adapter fills it from the AST; every element keeps its origin
 * (the SNode) so that findings can be reported on the right editor node.
 */
public final class WfModel {

  public enum StateKind { INITIAL, ORDINARY, FINAL }
  public enum RoleKind { HUMAN, SYSTEM }
  public enum ActivityKind { MANUAL, AUTOMATED }

  /** Common base: a name and the node it comes from. */
  public abstract static class Element {
    public final String name;
    public final Object origin;
    protected Element(String name, Object origin) {
      this.name = name == null ? "" : name;
      this.origin = origin;
    }
    public abstract String kindLabel();
    @Override public String toString() { return kindLabel() + " " + name; }
  }

  public static final class State extends Element {
    public final StateKind kind;
    public State(String name, StateKind kind, Object origin) { super(name, origin); this.kind = kind; }
    public boolean isFinal() { return kind == StateKind.FINAL; }
    public String kindLabel() { return "estado"; }
  }

  public static final class Role extends Element {
    public final RoleKind kind;
    public Role(String name, RoleKind kind, Object origin) { super(name, origin); this.kind = kind; }
    public String kindLabel() { return "rol"; }
  }

  public static final class Controller extends Element {
    public Controller(String name, Object origin) { super(name, origin); }
    public String kindLabel() { return "controlador"; }
  }

  public static final class Assignment extends Element {
    public final Controller controller; // may be null when unresolved
    public final Role role;
    public Assignment(Controller controller, Role role, Object origin) {
      super((controller == null ? "?" : controller.name) + "->" + (role == null ? "?" : role.name), origin);
      this.controller = controller; this.role = role;
    }
    public String kindLabel() { return "asignacion"; }
  }

  public static final class Activity extends Element {
    public final ActivityKind kind;
    public final Role role; // may be null when unresolved
    public Activity(String name, ActivityKind kind, Role role, Object origin) { super(name, origin); this.kind = kind; this.role = role; }
    public String kindLabel() { return "actividad"; }
  }

  public static final class Variable extends Element {
    public final Type type; // may be null when missing
    public final Expr init; // optional initial value (used by the simulator)
    public Variable(String name, Type type, Expr init, Object origin) { super(name, origin); this.type = type; this.init = init; }
    public String kindLabel() { return "variable"; }
  }

  public static final class Transition extends Element {
    public final State source; // may be null when unresolved
    public final State target;
    public final Activity activity; // optional
    public final Expr guard;        // optional
    public final Object guardOrigin;
    public Transition(String name, State source, State target, Activity activity, Expr guard, Object guardOrigin, Object origin) {
      super(name, origin);
      this.source = source; this.target = target; this.activity = activity; this.guard = guard; this.guardOrigin = guardOrigin;
    }
    public String kindLabel() { return "transicion"; }
  }

  /** Propiedad declarada por el usuario que el razonador debe confirmar. */
  public static final class Check extends Element {
    public enum Kind { REACHABLE, SOUND, PATH, CONTROLLERS, SIMULATION }
    public final Kind kind;
    public final State state;          // REACHABLE, PATH, SIMULATION
    public final Activity activity;    // CONTROLLERS
    public final List<Transition> steps = new ArrayList<>(); // PATH
    public final List<Controller> controllers = new ArrayList<>();     // CONTROLLERS
    public Check(Kind kind, State state, Activity activity, Object origin) {
      super(kind.name().toLowerCase(), origin);
      this.kind = kind; this.state = state; this.activity = activity;
    }
    public String kindLabel() { return "verificacion"; }
    public String describe() {
      switch (kind) {
        case REACHABLE: return "alcanzable " + (state == null ? "?" : state.name);
        case SOUND: return "sound";
        case PATH: { StringBuilder b = new StringBuilder(); for (Transition t : steps) b.append(b.length() == 0 ? "" : ",").append(t == null ? "?" : t.name); return "ruta hacia " + (state == null ? "?" : state.name) + " = " + b; }
        case CONTROLLERS: { StringBuilder b = new StringBuilder(); for (Controller a : controllers) b.append(b.length() == 0 ? "" : ",").append(a == null ? "?" : a.name); return "controladores de " + (activity == null ? "?" : activity.name) + " = " + b; }
        default: return "simulacion termina en " + (state == null ? "?" : state.name);
      }
    }
  }

  public final String name;
  public final Object origin;
  public final List<Check> checks = new ArrayList<>();
  public final List<State> states = new ArrayList<>();
  public final List<Role> roles = new ArrayList<>();
  public final List<Controller> controllers = new ArrayList<>();
  public final List<Assignment> assignments = new ArrayList<>();
  public final List<Activity> activities = new ArrayList<>();
  public final List<Variable> variables = new ArrayList<>();
  public final List<Transition> transitions = new ArrayList<>();
  /**
   * Problemas detectados al traducir el AST (antes del análisis): referencias
   * fuera de alcance o a un elemento de tipo incorrecto, literales inválidos…
   * Todos son errores estáticos.
   */
  public static final class InputProblem {
    public final String code, element, message;
    public final Object origin;
    public InputProblem(String code, Object origin, String element, String message) {
      this.code = code; this.origin = origin; this.element = element == null ? "" : element; this.message = message;
    }
  }
  public final List<InputProblem> inputProblems = new ArrayList<>();

  public void addProblem(String code, Object origin, String element, String message) {
    inputProblems.add(new InputProblem(code, origin, element, message));
  }

  /** Referencia a un elemento de OTRO workflow (fuera de alcance). */
  public void addForeignRef(Object origin, String element, String target) {
    addProblem("WF-OUT-OF-SCOPE", origin, element, element + " referencia a '" + target + "', que no está declarado en el workflow " + name + " (fuera de alcance)");
  }

  public WfModel(String name, Object origin) { this.name = name == null ? "" : name; this.origin = origin; }

  /**
   * Primer nombre libre prefix+i con i ≥ start (evita duplicar, p. ej., T3 tras borrar T2).
   * Se prueban a lo sumo |used| + 1 candidatos, así que siempre termina.
   */
  public static String freeName(String prefix, int start, java.util.Set<String> used) {
    for (int i = Math.max(1, start); ; i++) if (!used.contains(prefix + i)) return prefix + i;
  }

  public State state(String n) { for (State s : states) if (s.name.equals(n)) return s; return null; }
  public Role role(String n) { for (Role r : roles) if (r.name.equals(n)) return r; return null; }
  public Controller controller(String n) { for (Controller a : controllers) if (a.name.equals(n)) return a; return null; }
  public Activity activity(String n) { for (Activity a : activities) if (a.name.equals(n)) return a; return null; }
  public Variable variable(String n) { for (Variable v : variables) if (v.name.equals(n)) return v; return null; }
}
