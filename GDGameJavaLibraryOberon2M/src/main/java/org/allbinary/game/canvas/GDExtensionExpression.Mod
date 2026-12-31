(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDExtensionExpression extends GDNode*)
TYPE
  GDExtensionExpression* = POINTER TO GDExtensionExpressionDesc;
  GDExtensionExpressionDesc* = RECORD (GDNodeDesc)
    f90game*: Object;
    f90registry*: Object;
    f90names*: JObjArray;
    f90result*: Object;
  END;
VAR
  GDExtensionExpression9090sinit: BOOLEAN;
PROCEDURE GDExtensionExpression9090clinit*();
BEGIN
    IF GDExtensionExpression9090sinit THEN RETURN END;
    GDExtensionExpression9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExtensionExpression9090clinit;
PROCEDURE GDExtensionExpression9090initFields*(this: GDExtensionExpression);
BEGIN
    this.f90result := 0;
END GDExtensionExpression9090initFields;
PROCEDURE GDExtensionExpression9090init9049090pIOOAT*(this: GDExtensionExpression; l90id: INTEGER; l90game: Object; l90registry: Object; l90names: JObjArray);
BEGIN
        GDNode9090init9019090hI(this, l90id);
        IF jr90exc # NIL THEN RETURN END;
        GDExtensionExpression9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90game := l90game;
        this.f90names := l90names;
        this.f90registry := l90registry;
END GDExtensionExpression9090init9049090pIOOAT;
PROCEDURE GDExtensionExpression9090new9049090pIOOAT*(l90id: INTEGER; l90game: Object; l90registry: Object; l90names: JObjArray): Object;
  VAR this: GDExtensionExpression;
BEGIN
    GDExtensionExpression9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExtensionExpression9090init9049090pIOOAT(this, l90id, l90game, l90registry, l90names);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExtensionExpression9090new9049090pIOOAT;
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90processExtensionParams9049090pAOAIAJAF90rZ*(l90objects: JObjArray; l90ints: JIntArray; l90longs: JLongArray; l90floats: JFloatArray): BOOLEAN;
  VAR
    l90frame: Object;
    l90entry: Object;
    l90i: INTEGER;
    l90entry90j1: JObjArray;
    l90problem: Object;
    jfi90N103614: INTEGER;
    jfit90N103614: Object;
    jfi90N104306: INTEGER;
    jfit90N104306: JObjArray;
    jres90N104201: Object;
    jexc90N104201: Object;
    jtbrk90N104201: BOOLEAN;
    jtcont90N104201: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE ^ jif90N104508(): Object;
  PROCEDURE ^ jtry90N104201();
  PROCEDURE jif90N104508(): Object;
  BEGIN
    IF jgetf90hasReturn9090cGDExtensionExpression90Frame(l90frame) THEN RETURN jgetf90returned9090cGDExtensionExpression90Frame(l90frame) ELSE RETURN Double9090s90valueOf9019090hD(jgetf90result9090cGDExtensionExpression90Frame(l90frame)) END;
  END jif90N104508;
  PROCEDURE jtry90N104201();
  BEGIN
            IF (((l90objects # NIL) & (jr90alen(l90objects) > 0)) & jr90isArray(l90objects.a[0])) THEN
                jfit90N104306 := jr90toObjArray(l90objects.a[0]);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N104306 := 0;
                LOOP
                    IF jfi90N104306 >= jfit90N104306.jlen THEN EXIT END;
                    l90entry90j1 := jr90toObjArray(jfit90N104306.a[jfi90N104306]); jfi90N104306 := jfi90N104306 + 1;
                    IF jr90exc # NIL THEN RETURN END;
                    jm90defaultValue9039090hTTT9090cGDExtensionExpression90Frame(l90frame, l90entry90j1.a[0], l90entry90j1.a[1], l90entry90j1.a[2]);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GDExtensionExpression9090u90evaluate9019090hO(this.jself, l90frame);
            IF jr90exc # NIL THEN RETURN END;
            this.f90result := jif90N104508();
            IF jr90exc # NIL THEN RETURN END;
            jretv := TRUE; jret := TRUE; RETURN;
  END jtry90N104201;
BEGIN
        l90frame := GDExtensionExpression90Frame9090new9039090hOOO(GDSceneGlobals9090s90current9009090h(), this.f90game, this.f90registry);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((l90objects # NIL) & (jr90alen(l90objects) > 0)) & jisa90HashMap(l90objects.a[0])) THEN
            jfit90N103614 := jm90iterator9009090h(jm90entrySet9009090h9090cHashMap((jcast90HashMap(l90objects.a[0]))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N103614 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N103614) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90entry := jm90next9009090h9090cIterator(jfit90N103614);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jisa90GDGameLayer(jm90getValue9009090h9090cMap90Entry(l90entry)) THEN
                    jm90bind9029090hTO9090cGDExtensionExpression90Frame(l90frame, String9090s90valueOf9019090hO(jm90getKey9009090h9090cMap90Entry(l90entry)), jm90getValue9009090h9090cMap90Entry(l90entry));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 1;
        WHILE (l90i < jr90alen(this.f90names)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (((l90objects # NIL) & (l90i < jr90alen(l90objects))) & (l90objects.a[l90i] # NIL)) THEN
                jm90bind9029090hTO9090cGDExtensionExpression90Frame(l90frame, this.f90names.a[l90i], l90objects.a[l90i]);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF ((l90ints # NIL) & (l90i < jr90alen(l90ints))) THEN
                jm90bind9029090hTI9090cGDExtensionExpression90Frame(l90frame, this.f90names.a[l90i], l90ints.a[l90i]);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jtbrk90N104201 := FALSE; jtcont90N104201 := FALSE; jres90N104201 := NIL;
        jtry90N104201(); jres90N104201 := jr90takeExc();
        IF jres90N104201 # NIL THEN
            jexc90N104201 := jr90excObj(jres90N104201);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N104201) THEN
                l90problem := jexc90N104201;
            jr90throw(IllegalStateException9090new9019090hU(l90problem));
            IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                jr90throw(jres90N104201);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jret THEN RETURN jretv END;
    RETURN FALSE;
END m90processExtensionParams9049090pAOAIAJAF90rZ;
(*jparams GDExtensionExpression__m_applyTo_3__pOOAT2_rV GDInstruction,GDGameLayer,_*)
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90applyTo9039090pOOAT290rV*(l90caller: Object; l90layer: Object; l90defaults: JObjArray);
  VAR
    l90args: JObjArray;
    l90argument: Object;
    l90i: INTEGER;
BEGIN
        l90args := jr90newObjArray(jr90alen(this.f90names));
        IF jr90exc # NIL THEN RETURN END;
        l90args.a[0] := l90defaults;
        l90args.a[1] := l90layer;
        l90args.a[2] := jm90p9019090hI9090cGDInstruction(l90caller, 1);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 3;
        WHILE (l90i < jr90alen(l90args)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90argument := jm90p9019090hI9090cGDInstruction(l90caller, (l90i - 1));
            IF jr90exc # NIL THEN RETURN END;
            IF GDExtensionExpression9090u90numericParameter9019090hI(this.jself, l90i) THEN
                l90args.a[l90i] := Double9090s90valueOf9019090hD(jm90n9019090hI9090cGDInstruction(l90caller, (l90i - 1)));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90args.a[l90i] := l90argument;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDExtensionExpression9090u90processExtensionParams9049090hAOAIAJAF(this.jself, l90args, jr90newIntArray(jr90alen(l90args)), jr90newLongArray(jr90alen(l90args)), jr90newFloatArray(jr90alen(l90args)));
        IF jr90exc # NIL THEN RETURN END;
END m90applyTo9039090pOOAT290rV;
(*jparams GDExtensionExpression__m_processBehavior_6__pOATATIAOAO_rZ GDSceneGlobals,_,_,_,_,GDExtensionObjectList*)
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90processBehavior9069090pOATATIAOAO90rZ*(l90scene: Object; l90params: JObjArray; l90types: JObjArray; l90index: INTEGER; l90picks: JObjArray; l90factories90j1: JObjArray): BOOLEAN;
  VAR
    l90frame: Object;
    l90layers: Object;
    l90layer: Object;
    l90args: JObjArray;
    l90p: INTEGER;
    l90valueIndex: INTEGER;
    l90i: INTEGER;
  PROCEDURE jif90N106817(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("="), l90params.a[(jr90alen(l90types) - 1)]) THEN RETURN jr90alen(l90types) ELSE RETURN (jr90alen(l90types) + 1) END;
  END jif90N106817;
BEGIN
        l90frame := GDExtensionExpression90Frame9090new9039090hOOO(l90scene, this.f90game, this.f90registry);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90layers := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90context9090cGDExtensionExpression90Frame(l90frame), l90picks);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDExtensionExpression90Frame(l90frame, l90params.a[0], l90layers);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cArrayList(l90layers))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90layer := jm90get9019090hI9090cArrayList(l90layers, l90i);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((l90index >= 0) & (l90i # l90index)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (((jr90alen(l90picks) > 0) & (~GDExtensionExpression9090s90contains9029090hAOO(l90picks, l90layer))) & GDExtensionExpression9090s90hasSelection9029090hAOO(l90picks, l90layers)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90args := jr90newObjArray(jr90alen(this.f90names));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90args.a[1] := l90layer;
            l90p := 1;
        WHILE ((l90p < jr90alen(l90types)) & (l90p < jr90alen(l90params))) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
                IF (((jm90equals9019090hT9090cString(jr90str("objectListOrEmptyIfJustDeclared"), l90types.a[l90p]) OR jm90equals9019090hT9090cString(jr90str("objectList"), l90types.a[l90p]))) & (jgetf90length9090cGDExtensionObjectList(l90factories90j1) > 0)) THEN
                    l90args.a[(l90p + 1)] := l90factories90j1.a[0];
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSIF jm90equals9019090hT9090cString(jr90str("expression"), l90types.a[l90p]) THEN
                    l90args.a[(l90p + 1)] := Double9090s90valueOf9019090hD(jm90number9019090hT9090cGDExtensionExpression90Frame(l90frame, l90params.a[l90p]));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSE
                    l90args.a[(l90p + 1)] := jm90text9019090hT9090cGDExtensionExpression90Frame(l90frame, l90params.a[l90p]);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90p := l90p + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (((jr90alen(l90args) = (jr90alen(l90types) + 2)) & jm90equals9019090hT9090cString(jr90str("Value"), this.f90names.a[(jr90alen(this.f90names) - 1)])) & (jr90alen(l90params) > jr90alen(l90types))) THEN
                l90valueIndex := jif90N106817();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90valueIndex < jr90alen(l90params)) THEN
                    l90args.a[(jr90alen(l90args) - 1)] := Double9090s90valueOf9019090hD(jm90number9019090hT9090cGDExtensionExpression90Frame(l90frame, l90params.a[l90valueIndex]));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDExtensionExpression9090u90processExtensionParams9049090hAOAIAJAF(this.jself, l90args, jr90newIntArray(jr90alen(l90args)), jr90newLongArray(jr90alen(l90args)), jr90newFloatArray(jr90alen(l90args)));
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90processBehavior9069090pOATATIAOAO90rZ;
(*jparams GDExtensionExpression__s_contains_2__pAOO _,GDGameLayer*)
PROCEDURE GDExtensionExpression9090s90contains9029090pAOO*(l90picks: JObjArray; l90layer: Object): BOOLEAN;
  VAR
    l90picked: Object;
    jfi90N107458: INTEGER;
    jfit90N107458: JObjArray;
BEGIN
    GDExtensionExpression9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N107458 := l90picks;
        jfi90N107458 := 0;
        LOOP
            IF jfi90N107458 >= jfit90N107458.jlen THEN EXIT END;
            l90picked := jfit90N107458.a[jfi90N107458]; jfi90N107458 := jfi90N107458 + 1;
            IF (l90picked = l90layer) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END GDExtensionExpression9090s90contains9029090pAOO;
(*jparams GDExtensionExpression__s_hasSelection_2__pAOO _,ArrayList*)
PROCEDURE GDExtensionExpression9090s90hasSelection9029090pAOO*(l90picks: JObjArray; l90layers: Object): BOOLEAN;
  VAR
    l90picked: Object;
    jfi90N107641: INTEGER;
    jfit90N107641: JObjArray;
BEGIN
    GDExtensionExpression9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N107641 := l90picks;
        jfi90N107641 := 0;
        LOOP
            IF jfi90N107641 >= jfit90N107641.jlen THEN EXIT END;
            l90picked := jfit90N107641.a[jfi90N107641]; jfi90N107641 := jfi90N107641 + 1;
            IF jm90contains9019090hO9090cArrayList(l90layers, l90picked) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END GDExtensionExpression9090s90hasSelection9029090pAOO;
(*jparams GDExtensionExpression__m_initializeBehavior_3__pOTAT2_rV BasicArrayList,String,_*)
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90initializeBehavior9039090pOTAT290rV*(l90layers90j1: Object; l90behavior: Object; l90defaults: JObjArray);
  VAR
    l90variables: Object;
    l90initialized: Object;
    l90layer: Object;
    l90parameters: JObjArray;
    l90i: INTEGER;
BEGIN
        l90variables := jgetf90variables9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90initialized := jr90concat(jr90concat(jr90str("__behavior."), l90behavior), jr90str(".__initialized"));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90layers90j1))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers90j1, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90has9029090hOT9090cGDInstructionVariables(l90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90initialized) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90parameters := jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, l90defaults), 1, l90layer), 2, l90behavior);
            IF jr90exc # NIL THEN RETURN END;
            GDExtensionExpression9090u90processExtensionParams9049090hAOAIAJAF(this.jself, l90parameters, jr90newIntArray(3), jr90newLongArray(3), jr90newFloatArray(3));
            IF jr90exc # NIL THEN RETURN END;
            jm90set9039090hOTZ9090cGDInstructionVariables(l90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90initialized, TRUE);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90initializeBehavior9039090pOTAT290rV;
(*jparams GDExtensionExpression__m_stepBehavior_3__pOTAT2_rV BasicArrayList,String,_*)
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90stepBehavior9039090pOTAT290rV*(l90layers90j1: Object; l90behavior: Object; l90defaults: JObjArray);
  VAR
    l90layer: Object;
    l90parameters: JObjArray;
    l90i: INTEGER;
BEGIN
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90layers90j1))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers90j1, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90enabled9029090hOT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90layer, l90behavior)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90parameters := jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, l90defaults), 1, l90layer), 2, l90behavior);
            IF jr90exc # NIL THEN RETURN END;
            GDExtensionExpression9090u90processExtensionParams9049090hAOAIAJAF(this.jself, l90parameters, jr90newIntArray(3), jr90newLongArray(3), jr90newFloatArray(3));
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90stepBehavior9039090pOTAT290rV;
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90operatorGetter9009090p90rT*(): Object;
BEGIN
        RETURN jr90str("");
    RETURN NIL;
END m90operatorGetter9009090p90rT;
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90numericParameter9019090pI90rZ*(l90position: INTEGER): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90numericParameter9019090pI90rZ;
(*jparams GDExtensionExpression__m_evaluate_1__pO_rV GDExtensionExpression_Frame*)
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90evaluate9019090pO90rV*(l90frame: Object);
BEGIN
        jr90throw(UnsupportedOperationException9090new9019090hT(jr90str("Missing expression body")));
        IF jr90exc # NIL THEN RETURN END;
END m90evaluate9019090pO90rV;
PROCEDURE (VAR this: GDExtensionExpressionDesc) m90getReturnValue9009090p90rO*(): Object;
BEGIN
        RETURN this.f90result;
    RETURN NIL;
END m90getReturnValue9009090p90rO;

(*jclass GDExtensionExpression_Frame extends GDInstructionOperands*)
(*jouter GDExtensionExpression_Frame GDExtensionExpression static*)
TYPE
  GDExtensionExpression90Frame* = POINTER TO GDExtensionExpression90FrameDesc;
  GDExtensionExpression90FrameDesc* = RECORD (GDInstructionOperandsDesc)
    f90groups*: Object;
    f90factories*: Object;
    f90iterationCount*: INTEGER;
    f90result*: LONGREAL;
    f90returned*: Object;
    f90hasReturn*: BOOLEAN;
    f90receiverDeleted*: BOOLEAN;
    f90registry*: Object;
    f90extension*: Object;
    f90behaviorType*: Object;
    f90opacity*: INTEGER;
    f90outlineOpacity*: INTEGER;
    f90outlineWidth*: INTEGER;
    f90fillColor*: Object;
    f90outlineColor*: Object;
  END;
VAR
  GDExtensionExpression90Frame9090sinit: BOOLEAN;
PROCEDURE GDExtensionExpression90Frame9090clinit*();
BEGIN
    IF GDExtensionExpression90Frame9090sinit THEN RETURN END;
    GDExtensionExpression90Frame9090sinit := TRUE;
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExtensionExpression90Frame9090clinit;
PROCEDURE GDExtensionExpression90Frame9090initFields*(this: GDExtensionExpression90Frame);
BEGIN
    this.f90groups := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90factories := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90returned := 0;
    this.f90extension := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90behaviorType := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90opacity := 255;
    this.f90outlineOpacity := 255;
    this.f90fillColor := jr90str("255;255;255");
    IF jr90exc # NIL THEN RETURN END;
    this.f90outlineColor := jr90str("0;0;0");
    IF jr90exc # NIL THEN RETURN END;
END GDExtensionExpression90Frame9090initFields;
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90canContinue9009090p90rZ*(): BOOLEAN;
BEGIN
            IF (jr90preincI(this.f90iterationCount) > 1000000) THEN
                jr90throw(IllegalStateException9090new9019090hT(jr90str("Extension loop did not finish")));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90canContinue9009090p90rZ;
(*jparams GDExtensionExpression_Frame__m_repetitions_1__pT_rI String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90repetitions9019090pT90rI*(l90expression: Object): INTEGER;
BEGIN
            RETURN Math9090s90max9029090hII(0, jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90expression)));
    RETURN 0;
END m90repetitions9019090pT90rI;
(*jparams GDExtensionExpression_Frame__m_indexedPath_1__pT_rT String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90indexedPath9019090pT90rT*(l90path: Object): Object;
  VAR
    l90start: INTEGER;
    l90result90j1: Object;
    l90end: INTEGER;
    l90key: Object;
  PROCEDURE jif90N110408(): INTEGER;
  BEGIN
    IF (l90start < 0) THEN RETURN jm90length9009090h9090cString(l90path) ELSE RETURN l90start END;
  END jif90N110408;
BEGIN
            l90start := jm90indexOf9019090hC9090cString(l90path, 91);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90start < 0) THEN
                RETURN l90path;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result90j1 := StringBuilder9090new9019090hT(jm90substring9029090hII9090cString(l90path, 0, l90start));
            IF jr90exc # NIL THEN RETURN NIL END;
            WHILE (l90start >= 0) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90end := jm90indexOf9029090hCI9090cString(l90path, 93, (l90start + 1));
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (l90end < 0) THEN
                    jr90throw(IllegalArgumentException9090new9019090hT(l90path));
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90key := jm90substring9029090hII9090cString(l90path, (l90start + 1), l90end);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90contains9019090hT9090cString(l90key, jr90str("GetArgumentAsString(")) THEN
                    jm90append9019090hO9090cStringBuilder(jm90append9019090hC9090cStringBuilder(l90result90j1, 46), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90key));
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSIF jisa90String(jm90get9019090hT9090cHashMap(this.f90arguments, l90key)) THEN
                    jm90append9019090hO9090cStringBuilder(jm90append9019090hC9090cStringBuilder(l90result90j1, 46), jm90get9019090hT9090cHashMap(this.f90arguments, l90key));
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSE
                    jm90append9019090hI9090cStringBuilder(jm90append9019090hC9090cStringBuilder(l90result90j1, 46), jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90key)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90start := jm90indexOf9029090hCI9090cString(l90path, 91, (l90end + 1));
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90append9039090hTII9090cStringBuilder(l90result90j1, l90path, (l90end + 1), jif90N110408());
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90toString9009090h9090cStringBuilder(l90result90j1);
    RETURN NIL;
END m90indexedPath9019090pT90rT;
PROCEDURE GDExtensionExpression90Frame9090init9039090pOOO*(this: GDExtensionExpression90Frame; l90scene: Object; l90game: Object; l90registry: Object);
BEGIN
            GDInstructionOperands9090init9029090hOO(this, l90scene, l90game);
            IF jr90exc # NIL THEN RETURN END;
            GDExtensionExpression90Frame9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
            this.f90registry := l90registry;
END GDExtensionExpression90Frame9090init9039090pOOO;
PROCEDURE GDExtensionExpression90Frame9090new9039090pOOO*(l90scene: Object; l90game: Object; l90registry: Object): Object;
  VAR this: GDExtensionExpression90Frame;
BEGIN
    GDExtensionExpression90Frame9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExtensionExpression90Frame9090init9039090pOOO(this, l90scene, l90game, l90registry);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExtensionExpression90Frame9090new9039090pOOO;
(*jparams GDExtensionExpression_Frame__m_bind_2__pTO_rV String,Object*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90bind9029090pTO90rV*(l90name: Object; l90value: Object);
  VAR
    l90layers: Object;
    l90factory: Object;
    l90layer: Object;
    l90group: Object;
    l90i: INTEGER;
    jfi90N111265: INTEGER;
    jfit90N111265: JObjArray;
BEGIN
            l90layers := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90GDExtensionObjectList(l90value) THEN
                l90factory := jcast90GDExtensionObjectList(l90value);
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hTO9090cHashMap(this.f90factories, l90name, l90factory);
                IF jr90exc # NIL THEN RETURN END;
                GDExtensionExpression90Frame9090u90bind9029090hTO(this.jself, l90name, jgetf90instances9090cGDExtensionObjectList(l90factory));
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90BasicArrayList(l90value) THEN
                l90group := jcast90BasicArrayList(l90value);
                IF jr90exc # NIL THEN RETURN END;
                l90i := 0;
                WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90group)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    jm90add9019090hO9090cArrayList(l90layers, jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90group, l90i)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jr90isArray(l90value) THEN
                jfit90N111265 := jr90toObjArray(l90value);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N111265 := 0;
                LOOP
                    IF jfi90N111265 >= jfit90N111265.jlen THEN EXIT END;
                    l90layer := jfit90N111265.a[jfi90N111265]; jfi90N111265 := jfi90N111265 + 1;
                    IF (l90layer # NIL) THEN
                        jm90add9019090hO9090cArrayList(l90layers, l90layer);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
            ELSIF jisa90GDGameLayer(l90value) THEN
                jm90add9019090hO9090cArrayList(l90layers, jcast90GDGameLayer(l90value));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90put9029090hTO9090cHashMap(this.f90arguments, l90name, l90value);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTO9090cHashMap(this.f90groups, l90name, l90layers);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cArrayList(l90layers)) THEN
                GDExtensionExpression90Frame9090u90select9029090hTO(this.jself, l90name, jm90get9019090hI9090cArrayList(l90layers, 0));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90bind9029090pTO90rV;
(*jparams GDExtensionExpression_Frame__m_layers_1__pT_rO String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90layers9019090pT90rO*(l90name: Object): Object;
BEGIN
            IF (~jm90containsKey9019090hT9090cHashMap(this.f90groups, l90name)) THEN
                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("No object argument "), l90name)));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90get9019090hT9090cHashMap(this.f90groups, l90name);
    RETURN NIL;
END m90layers9019090pT90rO;
(*jparams GDExtensionExpression_Frame__m_snapshot_1__pT_rO String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90snapshot9019090pT90rO*(l90name: Object): Object;
BEGIN
            RETURN ArrayList9090new9019090hO(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, l90name));
    RETURN NIL;
END m90snapshot9019090pT90rO;
(*jparams GDExtensionExpression_Frame__m_select_2__pTO_rV String,GDGameLayer*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90select9029090pTO90rV*(l90name: Object; l90layer: Object);
BEGIN
            jm90put9029090hTO9090cHashMap(this.f90arguments, l90name, l90layer);
            IF jr90exc # NIL THEN RETURN END;
END m90select9029090pTO90rV;
(*jparams GDExtensionExpression_Frame__m_collect_2__pTO_rV String,ArrayList*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90collect9029090pTO90rV*(l90name: Object; l90list: Object);
BEGIN
            IF jm90containsKey9019090hT9090cHashMap(this.f90groups, l90name) THEN
                jm90clear9009090h9090cArrayList(l90list);
                IF jr90exc # NIL THEN RETURN END;
                IF jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)) THEN
                    jm90add9019090hO9090cArrayList(l90list, jcast90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                GDExtensionExpression90Frame9090super90collect9029090hTO(this.jself, l90name, l90list);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90collect9029090pTO90rV;
(*jparams GDExtensionExpression_Frame__m_countInstances_2__pTZ_rI String,_*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90countInstances9029090pTZ90rI*(l90name: Object; l90picked90j1: BOOLEAN): INTEGER;
BEGIN
            IF jm90containsKey9019090hT9090cHashMap(this.f90groups, l90name) THEN
                RETURN jm90size9009090h9090cArrayList(jm90get9019090hT9090cHashMap(this.f90groups, l90name));
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN GDExtensionExpression90Frame9090super90countInstances9029090hTZ(this.jself, l90name, l90picked90j1);
    RETURN 0;
END m90countInstances9029090pTZ90rI;
(*jparams GDExtensionExpression_Frame__m_childKeys_1__pT_rO String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90childKeys9019090pT90rO*(l90source: Object): Object;
  VAR
    l90keys: Object;
    l90container: Object;
    l90i: INTEGER;
    l90key90j1: Object;
    jfi90N113074: INTEGER;
    jfit90N113074: Object;
BEGIN
            l90keys := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90container := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90source);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Map(l90container) THEN
                jfit90N113074 := jm90iterator9009090h(jm90keySet9009090h9090cMap((jcast90Map(l90container))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jfi90N113074 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N113074) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90key90j1 := jm90next9009090h9090cIterator(jfit90N113074);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    jm90add9019090hT9090cArrayList(l90keys, String9090s90valueOf9019090hO(l90key90j1));
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
            ELSIF jm90isArray9009090h(jr90classOf(l90container)) THEN
                l90i := 0;
                WHILE (l90i < Array9090s90getLength9019090hO(l90container)) DO
                    IF jr90exc # NIL THEN RETURN NIL END;
                    jm90add9019090hT9090cArrayList(l90keys, Integer9090s90toString9019090hI(l90i));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN l90keys;
    RETURN NIL;
END m90childKeys9019090pT90rO;
(*jparams GDExtensionExpression_Frame__m_bindChild_4__pTTTT_rV String,String,String,String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90bindChild9049090pTTTT90rV*(l90source: Object; l90key: Object; l90keyName: Object; l90valueName: Object);
  VAR
    l90container: Object;
    l90child: Object;
  PROCEDURE jif90N1133993(): Object;
  BEGIN
    IF jisa90Map(l90container) THEN RETURN jm90get9019090hT9090cMap((jcast90Map(l90container)), l90key) ELSE RETURN Array9090s90get9029090hOI(l90container, Integer9090s90parseInt9019090hT(l90key)) END;
  END jif90N1133993;
BEGIN
            l90container := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90source);
            IF jr90exc # NIL THEN RETURN END;
            l90child := jif90N1133993();
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cString(l90keyName)) THEN
                jm90put9029090hTT9090cHashMap(this.f90arguments, l90keyName, l90key);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cString(l90valueName)) THEN
                jm90put9029090hTO9090cHashMap(this.f90arguments, l90valueName, l90child);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90bindChild9049090pTTTT90rV;
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90animateClones9009090p90rV*();
  VAR
    l90source90j1: Object;
    l90shadows: Object;
BEGIN
            l90source90j1 := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90source90j1) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90shadows := jm90get9019090hO9090cHashMap(jgetf90shadows9090cGDInstructionState(this.f90state), l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90shadows = NIL) THEN
                l90shadows := GDShadowClones9090new9019090hO(l90source90j1);
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hOO9090cHashMap(jgetf90shadows9090cGDInstructionState(this.f90state), l90source90j1, l90shadows);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90animate90149090hOOIIDDDZZZZZZZ9090cGDShadowClones(l90shadows, this.f90state, jm90get9019090hT9090cHashMap(this.f90factories, jr90str("Clone")), jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("ClonesCount"))), jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("FramesGap"))), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("OpacityStart")), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("OpacityEnd")), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("ScaleEnd")), jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, jr90str("MatchScaleX"))), jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, jr90str("MatchScaleY"))), jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, jr90str("MatchAngle"))), jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, jr90str("MatchAnimation"))), jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, jr90str("MatchAnimationFrame"))), jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, jr90str("MatchHorizontalFlip"))), jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, jr90str("MatchVerticalFlip"))));
            IF jr90exc # NIL THEN RETURN END;
END m90animateClones9009090p90rV;
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90snapPointyGrid9009090p90rV*();
  VAR
    l90width: LONGREAL;
    l90height: LONGREAL;
    l90offsetX: LONGREAL;
    l90offsetY: LONGREAL;
    l90z: LONGREAL;
    l90x: LONGREAL;
    l90y: LONGREAL;
    l90column: LONGREAL;
    l90row: LONGREAL;
    l90diagonal: LONGREAL;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90dz: LONGREAL;
    l90px: INTEGER;
    l90py: INTEGER;
    l90layer: Object;
    jfi90N114848: INTEGER;
    jfit90N114848: Object;
BEGIN
            l90width := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("CellWidth"));
            IF jr90exc # NIL THEN RETURN END;
            l90height := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("CellHeight"));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90width <= jr90d(0.0D0)) OR (l90height <= jr90d(0.0D0))) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90offsetX := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("OffsetX"));
            IF jr90exc # NIL THEN RETURN END;
            l90offsetY := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90str("OffsetY"));
            IF jr90exc # NIL THEN RETURN END;
            jfit90N114848 := jm90iterator9009090h(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, jr90str("Object")));
            IF jr90exc # NIL THEN RETURN END;
            jfi90N114848 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N114848) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90layer := jm90next9009090h9090cIterator(jfit90N114848);
                IF jr90exc # NIL THEN RETURN END;
                l90z := ((((jr90d(jr90d(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) - l90offsetY)) * jr90d(4.0D0)) / ((jr90d(3.0D0) * l90height)));
                IF jr90exc # NIL THEN RETURN END;
                l90x := ((((jr90d(jr90d(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) - l90offsetX)) / l90width) - (0.5D0 * l90z));
                IF jr90exc # NIL THEN RETURN END;
                l90y := ((-l90x) - l90z);
                IF jr90exc # NIL THEN RETURN END;
                l90column := Math9090s90floor9019090hD((l90x + 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
                l90row := Math9090s90floor9019090hD((l90z + 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
                l90diagonal := Math9090s90floor9019090hD((l90y + 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
                l90dx := Math9090s90abs9019090hD((l90column - l90x));
                IF jr90exc # NIL THEN RETURN END;
                l90dy := Math9090s90abs9019090hD((l90diagonal - l90y));
                IF jr90exc # NIL THEN RETURN END;
                l90dz := Math9090s90abs9019090hD((l90row - l90z));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90dx > l90dy) & (l90dx > l90dz)) THEN
                    l90column := ((-l90diagonal) - l90row);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF (l90dy <= l90dz) THEN
                    l90row := ((-l90column) - l90diagonal);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90px := jr90l2i(Math9090s90round9019090hD(((((l90column + (l90row * 0.5D0))) * l90width) + l90offsetX)));
                IF jr90exc # NIL THEN RETURN END;
                l90py := jr90l2i(Math9090s90round9019090hD((((l90row * 0.75D0) * l90height) + l90offsetY)));
                IF jr90exc # NIL THEN RETURN END;
                jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90px, l90py, jm90getZP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
            END;
END m90snapPointyGrid9009090p90rV;
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90setNoiseFrequency9009090p90rV*();
  VAR
    l90name: Object;
BEGIN
            l90name := jr90concat(jr90concat(this.f90extension, jr90str("/")), jr90strO(jm90get9019090hT9090cHashMap(this.f90arguments, jr90str("Name"))));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTD9090cHashMap(jgetf90noiseFrequencies9090cGDInstructionState(this.f90state), l90name, Double9090s90parseDouble9019090hT(String9090s90valueOf9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, jr90str("Frequency")))));
            IF jr90exc # NIL THEN RETURN END;
END m90setNoiseFrequency9009090p90rV;
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90readNoiseFrequency9009090p90rV*();
  VAR
    l90name: Object;
BEGIN
            l90name := jr90concat(jr90concat(this.f90extension, jr90str("/")), jr90strO(jm90get9019090hT9090cHashMap(this.f90arguments, jr90str("Name"))));
            IF jr90exc # NIL THEN RETURN END;
            this.f90result := jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(jgetf90noiseFrequencies9090cGDInstructionState(this.f90state), l90name, 0.0D0));
            IF jr90exc # NIL THEN RETURN END;
END m90readNoiseFrequency9009090p90rV;
(*jparams GDExtensionExpression_Frame__m_assign_3__pTTT_rV String,String,String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90assign9039090pTTT90rV*(l90path: Object; l90op: Object; l90source: Object);
BEGIN
            GDExtensionExpression90Frame9090u90assign9049090hOOTT(this.jself, this.f90scene, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90path), l90op, l90source);
            IF jr90exc # NIL THEN RETURN END;
END m90assign9039090pTTT90rV;
(*jparams GDExtensionExpression_Frame__m_assign_4__pOTTT_rV Object,String,String,String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90assign9049090pOTTT90rV*(l90owner: Object; l90path: Object; l90op: Object; l90source: Object);
  VAR
    l90right: LONGREAL;
    l90left: LONGREAL;
    jsw90N1169927: Object;
    jswcont90N1169927: BOOLEAN;
  PROCEDURE jif90N116807(): LONGREAL;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90path) THEN RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90path)))) ELSE RETURN 0 END;
  END jif90N116807;
BEGIN
            l90right := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90source);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(jr90str("="), l90op) THEN
                jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, l90owner, l90path, l90right);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90left := jif90N116807();
            IF jr90exc # NIL THEN RETURN END;
            jswcont90N1169927 := FALSE;
            jsw90N1169927 := l90op;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1169927 = jr90str("+")) THEN
                    jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, l90owner, l90path, (l90left + l90right));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                ELSIF (jsw90N1169927 = jr90str("-")) THEN
                    jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, l90owner, l90path, (l90left - l90right));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                ELSIF (jsw90N1169927 = jr90str("*")) THEN
                    jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, l90owner, l90path, (l90left * l90right));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                ELSIF (jsw90N1169927 = jr90str("/")) THEN
                    jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, l90owner, l90path, (l90left / l90right));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                ELSE
                    jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Assignment "), l90op)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
END m90assign9049090pOTTT90rV;
(*jparams GDExtensionExpression_Frame__m_firstStep_1__pT_rZ String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90firstStep9019090pT90rZ*(l90event: Object): BOOLEAN;
  VAR
    l90layer: Object;
    l90key: Object;
BEGIN
            l90layer := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90key := GDExtensionExpression90Frame9090u90propertyPath9029090hTT(this.jself, String9090s90valueOf9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, jr90str("Behavior"))), jr90concat(jr90str("firstStep"), l90event));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90key) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTU9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90key, Boolean9090s90valueOf9019090hZ(TRUE));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90firstStep9019090pT90rZ;
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90timerSeconds9019090pAT90rD*(l90params: JObjArray): LONGREAL;
BEGIN
            RETURN jm90objectSeconds9029090hOO9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90params.a[0]), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90params.a[1]));
    RETURN 0.0D0;
END m90timerSeconds9019090pAT90rD;
(*jparams GDExtensionExpression_Frame__m_dispatch_2__pTAT_rO String,_*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90dispatch9029090pTAT90rO*(l90type: Object; l90parameters90j1: JObjArray): Object;
  VAR
    l90function: Object;
    l90callerSlot: BOOLEAN;
    l90start: INTEGER;
    l90args: JObjArray;
    l90token: Object;
    l90dot: INTEGER;
    l90i: INTEGER;
    l90action: Object;
    l90getterName: Object;
    l90operator: Object;
    l90operand: LONGREAL;
    l90target: INTEGER;
    l90value90j1: LONGREAL;
    l90getter: Object;
    l90previous: LONGREAL;
    jsw90N120427: Object;
    jswcont90N120427: BOOLEAN;
  PROCEDURE jif90N118322(): INTEGER;
  BEGIN
    IF ((jr90alen(l90parameters90j1) > 0) & ((jm90isEmpty9009090h9090cString(l90parameters90j1.a[0]) OR l90callerSlot))) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N118322;
BEGIN
            l90function := jm90extensionNode9029090hTO9090cGDGlobals(this.f90game, jr90concat(jm90replace9029090hTT9090cString(l90type, jr90str("::"), jr90str("__")), jr90str("GDNode")), this.f90registry);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90callerSlot := (((jisa90GDExtensionExpression(l90function) & (jm90indexOf9019090hT9090cString(l90type, jr90str("::")) = jm90lastIndexOf9019090hT9090cString(l90type, jr90str("::")))) & (jr90alen(l90parameters90j1) > jr90alen(jgetf90names9090cGDExtensionExpression((jcast90GDExtensionExpression(l90function)))))) & jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0])));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90start := jif90N118322();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90args := jr90newObjArray((jr90alen(l90parameters90j1) + 1));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90i := l90start;
            WHILE (l90i < jr90alen(l90parameters90j1)) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90token := l90parameters90j1.a[l90i];
                l90dot := jm90indexOf9019090hC9090cString(l90token, 46);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90containsKey9019090hT9090cHashMap(this.f90factories, l90token) THEN
                    l90args.a[((l90i - l90start) + 1)] := jm90get9019090hT9090cHashMap(this.f90factories, l90token);
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSIF ((l90dot > 0) & jisa90Map(jm90get9019090hT9090cHashMap(this.f90arguments, jm90substring9029090hII9090cString(l90token, 0, l90dot)))) THEN
                    l90args.a[((l90i - l90start) + 1)] := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jm90get9019090hT9090cHashMap(this.f90arguments, jm90substring9029090hII9090cString(l90token, 0, l90dot)), jm90substring9019090hI9090cString(l90token, (l90dot + 1)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSIF jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90token) THEN
                    l90args.a[((l90i - l90start) + 1)] := jm90get9019090hT9090cHashMap(this.f90arguments, l90token);
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSIF ((jisa90GDExtensionExpression(l90function) & jm90numericParameter9019090hI9090cGDExtensionExpression((jcast90GDExtensionExpression(l90function)), ((l90i - l90start) + 1))) & (~jm90isEmpty9009090h9090cString(l90token))) THEN
                    l90args.a[((l90i - l90start) + 1)] := Double9090s90valueOf9019090hD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90token));
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSIF jm90contains9019090hT9090cString(l90token, jr90str("::")) THEN
                    l90args.a[((l90i - l90start) + 1)] := GDExtensionExpression90Frame9090u90property9019090hT(this.jself, jm90replace9029090hTT9090cString(l90token, jr90str("::this.gdUtil."), jr90str("::")));
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSE
                    l90args.a[((l90i - l90start) + 1)] := GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90token);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90GDExtensionExpression(l90function) THEN
                l90action := jcast90GDExtensionExpression(l90function);
                IF jr90exc # NIL THEN RETURN NIL END;
                l90getterName := jm90operatorGetter9009090h9090cGDExtensionExpression(l90action);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (((~jm90isEmpty9009090h9090cString(l90getterName)) & (jr90alen(l90args) > 2)) & (jr90alen(l90parameters90j1) >= (l90start + 2))) THEN
                    l90operator := l90parameters90j1.a[l90start];
                    l90operand := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[(l90start + 1)]);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90target := (jr90alen(jgetf90names9090cGDExtensionExpression(l90action)) - 1);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    System9090s90arraycopy9059090hAOIAOII(l90args, 3, l90args, 1, (l90target - 1));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90value90j1 := l90operand;
                    IF (~jm90equals9019090hT9090cString(jr90str("="), l90operator)) THEN
                        l90getter := jm90extensionNode9029090hTO9090cGDGlobals(this.f90game, l90getterName, this.f90registry);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90getter, l90args, jr90newIntArray(jr90alen(l90args)), jr90newLongArray(jr90alen(l90args)), jr90newFloatArray(jr90alen(l90args)));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90previous := jm90doubleValue9009090h9090cNumber((jcast90Number(jm90getReturnValue9009090h9090cGDNode(l90getter))));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        jswcont90N120427 := FALSE;
                        jsw90N120427 := l90operator;
                        LOOP
                            IF FALSE THEN
                            ELSIF (jsw90N120427 = jr90str("+")) THEN
                                l90value90j1 := (l90previous + l90operand);
                                IF jr90exc # NIL THEN RETURN NIL END;
                                EXIT;
                            ELSIF (jsw90N120427 = jr90str("-")) THEN
                                l90value90j1 := (l90previous - l90operand);
                                IF jr90exc # NIL THEN RETURN NIL END;
                                EXIT;
                            ELSIF (jsw90N120427 = jr90str("*")) THEN
                                l90value90j1 := (l90previous * l90operand);
                                IF jr90exc # NIL THEN RETURN NIL END;
                                EXIT;
                            ELSIF (jsw90N120427 = jr90str("/")) THEN
                                l90value90j1 := (l90previous / l90operand);
                                IF jr90exc # NIL THEN RETURN NIL END;
                                EXIT;
                            ELSE
                                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unsupported operator "), l90operator)));
                                IF jr90exc # NIL THEN RETURN NIL END;
                            END;
                            IF jr90exc # NIL THEN RETURN NIL END;
                            EXIT;
                        END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90args.a[l90target] := Double9090s90valueOf9019090hD(l90value90j1);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90function, l90args, jr90newIntArray(jr90alen(l90args)), jr90newLongArray(jr90alen(l90args)), jr90newFloatArray(jr90alen(l90args)));
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90getReturnValue9009090h9090cGDNode(l90function);
    RETURN NIL;
END m90dispatch9029090pTAT90rO;
(*jparams GDExtensionExpression_Frame__m_condition_3__pTZAT_rZ String,_,_*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90condition9039090pTZAT90rZ*(l90type: Object; l90inverted: BOOLEAN; l90parameters90j1: JObjArray): BOOLEAN;
  VAR
    l90button: Object;
    l90layer: Object;
    l90path: Object;
    l90current: Object;
    l90numericText: Object;
    l90number: LONGREAL;
    l90source90j2: Object;
    l90argument: Object;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90flag: Object;
    l90position90j1: LONGREAL;
    l90layer90j1: Object;
    l90coordinate: LONGREAL;
    l90property: INTEGER;
    l90name: Object;
    l90value: Object;
    l90left90j1: Object;
    l90instruction: Object;
    jsw90N1219971: Object;
    jswcont90N1219971: BOOLEAN;
  PROCEDURE ^ jif90N123106(): Object;
  PROCEDURE ^ jif90N1233099(): LONGREAL;
  PROCEDURE ^ jif90N1242899(): Object;
  PROCEDURE ^ jif90N127566(): LONGREAL;
  PROCEDURE ^ jif90N12990991(): Object;
  PROCEDURE jif90N123106(): Object;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90path) THEN RETURN jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90path) ELSE RETURN Integer9090s90valueOf9019090hI(0) END;
  END jif90N123106;
  PROCEDURE jif90N1233099(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90numericText) THEN RETURN 0 ELSE RETURN Double9090s90parseDouble9019090hT(l90numericText) END;
  END jif90N1233099;
  PROCEDURE jif90N1242899(): Object;
  BEGIN
    IF jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]) THEN RETURN jm90get9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]) ELSE RETURN GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, l90parameters90j1.a[0]) END;
  END jif90N1242899;
  PROCEDURE jif90N127566(): LONGREAL;
  BEGIN
    IF jm90equals9019090hT9090cString(l90type, jr90str("SourisX")) THEN RETURN (jm90MouseX9009090h9090cGDUtil(this.f90util) + jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90layer90j1)) ELSE RETURN (jm90MouseY9009090h9090cGDUtil(this.f90util) + jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90layer90j1)) END;
  END jif90N127566;
  PROCEDURE jif90N12990991(): Object;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90path) THEN RETURN jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90path) ELSE RETURN Integer9090s90valueOf9019090hI(0) END;
  END jif90N12990991;
BEGIN
            IF this.f90receiverDeleted THEN
                RETURN FALSE;
            END;
            IF jm90startsWith9019090hT9090cString(l90type, jr90str("PlayingCard::PlayingCard::Check")) THEN
                RETURN (l90inverted # GDExtensionExpression90Frame9090u90checkCard9049090hOTTT(this.jself, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), l90type, String9090s90valueOf9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90arguments, l90parameters90j1.a[1], l90parameters90j1.a[1])), l90parameters90j1.a[2]));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(jr90str("GlobalVolume"), l90type) THEN
                RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(jm90masterVolume9009090h9090cGDGlobals(this.f90game), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked"), l90type) OR jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked"), l90type)) THEN
                RETURN (l90inverted # jm90justSwitched9029090hOU9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), jm90endsWith9019090hT9090cString(l90type, jr90str("BeenChecked"))));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered"), l90type) THEN
                l90button := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (l90inverted # ((jm90isVisible9009090h9090cGDGameLayer(l90button) & jm90hovered9039090hOII9090cGDInstructionState(this.f90state, l90button, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util)))));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(jr90str("ObjectTimer"), l90type) THEN
                RETURN (l90inverted # ((GDExtensionExpression90Frame9090u90timerSeconds9019090hAT(this.jself, l90parameters90j1) > GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]))));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(jr90str("CompareObjectTimer"), l90type) THEN
                RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(GDExtensionExpression90Frame9090u90timerSeconds9019090hAT(this.jself, l90parameters90j1), l90parameters90j1.a[2], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jswcont90N1219971 := FALSE;
            jsw90N1219971 := l90type;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1219971 = jr90str("VarGlobal")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(GDExtensionExpression90Frame9090u90numericVariable9029090hOO(this.jself, this.f90game, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0])), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                ELSIF (jsw90N1219971 = jr90str("NumberVariable")) OR (jsw90N1219971 = jr90str("BuiltinCommonInstructions::CompareNumbers")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[0]), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                ELSIF (jsw90N1219971 = jr90str("BehaviorActivated")) THEN
                    RETURN (l90inverted # jm90enabled9029090hOT9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), String9090s90valueOf9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90arguments, l90parameters90j1.a[1], l90parameters90j1.a[1]))));
                ELSIF (jsw90N1219971 = jr90str("Speed")) OR (jsw90N1219971 = jr90str("Vitesse")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(jm90speed9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                ELSIF (jsw90N1219971 = jr90str("MouseButtonPressed")) THEN
                    RETURN (l90inverted # jm90pointerDown9009090h9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N1219971 = jr90str("IsCursorOnObject")) THEN
                    RETURN (l90inverted # jm90hovered9039090hOII9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util)));
                ELSIF (jsw90N1219971 = jr90str("CompareObjectText")) OR (jsw90N1219971 = jr90str("TextObject::String")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hITI(jm90compareTo9019090hO9090cString(jm90Text9009090h9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2])), l90parameters90j1.a[1], 0));
                ELSIF (jsw90N1219971 = jr90str("VarObjet")) THEN
                    l90layer := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90path := GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[1]);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90current := jif90N123106();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90numericText := jm90trim9009090h(String9090s90valueOf9019090hO(l90current));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90number := jif90N1233099();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(l90number, l90parameters90j1.a[2], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3])));
                ELSIF (jsw90N1219971 = jr90str("VariableChildExists2")) THEN
                    IF jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]) THEN
                        RETURN (l90inverted # jm90has9029090hOO9090cGDInstructionVariables(this.f90variables, jm90get9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1])));
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1219971 = jr90str("BooleanVariable")) THEN
                    IF jm90contains9019090hT9090cString(l90parameters90j1.a[0], jr90str("[")) THEN
                        RETURN (l90inverted # ((jm90equals9019090hO(TRUE, jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, this.f90scene, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0]))) = GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[1]))));
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]) THEN
                        RETURN (l90inverted # ((GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, String9090s90valueOf9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]))) = GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[1]))));
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90parameters90j1.a[0]) THEN
                        RETURN (l90inverted # ((jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, l90parameters90j1.a[0])) = GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[1]))));
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1219971 = jr90str("StringVariable")) THEN
                    IF (jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]) OR GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90parameters90j1.a[0])) THEN
                        l90source90j2 := jif90N1242899();
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hITI(jm90compareTo9019090hO(String9090s90valueOf9019090hO(l90source90j2), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2])), l90parameters90j1.a[1], 0));
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1219971 = jr90str("CompareArgumentAsString")) THEN
                    l90argument := String9090s90valueOf9019090hU(jm90getOrDefault9029090hOT9090cHashMap(this.f90arguments, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[0]), jr90str("")));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hITI(jm90compareTo9019090hO9090cString(l90argument, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2])), l90parameters90j1.a[1], 0));
                ELSIF (jsw90N1219971 = jr90str("TiledSpriteObject::Opacity")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hFTD(jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]))), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                ELSIF (jsw90N1219971 = jr90str("SceneVariableAsBoolean")) THEN
                    RETURN (l90inverted # ((jm90equals9019090hO(TRUE, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90parameters90j1.a[0])) = GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[1]))));
                ELSIF (jsw90N1219971 = jr90str("DepartScene")) THEN
                    RETURN (l90inverted # jgetf90sceneStarted9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N1219971 = jr90str("KeyFromTextPressed")) THEN
                    RETURN (l90inverted # jm90held9019090hO9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1])));
                ELSIF (jsw90N1219971 = jr90str("KeyFromTextReleased")) THEN
                    RETURN (l90inverted # jm90justReleased9019090hO9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1])));
                ELSIF (jsw90N1219971 = jr90str("CollisionNP")) THEN
                    RETURN (l90inverted # GDExtensionExpression90Frame9090u90collides9029090hTT(this.jself, l90parameters90j1.a[0], l90parameters90j1.a[1]));
                ELSIF (jsw90N1219971 = jr90str("FlippableCapability::FlippableBehavior::FlippedY")) OR (jsw90N1219971 = jr90str("FlippedY")) THEN
                    RETURN (l90inverted # ((jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]))) < jr90d2f(jr90d(0)))));
                ELSIF (jsw90N1219971 = jr90str("FlippableCapability::FlippableBehavior::FlippedX")) OR (jsw90N1219971 = jr90str("FlippedX")) THEN
                    RETURN (l90inverted # ((jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]))) < jr90d2f(jr90d(0)))));
                ELSIF (jsw90N1219971 = jr90str("Distance")) THEN
                    l90dx := (GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90concat(l90parameters90j1.a[0], jr90str(".CenterX()"))) - GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90concat(l90parameters90j1.a[1], jr90str(".CenterX()"))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90dy := (GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90concat(l90parameters90j1.a[0], jr90str(".CenterY()"))) - GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90concat(l90parameters90j1.a[1], jr90str(".CenterY()"))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (l90inverted # ((Math9090s90hypot9029090hDD(l90dx, l90dy) <= GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]))));
                ELSIF (jsw90N1219971 = jr90str("ObjectVariableAsBoolean")) THEN
                    l90flag := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), l90parameters90j1.a[1]);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (l90inverted # ((jm90equals9019090hO(TRUE, l90flag) = GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[2]))));
                ELSIF (jsw90N1219971 = jr90str("PosX")) OR (jsw90N1219971 = jr90str("PosY")) THEN
                    l90position90j1 := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jr90concat(jr90concat(jr90concat(l90parameters90j1.a[0], jr90str(".")), jm90substring9019090hI9090cString(l90type, 3)), jr90str("()")));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(l90position90j1, l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                ELSIF (jsw90N1219971 = jr90str("BoundingBoxCenterX")) OR (jsw90N1219971 = jr90str("BoundingBoxLeft")) OR (jsw90N1219971 = jr90str("BoundingBoxRight")) OR (jsw90N1219971 = jr90str("BoundingBoxCenterY")) OR (jsw90N1219971 = jr90str("BoundingBoxTop")) OR (jsw90N1219971 = jr90str("BoundingBoxBottom")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), l90type), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                ELSIF (jsw90N1219971 = jr90str("PickedInstancesCount")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hITD(jm90size9009090h9090cArrayList(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, l90parameters90j1.a[0])), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                ELSIF (jsw90N1219971 = jr90str("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) THEN
                    RETURN (l90inverted # jm90moving9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(this.f90scene)), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])));
                ELSIF (jsw90N1219971 = jr90str("PlatformBehavior::CanJump")) THEN
                    RETURN (l90inverted # jm90canJump9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])));
                ELSIF (jsw90N1219971 = jr90str("PlatformBehavior::IsJumping")) THEN
                    RETURN (l90inverted # jm90jumping9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])));
                ELSIF (jsw90N1219971 = jr90str("GetArgumentAsBoolean")) THEN
                    RETURN (l90inverted # GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, String9090s90valueOf9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, GDInstructionOperands9090s90unquote9019090hT(l90parameters90j1.a[0])))));
                ELSE
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jm90equals9019090hT9090cString(l90type, jr90str("LayerVisible")) THEN
                l90layer := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (l90inverted # ((jm90isVisible9009090h9090cGDGameLayer(l90layer) & jm90equals9019090hO9090cString(jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1])))));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(l90type, jr90str("Visible")) THEN
                RETURN (l90inverted # jm90isVisible9009090h9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90equals9019090hT9090cString(l90type, jr90str("SourisX")) OR jm90equals9019090hT9090cString(l90type, jr90str("SourisY"))) THEN
                l90layer90j1 := GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[3]);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90coordinate := jr90d(jif90N127566());
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(l90coordinate, l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(l90type, jr90str("SourisBouton")) THEN
                RETURN (l90inverted # jgetf90touchStarted9090cGDInstructionState(this.f90state));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(l90type, jr90str("Egal")) THEN
                RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[0]), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90property := jm90lastIndexOf9019090hT9090cString(l90type, jr90str("::Property"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90property > 0) THEN
                l90name := GDExtensionExpression90Frame9090u90propertyPath9029090hTT(this.jself, String9090s90valueOf9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[1])), jm90substring9019090hI9090cString(l90type, (l90property + 10)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90value := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jr90alen(l90parameters90j1) = 2) THEN
                    RETURN (l90inverted # jm90equals9019090hO(TRUE, l90value));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jisa90String(l90value) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hITI(jm90compareTo9019090hO9090cString((jcast90String(l90value)), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[3])), l90parameters90j1.a[2], 0));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(jm90doubleValue9009090h9090cNumber((jcast90Number(l90value))), l90parameters90j1.a[2], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90startsWith9019090hT9090cString(l90type, jr90concat(this.f90extension, jr90str("::"))) THEN
                RETURN (l90inverted # jm90equals9019090hO(TRUE, GDExtensionExpression90Frame9090u90dispatch9029090hTAT(this.jself, l90type, l90parameters90j1)));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(jr90str("VarScene"), l90type) THEN
                IF jm90endsWith9019090hT9090cString(l90parameters90j1.a[0], jr90str("]")) THEN
                    RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[0]), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90path := GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0]);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90left90j1 := jif90N12990991();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hDTD(jm90doubleValue9009090h9090cNumber((jcast90Number(l90left90j1))), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(jr90str("Angle"), l90type) THEN
                l90layer := jcast90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (l90inverted # GDInstructionOperands9090s90compare9039090hITD(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90instruction := GDInstruction9090new9069090hOOAOTZAT(this.f90scene, this.f90game, jr90newObjArray(0), l90type, l90inverted, l90parameters90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90putAll9019090hO9090cHashMap(jgetf90arguments9090cGDInstruction(l90instruction), this.f90arguments);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN jm90execute9009090h9090cGDInstruction(l90instruction);
    RETURN FALSE;
END m90condition9039090pTZAT90rZ;
(*jparams GDExtensionExpression_Frame__m_truth_1__pT_rZ String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90truth9019090pT90rZ*(l90value90j2: Object): BOOLEAN;
BEGIN
            RETURN ((jm90equalsIgnoreCase9019090hT9090cString(jr90str("true"), l90value90j2) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), l90value90j2)) OR jm90equals9019090hT9090cString(jr90str("1"), l90value90j2));
    RETURN FALSE;
END m90truth9019090pT90rZ;
(*jparams GDExtensionExpression_Frame__m_overlap_2__pOO_rZ GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90overlap9029090pOO90rZ*(l90a: Object; l90b: Object): BOOLEAN;
BEGIN
            RETURN (((((l90a # l90b) & (jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)) < jm90X29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b)))) & (jm90X29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)) > jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b)))) & (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)) < jm90Y29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b)))) & (jm90Y29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)) > jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b))));
    RETURN FALSE;
END m90overlap9029090pOO90rZ;
(*jparams GDExtensionExpression_Frame__m_collides_2__pTT_rZ String,String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90collides9029090pTT90rZ*(l90first: Object; l90second: Object): BOOLEAN;
  VAR
    l90a: Object;
    l90b: Object;
    jfi90N130411: INTEGER;
    jfit90N130411: Object;
BEGIN
            IF (~jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90first)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90a := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90first);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N130411 := jm90iterator9009090h(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, l90second));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N130411 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N130411) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90b := jm90next9009090h9090cIterator(jfit90N130411);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF GDExtensionExpression90Frame9090u90overlap9029090hOO(this.jself, l90a, l90b) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            RETURN FALSE;
    RETURN FALSE;
END m90collides9029090pTT90rZ;
(*jparams GDExtensionExpression_Frame__m_separate_2__pOO_rV GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90separate9029090pOO90rV*(l90a: Object; l90b: Object);
  VAR
    l90left90j2: INTEGER;
    l90right90j1: INTEGER;
    l90top: INTEGER;
    l90bottom: INTEGER;
    l90dx90j1: INTEGER;
    l90dy90j1: INTEGER;
    l90horizontal: BOOLEAN;
  PROCEDURE ^ jif90N131007(): INTEGER;
  PROCEDURE ^ jif90N131116(): INTEGER;
  PROCEDURE ^ jif90N131347(): INTEGER;
  PROCEDURE ^ jif90N131404(): INTEGER;
  PROCEDURE jif90N131007(): INTEGER;
  BEGIN
    IF (Math9090s90abs9019090hI(l90left90j2) < Math9090s90abs9019090hI(l90right90j1)) THEN RETURN l90left90j2 ELSE RETURN l90right90j1 END;
  END jif90N131007;
  PROCEDURE jif90N131116(): INTEGER;
  BEGIN
    IF (Math9090s90abs9019090hI(l90top) < Math9090s90abs9019090hI(l90bottom)) THEN RETURN l90top ELSE RETURN l90bottom END;
  END jif90N131116;
  PROCEDURE jif90N131347(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN l90dx90j1 ELSE RETURN 0 END;
  END jif90N131347;
  PROCEDURE jif90N131404(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN 0 ELSE RETURN l90dy90j1 END;
  END jif90N131404;
BEGIN
            IF (~GDExtensionExpression90Frame9090u90overlap9029090hOO(this.jself, l90a, l90b)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90left90j2 := (jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b)) - jm90X29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)));
            IF jr90exc # NIL THEN RETURN END;
            l90right90j1 := (jm90X29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b)) - jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)));
            IF jr90exc # NIL THEN RETURN END;
            l90top := (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b)) - jm90Y29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)));
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := (jm90Y29009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90b)) - jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)));
            IF jr90exc # NIL THEN RETURN END;
            l90dx90j1 := jif90N131007();
            IF jr90exc # NIL THEN RETURN END;
            l90dy90j1 := jif90N131116();
            IF jr90exc # NIL THEN RETURN END;
            l90horizontal := (Math9090s90abs9019090hI(l90dx90j1) < Math9090s90abs9019090hI(l90dy90j1));
            IF jr90exc # NIL THEN RETURN END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90a, (jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)) + (jif90N131347())), (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90a)) + (jif90N131404())), jm90getZP9009090h9090cGDGameLayer(l90a));
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90a, 0);
            IF jr90exc # NIL THEN RETURN END;
END m90separate9029090pOO90rV;
(*jparams GDExtensionExpression_Frame__m_target_1__pT_rO String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90target9019090pT90rO*(l90name: Object): Object;
  VAR
    l90value: Object;
BEGIN
            l90value := jm90get9019090hT9090cHashMap(this.f90arguments, l90name);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (~(jisa90GDGameLayer(l90value))) THEN
                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Missing object "), l90name)));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jcast90GDGameLayer(l90value);
    RETURN NIL;
END m90target9019090pT90rO;
(*jparams GDExtensionExpression_Frame__m_propertyPath_2__pTT_rT String,String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90propertyPath9029090pTT90rT*(l90behavior: Object; l90property90j1: Object): Object;
BEGIN
            RETURN jr90concat(jr90concat(jr90concat(jr90str("__behavior."), l90behavior), jr90str(".")), l90property90j1);
    RETURN NIL;
END m90propertyPath9029090pTT90rT;
(*jparams GDExtensionExpression_Frame__m_defaultValue_3__pTTT_rV String,String,String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90defaultValue9039090pTTT90rV*(l90key: Object; l90type: Object; l90value90j2: Object);
  VAR
    l90path: Object;
    l90owner90j1: Object;
    l90initial: Object;
  PROCEDURE jif90N132521(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90value90j2) THEN RETURN 0.0D0 ELSE RETURN Double9090s90parseDouble9019090hT(jm90replace9029090hCC9090cString(l90value90j2, 44, 46)) END;
  END jif90N132521;
BEGIN
            l90path := GDExtensionExpression90Frame9090u90propertyPath9029090hTT(this.jself, String9090s90valueOf9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, jr90str("Behavior"))), l90key);
            IF jr90exc # NIL THEN RETURN END;
            l90owner90j1 := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90owner90j1), l90path)) THEN
                
                IF jm90equals9019090hT9090cString(l90type, jr90str("Number")) THEN
                    l90initial := Double9090s90valueOf9019090hD(jif90N132521());
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF jm90equals9019090hT9090cString(l90type, jr90str("Boolean")) THEN
                    l90initial := Boolean9090s90valueOf9019090hT(l90value90j2);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    l90initial := l90value90j2;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90owner90j1), l90path, l90initial);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90defaultValue9039090pTTT90rV;
(*jparams GDExtensionExpression_Frame__m_fieldPath_1__pT_rT String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90fieldPath9019090pT90rT*(l90key: Object): Object;
BEGIN
            RETURN GDExtensionExpression90Frame9090u90propertyPath9029090hTT(this.jself, String9090s90valueOf9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, jr90str("Behavior"))), l90key);
    RETURN NIL;
END m90fieldPath9019090pT90rT;
(*jparams GDExtensionExpression_Frame__m_hasBehaviorField_1__pT_rZ String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90hasBehaviorField9019090pT90rZ*(l90key: Object): BOOLEAN;
BEGIN
            RETURN ((jm90containsKey9019090hT9090cHashMap(this.f90arguments, jr90str("Behavior")) & jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, jr90str("Object")))) & jm90has9029090hOO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"))), GDExtensionExpression90Frame9090u90fieldPath9019090hT(this.jself, l90key)));
    RETURN FALSE;
END m90hasBehaviorField9019090pT90rZ;
(*jparams GDExtensionExpression_Frame__m_behaviorField_1__pT_rO String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90behaviorField9019090pT90rO*(l90key: Object): Object;
BEGIN
            RETURN jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"))), GDExtensionExpression90Frame9090u90fieldPath9019090hT(this.jself, l90key));
    RETURN NIL;
END m90behaviorField9019090pT90rO;
(*jparams GDExtensionExpression_Frame__m_text_1__pT_rT String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90text9019090pT90rT*(l90value90j2: Object): Object;
  VAR
    l90expression: Object;
    l90field: Object;
    l90dot: INTEGER;
    l90separator: INTEGER;
BEGIN
            l90expression := jm90trim9009090h9090cString(l90value90j2);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF ((~jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90expression)) & GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90expression)) THEN
                l90field := GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, l90expression);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jisa90String(l90field) THEN
                    RETURN jcast90String(l90field);
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90dot := jm90indexOf9019090hC9090cString(l90expression, 46);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90separator := jm90indexOf9019090hT9090cString(l90expression, jr90str("::"));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (((((((l90dot > 0) & (l90separator > l90dot)) & jm90endsWith9019090hT9090cString(l90expression, jr90str("()"))) & (jm90indexOf9019090hC9090cString(l90expression, 40) = (jm90length9009090h9090cString(l90expression) - 2))) & jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, jm90substring9029090hII9090cString(l90expression, 0, l90dot)))) & (jm90indexOf9019090hC9090cString(l90expression, 32) < 0)) & (jm90indexOf9019090hC9090cString(l90expression, 43) < 0)) THEN
                RETURN String9090s90valueOf9019090hO(GDExtensionExpression90Frame9090u90property9019090hT(this.jself, jm90replace9029090hTT9090cString(l90expression, jr90str("::this.gdUtil."), jr90str("::"))));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN GDExtensionExpression90Frame9090super90text9019090hT(this.jself, l90value90j2);
    RETURN NIL;
END m90text9019090pT90rT;
(*jparams GDExtensionExpression_Frame__m_property_1__pT_rO String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90property9019090pT90rO*(l90expression: Object): Object;
  VAR
    l90dot: INTEGER;
    l90marker: INTEGER;
    l90name: Object;
    l90behavior: Object;
    l90owner90j1: Object;
    l90member: Object;
    l90type: Object;
    l90node: Object;
  PROCEDURE jif90N1349952(): Object;
  BEGIN
    IF (jm90equals9019090hT9090cString(jr90str("Behavior"), l90name) & (~jm90isEmpty9009090h9090cString(this.f90behaviorType))) THEN RETURN this.f90behaviorType ELSE RETURN l90behavior END;
  END jif90N1349952;
BEGIN
            l90dot := jm90indexOf9019090hC9090cString(l90expression, 46);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90marker := jm90indexOf9019090hT9090cString(l90expression, jr90str("::"));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90name := jm90substring9029090hII9090cString(l90expression, (l90dot + 1), l90marker);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90behavior := String9090s90valueOf9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90arguments, l90name, l90name));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90owner90j1 := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, 0, l90dot));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90member := jm90substring9029090hII9090cString(l90expression, (l90marker + 2), (jm90length9009090h9090cString(l90expression) - 2));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90equals9019090hT9090cString(jr90str("PlayingCard"), l90behavior) OR ((jm90equals9019090hT9090cString(jr90str("Behavior"), l90name) & jm90equals9019090hT9090cString(jr90str("PlayingCard"), this.f90behaviorType)))) THEN
                IF ((jm90equals9019090hT9090cString(jr90str("Value"), l90member) OR jm90equals9019090hT9090cString(jr90str("SuiteId"), l90member)) OR jm90equals9019090hT9090cString(jr90str("Id"), l90member)) THEN
                    RETURN Double9090s90valueOf9019090hD(GDInstructionOperands9090s90cardNumber9029090hDT(GDExtensionExpression90Frame9090u90cardId9029090hOT(this.jself, l90owner90j1, l90behavior), l90member));
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90equals9019090hT9090cString(l90member, jr90str("MaxSpeed")) THEN
                RETURN jm90maximumSpeed9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90owner90j1);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90startsWith9019090hT9090cString(l90member, jr90str("Property")) THEN
                RETURN jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90owner90j1), GDExtensionExpression90Frame9090u90propertyPath9029090hTT(this.jself, l90behavior, jm90substring9019090hI9090cString(l90member, 8)));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90type := jif90N1349952();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90node := jm90extensionNode9029090hTO9090cGDGlobals(this.f90game, jr90concat(jr90concat(jr90concat(jr90concat(jr90concat(this.f90extension, jr90str("__")), l90type), jr90str("__")), l90member), jr90str("GDNode")), this.f90registry);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90node, jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, this.jself), 1, l90owner90j1), 2, l90behavior), jr90newIntArray(3), jr90newLongArray(3), jr90newFloatArray(3));
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90getReturnValue9009090h9090cGDNode(l90node);
    RETURN NIL;
END m90property9019090pT90rO;
(*jparams GDExtensionExpression_Frame__m_number_1__pT_rD String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90number9019090pT90rD*(l90source: Object): LONGREAL;
  VAR
    l90expression: Object;
    l90args90j1: Object;
    l90split: INTEGER;
    l90dot: INTEGER;
BEGIN
            l90expression := jm90replace9029090hTT9090cString(jm90replace9029090hTT9090cString(jm90trim9009090h9090cString(l90source), jr90str("::this.gdUtil."), jr90str("::")), jr90str("this.gdUtil."), jr90str(""));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90startsWith9019090hT9090cString(l90expression, jr90str("PlayingCard::")) THEN
                RETURN GDExtensionExpression90Frame9090super90number9019090hT(this.jself, l90expression);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90expression) & jisa90Number(GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, l90expression))) THEN
                RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, l90expression))));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90startsWith9019090hT9090cString(l90expression, jr90str("Inventories[")) THEN
                RETURN GDExtensionExpression90Frame9090super90number9019090hT(this.jself, GDExtensionExpression90Frame9090u90structurePath9019090hT(this.jself, l90expression));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (jm90startsWith9019090hT9090cString(l90expression, jr90str("round(")) & jm90endsWith9019090hT9090cString(l90expression, jr90str(")"))) THEN
                RETURN Math9090s90round9019090hD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, 6, (jm90length9009090h9090cString(l90expression) - 1))));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (jm90startsWith9019090hT9090cString(l90expression, jr90str("RandomFloatInRange(")) & jm90endsWith9019090hT9090cString(l90expression, jr90str(")"))) THEN
                l90args90j1 := jm90substring9029090hII9090cString(l90expression, 19, (jm90length9009090h9090cString(l90expression) - 1));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90split := GDInstructionOperands9090s90operator9029090hTT(l90args90j1, jr90str(","));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                RETURN jr90d(jm90RandomFloatInRange9029090hDD9090cGDUtil(this.f90util, GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90args90j1, 0, l90split)), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90args90j1, (l90split + 1)))));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (jm90startsWith9019090hT9090cString(l90expression, jr90str("max(")) & jm90endsWith9019090hT9090cString(l90expression, jr90str(")"))) THEN
                l90args90j1 := jm90substring9029090hII9090cString(l90expression, 4, (jm90length9009090h9090cString(l90expression) - 1));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90split := GDInstructionOperands9090s90operator9029090hTT(l90args90j1, jr90str(","));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                RETURN Math9090s90max9029090hDD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90args90j1, 0, l90split)), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90args90j1, (l90split + 1))));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90dot := jm90indexOf9019090hC9090cString(l90expression, 46);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (((((((((l90dot > 0) & (jm90indexOf9019090hT9090cString(l90expression, jr90str("::")) > l90dot)) & jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, jm90substring9029090hII9090cString(l90expression, 0, l90dot)))) & jm90endsWith9019090hT9090cString(l90expression, jr90str("()"))) & (jm90indexOf9019090hC9090cString(l90expression, 40) = (jm90length9009090h9090cString(l90expression) - 2))) & (jm90indexOf9019090hC9090cString(l90expression, 42) < 0)) & (jm90indexOf9019090hC9090cString(l90expression, 47) < 0)) & (jm90indexOf9019090hC9090cString(l90expression, 43) < 0)) & (jm90indexOf9019090hC9090cString(l90expression, 45) < 0)) THEN
                RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(GDExtensionExpression90Frame9090u90property9019090hT(this.jself, l90expression))));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN GDExtensionExpression90Frame9090super90number9019090hT(this.jself, l90expression);
    RETURN 0.0D0;
END m90number9019090pT90rD;
(*jparams GDExtensionExpression_Frame__m_paintColor_3__pOTI_rV GDPrimitiveDrawing,String,_*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90paintColor9039090pOTI90rV*(l90drawing: Object; l90color: Object; l90alpha: INTEGER);
  VAR
    l90first90j1: INTEGER;
    l90last: INTEGER;
    l90rgb: INTEGER;
BEGIN
            l90first90j1 := jm90indexOf9019090hC9090cString(l90color, 59);
            IF jr90exc # NIL THEN RETURN END;
            l90last := jm90lastIndexOf9019090hC9090cString(l90color, 59);
            IF jr90exc # NIL THEN RETURN END;
            l90rgb := (((Integer9090s90parseInt9019090hT(jm90substring9029090hII9090cString(l90color, 0, l90first90j1)) * 65536) + (Integer9090s90parseInt9019090hT(jm90substring9029090hII9090cString(l90color, (l90first90j1 + 1), l90last)) * 256)) + Integer9090s90parseInt9019090hT(jm90substring9019090hI9090cString(l90color, (l90last + 1))));
            IF jr90exc # NIL THEN RETURN END;
            jm90addFillColor9019090hO9090cGDPrimitiveDrawing(l90drawing, jm90createInstanceA9029090hII9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h(), jr90ishl(l90alpha, 24), l90rgb));
            IF jr90exc # NIL THEN RETURN END;
END m90paintColor9039090pOTI90rV;
(*jparams GDExtensionExpression_Frame__m_draw_2__pTAT_rV String,_*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90draw9029090pTAT90rV*(l90kind: Object; l90args90j2: JObjArray);
  VAR
    l90drawing: Object;
    l90x90j1: INTEGER;
    l90y90j1: INTEGER;
    l90right90j1: INTEGER;
    l90bottom: INTEGER;
    l90border: INTEGER;
    l90cx: INTEGER;
    l90cy: INTEGER;
    l90radius: INTEGER;
    l90chord: INTEGER;
    l90row90j1: INTEGER;
    jsw90N137687: Object;
    jswcont90N137687: BOOLEAN;
BEGIN
            l90drawing := jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90args90j2.a[0])));
            IF jr90exc # NIL THEN RETURN END;
            jswcont90N137687 := FALSE;
            jsw90N137687 := l90kind;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N137687 = jr90str("FillOpacity")) THEN
                    this.f90opacity := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N137687 = jr90str("OutlineOpacity")) THEN
                    this.f90outlineOpacity := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N137687 = jr90str("OutlineSize")) THEN
                    this.f90outlineWidth := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N137687 = jr90str("FillColor")) THEN
                    this.f90fillColor := GDExtensionExpression90Frame9090u90color9019090hT(this.jself, l90args90j2.a[1]);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N137687 = jr90str("OutlineColor")) THEN
                    this.f90outlineColor := GDExtensionExpression90Frame9090u90color9019090hT(this.jself, l90args90j2.a[1]);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N137687 = jr90str("Rectangle")) THEN
                    l90x90j1 := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90y90j1 := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90right90j1 := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[3]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90bottom := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[4]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90border := this.f90outlineWidth;
                    IF (l90border > 0) THEN
                        GDExtensionExpression90Frame9090u90paintColor9039090hOTI(this.jself, l90drawing, this.f90outlineColor, this.f90outlineOpacity);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90addFillRectangle9049090hIIII9090cGDPrimitiveDrawing(l90drawing, l90x90j1, l90y90j1, l90right90j1, l90bottom);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    GDExtensionExpression90Frame9090u90paintColor9039090hOTI(this.jself, l90drawing, this.f90fillColor, this.f90opacity);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90addFillRectangle9049090hIIII9090cGDPrimitiveDrawing(l90drawing, (l90x90j1 + l90border), (l90y90j1 + l90border), (l90right90j1 - l90border), (l90bottom - l90border));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N137687 = jr90str("Circle")) THEN
                    l90cx := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90cy := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90radius := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90args90j2.a[3]));
                    IF jr90exc # NIL THEN RETURN END;
                    GDExtensionExpression90Frame9090u90paintColor9039090hOTI(this.jself, l90drawing, this.f90fillColor, this.f90opacity);
                    IF jr90exc # NIL THEN RETURN END;
                    l90row90j1 := (-l90radius);
                    IF jr90exc # NIL THEN RETURN END;
                    WHILE (l90row90j1 <= l90radius) DO
                        IF jr90exc # NIL THEN RETURN END;
                        l90chord := jr90d2i(Math9090s90sqrt9019090hD(((jr90d(l90radius) * jr90d(jr90d(l90radius))) - (jr90d(l90row90j1) * jr90d(jr90d(l90row90j1))))));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90addFillRectangle9049090hIIII9090cGDPrimitiveDrawing(l90drawing, (l90cx - l90chord), (l90cy + l90row90j1), ((l90cx + l90chord) + 1), ((l90cy + l90row90j1) + 1));
                        IF jr90exc # NIL THEN RETURN END;
                        l90row90j1 := l90row90j1 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSE
                    jr90throw(UnsupportedOperationException9090new9019090hT(jr90concat(jr90str("Primitive drawing "), l90kind)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
END m90draw9029090pTAT90rV;
(*jparams GDExtensionExpression_Frame__m_color_1__pT_rT String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90color9019090pT90rT*(l90arg: Object): Object;
  PROCEDURE jif90N1399428(): Object;
  BEGIN
    IF jm90contains9019090hT9090cString(l90arg, jr90str("::")) THEN RETURN String9090s90valueOf9019090hO(GDExtensionExpression90Frame9090u90property9019090hT(this.jself, jm90replace9029090hTT9090cString(l90arg, jr90str("::this.gdUtil."), jr90str("::")))) ELSE RETURN GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90arg) END;
  END jif90N1399428;
BEGIN
            RETURN jif90N1399428();
    RETURN NIL;
END m90color9019090pT90rT;
(*jparams GDExtensionExpression_Frame__m_action_3__pTZAT_rV String,_,_*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90action9039090pTZAT90rV*(l90type: Object; l90inverted: BOOLEAN; l90parameters90j1: JObjArray);
  VAR
    l90outline: Object;
    l90shadow: Object;
    l90label: Object;
    l90content: Object;
    l90eventAction: Object;
    l90actionArgs: JObjArray;
    l90action90j1: Object;
    l90turning: Object;
    l90difference: LONGREAL;
    l90speedLimit: LONGREAL;
    l90maxTurn: LONGREAL;
    l90rotated: Object;
    l90aimed: Object;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90direction: LONGREAL;
    l90current90j1: LONGREAL;
    l90speed: LONGREAL;
    l90limit: LONGREAL;
    l90turn: LONGREAL;
    l90prefix: Object;
    l90operation: Object;
    l90copyOut: BOOLEAN;
    l90operands: JObjArray;
    l90instruction: Object;
    l90path: Object;
    l90before: Object;
    l90effect: Object;
    l90name: Object;
    l90created: Object;
    l90target90j1: Object;
    l90size: INTEGER;
    l90anyType: Object;
    l90other: Object;
    l90ownerLayer: Object;
    l90fieldName: Object;
    l90separator: INTEGER;
    l90member: Object;
    l90behavior: Object;
    l90owner: Object;
    l90node: Object;
    l90objects: JObjArray;
    jfi90N147600: INTEGER;
    jfit90N147600: Object;
    jfi90N148755: INTEGER;
    jfit90N148755: Object;
    jsw90N1399631: Object;
    jswcont90N1399631: BOOLEAN;
  PROCEDURE ^ jif90N14119999(): Object;
  PROCEDURE ^ jif90N141337(): Object;
  PROCEDURE ^ jif90N141363(): Object;
  PROCEDURE ^ jif90N1413899(): Object;
  PROCEDURE ^ jif90N142140(): LONGREAL;
  PROCEDURE ^ jif90N1430990(): LONGREAL;
  PROCEDURE ^ jif90N144375(): Object;
  PROCEDURE ^ jif90N144838(): Object;
  PROCEDURE ^ jif90N14499992(): JObjArray;
  PROCEDURE ^ jif90N145646(): Object;
  PROCEDURE ^ jif90N147440(): INTEGER;
  PROCEDURE ^ jif90N14749999(): INTEGER;
  PROCEDURE ^ jif90N148202(): Object;
  PROCEDURE ^ jif90N1499047(): Object;
  PROCEDURE jif90N14119999(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("+"), l90parameters90j1.a[1]) THEN RETURN jr90concat(jm90Text9009090h9090cGDGameLayer(l90label), l90content) ELSE RETURN l90content END;
  END jif90N14119999;
  PROCEDURE jif90N141337(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(l90type, jr90str("SetX")) THEN RETURN jr90str("MettreX") ELSE RETURN jif90N141363() END;
  END jif90N141337;
  PROCEDURE jif90N141363(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(l90type, jr90str("SetY")) THEN RETURN jr90str("MettreY") ELSE RETURN jif90N1413899() END;
  END jif90N141363;
  PROCEDURE jif90N1413899(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(l90type, jr90str("TiledSpriteObject::Opacity")) THEN RETURN jr90str("Opacity") ELSE RETURN l90type END;
  END jif90N1413899;
  PROCEDURE jif90N142140(): LONGREAL;
  BEGIN
    IF (l90speedLimit = jr90d(0.0D0)) THEN RETURN 180 ELSE RETURN (l90speedLimit * jm90TimeDelta9009090h9090cGDUtil(this.f90util)) END;
  END jif90N142140;
  PROCEDURE jif90N1430990(): LONGREAL;
  BEGIN
    IF (l90speed = jr90d(0.0D0)) THEN RETURN 180 ELSE RETURN (l90speed * jm90TimeDelta9009090h9090cGDUtil(this.f90util)) END;
  END jif90N1430990;
  PROCEDURE jif90N144375(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("+"), l90parameters90j1.a[1]) THEN RETURN String9090s90valueOf9019090hO(GDExtensionExpression90Frame9090u90behaviorField9019090hT(this.jself, l90parameters90j1.a[0])) ELSE RETURN jr90str("") END;
  END jif90N144375;
  PROCEDURE jif90N144838(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("CopyArgumentToVariable"), l90type) THEN RETURN jr90str("CopyArgumentToVariable2") ELSE RETURN l90type END;
  END jif90N144838;
  PROCEDURE jif90N14499992(): JObjArray;
  BEGIN
    IF l90copyOut THEN RETURN jr90putObj(jr90putObj(jr90newObjArray(2), 0, l90parameters90j1.a[0]), 1, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[1])) ELSE RETURN l90parameters90j1 END;
  END jif90N14499992;
  PROCEDURE jif90N145646(): Object;
  BEGIN
    IF (jm90equals9019090hT9090cString(jr90str("+"), l90parameters90j1.a[1]) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, l90path)) THEN RETURN jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, l90path)) ELSE RETURN jr90str("") END;
  END jif90N145646;
  PROCEDURE jif90N147440(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(l90type, jr90str("ChangeWidth")) THEN RETURN l90size ELSE RETURN jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1)) END;
  END jif90N147440;
  PROCEDURE jif90N14749999(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(l90type, jr90str("ChangeHeight")) THEN RETURN l90size ELSE RETURN jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1)) END;
  END jif90N14749999;
  PROCEDURE jif90N148202(): Object;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90type, jr90str("RightKey")) THEN RETURN jr90str("Right") ELSE RETURN jr90str("Left") END;
  END jif90N148202;
  PROCEDURE jif90N1499047(): Object;
  BEGIN
    IF (jm90equals9019090hT9090cString(jr90str("+"), l90parameters90j1.a[2]) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90ownerLayer), l90fieldName)) THEN RETURN String9090s90valueOf9019090hO(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90ownerLayer), l90fieldName)) ELSE RETURN jr90str("") END;
  END jif90N1499047;
BEGIN
            IF this.f90receiverDeleted THEN
                RETURN;
            END;
            jswcont90N1399631 := FALSE;
            jsw90N1399631 := l90type;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1399631 = jr90str("PlayingCard::PlayingCard::SetCardId")) THEN
                    GDExtensionExpression90Frame9090u90setCardId9039090hOTD(this.jself, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), String9090s90valueOf9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90arguments, l90parameters90j1.a[1], l90parameters90j1.a[1])), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("Tween::TweenBehavior::AddObjectWidthTween2")) OR (jsw90N1399631 = jr90str("Tween::TweenBehavior::AddObjectHeightTween2")) THEN
                    jm90startSize9089090hOOUDOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2]), jm90endsWith9019090hT9090cString(l90type, jr90str("WidthTween2")), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3]), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[4]), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(((jr90d(1000.0D0) * GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[5])))), GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[6]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TextObject::ChangeColor")) THEN
                    jr90setget(jgetf90color9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]))), GDRichText9090s90rgb9019090hO(GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1])));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TextObject::ShowShadow")) THEN
                    jr90setget(jgetf90shadow9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]))), (jm90equals9019090hT9090cString(jr90str("yes"), l90parameters90j1.a[1]) OR Boolean9090s90parseBoolean9019090hT(l90parameters90j1.a[1])));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TextObject::SetOutline")) THEN
                    l90outline := jm90textStyle9009090h9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90outline9090cGDRichText(l90outline), GDRichText9090s90rgb9019090hO(GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1])));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90outlineWidth9090cGDRichText(l90outline), jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TextObject::SetShadow")) THEN
                    l90shadow := jm90textStyle9009090h9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90shadowColor9090cGDRichText(l90shadow), GDRichText9090s90rgb9019090hO(GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1])));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90distance9090cGDRichText(l90shadow), jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3])));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90direction9090cGDRichText(l90shadow), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[4]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TextObject::Text::SetFontSize")) THEN
                    jr90setget(jgetf90size9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]))), Math9090s90max9029090hII(1, jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]))));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TextObject::String")) THEN
                    l90label := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    l90content := GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2]);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setText9019090hT9090cGDGameLayer(l90label, jif90N14119999());
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TiledSpriteObject::Opacity")) OR (jsw90N1399631 = jr90str("SetX")) OR (jsw90N1399631 = jr90str("SetY")) THEN
                    l90eventAction := jif90N141337();
                    IF jr90exc # NIL THEN RETURN END;
                    l90actionArgs := jr90toObjArray(Arrays9090s90copyOf9029090hATI(l90parameters90j1, jr90alen(l90parameters90j1)));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (jm90equals9019090hT9090cString(l90type, jr90str("SetX")) OR jm90equals9019090hT9090cString(l90type, jr90str("SetY"))) THEN
                        l90actionArgs.a[2] := Double9090s90toString9019090hD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90action90j1 := GDInstruction9090new9069090hOOAOTZAT(this.f90scene, this.f90game, jr90newObjArray(0), l90eventAction, FALSE, l90actionArgs);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90putAll9019090hO9090cHashMap(jgetf90arguments9090cGDInstruction(l90action90j1), this.f90arguments);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90execute9009090h9090cGDInstruction(l90action90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("RotateTowardAngle")) THEN
                    l90turning := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    l90difference := Math9090s90IEEEremainder9029090hDD((GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[1]) - jr90d(jr90d(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90turning))))), 360.0D0);
                    IF jr90exc # NIL THEN RETURN END;
                    l90speedLimit := Math9090s90abs9019090hD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90maxTurn := jif90N142140();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90rotate9029090hOD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90turning, Math9090s90max9029090hDD((-l90maxTurn), Math9090s90min9029090hDD(l90maxTurn, l90difference)));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetAngle")) THEN
                    l90rotated := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90rotated), jr90i16(jr90l2i(Math9090s90round9019090hD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])))), l90rotated);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("AddForceTowardPosition")) OR (jsw90N1399631 = jr90str("RotateTowardPosition")) THEN
                    l90aimed := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    l90dx := (GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[1]) - jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90aimed)))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90dy := (GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]) - jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90aimed)))));
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90dx = jr90d(0.0D0)) & (l90dy = jr90d(0.0D0))) THEN
                        RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90direction := Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90dy, l90dx));
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90equals9019090hT9090cString(jr90str("AddForceTowardPosition"), l90type) THEN
                        jm90add9039090hODD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90aimed, l90direction, GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3]));
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        l90current90j1 := jr90d(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90aimed)));
                        IF jr90exc # NIL THEN RETURN END;
                        l90speed := Math9090s90abs9019090hD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3]));
                        IF jr90exc # NIL THEN RETURN END;
                        l90limit := jif90N1430990();
                        IF jr90exc # NIL THEN RETURN END;
                        l90turn := Math9090s90IEEEremainder9029090hDI((l90direction - l90current90j1), 360);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90aimed), jr90i16(jr90l2i(Math9090s90round9019090hD((l90current90j1 + Math9090s90max9029090hDD((-l90limit), Math9090s90min9029090hDD(l90limit, l90turn)))))), l90aimed);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("AddForceAL")) THEN
                    jm90add9039090hODD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[1]), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("ClearForces")) OR (jsw90N1399631 = jr90str("Arreter")) THEN
                    jm90stop9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetNumberVariable")) THEN
                    IF GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90parameters90j1.a[0]) THEN
                        GDExtensionExpression90Frame9090u90assign9049090hOOTT(this.jself, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"))), GDExtensionExpression90Frame9090u90fieldPath9019090hT(this.jself, l90parameters90j1.a[0]), l90parameters90j1.a[1], l90parameters90j1.a[2]);
                        IF jr90exc # NIL THEN RETURN END;
                        RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    GDExtensionExpression90Frame9090u90assign9039090hTTT(this.jself, l90parameters90j1.a[0], l90parameters90j1.a[1], l90parameters90j1.a[2]);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetBooleanVariable")) THEN
                    IF GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90parameters90j1.a[0]) THEN
                        jm90set9039090hOOZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"))), GDExtensionExpression90Frame9090u90fieldPath9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[1]));
                        IF jr90exc # NIL THEN RETURN END;
                        RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                ELSIF (jsw90N1399631 = jr90str("SetStringVariable")) THEN
                    IF ((~GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90parameters90j1.a[0])) & jm90equals9019090hT9090cString(jr90str("="), l90parameters90j1.a[1])) THEN
                        jm90set9039090hOOO9090cGDInstructionVariables(this.f90variables, this.f90scene, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2]));
                        IF jr90exc # NIL THEN RETURN END;
                        RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    IF GDExtensionExpression90Frame9090u90hasBehaviorField9019090hT(this.jself, l90parameters90j1.a[0]) THEN
                        l90prefix := jif90N144375();
                        IF jr90exc # NIL THEN RETURN END;
                        jm90set9039090hOOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, jr90str("Object"))), GDExtensionExpression90Frame9090u90fieldPath9019090hT(this.jself, l90parameters90j1.a[0]), jr90concat(l90prefix, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2])));
                        IF jr90exc # NIL THEN RETURN END;
                        RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                ELSIF (jsw90N1399631 = jr90str("SceneVariablePushNumber")) OR (jsw90N1399631 = jr90str("SceneVariableRemoveAt")) OR (jsw90N1399631 = jr90str("GlobalVariableRemoveAt")) OR (jsw90N1399631 = jr90str("GlobalVariablePushString")) OR (jsw90N1399631 = jr90str("PushStringToObjectVariable")) OR (jsw90N1399631 = jr90str("CopyVariableToArgument")) OR (jsw90N1399631 = jr90str("CopyVariableToArgument2")) OR (jsw90N1399631 = jr90str("CopyArgumentToVariable")) OR (jsw90N1399631 = jr90str("CopyArgumentToVariable2")) OR (jsw90N1399631 = jr90str("PlaySound")) THEN
                    jm90playExtensionSound9019090hT9090cGDGlobals(this.f90game, l90parameters90j1.a[1]);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetZOrder")) OR (jsw90N1399631 = jr90str("VariableRemoveChild")) THEN
                    l90operation := jif90N144838();
                    IF jr90exc # NIL THEN RETURN END;
                    l90copyOut := (jm90equals9019090hT9090cString(l90type, jr90str("CopyVariableToArgument")) OR jm90equals9019090hT9090cString(l90type, jr90str("CopyVariableToArgument2")));
                    IF jr90exc # NIL THEN RETURN END;
                    l90operands := jif90N14499992();
                    IF jr90exc # NIL THEN RETURN END;
                    l90instruction := GDInstruction9090new9069090hOOAOTZAT(this.f90scene, this.f90game, jr90newObjArray(0), l90operation, FALSE, l90operands);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90putAll9019090hO9090cHashMap(jgetf90arguments9090cGDInstruction(l90instruction), this.f90arguments);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90execute9009090h9090cGDInstruction(l90instruction);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("ResetTimer")) THEN
                    jm90resetTimer9019090hO9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("RemoveTimer")) THEN
                    jm90removeTimer9019090hO9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("ModVarGlobal")) THEN
                    GDExtensionExpression90Frame9090u90assign9049090hOOTT(this.jself, this.f90game, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0]), l90parameters90j1.a[1], l90parameters90j1.a[2]);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("ModVarGlobalTxt")) THEN
                    IF TRUE THEN
                        l90path := GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0]);
                        IF jr90exc # NIL THEN RETURN END;
                        l90before := jif90N145646();
                        IF jr90exc # NIL THEN RETURN END;
                        jm90set9039090hOTT9090cGDInstructionVariables(this.f90variables, this.f90game, l90path, jr90concat(l90before, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2])));
                        IF jr90exc # NIL THEN RETURN END;
                        RETURN;
                    END;
                ELSIF (jsw90N1399631 = jr90str("SetGlobalVariableAsBoolean")) THEN
                    jm90set9039090hOOZ9090cGDInstructionVariables(this.f90variables, this.f90game, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("ResetObjectTimer")) THEN
                    jm90resetObjectTimer9029090hOO9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("RemoveObjectTimer")) THEN
                    jm90removeObjectTimer9029090hOO9090cGDInstructionState(this.f90state, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetReturnBoolean")) THEN
                    this.f90returned := Boolean9090s90valueOf9019090hZ(GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[0]));
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90hasReturn := TRUE;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetReturnString")) THEN
                    this.f90returned := GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90hasReturn := TRUE;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("EnableEffect")) OR (jsw90N1399631 = jr90str("SetEffectStringParameter")) THEN
                    l90effect := GDInstruction9090new9069090hOOAOTZAT(this.f90scene, this.f90game, jr90newObjArray(0), l90type, FALSE, l90parameters90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90putAll9019090hO9090cHashMap(jgetf90arguments9090cGDInstruction(l90effect), this.f90arguments);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90execute9009090h9090cGDInstruction(l90effect);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetSceneVariableAsBoolean")) THEN
                    jm90set9039090hOOZ9090cGDInstructionVariables(this.f90variables, this.f90scene, GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("Create")) THEN
                    l90name := l90parameters90j1.a[1];
                    IF (~jm90containsKey9019090hT9090cHashMap(this.f90factories, l90name)) THEN
                        jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("No creation binding for "), l90name)));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90created := jm90create9049090hOIIO9090cGDExtensionObjectList(jm90get9019090hT9090cHashMap(this.f90factories, l90name), this.f90state, jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2])), jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3])), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[4]));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90add9019090hO9090cArrayList(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, l90name), l90created);
                    IF jr90exc # NIL THEN RETURN END;
                    GDExtensionExpression90Frame9090u90select9029090hTO(this.jself, l90name, l90created);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("ChangeWidth")) OR (jsw90N1399631 = jr90str("ChangeHeight")) THEN
                    l90target90j1 := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    l90size := jr90d2i(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (~jm90equals9019090hT9090cString(jr90str("="), l90parameters90j1.a[1])) THEN
                        jr90throw(UnsupportedOperationException9090new9019090hT(jr90concat(jr90concat(l90type, jr90str(" ")), l90parameters90j1.a[1])));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateSize9029090hII9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1), jif90N147440(), jif90N14749999());
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateSize9009090h9090cGDGameLayer(l90target90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("Delete")) THEN
                    jfit90N147600 := jm90iterator9009090h(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, l90parameters90j1.a[0]));
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N147600 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N147600) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90anyType := jm90next9009090h9090cIterator(jfit90N147600);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90anyType)) THEN
                            jm90setDestroyed9019090hZ9090cGDGameLayer(l90anyType, TRUE);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    jm90clear9009090h9090cArrayList(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, l90parameters90j1.a[0]));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (jm90equals9019090hT9090cString(jr90str("Object"), l90parameters90j1.a[0]) & jm90containsKey9019090hT9090cHashMap(this.f90arguments, jr90str("Behavior"))) THEN
                        this.f90receiverDeleted := TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jm90remove9019090hT9090cHashMap(this.f90arguments, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("TopDownMovementBehavior::SimulateLeftKey")) OR (jsw90N1399631 = jr90str("TopDownMovementBehavior::SimulateRightKey")) OR (jsw90N1399631 = jr90str("TopDownMovementBehavior::SimulateUpKey")) OR (jsw90N1399631 = jr90str("TopDownMovementBehavior::SimulateDownKey")) THEN
                    jm90control9029090hOT9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), jm90substring9029090hII9090cString(l90type, (jm90indexOf9019090hT9090cString(l90type, jr90str("::Simulate")) + 10), (jm90length9009090h9090cString(l90type) - 3)));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("PlatformBehavior::SimulateRightKey")) OR (jsw90N1399631 = jr90str("PlatformBehavior::SimulateLeftKey")) THEN
                    jm90control9029090hOT9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), jif90N148202());
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("PlatformBehavior::MaxSpeed")) THEN
                    jm90setMaximumSpeed9029090hOD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("PlatformBehavior::IgnoreDefaultControls")) THEN
                    jm90ignoreControls9029090hOZ9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("PlatformBehavior::ChangePlatformType")) THEN
                    jm90jumpThrough9029090hOZ9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), jm90equals9019090hO9090cString(jr90str("Jumpthru"), GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[2])));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetBooleanObjectVariable")) OR (jsw90N1399631 = jr90str("SetObjectVariableAsBoolean")) THEN
                    jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), l90parameters90j1.a[1], GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SeparateFromObjects")) THEN
                    jfit90N148755 := jm90iterator9009090h(GDExtensionExpression90Frame9090u90layers9019090hT(this.jself, l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N148755 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N148755) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90other := jm90next9009090h9090cIterator(jfit90N148755);
                        IF jr90exc # NIL THEN RETURN END;
                        GDExtensionExpression90Frame9090u90separate9029090hOO(this.jself, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), l90other);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetStringObjectVariable")) THEN
                    l90ownerLayer := GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]);
                    IF jr90exc # NIL THEN RETURN END;
                    l90fieldName := GDExtensionExpression90Frame9090u90indexedPath9019090hT(this.jself, l90parameters90j1.a[1]);
                    IF jr90exc # NIL THEN RETURN END;
                    l90prefix := jif90N1499047();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90set9039090hOTT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90ownerLayer), l90fieldName, jr90concat(l90prefix, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[3])));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N1399631 = jr90str("SetNumberObjectVariable")) OR (jsw90N1399631 = jr90str("ModVarObjet")) THEN
                    GDExtensionExpression90Frame9090u90assign9049090hOTTT(this.jself, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), l90parameters90j1.a[1], l90parameters90j1.a[2], l90parameters90j1.a[3]);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSE
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jm90startsWith9019090hT9090cString(l90type, jr90str("PrimitiveDrawing::")) THEN
                GDExtensionExpression90Frame9090u90draw9029090hTAT(this.jself, jm90substring9019090hI9090cString(l90type, jm90length9009090h9090cString(jr90str("PrimitiveDrawing::"))), l90parameters90j1);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (((jm90equals9019090hT9090cString(l90type, jr90str("Montre")) OR jm90equals9019090hT9090cString(l90type, jr90str("Cache"))) OR jm90equals9019090hT9090cString(l90type, jr90str("Show"))) OR jm90equals9019090hT9090cString(l90type, jr90str("Hide"))) THEN
                jm90setVisible9019090hZ9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]), (jm90equals9019090hT9090cString(l90type, jr90str("Montre")) OR jm90equals9019090hT9090cString(l90type, jr90str("Show"))));
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90separator := jm90lastIndexOf9019090hT9090cString(l90type, jr90str("::"));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90separator > 0) THEN
                l90member := jm90substring9019090hI9090cString(l90type, (l90separator + 2));
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90startsWith9019090hT9090cString(l90member, jr90str("SetProperty")) & (jr90alen(l90parameters90j1) = 3)) THEN
                    l90behavior := String9090s90valueOf9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90arguments, l90parameters90j1.a[1], l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90path := GDExtensionExpression90Frame9090u90propertyPath9029090hTT(this.jself, l90behavior, jm90substring9019090hI9090cString(l90member, jm90length9009090h9090cString(jr90str("SetProperty"))));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), l90path, GDExtensionExpression90Frame9090u90truth9019090hT(this.jself, l90parameters90j1.a[2]));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90startsWith9019090hT9090cString(l90member, jr90str("SetProperty")) & (jr90alen(l90parameters90j1) = 4)) THEN
                    l90behavior := String9090s90valueOf9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90arguments, l90parameters90j1.a[1], l90parameters90j1.a[1]));
                    IF jr90exc # NIL THEN RETURN END;
                    l90path := GDExtensionExpression90Frame9090u90propertyPath9029090hTT(this.jself, l90behavior, jm90substring9019090hI9090cString(l90member, jm90length9009090h9090cString(jr90str("SetProperty"))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90owner := jgetf90gdObject9090cGDGameLayer(GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0]));
                    IF jr90exc # NIL THEN RETURN END;
                    IF jisa90String(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90path)) THEN
                        jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, l90owner, l90path, GDExtensionExpression90Frame9090u90text9019090hT(this.jself, l90parameters90j1.a[3]));
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        GDExtensionExpression90Frame9090u90assign9049090hOTTT(this.jself, l90owner, l90path, l90parameters90j1.a[2], l90parameters90j1.a[3]);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((jr90alen(l90parameters90j1) >= 4) & jm90equals9019090hT9090cString(l90parameters90j1.a[2], jr90str("="))) THEN
                    l90node := jm90extensionNode9029090hTO9090cGDGlobals(this.f90game, jr90concat(jm90replace9029090hTT9090cString(l90type, jr90str("::"), jr90str("__")), jr90str("GDNode")), this.f90registry);
                    IF jr90exc # NIL THEN RETURN END;
                    l90objects := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(4), 0, this.jself), 1, GDExtensionExpression90Frame9090u90target9019090hT(this.jself, l90parameters90j1.a[0])), 2, l90parameters90j1.a[1]), 3, Double9090s90valueOf9019090hD(GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90parameters90j1.a[3])));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90node, l90objects, jr90newIntArray(4), jr90newLongArray(4), jr90newFloatArray(4));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90startsWith9019090hT9090cString(l90type, jr90concat(this.f90extension, jr90str("::"))) THEN
                GDExtensionExpression90Frame9090u90dispatch9029090hTAT(this.jself, l90type, l90parameters90j1);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90throw(UnsupportedOperationException9090new9019090hT(jr90concat(jr90str("Extension action "), l90type)));
            IF jr90exc # NIL THEN RETURN END;
END m90action9039090pTZAT90rV;
(*jparams GDExtensionExpression_Frame__m_setResult_1__pT_rV String*)
PROCEDURE (VAR this: GDExtensionExpression90FrameDesc) m90setResult9019090pT90rV*(l90expression: Object);
BEGIN
            this.f90result := GDExtensionExpression90Frame9090u90number9019090hT(this.jself, l90expression);
            IF jr90exc # NIL THEN RETURN END;
END m90setResult9019090pT90rV;

