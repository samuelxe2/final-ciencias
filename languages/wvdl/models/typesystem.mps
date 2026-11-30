<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:9884dd5f-9c86-4bd0-ae2c-26593323e8a6(wvdl.typesystem)">
  <persistence version="9" />
  <languages>
    <use id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem" version="5" />
    <devkit ref="00000000-0000-4000-0000-1de82b3a4936(jetbrains.mps.devkit.aspect.typesystem)" />
  </languages>
  <imports>
    <import index="cvq2" ref="1ef5f35c-a65e-4d17-ae43-47ba979c4838/java:wvdl.reasoner.mps(wvdl.reasoner/)" />
    <import index="z55p" ref="r:273ad769-335e-4778-ae24-00972122c65b(wvdl.structure)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1225271177708" name="jetbrains.mps.baseLanguage.structure.StringType" flags="in" index="17QB3L" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
    </language>
    <language id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem">
      <concept id="1207055528241" name="jetbrains.mps.lang.typesystem.structure.WarningStatement" flags="nn" index="a7r0C">
        <child id="1207055552304" name="warningText" index="a7wSD" />
      </concept>
      <concept id="1175517767210" name="jetbrains.mps.lang.typesystem.structure.ReportErrorStatement" flags="nn" index="2MkqsV">
        <child id="1175517851849" name="errorString" index="2MkJ7o" />
      </concept>
      <concept id="1195213580585" name="jetbrains.mps.lang.typesystem.structure.AbstractCheckingRule" flags="ig" index="18hYwZ">
        <child id="1195213635060" name="body" index="18ibNy" />
      </concept>
      <concept id="1195214364922" name="jetbrains.mps.lang.typesystem.structure.NonTypesystemRule" flags="ig" index="18kY7G" />
      <concept id="3937244445246642777" name="jetbrains.mps.lang.typesystem.structure.AbstractReportStatement" flags="ng" index="1urrMJ">
        <child id="3937244445246642781" name="nodeToReport" index="1urrMF" />
      </concept>
      <concept id="1174642788531" name="jetbrains.mps.lang.typesystem.structure.ConceptReference" flags="ig" index="1YaCAy">
        <reference id="1174642800329" name="concept" index="1YaFvo" />
      </concept>
      <concept id="1174648085619" name="jetbrains.mps.lang.typesystem.structure.AbstractRule" flags="ng" index="1YuPPy">
        <child id="1174648101952" name="applicableNode" index="1YuTPh" />
      </concept>
      <concept id="1174650418652" name="jetbrains.mps.lang.typesystem.structure.ApplicableNodeReference" flags="nn" index="1YBJjd">
        <reference id="1174650432090" name="applicableNode" index="1YBMHb" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="18kY7G" id="1SWCRTOyo3">
    <property role="TrG5h" value="check_Workflow" />
    <node concept="3clFbS" id="140eQExU3f" role="18ibNy">
      <node concept="3cpWs8" id="1e4bUzhdVU" role="3cqZAp">
        <node concept="3cpWsn" id="1lms0ane68" role="3cpWs9">
          <property role="TrG5h" value="errors" />
          <node concept="17QB3L" id="1qUtIpnDD1" role="1tU5fm" />
          <node concept="2YIFZM" id="1lsLlKkp5F" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.errors(org.jetbrains.mps.openapi.model.SNode)" resolve="errors" />
            <node concept="1YBJjd" id="1ZUqiK9jsX" role="37wK5m">
              <ref role="1YBMHb" node="1jvL257Cpk" resolve="workflow" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="1gdyJLVPwc" role="3cqZAp">
        <node concept="3y3z36" id="1Q05cvKcv5" role="3clFbw">
          <node concept="37vLTw" id="1FEiL2NpO7" role="3uHU7B">
            <ref role="3cqZAo" node="1lms0ane68" resolve="errors" />
          </node>
          <node concept="10Nm6u" id="1ZGL82qvv7" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="1CXjgvpkbQ" role="3clFbx">
          <node concept="2MkqsV" id="1eQoKY59n1" role="3cqZAp">
            <node concept="37vLTw" id="1jBwpU621d" role="2MkJ7o">
              <ref role="3cqZAo" node="1lms0ane68" resolve="errors" />
            </node>
            <node concept="1YBJjd" id="1v8hBBoc78" role="1urrMF">
              <ref role="1YBMHb" node="1jvL257Cpk" resolve="workflow" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3cpWs8" id="1aZSqMp7j4" role="3cqZAp">
        <node concept="3cpWsn" id="1NivDWPBez" role="3cpWs9">
          <property role="TrG5h" value="warnings" />
          <node concept="17QB3L" id="1WO3qmPlgM" role="1tU5fm" />
          <node concept="2YIFZM" id="17FWZZBBgs" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.warnings(org.jetbrains.mps.openapi.model.SNode)" resolve="warnings" />
            <node concept="1YBJjd" id="1wOBR8lLrY" role="37wK5m">
              <ref role="1YBMHb" node="1jvL257Cpk" resolve="workflow" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="1gvyWPUycY" role="3cqZAp">
        <node concept="3y3z36" id="1RPnZASmkB" role="3clFbw">
          <node concept="37vLTw" id="1cm0Gkwytg" role="3uHU7B">
            <ref role="3cqZAo" node="1NivDWPBez" resolve="warnings" />
          </node>
          <node concept="10Nm6u" id="1aVhPGgBbb" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="1eZuNYDDPm" role="3clFbx">
          <node concept="a7r0C" id="1CWgDLphdl" role="3cqZAp">
            <node concept="37vLTw" id="122c5YHZqk" role="a7wSD">
              <ref role="3cqZAo" node="1NivDWPBez" resolve="warnings" />
            </node>
            <node concept="1YBJjd" id="17EYjqRp5L" role="1urrMF">
              <ref role="1YBMHb" node="1jvL257Cpk" resolve="workflow" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="1jvL257Cpk" role="1YuTPh">
      <property role="TrG5h" value="workflow" />
      <ref role="1YaFvo" to="z55p:1BUnh1SUXz" resolve="Workflow" />
    </node>
  </node>
  <node concept="18kY7G" id="1hWBi26shn">
    <property role="TrG5h" value="check_WorkflowElement" />
    <node concept="3clFbS" id="1bRNTTeMkT" role="18ibNy">
      <node concept="3cpWs8" id="1djZbCLC8j" role="3cqZAp">
        <node concept="3cpWsn" id="1UtIGjg0dO" role="3cpWs9">
          <property role="TrG5h" value="errors" />
          <node concept="17QB3L" id="12Oe7FNJYs" role="1tU5fm" />
          <node concept="2YIFZM" id="1Q4vks3NlU" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.errors(org.jetbrains.mps.openapi.model.SNode)" resolve="errors" />
            <node concept="1YBJjd" id="18ln9ziQh9" role="37wK5m">
              <ref role="1YBMHb" node="11lP8vRTuz" resolve="element" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="1ZJfTRuqBL" role="3cqZAp">
        <node concept="3y3z36" id="1i0F6BMkRJ" role="3clFbw">
          <node concept="37vLTw" id="1zWz4YrV5E" role="3uHU7B">
            <ref role="3cqZAo" node="1UtIGjg0dO" resolve="errors" />
          </node>
          <node concept="10Nm6u" id="1V3IcBZrFN" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="11Iof3hoEy" role="3clFbx">
          <node concept="2MkqsV" id="1rjSUFra10" role="3cqZAp">
            <node concept="37vLTw" id="1HH06ROmmm" role="2MkJ7o">
              <ref role="3cqZAo" node="1UtIGjg0dO" resolve="errors" />
            </node>
            <node concept="1YBJjd" id="1bOIhBhCMs" role="1urrMF">
              <ref role="1YBMHb" node="11lP8vRTuz" resolve="element" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3cpWs8" id="1O711QXMjN" role="3cqZAp">
        <node concept="3cpWsn" id="1eaVV0kou7" role="3cpWs9">
          <property role="TrG5h" value="warnings" />
          <node concept="17QB3L" id="1lt9sJRgK6" role="1tU5fm" />
          <node concept="2YIFZM" id="15K8GmdHoG" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.warnings(org.jetbrains.mps.openapi.model.SNode)" resolve="warnings" />
            <node concept="1YBJjd" id="1W21z9jyao" role="37wK5m">
              <ref role="1YBMHb" node="11lP8vRTuz" resolve="element" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="1p6TGRCrmG" role="3cqZAp">
        <node concept="3y3z36" id="1jxvZzCtBw" role="3clFbw">
          <node concept="37vLTw" id="1tC9NJ70b6" role="3uHU7B">
            <ref role="3cqZAo" node="1eaVV0kou7" resolve="warnings" />
          </node>
          <node concept="10Nm6u" id="13MYf1DtRx" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="1Z3t4Pk4A3" role="3clFbx">
          <node concept="a7r0C" id="149z1r3l9G" role="3cqZAp">
            <node concept="37vLTw" id="1HbM0jycW7" role="a7wSD">
              <ref role="3cqZAo" node="1eaVV0kou7" resolve="warnings" />
            </node>
            <node concept="1YBJjd" id="1KA2QuSoiA" role="1urrMF">
              <ref role="1YBMHb" node="11lP8vRTuz" resolve="element" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="11lP8vRTuz" role="1YuTPh">
      <property role="TrG5h" value="element" />
      <ref role="1YaFvo" to="z55p:19kY7PVSC4" resolve="IWorkflowElement" />
    </node>
  </node>
  <node concept="18kY7G" id="1WiyiYo4AH">
    <property role="TrG5h" value="check_Guard" />
    <node concept="3clFbS" id="1tWe2CHyYR" role="18ibNy">
      <node concept="3cpWs8" id="1vmxUe0oId" role="3cqZAp">
        <node concept="3cpWsn" id="1aBvDwgs99" role="3cpWs9">
          <property role="TrG5h" value="errors" />
          <node concept="17QB3L" id="1lf1DJ17hk" role="1tU5fm" />
          <node concept="2YIFZM" id="1mfGTqE9pw" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.errors(org.jetbrains.mps.openapi.model.SNode)" resolve="errors" />
            <node concept="1YBJjd" id="1Ta1uVHXWI" role="37wK5m">
              <ref role="1YBMHb" node="1X3Tt3t0G7" resolve="guard" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="1DJxFFxuvJ" role="3cqZAp">
        <node concept="3y3z36" id="1gQkToVqd1" role="3clFbw">
          <node concept="37vLTw" id="1P6EJpls2l" role="3uHU7B">
            <ref role="3cqZAo" node="1aBvDwgs99" resolve="errors" />
          </node>
          <node concept="10Nm6u" id="1snJb1mZQI" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="16Y5j2YShA" role="3clFbx">
          <node concept="2MkqsV" id="1ldyG0g6K4" role="3cqZAp">
            <node concept="37vLTw" id="19ngT0F4WT" role="2MkJ7o">
              <ref role="3cqZAo" node="1aBvDwgs99" resolve="errors" />
            </node>
            <node concept="1YBJjd" id="1h9WiaTiFb" role="1urrMF">
              <ref role="1YBMHb" node="1X3Tt3t0G7" resolve="guard" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3cpWs8" id="1lofhmLhLk" role="3cqZAp">
        <node concept="3cpWsn" id="1s6DxAr0jj" role="3cpWs9">
          <property role="TrG5h" value="warnings" />
          <node concept="17QB3L" id="1tPQu2oQdc" role="1tU5fm" />
          <node concept="2YIFZM" id="1P2Tnuk6bn" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.warnings(org.jetbrains.mps.openapi.model.SNode)" resolve="warnings" />
            <node concept="1YBJjd" id="15y0AGVl30" role="37wK5m">
              <ref role="1YBMHb" node="1X3Tt3t0G7" resolve="guard" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="15miHnLdT7" role="3cqZAp">
        <node concept="3y3z36" id="1TA5EsbeQK" role="3clFbw">
          <node concept="37vLTw" id="1QHRNiaaWV" role="3uHU7B">
            <ref role="3cqZAo" node="1s6DxAr0jj" resolve="warnings" />
          </node>
          <node concept="10Nm6u" id="1NQTefkfh0" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="1dVsVFS1qP" role="3clFbx">
          <node concept="a7r0C" id="1huSSUlEHX" role="3cqZAp">
            <node concept="37vLTw" id="1qbENW8eD4" role="a7wSD">
              <ref role="3cqZAo" node="1s6DxAr0jj" resolve="warnings" />
            </node>
            <node concept="1YBJjd" id="19Z9nLLzJ0" role="1urrMF">
              <ref role="1YBMHb" node="1X3Tt3t0G7" resolve="guard" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="1X3Tt3t0G7" role="1YuTPh">
      <property role="TrG5h" value="guard" />
      <ref role="1YaFvo" to="z55p:1Qfaxng6dZ" resolve="Guard" />
    </node>
  </node>
  <node concept="18kY7G" id="1c0IuPensN">
    <property role="TrG5h" value="check_Expression" />
    <node concept="3clFbS" id="1231wYIV02" role="18ibNy">
      <node concept="3cpWs8" id="1sBTuet2NW" role="3cqZAp">
        <node concept="3cpWsn" id="10DEUokbv1" role="3cpWs9">
          <property role="TrG5h" value="errors" />
          <node concept="17QB3L" id="1rG6ef6kdV" role="1tU5fm" />
          <node concept="2YIFZM" id="1slH9vgIlx" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.errors(org.jetbrains.mps.openapi.model.SNode)" resolve="errors" />
            <node concept="1YBJjd" id="1hIkm1F10D" role="37wK5m">
              <ref role="1YBMHb" node="12IiB1JnWJ" resolve="expression" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="1NJ987Dwdr" role="3cqZAp">
        <node concept="3y3z36" id="1G7Jsk3R6J" role="3clFbw">
          <node concept="37vLTw" id="1l3wNOvljk" role="3uHU7B">
            <ref role="3cqZAo" node="10DEUokbv1" resolve="errors" />
          </node>
          <node concept="10Nm6u" id="1s2mF7X4hu" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="1Bd6AwPVgT" role="3clFbx">
          <node concept="2MkqsV" id="19yIIOIhvA" role="3cqZAp">
            <node concept="37vLTw" id="14QhyvCyKy" role="2MkJ7o">
              <ref role="3cqZAo" node="10DEUokbv1" resolve="errors" />
            </node>
            <node concept="1YBJjd" id="1CIUQWfTGt" role="1urrMF">
              <ref role="1YBMHb" node="12IiB1JnWJ" resolve="expression" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3cpWs8" id="1jdTzaBHn7" role="3cqZAp">
        <node concept="3cpWsn" id="1TitOnY2TV" role="3cpWs9">
          <property role="TrG5h" value="warnings" />
          <node concept="17QB3L" id="1wEeet9LCJ" role="1tU5fm" />
          <node concept="2YIFZM" id="1EY2pQXrAS" role="33vP2m">
            <ref role="1Pybhc" to="cvq2:~WvdlChecks" resolve="WvdlChecks" />
            <ref role="37wK5l" to="cvq2:~WvdlChecks.warnings(org.jetbrains.mps.openapi.model.SNode)" resolve="warnings" />
            <node concept="1YBJjd" id="1dBOKr9rj1" role="37wK5m">
              <ref role="1YBMHb" node="12IiB1JnWJ" resolve="expression" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="1GsqyZzNd3" role="3cqZAp">
        <node concept="3y3z36" id="14XBqXOoOF" role="3clFbw">
          <node concept="37vLTw" id="1rIUX7KflV" role="3uHU7B">
            <ref role="3cqZAo" node="1TitOnY2TV" resolve="warnings" />
          </node>
          <node concept="10Nm6u" id="1UiinwlZ5C" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="1d50FRWcc4" role="3clFbx">
          <node concept="a7r0C" id="19moB6IEp4" role="3cqZAp">
            <node concept="37vLTw" id="1mvmyqTD5B" role="a7wSD">
              <ref role="3cqZAo" node="1TitOnY2TV" resolve="warnings" />
            </node>
            <node concept="1YBJjd" id="1RY0sJ4LqJ" role="1urrMF">
              <ref role="1YBMHb" node="12IiB1JnWJ" resolve="expression" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="12IiB1JnWJ" role="1YuTPh">
      <property role="TrG5h" value="expression" />
      <ref role="1YaFvo" to="z55p:1vP8XF2KrC" resolve="Expression" />
    </node>
  </node>
</model>

