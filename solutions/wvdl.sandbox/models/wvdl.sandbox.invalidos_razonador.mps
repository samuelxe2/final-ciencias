<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:267e3232-4448-4480-a562-e0e07d211984(wvdl.sandbox.invalidos_razonador)">
  <persistence version="9" />
  <languages>
    <use id="4efe485e-f38f-4368-a336-dbc2552833bf" name="wvdl" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="4efe485e-f38f-4368-a336-dbc2552833bf" name="wvdl">
      <concept id="2318847045543514830" name="wvdl.structure.StateRef" flags="ng" index="6eY7k">
        <reference id="1644665000982416978" name="state" index="3gK0x8" />
      </concept>
      <concept id="298054231284038334" name="wvdl.structure.ManualActivity" flags="ng" index="27n_K0" />
      <concept id="3832905274808341295" name="wvdl.structure.AndExpr" flags="ng" index="7Big_" />
      <concept id="4340915256483426058" name="wvdl.structure.OrdinaryState" flags="ng" index="aYExB" />
      <concept id="2874916540859629813" name="wvdl.structure.EqExpr" flags="ng" index="2fc86D" />
      <concept id="3444469126383335239" name="wvdl.structure.Transition" flags="ng" index="2ibs4G">
        <child id="318163487345883580" name="guard" index="2fEA6X" />
        <child id="4557479502343562840" name="to" index="37s8OH" />
        <child id="2595902392752590344" name="via" index="3jBb5K" />
        <child id="3546178691603644048" name="from" index="1QbF0F" />
      </concept>
      <concept id="448228914353461423" name="wvdl.structure.VarRef" flags="ng" index="2$8blX">
        <reference id="3618521687389199141" name="variable" index="2YPG_C" />
      </concept>
      <concept id="1148869055518526258" name="wvdl.structure.TargetRef" flags="ng" index="2$rP5z" />
      <concept id="4100242238858238349" name="wvdl.structure.Activity" flags="ng" index="2$P6kq">
        <reference id="3951339498872278184" name="role" index="3B_nrY" />
      </concept>
      <concept id="1412782381407505714" name="wvdl.structure.Workflow" flags="ng" index="B8FG_">
        <child id="2311448109575635965" name="variables" index="04ICM" />
        <child id="4297088327742399859" name="transitions" index="kcBpy" />
        <child id="2442891784385824884" name="activities" index="2CVQPm" />
        <child id="1528467127056001332" name="states" index="3EfHRO" />
        <child id="3742483036895970086" name="roles" index="1FWZHo" />
      </concept>
      <concept id="2211624816874732235" name="wvdl.structure.IntegerType" flags="ng" index="2WWfZ6" />
      <concept id="4065621737641222821" name="wvdl.structure.ActivityRef" flags="ng" index="ZntZb">
        <reference id="2523441023518024119" name="activity" index="2ptr6a" />
      </concept>
      <concept id="4356461840986708983" name="wvdl.structure.IntLiteral" flags="ng" index="11YX$1">
        <property id="2764001242192483827" name="value" index="1xLa6f" />
      </concept>
      <concept id="1984639994254280242" name="wvdl.structure.Variable" flags="ng" index="1j1pQX">
        <child id="1116711506113754239" name="type" index="2LZMXd" />
      </concept>
      <concept id="4548869926607402224" name="wvdl.structure.FinalState" flags="ng" index="3nLe7C" />
      <concept id="4006625772246302066" name="wvdl.structure.LtExpr" flags="ng" index="1pc1Ar" />
      <concept id="2503589227462995725" name="wvdl.structure.IBinaryOperation" flags="ngI" index="1$OUoI">
        <child id="3597341855276219803" name="left" index="2EzAV0" />
        <child id="4307423801848415733" name="right" index="1XYWVl" />
      </concept>
      <concept id="910489418711293754" name="wvdl.structure.SourceRef" flags="ng" index="1EEQDR" />
      <concept id="3474567488466545183" name="wvdl.structure.Guard" flags="ng" index="3M4OUB">
        <child id="4202132126237685012" name="condition" index="2hXSRN" />
      </concept>
      <concept id="3773931177927761670" name="wvdl.structure.InitialState" flags="ng" index="1Ru6PJ" />
      <concept id="4580885630124225313" name="wvdl.structure.HumanRole" flags="ng" index="3VF60k" />
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="B8FG_" id="1l31olAPXM">
    <property role="TrG5h" value="IR1_Inalcanzable" />
    <node concept="1Ru6PJ" id="1s7Q5gn2fM" role="3EfHRO">
      <property role="TrG5h" value="Inicio" />
    </node>
    <node concept="3nLe7C" id="1brZd4Drm6" role="3EfHRO">
      <property role="TrG5h" value="Fin" />
    </node>
    <node concept="aYExB" id="16FgtADbyw" role="3EfHRO">
      <property role="TrG5h" value="Archivado" />
    </node>
    <node concept="2ibs4G" id="1i4VaK1Rg8" role="kcBpy">
      <property role="TrG5h" value="T1" />
      <node concept="1EEQDR" id="18x2gyYjZ6" role="1QbF0F">
        <ref role="3gK0x8" node="1s7Q5gn2fM" resolve="Inicio" />
      </node>
      <node concept="2$rP5z" id="1LdQxy6UfJ" role="37s8OH">
        <ref role="3gK0x8" node="1brZd4Drm6" resolve="Fin" />
      </node>
    </node>
    <node concept="2ibs4G" id="1EXHGE2u75" role="kcBpy">
      <property role="TrG5h" value="T2" />
      <node concept="1EEQDR" id="152bD6DTd2" role="1QbF0F">
        <ref role="3gK0x8" node="16FgtADbyw" resolve="Archivado" />
      </node>
      <node concept="2$rP5z" id="1X70FOCSD1" role="37s8OH">
        <ref role="3gK0x8" node="1brZd4Drm6" resolve="Fin" />
      </node>
    </node>
  </node>
  <node concept="B8FG_" id="1v3dHR19lb">
    <property role="TrG5h" value="IR2_Deadlock" />
    <node concept="1Ru6PJ" id="1x1i7rzePH" role="3EfHRO">
      <property role="TrG5h" value="Inicio" />
    </node>
    <node concept="aYExB" id="1lopNfK1dE" role="3EfHRO">
      <property role="TrG5h" value="Espera" />
    </node>
    <node concept="aYExB" id="1YUcuFCZAk" role="3EfHRO">
      <property role="TrG5h" value="Revision" />
    </node>
    <node concept="3nLe7C" id="1KBlRhPlXJ" role="3EfHRO">
      <property role="TrG5h" value="Fin" />
    </node>
    <node concept="2ibs4G" id="1HpY0JuPXo" role="kcBpy">
      <property role="TrG5h" value="T1" />
      <node concept="1EEQDR" id="1ZBLNGz1f5" role="1QbF0F">
        <ref role="3gK0x8" node="1x1i7rzePH" resolve="Inicio" />
      </node>
      <node concept="2$rP5z" id="1pn0Cfw02N" role="37s8OH">
        <ref role="3gK0x8" node="1YUcuFCZAk" resolve="Revision" />
      </node>
    </node>
    <node concept="2ibs4G" id="1pVz0D3SE0" role="kcBpy">
      <property role="TrG5h" value="T2" />
      <node concept="1EEQDR" id="1Jrex8bhH1" role="1QbF0F">
        <ref role="3gK0x8" node="1YUcuFCZAk" resolve="Revision" />
      </node>
      <node concept="2$rP5z" id="11ciiC49by" role="37s8OH">
        <ref role="3gK0x8" node="1KBlRhPlXJ" resolve="Fin" />
      </node>
    </node>
    <node concept="2ibs4G" id="1BgRcYQP7D" role="kcBpy">
      <property role="TrG5h" value="T3" />
      <node concept="1EEQDR" id="1b5eq41GSj" role="1QbF0F">
        <ref role="3gK0x8" node="1YUcuFCZAk" resolve="Revision" />
      </node>
      <node concept="2$rP5z" id="1HMfl3ACQH" role="37s8OH">
        <ref role="3gK0x8" node="1lopNfK1dE" resolve="Espera" />
      </node>
    </node>
  </node>
  <node concept="B8FG_" id="1Oa2EL4S9n">
    <property role="TrG5h" value="IR3_Livelock" />
    <node concept="1Ru6PJ" id="1acIablNUv" role="3EfHRO">
      <property role="TrG5h" value="Inicio" />
    </node>
    <node concept="aYExB" id="1MuucLMPU1" role="3EfHRO">
      <property role="TrG5h" value="Revision" />
    </node>
    <node concept="aYExB" id="1WVKEED6El" role="3EfHRO">
      <property role="TrG5h" value="Correccion" />
    </node>
    <node concept="3nLe7C" id="1HWUJsBcEY" role="3EfHRO">
      <property role="TrG5h" value="Fin" />
    </node>
    <node concept="2ibs4G" id="16UmbJcDlb" role="kcBpy">
      <property role="TrG5h" value="T1" />
      <node concept="1EEQDR" id="1U7YlY7py7" role="1QbF0F">
        <ref role="3gK0x8" node="1acIablNUv" resolve="Inicio" />
      </node>
      <node concept="2$rP5z" id="1zdd0JV23n" role="37s8OH">
        <ref role="3gK0x8" node="1HWUJsBcEY" resolve="Fin" />
      </node>
    </node>
    <node concept="2ibs4G" id="15FvDxP72J" role="kcBpy">
      <property role="TrG5h" value="T2" />
      <node concept="1EEQDR" id="1SIpVNY3z5" role="1QbF0F">
        <ref role="3gK0x8" node="1acIablNUv" resolve="Inicio" />
      </node>
      <node concept="2$rP5z" id="1G1Cj1mIaK" role="37s8OH">
        <ref role="3gK0x8" node="1MuucLMPU1" resolve="Revision" />
      </node>
    </node>
    <node concept="2ibs4G" id="1RjkR6OToF" role="kcBpy">
      <property role="TrG5h" value="T3" />
      <node concept="1EEQDR" id="1icd3z55eq" role="1QbF0F">
        <ref role="3gK0x8" node="1MuucLMPU1" resolve="Revision" />
      </node>
      <node concept="2$rP5z" id="1hj5JQPTaZ" role="37s8OH">
        <ref role="3gK0x8" node="1WVKEED6El" resolve="Correccion" />
      </node>
    </node>
    <node concept="2ibs4G" id="12tZKCA5ap" role="kcBpy">
      <property role="TrG5h" value="T4" />
      <node concept="1EEQDR" id="1LIT8Tjytr" role="1QbF0F">
        <ref role="3gK0x8" node="1WVKEED6El" resolve="Correccion" />
      </node>
      <node concept="2$rP5z" id="1l2Q0C71bp" role="37s8OH">
        <ref role="3gK0x8" node="1MuucLMPU1" resolve="Revision" />
      </node>
    </node>
  </node>
  <node concept="B8FG_" id="1Ap5K0fQcJ">
    <property role="TrG5h" value="IR4_GuardaMuertaYRol" />
    <node concept="1Ru6PJ" id="16jm7on2aL" role="3EfHRO">
      <property role="TrG5h" value="Inicio" />
    </node>
    <node concept="3nLe7C" id="1OcN3Mm2EW" role="3EfHRO">
      <property role="TrG5h" value="Fin" />
    </node>
    <node concept="3nLe7C" id="140L8ufW89" role="3EfHRO">
      <property role="TrG5h" value="Excepcion" />
    </node>
    <node concept="3VF60k" id="11D5vbUQWW" role="1FWZHo">
      <property role="TrG5h" value="Auditor" />
    </node>
    <node concept="1j1pQX" id="17hsK8XCOK" role="04ICM">
      <property role="TrG5h" value="x" />
      <node concept="2WWfZ6" id="1GzIYlsUyW" role="2LZMXd" />
    </node>
    <node concept="27n_K0" id="1SU2WjNVBt" role="2CVQPm">
      <property role="TrG5h" value="Auditar" />
      <ref role="3B_nrY" node="11D5vbUQWW" resolve="Auditor" />
    </node>
    <node concept="2ibs4G" id="1FvAas0Ju2" role="kcBpy">
      <property role="TrG5h" value="T1" />
      <node concept="1EEQDR" id="1rMFIkYOk3" role="1QbF0F">
        <ref role="3gK0x8" node="16jm7on2aL" resolve="Inicio" />
      </node>
      <node concept="2$rP5z" id="1JslWuT63j" role="37s8OH">
        <ref role="3gK0x8" node="1OcN3Mm2EW" resolve="Fin" />
      </node>
      <node concept="ZntZb" id="1nTEOEpxKi" role="3jBb5K">
        <ref role="2ptr6a" node="1SU2WjNVBt" resolve="Auditar" />
      </node>
    </node>
    <node concept="2ibs4G" id="1P123n0E1R" role="kcBpy">
      <property role="TrG5h" value="T2" />
      <node concept="1EEQDR" id="1kwjMNTX7o" role="1QbF0F">
        <ref role="3gK0x8" node="16jm7on2aL" resolve="Inicio" />
      </node>
      <node concept="2$rP5z" id="1AGfz7XMJy" role="37s8OH">
        <ref role="3gK0x8" node="140L8ufW89" resolve="Excepcion" />
      </node>
      <node concept="3M4OUB" id="1DNlPWRtbn" role="2fEA6X">
        <node concept="7Big_" id="1uVVDwh4nV" role="2hXSRN">
          <node concept="1pc1Ar" id="16usXoMK92" role="2EzAV0">
            <node concept="2$8blX" id="12DCF9bqkB" role="2EzAV0">
              <ref role="2YPG_C" node="17hsK8XCOK" resolve="x" />
            </node>
            <node concept="11YX$1" id="1wULZ9rYW1" role="1XYWVl">
              <property role="1xLa6f" value="1" />
            </node>
          </node>
          <node concept="2fc86D" id="13p0qpmOa2" role="1XYWVl">
            <node concept="2$8blX" id="16vK6OMRNp" role="2EzAV0">
              <ref role="2YPG_C" node="17hsK8XCOK" resolve="x" />
            </node>
            <node concept="11YX$1" id="13dhiw4j0y" role="1XYWVl">
              <property role="1xLa6f" value="5" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

