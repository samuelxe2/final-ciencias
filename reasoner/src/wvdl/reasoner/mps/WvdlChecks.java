package wvdl.reasoner.mps;

import java.util.Map;
import java.util.WeakHashMap;
import org.jetbrains.mps.openapi.language.SProperty;
import org.jetbrains.mps.openapi.model.SNode;
import org.jetbrains.mps.openapi.model.SReference;
import wvdl.reasoner.analysis.Analyzer;
import wvdl.reasoner.analysis.Finding;

/**
 * Punto de entrada usado por las reglas de typesystem (checking rules) de WVDL:
 * devuelve los mensajes de error / advertencia del razonador para un nodo.
 *
 * Las reglas se evalúan nodo por nodo, pero el análisis es de todo el workflow.
 * Para no repetirlo N veces por pasada, el resultado se guarda por workflow
 * junto con una huella de su contenido; se recalcula solo si la huella cambia.
 * Un fallo interno del razonador nunca se propaga al editor: se reporta como
 * error [WF-INTERNAL] sobre el Workflow.
 */
public final class WvdlChecks {
  private WvdlChecks() {}

  private static final class Cached {
    final String fingerprint;
    final Analyzer.Result result;
    final RuntimeException failure;
    Cached(String f, Analyzer.Result r, RuntimeException e) { fingerprint = f; result = r; failure = e; }
  }

  /** Débil en la clave: los workflows borrados o descargados no se retienen. */
  private static final Map<SNode, Cached> CACHE = new WeakHashMap<>();

  /** Resultado del razonador para el workflow que contiene al nodo (null si no está en uno). Puede lanzar si el razonador falla. */
  public static Analyzer.Result analyze(SNode anyNodeInWorkflow) {
    Cached c = cached(anyNodeInWorkflow);
    if (c == null) return null;
    if (c.failure != null) throw c.failure;
    return c.result;
  }

  private static Cached cached(SNode node) {
    SNode wf = MpsAdapter.workflowOf(node);
    if (wf == null) return null;
    String fp = fingerprint(wf);
    synchronized (CACHE) {
      Cached c = CACHE.get(wf);
      if (c != null && c.fingerprint.equals(fp)) return c;
    }
    Cached fresh;
    try {
      fresh = new Cached(fp, Analyzer.analyze(MpsAdapter.build(wf).model), null);
    } catch (RuntimeException e) {
      fresh = new Cached(fp, null, e);
    }
    synchronized (CACHE) { CACHE.put(wf, fresh); }
    return fresh;
  }

  /** Errores para este nodo, unidos con " | ", o null si no hay. */
  public static String errors(SNode node) { return messages(node, Finding.Severity.ERROR); }

  /** Advertencias para este nodo, unidas con " | ", o null si no hay. */
  public static String warnings(SNode node) { return messages(node, Finding.Severity.WARNING); }

  private static String messages(SNode node, Finding.Severity sev) {
    Cached c;
    try {
      c = cached(node);
    } catch (RuntimeException e) { // p. ej. la huella no se pudo calcular
      return sev == Finding.Severity.ERROR && MpsAdapter.is(node, "Workflow") ? internal(e) : null;
    }
    if (c == null) return null;
    if (c.failure != null) return sev == Finding.Severity.ERROR && MpsAdapter.is(node, "Workflow") ? internal(c.failure) : null;
    StringBuilder sb = new StringBuilder();
    for (Finding f : c.result.findingsFor(node)) if (f.severity == sev) sb.append(sb.length() == 0 ? "" : " | ").append(f.text());
    return sb.length() == 0 ? null : sb.toString();
  }

  static String internal(Throwable e) {
    return "[WF-INTERNAL] el razonador falló al analizar este workflow: " + e.getClass().getSimpleName()
        + (e.getMessage() == null ? "" : ": " + e.getMessage());
  }

  /**
   * Huella estructural del workflow: conceptos, propiedades y destinos de las
   * referencias de todo el subárbol (incluida la raíz del destino, para detectar
   * referencias que pasan a estar fuera de alcance). Cuesta O(n), mucho menos que
   * reconstruir y analizar el modelo para cada nodo.
   */
  static String fingerprint(SNode wf) {
    StringBuilder sb = new StringBuilder(4096);
    append(wf, sb);
    return sb.toString();
  }

  private static void append(SNode n, StringBuilder sb) {
    sb.append('{').append(n.getConcept().getName()).append('#').append(n.getNodeId());
    for (SProperty p : n.getProperties()) sb.append('|').append(p.getName()).append('=').append(n.getProperty(p));
    for (SReference r : n.getReferences()) {
      SNode t = r.getTargetNode();
      sb.append('|').append(r.getLink().getName()).append("->");
      if (t == null) sb.append("null");
      else sb.append(t.getNodeId()).append('@').append(System.identityHashCode(t.getContainingRoot()));
    }
    for (SNode ch : n.getChildren()) {
      sb.append(ch.getContainmentLink() == null ? "?" : ch.getContainmentLink().getName()).append(':');
      append(ch, sb);
    }
    sb.append('}');
  }
}
