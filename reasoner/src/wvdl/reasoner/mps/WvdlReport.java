package wvdl.reasoner.mps;

import org.jetbrains.mps.openapi.model.SNode;
import wvdl.reasoner.analysis.Analyzer;
import wvdl.reasoner.report.JsonReport;

/** Usado por el TextGen de Workflow: genera el reporte JSON del razonador. */
public final class WvdlReport {
  private WvdlReport() {}

  public static String json(SNode workflow) {
    try {
      Analyzer.Result r = WvdlChecks.analyze(workflow);
      if (r == null) r = Analyzer.analyze(MpsAdapter.build(workflow).model);
      return JsonReport.render(r);
    } catch (RuntimeException e) {
      // nunca dejar la generación sin artefacto: se emite un reporte de error explícito
      return JsonReport.renderFailure(MpsAdapter.prop(workflow, "name"), WvdlChecks.internal(e));
    }
  }
}
