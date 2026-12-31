(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDNode extends Object*)
TYPE
  GDNode* = POINTER TO GDNodeDesc;
  GDNodeDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90nodeStatsFactory*: Object;
    f90currentRunnable*: Object;
    f90matchedForElse*: BOOLEAN;
    f90name*: INTEGER;
  END;
VAR
  GDNode9090sinit: BOOLEAN;
PROCEDURE GDNode9090clinit*();
BEGIN
    IF GDNode9090sinit THEN RETURN END;
    GDNode9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDNode9090clinit;
PROCEDURE GDNode9090initFields*(this: GDNode);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentRunnable := NullRunnable9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDNode9090initFields;
PROCEDURE GDNode9090init9019090pI*(this: GDNode; l90name: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDNode9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90name := l90name;
        GDNode9090u90init9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
END GDNode9090init9019090pI;
PROCEDURE GDNode9090new9019090pI*(l90name: INTEGER): Object;
  VAR this: GDNode;
BEGIN
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDNode9090init9019090pI(this, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDNode9090new9019090pI;
PROCEDURE (VAR this: GDNodeDesc) m90init9009090p90rV*();
BEGIN
END m90init9009090p90rV;
PROCEDURE (VAR this: GDNodeDesc) m90reset9009090p90rV*();
BEGIN
        this.f90currentRunnable := NullRunnable9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GDNodeDesc) m90processExtensionParams9049090pAOAIAJAF90rZ*(l90objecArray: JObjArray; l90intArray: JIntArray; l90longArray: JLongArray; l90floatArray: JFloatArray): BOOLEAN;
BEGIN
        RETURN TRUE;
    RETURN FALSE;
END m90processExtensionParams9049090pAOAIAJAF90rZ;
PROCEDURE (VAR this: GDNodeDesc) m90processStats9009090p90rV*();
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 2, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processStats9009090p90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processStatsE9009090p90rV*();
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 3, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processStatsE9009090p90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
        GDNode9090u90processReleasedStats9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;
PROCEDURE (VAR this: GDNodeDesc) m90processReleasedStats9009090p90rV*();
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 4, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processReleasedStats9009090p90rV;
(*jparams GDNode__m_processGameKey_1__pO_rZ GameKeyEvent*)
PROCEDURE (VAR this: GDNodeDesc) m90processGameKey9019090pO90rZ*(l90gameKeyEvent: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90processGameKey9019090pO90rZ;
(*jparams GDNode__m_processReleased_1__pO_rZ GameKeyEvent*)
PROCEDURE (VAR this: GDNodeDesc) m90processReleased9019090pO90rZ*(l90gameKeyEvent: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90processReleased9019090pO90rZ;
(*jparams GDNode__m_processKeyAsInteger_1__pO_rZ Integer*)
PROCEDURE (VAR this: GDNodeDesc) m90processKeyAsInteger9019090pO90rZ*(l90keyAsInteger: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90processKeyAsInteger9019090pO90rZ;
(*jparams GDNode__m_b_processReleased_1__pO_rZ Integer*)
PROCEDURE (VAR this: GDNodeDesc) m90b90processReleased9019090pO90rZ*(l90keyAsInteger: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90b90processReleased9019090pO90rZ;
(*jparams GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
(*jparams GDNode__m_processScrolling_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GDNodeDesc) m90processScrolling9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90processScrolling9029090pOO90rZ;
(*jparams GDNode__m_processMotionStats_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDNodeDesc) m90processMotionStats9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 5, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processMotionStats9019090pO90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processIndex9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
PROCEDURE (VAR this: GDNodeDesc) m90processIndexStats9019090pI90rV*(l90index: INTEGER);
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 6, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processIndexStats9019090pI90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processEnd9009090p90rV*();
BEGIN
END m90processEnd9009090p90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processIndexEnd9029090pII90rV*(l90index: INTEGER; l90createIndex: INTEGER);
BEGIN
END m90processIndexEnd9029090pII90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processEndStats9009090p90rV*();
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 7, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processEndStats9009090p90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processCreate9009090p90rZ*(): BOOLEAN;
BEGIN
        IF TRUE THEN
            jr90throw(RuntimeException9090new9009090h());
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90processCreate9009090p90rZ;
(*jparams GDNode__m_processCreateWithGDObject_1__pO_rZ GDObject*)
PROCEDURE (VAR this: GDNodeDesc) m90processCreateWithGDObject9019090pO90rZ*(l90gdObject: Object): BOOLEAN;
BEGIN
        IF TRUE THEN
            jr90throw(RuntimeException9090new9009090h());
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90processCreateWithGDObject9019090pO90rZ;
(*jparams GDNode__m_processCreateByName_3__pOTI_rZ GDObject,String,_*)
PROCEDURE (VAR this: GDNodeDesc) m90processCreateByName9039090pOTI90rZ*(l90gdObject: Object; l90createString: Object; l90createIndex: INTEGER): BOOLEAN;
BEGIN
        IF TRUE THEN
            jr90throw(RuntimeException9090new9009090h());
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90processCreateByName9039090pOTI90rZ;
PROCEDURE (VAR this: GDNodeDesc) m90processCreateGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
        IF TRUE THEN
            jr90throw(RuntimeException9090new9009090h());
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90processCreateGD9019090pAO90rZ;
(*jparams GDNode__m_processCreateStats_1__pO_rV GDObject*)
PROCEDURE (VAR this: GDNodeDesc) m90processCreateStats9019090pO90rV*(l90gdObject: Object);
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 10, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processCreateStats9019090pO90rV;
(*jparams GDNode__m_processReleasedStats_1__pO_rV GDObject*)
PROCEDURE (VAR this: GDNodeDesc) m90processReleasedStats9019090pO90rV*(l90gdObject: Object);
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 11, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processReleasedStats9019090pO90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
        GDNode9090u90processGDStats9019090hAO(this.jself, l90gameLayerArray);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GDNodeDesc) m90processGDStats9019090pAO90rV*(l90gameLayerArray: JObjArray);
BEGIN
        jm90push9029090hII9090cBaseGDNodeStats(this.f90nodeStatsFactory, 14, this.f90name);
        IF jr90exc # NIL THEN RETURN END;
END m90processGDStats9019090pAO90rV;
(*jparams GDNode__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDNodeDesc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GDNode__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GDNodeDesc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processSub9009090p90rV*();
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90processSub9009090p90rV;
(*jparams GDNode__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GDNodeDesc) m90processMotionSub9029090pOO90rV*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object);
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90processMotionSub9029090pOO90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processArraySub9019090pAO90rV*(l90gameLayerArray: JObjArray);
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90processArraySub9019090pAO90rV;
PROCEDURE (VAR this: GDNodeDesc) m90processC9009090p90rZ*(): BOOLEAN;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90processC9009090p90rZ;
PROCEDURE (VAR this: GDNodeDesc) m90getReturnValue9009090p90rO*(): Object;
BEGIN
        RETURN jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    RETURN NIL;
END m90getReturnValue9009090p90rO;
PROCEDURE (VAR this: GDNodeDesc) m90getName9009090p90rJ*(): LONGINT;
BEGIN
        RETURN this.f90name;
    RETURN 0;
END m90getName9009090p90rJ;

