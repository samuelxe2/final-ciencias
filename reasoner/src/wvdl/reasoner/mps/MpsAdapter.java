package wvdl.reasoner.mps;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import org.jetbrains.mps.openapi.language.SAbstractConcept;
import org.jetbrains.mps.openapi.language.SConcept;
import org.jetbrains.mps.openapi.language.SContainmentLink;
import org.jetbrains.mps.openapi.language.SInterfaceConcept;
import org.jetbrains.mps.openapi.model.SNode;
import wvdl.reasoner.model.Expr;
import wvdl.reasoner.model.Type;
import wvdl.reasoner.model.WfModel;

/** Traduce el AST de MPS (SNode) al modelo plano del razonador. */
public final class MpsAdapter {
  private MpsAdapter() {}

  /** ¿El concepto del nodo es {@code name} o lo extiende/implementa? */
  public static boolean is(SNode n, String name) {
    return n != null && conceptIs(n.getConcept(), name, 0);
  }

  private static boolean conceptIs(SAbstractConcept c, String name, int depth) {
    if (c == null || depth > 32) return false;
    if (name.equals(c.getName())) return true;
    if (c instanceof SConcept) {
      SConcept sc = (SConcept) c;
      if (conceptIs(sc.getSuperConcept(), name, depth + 1)) return true;
      for (SInterfaceConcept i : sc.getSuperInterfaces()) if (conceptIs(i, name, depth + 1)) return true;
    } else if (c instanceof SInterfaceConcept) {
      for (SInterfaceConcept i : ((SInterfaceConcept) c).getSuperInterfaces()) if (conceptIs(i, name, depth + 1)) return true;
    }
    return false;
  }

  /** El Workflow que contiene al nodo (o el propio nodo), o null. */
  public static SNode workflowOf(SNode n) {
    for (SNode c = n; c != null; c = c.getParent()) if (is(c, "Workflow")) return c;
    return null;
  }

  public static List<SNode> children(SNode n, String role) {
    List<SNode> r = new ArrayList<>();
    if (n == null) return r;
    for (SNode c : n.getChildren()) {
      SContainmentLink l = c.getContainmentLink();
      if (l != null && role.equals(l.getName())) r.add(c);
    }
    return r;
  }

  public static SNode child(SNode n, String role) {
    List<SNode> cs = children(n, role);
    return cs.isEmpty() ? null : cs.get(0);
  }

  public static SContainmentLink link(SNode n, String role) {
    for (SContainmentLink l : n.getConcept().getContainmentLinks()) if (role.equals(l.getName())) return l;
    return null;
  }

  /** Propiedad por nombre, resuelta vía el concepto (las variantes por String están marcadas para eliminación en MPS). */
  public static String prop(SNode n, String name) {
    if (n == null) return null;
    for (org.jetbrains.mps.openapi.language.SProperty p : n.getConcept().getProperties()) if (name.equals(p.getName())) return n.getProperty(p);
    return null;
  }

  /** Destino de una referencia por nombre de rol, resuelto vía el concepto. */
  public static SNode ref(SNode n, String role) {
    if (n == null) return null;
    for (org.jetbrains.mps.openapi.language.SReferenceLink l : n.getConcept().getReferenceLinks()) if (role.equals(l.getName())) return n.getReferenceTarget(l);
    return null;
  }

  /** Resultado de la traducción: el modelo y el mapa nodo → elemento. */
  public static final class Built {
    public final WfModel model;
    final Map<SNode, Object> elements = new IdentityHashMap<>();
    Built(WfModel m) { model = m; }
  }

  public static Built build(SNode wf) {
    Built b = new Built(new WfModel(prop(wf, "name"), wf));
    WfModel m = b.model;
    for (SNode s : children(wf, "states")) {
      WfModel.StateKind k = is(s, "InitialState") ? WfModel.StateKind.INITIAL : is(s, "FinalState") ? WfModel.StateKind.FINAL : WfModel.StateKind.ORDINARY;
      put(b, s, new WfModel.State(prop(s, "name"), k, s), m.states);
    }
    for (SNode r : children(wf, "roles"))
      put(b, r, new WfModel.Role(prop(r, "name"), is(r, "SystemRole") ? WfModel.RoleKind.SYSTEM : WfModel.RoleKind.HUMAN, r), m.roles);
    for (SNode a : children(wf, "controllers")) put(b, a, new WfModel.Controller(prop(a, "name"), a), m.controllers);
    for (SNode a : children(wf, "assignments"))
      put(b, a, new WfModel.Assignment(local(b, a, ref(a, "controller"), WfModel.Controller.class), local(b, a, ref(a, "role"), WfModel.Role.class), a), m.assignments);
    for (SNode v : children(wf, "variables")) {
      SNode t = child(v, "type");
      Type ty = t == null ? null : is(t, "BooleanType") ? Type.BOOLEAN : is(t, "IntegerType") ? Type.INTEGER : is(t, "StringType") ? Type.STRING : null;
      // el valor inicial puede referir variables previas, por eso se traduce en orden
      WfModel.Variable var = new WfModel.Variable(prop(v, "name"), ty, expr(b, child(v, "init")), v);
      put(b, v, var, m.variables);
    }
    for (SNode a : children(wf, "activities")) {
      WfModel.ActivityKind k = is(a, "AutomatedActivity") ? WfModel.ActivityKind.AUTOMATED : WfModel.ActivityKind.MANUAL;
      put(b, a, new WfModel.Activity(prop(a, "name"), k, local(b, a, ref(a, "role"), WfModel.Role.class), a), m.activities);
    }
    for (SNode t : children(wf, "transitions")) {
      WfModel.State src = local(b, t, ref(child(t, "from"), "state"), WfModel.State.class);
      WfModel.State dst = local(b, t, ref(child(t, "to"), "state"), WfModel.State.class);
      WfModel.Activity act = local(b, t, ref(child(t, "via"), "activity"), WfModel.Activity.class);
      SNode g = child(t, "guard");
      Expr cond = g == null ? null : expr(b, child(g, "condition"));
      put(b, t, new WfModel.Transition(prop(t, "name"), src, dst, act, cond, g, t), m.transitions);
    }
    for (SNode c : children(wf, "checks")) {
      WfModel.Check.Kind k = is(c, "ReachableCheck") ? WfModel.Check.Kind.REACHABLE : is(c, "SoundCheck") ? WfModel.Check.Kind.SOUND
          : is(c, "PathCheck") ? WfModel.Check.Kind.PATH : is(c, "ControllersCheck") ? WfModel.Check.Kind.CONTROLLERS : WfModel.Check.Kind.SIMULATION;
      WfModel.Check chk = new WfModel.Check(k, local(b, c, ref(c, "state"), WfModel.State.class), local(b, c, ref(c, "activity"), WfModel.Activity.class), c);
      for (SNode s : children(c, "steps")) chk.steps.add(local(b, c, ref(s, "transition"), WfModel.Transition.class));
      for (SNode a : children(c, "controllers")) chk.controllers.add(local(b, c, ref(a, "controller"), WfModel.Controller.class));
      m.checks.add(chk);
    }
    return b;
  }

  private static <E> void put(Built b, SNode n, E e, List<E> list) { b.elements.put(n, e); list.add(e); }

  private static Object el(Built b, SNode n) { return n == null ? null : b.elements.get(n); }

  /**
   * Resuelve una referencia de {@code owner} al elemento del workflow de tipo {@code type}.
   * Si apunta fuera del workflow la registra como fuera de alcance (WF-OUT-OF-SCOPE); si
   * apunta a un elemento de otro tipo (modelo dañado, p. ej. tras un merge) la registra
   * como WF-BAD-REFERENCE. En ambos casos devuelve null en vez de fallar.
   */
  private static <T> T local(Built b, SNode owner, SNode target, Class<T> type) {
    if (target == null) return null;
    Object e = el(b, target);
    String who = prop(owner, "name");
    if (who == null) who = owner.getConcept().getName();
    if (e == null) {
      if (workflowOf(target) != b.model.origin) b.model.addForeignRef(owner, who, prop(target, "name"));
      return null;
    }
    if (!type.isInstance(e)) {
      b.model.addProblem("WF-BAD-REFERENCE", owner, who, who + " debe referenciar " + label(type) + ", pero apunta a '"
          + ((WfModel.Element) e).name + "' (" + ((WfModel.Element) e).kindLabel() + ")");
      return null;
    }
    return type.cast(e);
  }

  private static String label(Class<?> type) {
    if (type == WfModel.State.class) return "un estado";
    if (type == WfModel.Role.class) return "un rol";
    if (type == WfModel.Controller.class) return "un controlador";
    if (type == WfModel.Activity.class) return "una actividad";
    if (type == WfModel.Transition.class) return "una transición";
    if (type == WfModel.Variable.class) return "una variable";
    return type.getSimpleName();
  }

  static Expr expr(Built b, SNode e) {
    if (e == null) return null;
    if (is(e, "BoolLiteral")) return new Expr.BoolLit("true".equals(prop(e, "value")), e);
    if (is(e, "IntLiteral")) {
      String s = prop(e, "value");
      long v = 0;
      if (s != null && !s.trim().isEmpty()) {
        try { v = Long.parseLong(s.trim()); }
        catch (NumberFormatException bad) {
          b.model.addProblem("WF-INT-RANGE", e, s, "el literal entero '" + s + "' no es un entero de 64 bits válido");
        }
      }
      return new Expr.IntLit(v, e);
    }
    if (is(e, "StringLiteral")) return new Expr.StrLit(prop(e, "value"), e);
    if (is(e, "VarRef")) return new Expr.VarRef(local(b, e, ref(e, "variable"), WfModel.Variable.class), e);
    if (is(e, "NotExpr")) return new Expr.Not(expr(b, child(e, "operand")), e);
    Expr.Op op = is(e, "EqExpr") ? Expr.Op.EQ : is(e, "LtExpr") ? Expr.Op.LT : is(e, "AndExpr") ? Expr.Op.AND : is(e, "OrExpr") ? Expr.Op.OR : null;
    if (op == null) return null;
    return new Expr.Binary(op, expr(b, child(e, "left")), expr(b, child(e, "right")), e);
  }
}
