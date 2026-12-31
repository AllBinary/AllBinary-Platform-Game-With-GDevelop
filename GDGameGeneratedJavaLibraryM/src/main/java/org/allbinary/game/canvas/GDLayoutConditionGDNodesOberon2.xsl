<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/><xsl:call-template name="fragment47"/><xsl:call-template name="fragment48"/><xsl:call-template name="fragment49"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment50"/><xsl:call-template name="fragment51"/><xsl:call-template name="fragment52"/><xsl:call-template name="fragment53"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationConditionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationConditionGDNodes* = POINTER TO GD0SpecialAnimationConditionGDNodesDesc;
  GD0SpecialAnimationConditionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90touchScreenFactory*: Object;
    f90touchMotionGestureFactory*: Object;
    f90rectangleCollisionUtil*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90groupLayerManagerListener*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdNodes*: Object;
    f90objectStrings*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationConditionGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationConditionGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationConditionGDNodes9090clinit(); RETURN GD0SpecialAnimationConditionGDNodes9090sv90instance END GD0SpecialAnimationConditionGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationConditionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationConditionGDNodes9090clinit(); GD0SpecialAnimationConditionGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationConditionGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationConditionGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationConditionGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationConditionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationConditionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9090initFields*(this: GD0SpecialAnimationConditionGDNodes);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchScreenFactory := TouchScreenFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodes := jm90getOrCreateInstance9019090hI9090cGDNodeUtil(GDNodeUtil9090s90getInstance9009090h(), 0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD0SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD0SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationConditionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationConditionGDNodes9090sget90instance(), GD0SpecialAnimationConditionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationConditionGDNodes(GD0SpecialAnimationConditionGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationConditionGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationConditionGDNodes9090init9009090p*(this: GD0SpecialAnimationConditionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90NODE90171199: Object;
    l90NODE90179961: Object;
    l90NODE90179981: Object;
    l90NODE9018246: Object;
    l90NODE9018306: Object;
    l90NODE9018380: Object;
    l90NODE9018461: Object;
    l90NODE9018463: Object;
    l90NODE9018481: Object;
    l90NODE9018615: Object;
    l90NODE9018617: Object;
    l90NODE9018635: Object;
    l90NODE9018775: Object;
    l90NODE9018777: Object;
    l90NODE90187995: Object;
    l90NODE90189975: Object;
    l90NODE90199034: Object;
    l90NODE90199077: Object;
    l90NODE90199171: Object;
    l90NODE90199241: Object;
    l90NODE90199301: Object;
    l90NODE90199361: Object;
    l90NODE90199421: Object;
    l90NODE90199481: Object;
    l90NODE90199564: Object;
    l90NODE90199657: Object;
    l90NODE90199681: Object;
    l90NODE90199724: Object;
    l90NODE90199748: Object;
    l90NODE901997991: Object;
    l90NODE90199815: Object;
    l90NODE901999911: Object;
    l90NODE901999930: Object;
    l90NODE901999973: Object;
    l90NODE9019999992: Object;
    l90NODE9020035: Object;
    l90NODE9020054: Object;
    l90NODE90201499: Object;
    l90NODE9020263: Object;
    l90NODE90203599: Object;
    l90NODE9020460: Object;
    l90NODE9020548: Object;
    l90NODE9020608: Object;
    l90NODE9020727: Object;
    l90NODE90207499: Object;
    l90NODE9020833: Object;
    l90NODE9020882: Object;
    l90NODE90210199: Object;
    l90NODE9021177: Object;
    l90NODE90211799: Object;
    l90NODE90211998: Object;
    l90e: Object;
    jres90N112034: Object;
    jexc90N112034: Object;
    jtbrk90N112034: BOOLEAN;
    jtcont90N112034: BOOLEAN;
  PROCEDURE jtry90N112034();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90NODE90171199 := GD0SpecialAnimationConditionGDNodes9019090anew(this, </xsl:text><xsl:value-of select="$node17119"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901711999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901711999090cGDGameGlobals(this.f90gameGlobals), l90NODE90171199);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90179961 := GD0SpecialAnimationConditionGDNodes9029090anew(this, 17961);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799619090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17961")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799619090cGDGameGlobals(this.f90gameGlobals), l90NODE90179961);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90179981 := GD0SpecialAnimationConditionGDNodes9039090anew(this, 17981);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799819090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17981")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799819090cGDGameGlobals(this.f90gameGlobals), l90NODE90179981);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018246 := GD0SpecialAnimationConditionGDNodes9049090anew(this, 18246);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182469090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18246")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182469090cGDGameGlobals(this.f90gameGlobals), l90NODE9018246);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018306 := GD0SpecialAnimationConditionGDNodes9059090anew(this, 18306);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18306")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183069090cGDGameGlobals(this.f90gameGlobals), l90NODE9018306);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018380 := GD0SpecialAnimationConditionGDNodes9069090anew(this, 18380);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183809090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18380")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183809090cGDGameGlobals(this.f90gameGlobals), l90NODE9018380);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018461 := GD0SpecialAnimationConditionGDNodes9079090anew(this, 18461);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184619090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18461")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184619090cGDGameGlobals(this.f90gameGlobals), l90NODE9018461);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018463 := GD0SpecialAnimationConditionGDNodes9089090anew(this, 18463);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184639090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18463")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184639090cGDGameGlobals(this.f90gameGlobals), l90NODE9018463);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018481 := GD0SpecialAnimationConditionGDNodes90999090anew(this, 18481);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184819090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18481")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184819090cGDGameGlobals(this.f90gameGlobals), l90NODE9018481);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018615 := GD0SpecialAnimationConditionGDNodes90109090anew(this, 18615);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186159090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18615")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186159090cGDGameGlobals(this.f90gameGlobals), l90NODE9018615);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018617 := GD0SpecialAnimationConditionGDNodes90119090anew(this, 18617);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186179090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18617")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186179090cGDGameGlobals(this.f90gameGlobals), l90NODE9018617);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018635 := GD0SpecialAnimationConditionGDNodes90129090anew(this, 18635);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186359090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18635")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186359090cGDGameGlobals(this.f90gameGlobals), l90NODE9018635);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018775 := GD0SpecialAnimationConditionGDNodes90139090anew(this, 18775);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187759090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18775")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187759090cGDGameGlobals(this.f90gameGlobals), l90NODE9018775);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9018777 := GD0SpecialAnimationConditionGDNodes90149090anew(this, 18777);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187779090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18777")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187779090cGDGameGlobals(this.f90gameGlobals), l90NODE9018777);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90187995 := GD0SpecialAnimationConditionGDNodes90159090anew(this, 18795);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901879959090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18795")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901879959090cGDGameGlobals(this.f90gameGlobals), l90NODE90187995);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90189975 := GD0SpecialAnimationConditionGDNodes90169090anew(this, 18975);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899759090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18975")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899759090cGDGameGlobals(this.f90gameGlobals), l90NODE90189975);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199034 := GD0SpecialAnimationConditionGDNodes90179090anew(this, 19034);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990349090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19034")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990349090cGDGameGlobals(this.f90gameGlobals), l90NODE90199034);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199077 := GD0SpecialAnimationConditionGDNodes90189090anew(this, 19077);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990779090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19077")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990779090cGDGameGlobals(this.f90gameGlobals), l90NODE90199077);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199171 := GD0SpecialAnimationConditionGDNodes901999090anew(this, 19171);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991719090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19171")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991719090cGDGameGlobals(this.f90gameGlobals), l90NODE90199171);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199241 := GD0SpecialAnimationConditionGDNodes90209090anew(this, 19241);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992419090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19241")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992419090cGDGameGlobals(this.f90gameGlobals), l90NODE90199241);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199301 := GD0SpecialAnimationConditionGDNodes90219090anew(this, 19301);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993019090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19301")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993019090cGDGameGlobals(this.f90gameGlobals), l90NODE90199301);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199361 := GD0SpecialAnimationConditionGDNodes90229090anew(this, 19361);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993619090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19361")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993619090cGDGameGlobals(this.f90gameGlobals), l90NODE90199361);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199421 := GD0SpecialAnimationConditionGDNodes90239090anew(this, 19421);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994219090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19421")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994219090cGDGameGlobals(this.f90gameGlobals), l90NODE90199421);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199481 := GD0SpecialAnimationConditionGDNodes90249090anew(this, 19481);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994819090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19481")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994819090cGDGameGlobals(this.f90gameGlobals), l90NODE90199481);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199564 := GD0SpecialAnimationConditionGDNodes90259090anew(this, 19564);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995649090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19564")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995649090cGDGameGlobals(this.f90gameGlobals), l90NODE90199564);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199657 := GD0SpecialAnimationConditionGDNodes90269090anew(this, 19657);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996579090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19657")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996579090cGDGameGlobals(this.f90gameGlobals), l90NODE90199657);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90runnableList9090cGDNodes(this.f90gdNodes), jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996579090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199681 := GD0SpecialAnimationConditionGDNodes90289090anew(this, 19681);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996819090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19681")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996819090cGDGameGlobals(this.f90gameGlobals), l90NODE90199681);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199724 := GD0SpecialAnimationConditionGDNodes902999090anew(this, 19724);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997249090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19724")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997249090cGDGameGlobals(this.f90gameGlobals), l90NODE90199724);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90runnableList9090cGDNodes(this.f90gdNodes), jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997249090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199748 := GD0SpecialAnimationConditionGDNodes90319090anew(this, 19748);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997489090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19748")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997489090cGDGameGlobals(this.f90gameGlobals), l90NODE90199748);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE901997991 := GD0SpecialAnimationConditionGDNodes90329090anew(this, 19791);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019979919090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19791")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019979919090cGDGameGlobals(this.f90gameGlobals), l90NODE901997991);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90runnableList9090cGDNodes(this.f90gdNodes), jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019979919090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90199815 := GD0SpecialAnimationConditionGDNodes90349090anew(this, 19815);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998159090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19815")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998159090cGDGameGlobals(this.f90gameGlobals), l90NODE90199815);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE901999911 := GD0SpecialAnimationConditionGDNodes90359090anew(this, 19911);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999119090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19911")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999119090cGDGameGlobals(this.f90gameGlobals), l90NODE901999911);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE901999930 := GD0SpecialAnimationConditionGDNodes90389090anew(this, 19930);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999309090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19930")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999309090cGDGameGlobals(this.f90gameGlobals), l90NODE901999930);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE901999973 := GD0SpecialAnimationConditionGDNodes903999090anew(this, 19973);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999739090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19973")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999739090cGDGameGlobals(this.f90gameGlobals), l90NODE901999973);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9019999992 := GD0SpecialAnimationConditionGDNodes90429090anew(this, 19992);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199999929090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19992")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199999929090cGDGameGlobals(this.f90gameGlobals), l90NODE9019999992);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020035 := GD0SpecialAnimationConditionGDNodes90439090anew(this, 20035);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200359090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20035")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200359090cGDGameGlobals(this.f90gameGlobals), l90NODE9020035);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020054 := GD0SpecialAnimationConditionGDNodes90469090anew(this, 20054);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200549090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20054")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200549090cGDGameGlobals(this.f90gameGlobals), l90NODE9020054);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90201499 := GD0SpecialAnimationConditionGDNodes90479090anew(this, 20149);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902014999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20149")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902014999090cGDGameGlobals(this.f90gameGlobals), l90NODE90201499);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020263 := GD0SpecialAnimationConditionGDNodes90489090anew(this, 20263);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202639090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20263")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202639090cGDGameGlobals(this.f90gameGlobals), l90NODE9020263);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90203599 := GD0SpecialAnimationConditionGDNodes904999090anew(this, 20359);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902035999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20359")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902035999090cGDGameGlobals(this.f90gameGlobals), l90NODE90203599);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020460 := GD0SpecialAnimationConditionGDNodes90509090anew(this, 20460);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204609090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20460")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204609090cGDGameGlobals(this.f90gameGlobals), l90NODE9020460);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020548 := GD0SpecialAnimationConditionGDNodes90519090anew(this, 20548);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205489090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20548")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205489090cGDGameGlobals(this.f90gameGlobals), l90NODE9020548);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020608 := GD0SpecialAnimationConditionGDNodes90529090anew(this, 20608);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206089090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20608")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206089090cGDGameGlobals(this.f90gameGlobals), l90NODE9020608);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020727 := GD0SpecialAnimationConditionGDNodes90539090anew(this, 20727);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207279090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20727")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207279090cGDGameGlobals(this.f90gameGlobals), l90NODE9020727);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90207499 := GD0SpecialAnimationConditionGDNodes90549090anew(this, 20749);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902074999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20749")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902074999090cGDGameGlobals(this.f90gameGlobals), l90NODE90207499);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020833 := GD0SpecialAnimationConditionGDNodes90559090anew(this, 20833);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208339090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20833")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208339090cGDGameGlobals(this.f90gameGlobals), l90NODE9020833);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9020882 := GD0SpecialAnimationConditionGDNodes90569090anew(this, 20882);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208829090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20882")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208829090cGDGameGlobals(this.f90gameGlobals), l90NODE9020882);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90210199 := GD0SpecialAnimationConditionGDNodes90579090anew(this, 21019);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902101999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21019")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902101999090cGDGameGlobals(this.f90gameGlobals), l90NODE90210199);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9021177 := GD0SpecialAnimationConditionGDNodes90589090anew(this, 21177);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211779090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21177")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211779090cGDGameGlobals(this.f90gameGlobals), l90NODE9021177);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90211799 := GD0SpecialAnimationConditionGDNodes905999090anew(this, 21179);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902117999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21179")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902117999090cGDGameGlobals(this.f90gameGlobals), l90NODE90211799);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            l90NODE90211998 := GD0SpecialAnimationConditionGDNodes90609090anew(this, 21198);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902119989090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21198")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902119989090cGDGameGlobals(this.f90gameGlobals), l90NODE90211998);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N112034;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationConditionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N112034 := FALSE; jtcont90N112034 := FALSE; jres90N112034 := NIL;
        jtry90N112034(); jres90N112034 := jr90takeExc();
        IF jres90N112034 # NIL THEN
            jexc90N112034 := jr90excObj(jres90N112034);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N112034) THEN
                l90e := jexc90N112034;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N112034);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationConditionGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationConditionGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes;
BEGIN
    GD0SpecialAnimationConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationConditionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9090new9009090p;

(*jclass GD0SpecialAnimationConditionGDNodes_1 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_1 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes901* = POINTER TO GD0SpecialAnimationConditionGDNodes901Desc;
  GD0SpecialAnimationConditionGDNodes901Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes901*: Object;
    f90gameGlobalsFactory*: Object;
    f90CONDITION90AS90STRING90171199*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9019090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9019090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9019090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9019090initFields*(this: GD0SpecialAnimationConditionGDNodes901);
BEGIN
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90171199 := jr90str("Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9019090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9019090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes901 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9019090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes901Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9019090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jgetf90newCanvas9090cGameGlobalsFactory(this.f90gameGlobalsFactory) THEN
                        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, this.f90CONDITION90AS90STRING90171199, this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes901Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9019090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9019090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes901Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N112708: Object;
    jexc90N112708: Object;
    jtbrk90N112708: BOOLEAN;
    jtcont90N112708: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N112708();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes9019090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N112708;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9019090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N112708 := FALSE; jtcont90N112708 := FALSE; jres90N112708 := NIL;
                    jtry90N112708(); jres90N112708 := jr90takeExc();
                    IF jres90N112708 # NIL THEN
                        jexc90N112708 := jr90excObj(jres90N112708);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N112708) THEN
                            l90e := jexc90N112708;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90171199), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N112708);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_1__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes901Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9019090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_1__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes901Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_2 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_2 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes902* = POINTER TO GD0SpecialAnimationConditionGDNodes902Desc;
  GD0SpecialAnimationConditionGDNodes902Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes902*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90179961*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9029090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9029090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9029090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9029090initFields*(this: GD0SpecialAnimationConditionGDNodes902);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90179961 := jr90str("Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9029090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9029090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes902 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9029090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes902Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9029090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90invader1Count9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 9) THEN
                        GD0SpecialAnimationConditionGDNodes9029090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes9029090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes902Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9029090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9029090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes902Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N1139983: Object;
    jexc90N1139983: Object;
    jtbrk90N1139983: BOOLEAN;
    jtcont90N1139983: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1139983();
  BEGIN
                        IF (jgetf90invader1Count9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 9) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1139983;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9029090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1139983 := FALSE; jtcont90N1139983 := FALSE; jres90N1139983 := NIL;
                    jtry90N1139983(); jres90N1139983 := jr90takeExc();
                    IF jres90N1139983 # NIL THEN
                        jexc90N1139983 := jr90excObj(jres90N1139983);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1139983) THEN
                            l90e := jexc90N1139983;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90179961), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1139983);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_2__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes902Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9029090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_2__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes902Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_3 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_3 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes903* = POINTER TO GD0SpecialAnimationConditionGDNodes903Desc;
  GD0SpecialAnimationConditionGDNodes903Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes903*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90179981*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9039090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9039090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9039090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9039090initFields*(this: GD0SpecialAnimationConditionGDNodes903);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90179981 := jr90str("Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9039090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9039090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes903;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes903 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9039090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9039090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes903Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9039090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90invader1Count9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 9) THEN
                        GD0SpecialAnimationConditionGDNodes9039090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes9039090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_3__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes903Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9039090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9039090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes903Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N1152994: Object;
    jexc90N1152994: Object;
    jtbrk90N1152994: BOOLEAN;
    jtcont90N1152994: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1152994();
  BEGIN
                        IF (jgetf90invader1Count9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 9) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1152994;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9039090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1152994 := FALSE; jtcont90N1152994 := FALSE; jres90N1152994 := NIL;
                    jtry90N1152994(); jres90N1152994 := jr90takeExc();
                    IF jres90N1152994 # NIL THEN
                        jexc90N1152994 := jr90excObj(jres90N1152994);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1152994) THEN
                            l90e := jexc90N1152994;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90179981), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1152994);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_3__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes903Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9039090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_3__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes903Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_4 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_4 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes904* = POINTER TO GD0SpecialAnimationConditionGDNodes904Desc;
  GD0SpecialAnimationConditionGDNodes904Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes904*: Object;
    f90gameTickTimeDelayHelper*: Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018246*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9049090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9049090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9049090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9049090initFields*(this: GD0SpecialAnimationConditionGDNodes904);
BEGIN
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018246 := jr90str("Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9049090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9049090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes904;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes904 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9049090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9049090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes904Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9049090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    IF (jgetf90controlsTimeoutTime9090cGDGameGlobals(this.f90gameGlobals) = (-jr90long(1))) THEN
                        l90result := TRUE;
                    ELSE
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes9049090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes904Desc) m90processIndex9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9049090super90processIndexStats9019090hI(this.jself, l90index);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9049090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_4__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes904Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9049090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9049090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes904Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N116858: Object;
    jexc90N116858: Object;
    jtbrk90N116858: BOOLEAN;
    jtcont90N116858: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N116858();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes9049090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N116858;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9049090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N116858 := FALSE; jtcont90N116858 := FALSE; jres90N116858 := NIL;
                    jtry90N116858(); jres90N116858 := jr90takeExc();
                    IF jres90N116858 # NIL THEN
                        jexc90N116858 := jr90excObj(jres90N116858);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N116858) THEN
                            l90e := jexc90N116858;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018246), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N116858);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_4__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes904Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9049090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_4__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes904Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_5 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_5 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes905* = POINTER TO GD0SpecialAnimationConditionGDNodes905Desc;
  GD0SpecialAnimationConditionGDNodes905Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes905*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018306*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9059090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9059090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9059090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9059090initFields*(this: GD0SpecialAnimationConditionGDNodes905);
BEGIN
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018306 := jr90str("Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9059090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9059090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes905;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes905 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9059090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9059090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes905Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9059090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    IF (jgetf90controlsTimeoutTime9090cGDGameGlobals(this.f90gameGlobals) &lt; (jgetf90startTime9090cGameTickTimeDelayHelper(this.f90gameTickTimeDelayHelper) - 3000)) THEN
                        l90result := TRUE;
                    ELSE
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes9059090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes905Desc) m90processIndex9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9059090super90processIndexStats9019090hI(this.jself, l90index);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9059090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_5__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes905Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9059090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9059090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes905Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N118404: Object;
    jexc90N118404: Object;
    jtbrk90N118404: BOOLEAN;
    jtcont90N118404: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N118404();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes9059090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N118404;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9059090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N118404 := FALSE; jtcont90N118404 := FALSE; jres90N118404 := NIL;
                    jtry90N118404(); jres90N118404 := jr90takeExc();
                    IF jres90N118404 # NIL THEN
                        jexc90N118404 := jr90excObj(jres90N118404);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N118404) THEN
                            l90e := jexc90N118404;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018306), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N118404);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_5__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes905Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9059090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_5__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes905Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_6 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_6 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes906* = POINTER TO GD0SpecialAnimationConditionGDNodes906Desc;
  GD0SpecialAnimationConditionGDNodes906Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes906*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90resources*: Object;
    f90EVENT90AS90STRING9018375*: Object;
    f90CONDITION90AS90STRING9018380*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9069090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9069090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9069090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9069090initFields*(this: GD0SpecialAnimationConditionGDNodes906);
BEGIN
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD0SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018375 := jr90str("Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018380 := jr90str("Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9069090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9069090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes906;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes906 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9069090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9069090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes906Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9069090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90setget(jgetf90delay9090cTimeDelayHelper(jgetf90InvaderTimerTimeDelayHelper9090cGD0SpecialAnimationGlobals(this.f90globals)), jr90l2i((jr90ldiv((1000 * jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90delayNominator9090cGD0SpecialAnimationGlobals(this.f90globals))), jm90GlobalVariable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90defaultDenominator9090cGDGameGlobals(this.f90gameGlobals))))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isTime9019090hJ9090cTimeDelayHelper(jgetf90InvaderTimerTimeDelayHelper9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90startTime9090cGameTickTimeDelayHelper(this.f90gameTickTimeDelayHelper)) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_6__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes906Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9069090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9069090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes906Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N11999963: Object;
    jexc90N11999963: Object;
    jtbrk90N11999963: BOOLEAN;
    jtcont90N11999963: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N11999963();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes9069090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N11999963;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9069090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N11999963 := FALSE; jtcont90N11999963 := FALSE; jres90N11999963 := NIL;
                    jtry90N11999963(); jres90N11999963 := jr90takeExc();
                    IF jres90N11999963 # NIL THEN
                        jexc90N11999963 := jr90excObj(jres90N11999963);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N11999963) THEN
                            l90e := jexc90N11999963;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018380), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N11999963);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_6__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes906Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9069090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_6__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes906Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_7 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_7 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes907* = POINTER TO GD0SpecialAnimationConditionGDNodes907Desc;
  GD0SpecialAnimationConditionGDNodes907Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes907*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018461*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9079090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9079090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9079090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9079090initFields*(this: GD0SpecialAnimationConditionGDNodes907);
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018461 := jr90str("Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9079090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9079090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes907;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes907 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9079090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9079090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9079090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184639090cGDGameGlobals(this.f90gameGlobals)))) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184819090cGDGameGlobals(this.f90gameGlobals)))) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes9079090u90processSub9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9079090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184639090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184819090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes9079090u90processMotionSub9029090hOO(this.jself, l90motionGestureEvent, l90lastMotionGestureInput);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9079090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184639090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184819090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes9079090u90processArraySub9019090hAO(this.jself, l90gameLayerArray);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90processSub9009090p90rV*();
BEGIN
                    jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185289090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processSub9009090p90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90processMotionSub9029090pOO90rV*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object);
BEGIN
                    jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185289090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processMotionSub9029090pOO90rV;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90processArraySub9019090pAO90rV*(l90gameLayerArray: JObjArray);
BEGIN
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185289090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processArraySub9019090pAO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9079090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes907Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_8 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_8 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes908* = POINTER TO GD0SpecialAnimationConditionGDNodes908Desc;
  GD0SpecialAnimationConditionGDNodes908Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes908*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018463*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes9089090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes9089090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes9089090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes9089090initFields*(this: GD0SpecialAnimationConditionGDNodes908);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018463 := jr90str("Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes9089090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes9089090anew*(l90jouter: Object; a1: INTEGER): Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>  VAR this: GD0SpecialAnimationConditionGDNodes908;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes908 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes9089090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes9089090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes908Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9089090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90bombCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90BOMB90MAX9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                        GD0SpecialAnimationConditionGDNodes9089090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes9089090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_8__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes908Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9089090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes9089090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes908Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90Invader1GDGameLayer: Object;
    l90Invader1: Object;
    l90e: Object;
    jres90N1239931: Object;
    jexc90N1239931: Object;
    jtbrk90N1239931: BOOLEAN;
    jtcont90N1239931: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1239931();
  BEGIN
                        l90Invader1GDGameLayer := l90gameLayerArray.a[4];
                        l90Invader1 := jcast90Invader1(jgetf90gdObject9090cGDGameLayer(l90Invader1GDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90bombCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90BOMB90MAX9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1239931;
BEGIN
                    GD0SpecialAnimationConditionGDNodes9089090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1239931 := FALSE; jtcont90N1239931 := FALSE; jres90N1239931 := NIL;
                    jtry90N1239931(); jres90N1239931 := jr90takeExc();
                    IF jres90N1239931 # NIL THEN
                        jexc90N1239931 := jr90excObj(jres90N1239931);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1239931) THEN
                            l90e := jexc90N1239931;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018463), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1239931);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_8__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes908Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes9089090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_8__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes908Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_9 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_9 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9099* = POINTER TO GD0SpecialAnimationConditionGDNodes9099Desc;
  GD0SpecialAnimationConditionGDNodes9099Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9099*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018481*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90999090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90999090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90999090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90999090initFields*(this: GD0SpecialAnimationConditionGDNodes9099);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018481 := jr90str("Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90999090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90999090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9099;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9099 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90999090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90999090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9099Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90randomValue9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90bombFrequency9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                        GD0SpecialAnimationConditionGDNodes90999090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90999090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_9__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9099Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90999090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90999090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9099Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90Invader1GDGameLayer: Object;
    l90Invader1: Object;
    l90e: Object;
    jres90N125448: Object;
    jexc90N125448: Object;
    jtbrk90N125448: BOOLEAN;
    jtcont90N125448: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N125448();
  BEGIN
                        l90Invader1GDGameLayer := l90gameLayerArray.a[4];
                        l90Invader1 := jcast90Invader1(jgetf90gdObject9090cGDGameLayer(l90Invader1GDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90randomValue9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90bombFrequency9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N125448;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90999090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N125448 := FALSE; jtcont90N125448 := FALSE; jres90N125448 := NIL;
                    jtry90N125448(); jres90N125448 := jr90takeExc();
                    IF jres90N125448 # NIL THEN
                        jexc90N125448 := jr90excObj(jres90N125448);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N125448) THEN
                            l90e := jexc90N125448;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018481), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N125448);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_9__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9099Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90999090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_9__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9099Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_10 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_10 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9010* = POINTER TO GD0SpecialAnimationConditionGDNodes9010Desc;
  GD0SpecialAnimationConditionGDNodes9010Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9010*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018615*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90109090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90109090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90109090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90109090initFields*(this: GD0SpecialAnimationConditionGDNodes9010);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018615 := jr90str("Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90109090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90109090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9010;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9010 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90109090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90109090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90109090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186179090cGDGameGlobals(this.f90gameGlobals)))) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186359090cGDGameGlobals(this.f90gameGlobals)))) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90109090u90processSub9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90109090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186179090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186359090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90109090u90processMotionSub9029090hOO(this.jself, l90motionGestureEvent, l90lastMotionGestureInput);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90109090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186179090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186359090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90109090u90processArraySub9019090hAO(this.jself, l90gameLayerArray);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90processSub9009090p90rV*();
BEGIN
                    jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186829090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processSub9009090p90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90processMotionSub9029090pOO90rV*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object);
BEGIN
                    jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186829090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processMotionSub9029090pOO90rV;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90processArraySub9019090pAO90rV*(l90gameLayerArray: JObjArray);
BEGIN
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186829090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processArraySub9019090pAO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90109090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9010Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_11 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_11 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9011* = POINTER TO GD0SpecialAnimationConditionGDNodes9011Desc;
  GD0SpecialAnimationConditionGDNodes9011Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9011*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018617*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90119090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90119090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90119090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90119090initFields*(this: GD0SpecialAnimationConditionGDNodes9011);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018617 := jr90str("Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90119090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90119090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9011;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9011 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90119090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90119090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9011Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90119090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90bombCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90BOMB90MAX9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                        GD0SpecialAnimationConditionGDNodes90119090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90119090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_11__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9011Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90119090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90119090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9011Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90Invader2GDGameLayer: Object;
    l90Invader2: Object;
    l90e: Object;
    jres90N1299621: Object;
    jexc90N1299621: Object;
    jtbrk90N1299621: BOOLEAN;
    jtcont90N1299621: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1299621();
  BEGIN
                        l90Invader2GDGameLayer := l90gameLayerArray.a[5];
                        l90Invader2 := jcast90Invader2(jgetf90gdObject9090cGDGameLayer(l90Invader2GDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90bombCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90BOMB90MAX9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1299621;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90119090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1299621 := FALSE; jtcont90N1299621 := FALSE; jres90N1299621 := NIL;
                    jtry90N1299621(); jres90N1299621 := jr90takeExc();
                    IF jres90N1299621 # NIL THEN
                        jexc90N1299621 := jr90excObj(jres90N1299621);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1299621) THEN
                            l90e := jexc90N1299621;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018617), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1299621);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_11__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9011Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90119090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_11__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9011Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_12 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_12 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9012* = POINTER TO GD0SpecialAnimationConditionGDNodes9012Desc;
  GD0SpecialAnimationConditionGDNodes9012Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9012*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018635*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90129090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90129090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90129090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90129090initFields*(this: GD0SpecialAnimationConditionGDNodes9012);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018635 := jr90str("Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90129090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90129090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9012;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9012 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90129090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90129090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9012Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90129090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90randomValue9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90bombFrequency9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                        GD0SpecialAnimationConditionGDNodes90129090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90129090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_12__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9012Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90129090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90129090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9012Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90Invader2GDGameLayer: Object;
    l90Invader2: Object;
    l90e: Object;
    jres90N131138: Object;
    jexc90N131138: Object;
    jtbrk90N131138: BOOLEAN;
    jtcont90N131138: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N131138();
  BEGIN
                        l90Invader2GDGameLayer := l90gameLayerArray.a[5];
                        l90Invader2 := jcast90Invader2(jgetf90gdObject9090cGDGameLayer(l90Invader2GDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90randomValue9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90bombFrequency9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N131138;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90129090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N131138 := FALSE; jtcont90N131138 := FALSE; jres90N131138 := NIL;
                    jtry90N131138(); jres90N131138 := jr90takeExc();
                    IF jres90N131138 # NIL THEN
                        jexc90N131138 := jr90excObj(jres90N131138);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N131138) THEN
                            l90e := jexc90N131138;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018635), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N131138);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_12__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9012Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90129090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_12__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9012Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_13 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_13 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9013* = POINTER TO GD0SpecialAnimationConditionGDNodes9013Desc;
  GD0SpecialAnimationConditionGDNodes9013Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9013*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018775*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90139090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90139090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90139090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90139090initFields*(this: GD0SpecialAnimationConditionGDNodes9013);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018775 := jr90str("Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90139090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90139090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9013;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9013 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90139090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90139090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90139090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187779090cGDGameGlobals(this.f90gameGlobals)))) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901879959090cGDGameGlobals(this.f90gameGlobals)))) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90139090u90processSub9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90139090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187779090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901879959090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90139090u90processMotionSub9029090hOO(this.jself, l90motionGestureEvent, l90lastMotionGestureInput);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90139090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                    IF (~jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187779090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901879959090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray)) THEN
                        l90result := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90139090u90processArraySub9019090hAO(this.jself, l90gameLayerArray);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90processSub9009090p90rV*();
BEGIN
                    jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188429090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188609090cGDGameGlobals(this.f90gameGlobals)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processSub9009090p90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90processMotionSub9029090pOO90rV*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object);
BEGIN
                    jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188429090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188609090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processMotionSub9029090pOO90rV;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90processArraySub9019090pAO90rV*(l90gameLayerArray: JObjArray);
BEGIN
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188429090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188609090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processArraySub9019090pAO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90139090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9013Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_14 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_14 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9014* = POINTER TO GD0SpecialAnimationConditionGDNodes9014Desc;
  GD0SpecialAnimationConditionGDNodes9014Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9014*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9018777*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90149090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90149090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90149090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90149090initFields*(this: GD0SpecialAnimationConditionGDNodes9014);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9018777 := jr90str("Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90149090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90149090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9014;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9014 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90149090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90149090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9014Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90149090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90bombCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90BOMB90MAX9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                        GD0SpecialAnimationConditionGDNodes90149090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90149090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_14__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9014Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90149090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90149090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9014Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90Invader3GDGameLayer: Object;
    l90Invader3: Object;
    l90e: Object;
    jres90N135515: Object;
    jexc90N135515: Object;
    jtbrk90N135515: BOOLEAN;
    jtcont90N135515: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N135515();
  BEGIN
                        l90Invader3GDGameLayer := l90gameLayerArray.a[6];
                        l90Invader3 := jcast90Invader3(jgetf90gdObject9090cGDGameLayer(l90Invader3GDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90bombCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90BOMB90MAX9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N135515;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90149090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N135515 := FALSE; jtcont90N135515 := FALSE; jres90N135515 := NIL;
                    jtry90N135515(); jres90N135515 := jr90takeExc();
                    IF jres90N135515 # NIL THEN
                        jexc90N135515 := jr90excObj(jres90N135515);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N135515) THEN
                            l90e := jexc90N135515;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9018777), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N135515);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_14__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9014Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90149090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_14__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9014Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_15 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_15 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9015* = POINTER TO GD0SpecialAnimationConditionGDNodes9015Desc;
  GD0SpecialAnimationConditionGDNodes9015Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9015*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90187995*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90159090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90159090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90159090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90159090initFields*(this: GD0SpecialAnimationConditionGDNodes9015);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90187995 := jr90str("Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90159090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90159090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9015;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9015 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90159090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90159090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9015Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90159090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90randomValue9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90bombFrequency9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                        GD0SpecialAnimationConditionGDNodes90159090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90159090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_15__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9015Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90159090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90159090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9015Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90Invader3GDGameLayer: Object;
    l90Invader3: Object;
    l90e: Object;
    jres90N137032: Object;
    jexc90N137032: Object;
    jtbrk90N137032: BOOLEAN;
    jtcont90N137032: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N137032();
  BEGIN
                        l90Invader3GDGameLayer := l90gameLayerArray.a[6];
                        l90Invader3 := jcast90Invader3(jgetf90gdObject9090cGDGameLayer(l90Invader3GDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90randomValue9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90bombFrequency9090cGD0SpecialAnimationGlobals(this.f90globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N137032;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90159090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N137032 := FALSE; jtcont90N137032 := FALSE; jres90N137032 := NIL;
                    jtry90N137032(); jres90N137032 := jr90takeExc();
                    IF jres90N137032 # NIL THEN
                        jexc90N137032 := jr90excObj(jres90N137032);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N137032) THEN
                            l90e := jexc90N137032;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90187995), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N137032);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_15__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9015Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90159090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_15__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9015Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_16 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_16 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9016* = POINTER TO GD0SpecialAnimationConditionGDNodes9016Desc;
  GD0SpecialAnimationConditionGDNodes9016Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9016*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90189975*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90169090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90169090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90169090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90169090initFields*(this: GD0SpecialAnimationConditionGDNodes9016);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90189975 := jr90str("Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90169090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90169090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9016;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9016 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90169090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90169090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9016Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90169090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90169090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_16__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9016Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90169090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90169090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9016Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90EnemyGDGameLayer: Object;
    l90Enemy: Object;
    l90e: Object;
    jres90N1384996: Object;
    jexc90N1384996: Object;
    jtbrk90N1384996: BOOLEAN;
    jtcont90N1384996: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1384996();
  BEGIN
                        l90EnemyGDGameLayer := l90gameLayerArray.a[0];
                        l90Enemy := jcast90GD0GDObjectsFactory90Enemy(jgetf90gdObject9090cGDGameLayer(l90EnemyGDGameLayer));
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90getXP9009090h9090cGDGameLayer(l90EnemyGDGameLayer) &lt; 60) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1384996;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90169090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1384996 := FALSE; jtcont90N1384996 := FALSE; jres90N1384996 := NIL;
                    jtry90N1384996(); jres90N1384996 := jr90takeExc();
                    IF jres90N1384996 # NIL THEN
                        jexc90N1384996 := jr90excObj(jres90N1384996);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1384996) THEN
                            l90e := jexc90N1384996;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90189975), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1384996);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_16__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9016Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90169090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_16__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9016Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_17 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_17 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9017* = POINTER TO GD0SpecialAnimationConditionGDNodes9017Desc;
  GD0SpecialAnimationConditionGDNodes9017Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9017*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199034*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90179090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90179090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90179090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90179090initFields*(this: GD0SpecialAnimationConditionGDNodes9017);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199034 := jr90str("Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90179090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90179090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9017;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9017 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90179090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90179090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9017Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90179090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jr90d(jr90d(jgetf90delayNominator9090cGD0SpecialAnimationGlobals(this.f90globals))) &gt; 0.1D0) THEN
                        GD0SpecialAnimationConditionGDNodes90179090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90179090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_17__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9017Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90179090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90179090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9017Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90EnemyGDGameLayer: Object;
    l90Enemy: Object;
    l90e: Object;
    jres90N13999920: Object;
    jexc90N13999920: Object;
    jtbrk90N13999920: BOOLEAN;
    jtcont90N13999920: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N13999920();
  BEGIN
                        l90EnemyGDGameLayer := l90gameLayerArray.a[0];
                        l90Enemy := jcast90GD0GDObjectsFactory90Enemy(jgetf90gdObject9090cGDGameLayer(l90EnemyGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jr90d(jr90d(jgetf90delayNominator9090cGD0SpecialAnimationGlobals(this.f90globals))) &gt; 0.1D0) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N13999920;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90179090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N13999920 := FALSE; jtcont90N13999920 := FALSE; jres90N13999920 := NIL;
                    jtry90N13999920(); jres90N13999920 := jr90takeExc();
                    IF jres90N13999920 # NIL THEN
                        jexc90N13999920 := jr90excObj(jres90N13999920);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N13999920) THEN
                            l90e := jexc90N13999920;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199034), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N13999920);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_17__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9017Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90179090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_17__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9017Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_18 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_18 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9018* = POINTER TO GD0SpecialAnimationConditionGDNodes9018Desc;
  GD0SpecialAnimationConditionGDNodes9018Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9018*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199077*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90189090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90189090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90189090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90189090initFields*(this: GD0SpecialAnimationConditionGDNodes9018);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    this.f90CONDITION90AS90STRING90199077 := jr90str("Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90189090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90189090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9018;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9018 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90189090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90189090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9018Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90189090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90189090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_18__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9018Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90189090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90189090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9018Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90EnemyGDGameLayer: Object;
    l90Enemy: Object;
    l90e: Object;
    jres90N141331: Object;
    jexc90N141331: Object;
    jtbrk90N141331: BOOLEAN;
    jtcont90N141331: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N141331();
  BEGIN
                        l90EnemyGDGameLayer := l90gameLayerArray.a[0];
                        l90Enemy := jcast90GD0GDObjectsFactory90Enemy(jgetf90gdObject9090cGDGameLayer(l90EnemyGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90getXP9009090h9090cGDGameLayer(l90EnemyGDGameLayer) &gt; jm90SceneWindowWidth9009090h9090cGDUtil(this.f90gdUtil)) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N141331;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90189090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N141331 := FALSE; jtcont90N141331 := FALSE; jres90N141331 := NIL;
                    jtry90N141331(); jres90N141331 := jr90takeExc();
                    IF jres90N141331 # NIL THEN
                        jexc90N141331 := jr90excObj(jres90N141331);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N141331) THEN
                            l90e := jexc90N141331;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199077), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N141331);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_18__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9018Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90189090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_18__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9018Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_19 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_19 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes90199* = POINTER TO GD0SpecialAnimationConditionGDNodes90199Desc;
  GD0SpecialAnimationConditionGDNodes90199Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes90199*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199171*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes901999090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes901999090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes901999090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes901999090initFields*(this: GD0SpecialAnimationConditionGDNodes90199);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199171 := jr90str("Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes901999090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes901999090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes90199;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes90199 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes901999090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes901999090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90199Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90EnemySize2: INTEGER;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
    l90EnemyIndex2: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes901999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90EnemySize2 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemyIndex2 := 0;
                    WHILE (l90EnemyIndex2 &lt; l90EnemySize2) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList2 := (jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90EnemyIndex2)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := 0;
                        WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := 0;
                            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                    IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90199171, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                        IF jr90exc # NIL THEN RETURN FALSE END;
                                        RETURN l90result;
                                    END;
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 44, l90gameLayer);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    l90result := TRUE;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                    l90index := l90index - 1;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90index := l90index + 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                                l90index2 := l90index2 - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index2 := l90index2 + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90EnemyIndex2 := l90EnemyIndex2 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes901999090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90199Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90EnemySize2: INTEGER;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
    l90EnemyIndex2: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes901999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90EnemySize2 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemyIndex2 := 0;
                    WHILE (l90EnemyIndex2 &lt; l90EnemySize2) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList2 := (jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90EnemyIndex2)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90199171, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 44, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90EnemyIndex2 := l90EnemyIndex2 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes901999090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_19__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90199Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes901999090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes901999090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90199Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90BaseGDGameLayerList: Object;
    l90BaseGDGameLayer25: Object;
    l90Base25: Object;
    l90sizeG: INTEGER;
    l90EnemyGDGameLayerList: Object;
    l90EnemyGDGameLayer: Object;
    l90Enemy: Object;
    l90indexG: INTEGER;
    l90e: Object;
    jres90N145057: Object;
    jexc90N145057: Object;
    jtbrk90N145057: BOOLEAN;
    jtcont90N145057: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N145057();
  BEGIN
                        l90BaseGDGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BaseGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BaseGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BaseGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Base25 := jcast90Base(jgetf90gdObject9090cGDGameLayer(l90BaseGDGameLayer25));
                        IF jr90exc # NIL THEN RETURN END;
                        l90sizeG := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                        IF jr90exc # NIL THEN RETURN END;
                        l90indexG := 0;
                        WHILE (l90indexG &lt; l90sizeG) DO
                            IF jr90exc # NIL THEN RETURN END;
                            l90EnemyGDGameLayerList := jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90indexG));
                            IF jr90exc # NIL THEN RETURN END;
                            IF (jm90size9009090h9090cBasicArrayList(l90EnemyGDGameLayerList) = 0) THEN
                                jretv := FALSE; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90EnemyGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90EnemyGDGameLayerList, 0));
                            IF jr90exc # NIL THEN RETURN END;
                            l90Enemy := jcast90GD0GDObjectsFactory90Enemy(jgetf90gdObject9090cGDGameLayer(l90EnemyGDGameLayer));
                            IF jr90exc # NIL THEN RETURN END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90BaseGDGameLayer25), l90BaseGDGameLayer25, l90EnemyGDGameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90BaseGDGameLayer25) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90199171, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN END;
                                    jretv := l90result; jret := TRUE; RETURN;
                                END;
                                IF jr90exc # NIL THEN RETURN END;
                                l90gameLayerArray.a[0] := l90EnemyGDGameLayer;
                                l90gameLayerArray.a[44] := l90BaseGDGameLayer25;
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90indexG := l90indexG + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N145057;
BEGIN
                    l90result := FALSE;
                    jtbrk90N145057 := FALSE; jtcont90N145057 := FALSE; jres90N145057 := NIL;
                    jtry90N145057(); jres90N145057 := jr90takeExc();
                    IF jres90N145057 # NIL THEN
                        jexc90N145057 := jr90excObj(jres90N145057);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N145057) THEN
                            l90e := jexc90N145057;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199171), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N145057);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_19__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90199Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes901999090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_19__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90199Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_20 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_20 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9020* = POINTER TO GD0SpecialAnimationConditionGDNodes9020Desc;
  GD0SpecialAnimationConditionGDNodes9020Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9020*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199241*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90209090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90209090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90209090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90209090initFields*(this: GD0SpecialAnimationConditionGDNodes9020);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199241 := jr90str("Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90209090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90209090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9020;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9020 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90209090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90209090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9020Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90209090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 3) THEN
                        GD0SpecialAnimationConditionGDNodes90209090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90209090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_20__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9020Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90209090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90209090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9020Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N1472199: Object;
    jexc90N1472199: Object;
    jtbrk90N1472199: BOOLEAN;
    jtcont90N1472199: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1472199();
  BEGIN
                        IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 3) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1472199;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90209090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1472199 := FALSE; jtcont90N1472199 := FALSE; jres90N1472199 := NIL;
                    jtry90N1472199(); jres90N1472199 := jr90takeExc();
                    IF jres90N1472199 # NIL THEN
                        jexc90N1472199 := jr90excObj(jres90N1472199);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1472199) THEN
                            l90e := jexc90N1472199;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199241), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1472199);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_20__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9020Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90209090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_20__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9020Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_21 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_21 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9021* = POINTER TO GD0SpecialAnimationConditionGDNodes9021Desc;
  GD0SpecialAnimationConditionGDNodes9021Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9021*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199301*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90219090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90219090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90219090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90219090initFields*(this: GD0SpecialAnimationConditionGDNodes9021);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199301 := jr90str("Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90219090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90219090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9021;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9021 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90219090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>END GD0SpecialAnimationConditionGDNodes90219090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9021Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90219090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 7) THEN
                        GD0SpecialAnimationConditionGDNodes90219090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90219090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_21__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9021Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90219090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90219090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9021Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N148530: Object;
    jexc90N148530: Object;
    jtbrk90N148530: BOOLEAN;
    jtcont90N148530: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N148530();
  BEGIN
                        IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 7) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N148530;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90219090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N148530 := FALSE; jtcont90N148530 := FALSE; jres90N148530 := NIL;
                    jtry90N148530(); jres90N148530 := jr90takeExc();
                    IF jres90N148530 # NIL THEN
                        jexc90N148530 := jr90excObj(jres90N148530);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N148530) THEN
                            l90e := jexc90N148530;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199301), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N148530);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_21__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9021Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90219090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_21__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9021Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_22 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_22 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9022* = POINTER TO GD0SpecialAnimationConditionGDNodes9022Desc;
  GD0SpecialAnimationConditionGDNodes9022Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9022*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199361*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90229090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90229090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90229090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90229090initFields*(this: GD0SpecialAnimationConditionGDNodes9022);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199361 := jr90str("Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90229090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90229090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9022;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9022 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90229090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90229090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9022Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90229090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 12) THEN
                        GD0SpecialAnimationConditionGDNodes90229090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90229090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_22__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9022Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90229090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90229090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9022Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N1499841: Object;
    jexc90N1499841: Object;
    jtbrk90N1499841: BOOLEAN;
    jtcont90N1499841: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1499841();
  BEGIN
                        IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 12) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1499841;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90229090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1499841 := FALSE; jtcont90N1499841 := FALSE; jres90N1499841 := NIL;
                    jtry90N1499841(); jres90N1499841 := jr90takeExc();
                    IF jres90N1499841 # NIL THEN
                        jexc90N1499841 := jr90excObj(jres90N1499841);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1499841) THEN
                            l90e := jexc90N1499841;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199361), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1499841);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_22__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9022Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90229090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_22__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9022Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_23 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_23 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9023* = POINTER TO GD0SpecialAnimationConditionGDNodes9023Desc;
  GD0SpecialAnimationConditionGDNodes9023Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9023*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199421*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90239090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90239090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90239090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90239090initFields*(this: GD0SpecialAnimationConditionGDNodes9023);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199421 := jr90str("Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90239090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90239090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9023;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9023 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90239090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90239090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9023Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90239090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 18) THEN
                        GD0SpecialAnimationConditionGDNodes90239090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90239090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_23__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9023Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90239090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90239090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9023Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N151152: Object;
    jexc90N151152: Object;
    jtbrk90N151152: BOOLEAN;
    jtcont90N151152: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N151152();
  BEGIN
                        IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 18) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N151152;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90239090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N151152 := FALSE; jtcont90N151152 := FALSE; jres90N151152 := NIL;
                    jtry90N151152(); jres90N151152 := jr90takeExc();
                    IF jres90N151152 # NIL THEN
                        jexc90N151152 := jr90excObj(jres90N151152);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N151152) THEN
                            l90e := jexc90N151152;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199421), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N151152);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_23__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9023Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90239090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_23__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9023Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_24 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_24 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9024* = POINTER TO GD0SpecialAnimationConditionGDNodes9024Desc;
  GD0SpecialAnimationConditionGDNodes9024Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9024*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199481*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90249090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90249090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90249090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90249090initFields*(this: GD0SpecialAnimationConditionGDNodes9024);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199481 := jr90str("Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90249090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90249090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9024;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9024 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90249090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90249090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9024Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90249090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 23) THEN
                        GD0SpecialAnimationConditionGDNodes90249090super90processStatsE9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90249090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_24__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9024Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90249090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90249090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9024Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N152463: Object;
    jexc90N152463: Object;
    jtbrk90N152463: BOOLEAN;
    jtcont90N152463: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N152463();
  BEGIN
                        IF (jgetf90enemyCount9090cGD0SpecialAnimationGlobals(this.f90globals) &lt; 23) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N152463;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90249090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                    jtbrk90N152463 := FALSE; jtcont90N152463 := FALSE; jres90N152463 := NIL;
                    jtry90N152463(); jres90N152463 := jr90takeExc();
                    IF jres90N152463 # NIL THEN
                        jexc90N152463 := jr90excObj(jres90N152463);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N152463) THEN
                            l90e := jexc90N152463;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199481), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N152463);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_24__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9024Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90249090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_24__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9024Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_25 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_25 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9025* = POINTER TO GD0SpecialAnimationConditionGDNodes9025Desc;
  GD0SpecialAnimationConditionGDNodes9025Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9025*: Object;
    f90touchMotionGestureFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199564*: Object;
    f90released*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90259090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90259090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90259090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90259090initFields*(this: GD0SpecialAnimationConditionGDNodes9025);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199564 := jr90str("Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,");
    IF jr90exc # NIL THEN RETURN END;
    this.f90released := TRUE;
END GD0SpecialAnimationConditionGDNodes90259090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90259090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9025;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9025 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90259090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90259090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9025Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90259090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_25__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9025Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90259090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent) = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                        this.f90released := TRUE;
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent) = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                        this.f90released := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF this.f90released THEN
                        RETURN FALSE;
                    END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9025Desc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90259090u90processReleasedStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9025Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N155525: Object;
    jexc90N155525: Object;
    jtbrk90N155525: BOOLEAN;
    jtcont90N155525: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N155525();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90259090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N155525;
BEGIN
                    jtbrk90N155525 := FALSE; jtcont90N155525 := FALSE; jres90N155525 := NIL;
                    jtry90N155525(); jres90N155525 := jr90takeExc();
                    IF jres90N155525 # NIL THEN
                        jexc90N155525 := jr90excObj(jres90N155525);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N155525) THEN
                            l90e := jexc90N155525;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199564), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N155525);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_25__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9025Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90259090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_25__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9025Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_26 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_26 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9026* = POINTER TO GD0SpecialAnimationConditionGDNodes9026Desc;
  GD0SpecialAnimationConditionGDNodes9026Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9026*: Object;
    f90touchMotionGestureFactory*: Object;
    f90rectangleCollisionUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199657*: Object;
    f90runnable*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90269090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90269090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90269090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90269090initFields*(this: GD0SpecialAnimationConditionGDNodes9026);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199657 := jr90str("Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,");
    IF jr90exc # NIL THEN RETURN END;
    this.f90runnable := GD0SpecialAnimationConditionGDNodes90279090anew(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90269090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90269090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9026;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9026 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90269090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90269090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9026Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90269090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90currentRunnable := this.f90runnable;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_26__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9026Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90gameLayer: Object;
    l90point: Object;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90269090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jm90size9009090h9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90point := jm90getCurrentPoint9009090h9090cMotionGestureEvent(l90motionGestureEvent);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, jm90getXP9009090h9090cGDGameLayer(l90gameLayer), (jm90getYP9009090h9090cGDGameLayer(l90gameLayer) - 2), jm90getX29009090h9090cGDGameLayer(l90gameLayer), (jm90getY29009090h9090cGDGameLayer(l90gameLayer) + 2), jm90getX9009090h9090cGPoint(l90point), jm90getY9009090h9090cGPoint(l90point)) THEN
                            IF (l90lastMotionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                                RETURN GD0SpecialAnimationConditionGDNodes90269090u90process9009090h(this.jself);
                            ELSIF (l90lastMotionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                                GD0SpecialAnimationConditionGDNodes90269090u90processReleased9009090h(this.jself);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        ELSE
                            GD0SpecialAnimationConditionGDNodes90269090u90processReleased9009090h(this.jself);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9026Desc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90269090super90processReleasedStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (this.f90currentRunnable # NullRunnable9090s90getInstance9009090h()) THEN
                        this.f90currentRunnable := NullRunnable9090s90getInstance9009090h();
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGDGameGlobals(this.f90gameGlobals)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                        IF jr90exc # NIL THEN RETURN FALSE END;
                    ELSE
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9026Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N158307: Object;
    jexc90N158307: Object;
    jtbrk90N158307: BOOLEAN;
    jtcont90N158307: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N158307();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90269090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N158307;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90269090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N158307 := FALSE; jtcont90N158307 := FALSE; jres90N158307 := NIL;
                    jtry90N158307(); jres90N158307 := jr90takeExc();
                    IF jres90N158307 # NIL THEN
                        jexc90N158307 := jr90excObj(jres90N158307);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N158307) THEN
                            l90e := jexc90N158307;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199657), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N158307);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_26__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9026Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90269090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_26__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9026Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_27 extends ABRunnable*)
(*jouter GD0SpecialAnimationConditionGDNodes_27 GD0SpecialAnimationConditionGDNodes_26 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9027* = POINTER TO GD0SpecialAnimationConditionGDNodes9027Desc;
  GD0SpecialAnimationConditionGDNodes9027Desc* = RECORD (ABRunnableDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9027*: Object;
    f90globals*: Object;
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90279090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90279090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90279090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90279090initFields*(this: GD0SpecialAnimationConditionGDNodes9027);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90279090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90279090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9027;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9027 := l90jouter;
    ABRunnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90279090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90279090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9027Desc) m90run9009090p90rV*();
  VAR
    l90e: Object;
    jres90N1569906: Object;
    jexc90N1569906: Object;
    jtbrk90N1569906: BOOLEAN;
    jtcont90N1569906: BOOLEAN;
  PROCEDURE jtry90N1569906();
  BEGIN
                            jm90push9029090hII9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, 0, 19657);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90push9029090hII9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, 1, 19657);
                            IF jr90exc # NIL THEN RETURN END;
  END jtry90N1569906;
BEGIN
                        jtbrk90N1569906 := FALSE; jtcont90N1569906 := FALSE; jres90N1569906 := NIL;
                        jtry90N1569906(); jres90N1569906 := jr90takeExc();
                        IF jres90N1569906 # NIL THEN
                            jexc90N1569906 := jr90excObj(jres90N1569906);
                            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N1569906) THEN
                                l90e := jexc90N1569906;
                            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("Runnable")), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings), l90e);
                            IF jr90exc # NIL THEN RETURN END;
            ELSE
                                jr90throw(jres90N1569906);
                                IF jr90exc # NIL THEN RETURN END;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                        END;
END m90run9009090p90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_28 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_28 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9028* = POINTER TO GD0SpecialAnimationConditionGDNodes9028Desc;
  GD0SpecialAnimationConditionGDNodes9028Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9028*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199681*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90289090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90289090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90289090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90289090initFields*(this: GD0SpecialAnimationConditionGDNodes9028);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199681 := jr90str("Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90289090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90289090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9028;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9028 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90289090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90289090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9028Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90ShipGDGameLayer: Object;
    l90Ship: Object;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90289090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jm90size9009090h9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    
                    
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90ShipGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90Ship := jgetf90gdObject9090cGDGameLayer(l90ShipGDGameLayer);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (jm90getXP9009090h9090cGDGameLayer(l90ShipGDGameLayer) &gt; 50) THEN
                            RETURN TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90289090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_28__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9028Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90289090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90289090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9028Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N159999799: Object;
    jexc90N159999799: Object;
    jtbrk90N159999799: BOOLEAN;
    jtcont90N159999799: BOOLEAN;
  PROCEDURE jtry90N159999799();
  BEGIN
                        IF TRUE THEN
                            jr90throw(RuntimeException9090new9009090h());
                            IF jr90exc # NIL THEN RETURN END;
                        END;
  END jtry90N159999799;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90289090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N159999799 := FALSE; jtcont90N159999799 := FALSE; jres90N159999799 := NIL;
                    jtry90N159999799(); jres90N159999799 := jr90takeExc();
                    IF jres90N159999799 # NIL THEN
                        jexc90N159999799 := jr90excObj(jres90N159999799);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N159999799) THEN
                            l90e := jexc90N159999799;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199681), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N159999799);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_28__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9028Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90289090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_28__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9028Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_29 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_29 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes90299* = POINTER TO GD0SpecialAnimationConditionGDNodes90299Desc;
  GD0SpecialAnimationConditionGDNodes90299Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes90299*: Object;
    f90touchMotionGestureFactory*: Object;
    f90rectangleCollisionUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199724*: Object;
    f90runnable*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes902999090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes902999090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes902999090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes902999090initFields*(this: GD0SpecialAnimationConditionGDNodes90299);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199724 := jr90str("Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,");
    IF jr90exc # NIL THEN RETURN END;
    this.f90runnable := GD0SpecialAnimationConditionGDNodes90309090anew(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes902999090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes902999090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes90299;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes90299 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes902999090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes902999090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90299Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes902999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90currentRunnable := this.f90runnable;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_29__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90299Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90gameLayer: Object;
    l90point: Object;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes902999090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jm90size9009090h9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90point := jm90getCurrentPoint9009090h9090cMotionGestureEvent(l90motionGestureEvent);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, jm90getXP9009090h9090cGDGameLayer(l90gameLayer), (jm90getYP9009090h9090cGDGameLayer(l90gameLayer) - 2), jm90getX29009090h9090cGDGameLayer(l90gameLayer), (jm90getY29009090h9090cGDGameLayer(l90gameLayer) + 2), jm90getX9009090h9090cGPoint(l90point), jm90getY9009090h9090cGPoint(l90point)) THEN
                            IF (l90lastMotionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                                RETURN GD0SpecialAnimationConditionGDNodes902999090u90process9009090h(this.jself);
                            ELSIF (l90lastMotionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                                GD0SpecialAnimationConditionGDNodes902999090u90processReleased9009090h(this.jself);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        ELSE
                            GD0SpecialAnimationConditionGDNodes902999090u90processReleased9009090h(this.jself);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90299Desc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes902999090super90processReleasedStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (this.f90currentRunnable # NullRunnable9090s90getInstance9009090h()) THEN
                        this.f90currentRunnable := NullRunnable9090s90getInstance9009090h();
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGDGameGlobals(this.f90gameGlobals)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    ELSE
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90299Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N162770: Object;
    jexc90N162770: Object;
    jtbrk90N162770: BOOLEAN;
    jtcont90N162770: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N162770();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes902999090u90process9009090h(this.jself); jret := TRUE; RETURN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>  END jtry90N162770;
BEGIN
                    GD0SpecialAnimationConditionGDNodes902999090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N162770 := FALSE; jtcont90N162770 := FALSE; jres90N162770 := NIL;
                    jtry90N162770(); jres90N162770 := jr90takeExc();
                    IF jres90N162770 # NIL THEN
                        jexc90N162770 := jr90excObj(jres90N162770);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N162770) THEN
                            l90e := jexc90N162770;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199724), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N162770);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_29__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90299Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes902999090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_29__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90299Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_30 extends ABRunnable*)
(*jouter GD0SpecialAnimationConditionGDNodes_30 GD0SpecialAnimationConditionGDNodes_29 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9030* = POINTER TO GD0SpecialAnimationConditionGDNodes9030Desc;
  GD0SpecialAnimationConditionGDNodes9030Desc* = RECORD (ABRunnableDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9030*: Object;
    f90globals*: Object;
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90309090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90309090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90309090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90309090initFields*(this: GD0SpecialAnimationConditionGDNodes9030);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90309090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90309090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9030;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9030 := l90jouter;
    ABRunnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90309090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90309090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9030Desc) m90run9009090p90rV*();
  VAR
    l90e: Object;
    jres90N1613699: Object;
    jexc90N1613699: Object;
    jtbrk90N1613699: BOOLEAN;
    jtcont90N1613699: BOOLEAN;
  PROCEDURE jtry90N1613699();
  BEGIN
                            jm90push9029090hII9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, 0, 19724);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90push9029090hII9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, 1, 19724);
                            IF jr90exc # NIL THEN RETURN END;
  END jtry90N1613699;
BEGIN
                        jtbrk90N1613699 := FALSE; jtcont90N1613699 := FALSE; jres90N1613699 := NIL;
                        jtry90N1613699(); jres90N1613699 := jr90takeExc();
                        IF jres90N1613699 # NIL THEN
                            jexc90N1613699 := jr90excObj(jres90N1613699);
                            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N1613699) THEN
                                l90e := jexc90N1613699;
                            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("Runnable")), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings), l90e);
                            IF jr90exc # NIL THEN RETURN END;
            ELSE
                                jr90throw(jres90N1613699);
                                IF jr90exc # NIL THEN RETURN END;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                        END;
END m90run9009090p90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_31 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_31 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9031* = POINTER TO GD0SpecialAnimationConditionGDNodes9031Desc;
  GD0SpecialAnimationConditionGDNodes9031Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9031*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199748*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90319090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90319090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90319090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90319090initFields*(this: GD0SpecialAnimationConditionGDNodes9031);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199748 := jr90str("Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90319090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90319090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9031;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9031 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90319090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90319090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9031Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90ShipGDGameLayer: Object;
    l90Ship: Object;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90319090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jm90size9009090h9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    
                    
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90ShipGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90Ship := jgetf90gdObject9090cGDGameLayer(l90ShipGDGameLayer);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (jm90getXP9009090h9090cGDGameLayer(l90ShipGDGameLayer) &lt; jm90SceneWindowWidth9009090h9090cGDUtil(this.f90gdUtil)) THEN
                            RETURN TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90319090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_31__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9031Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90319090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90319090u90process9009090h(this.jself);
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9031Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N164457: Object;
    jexc90N164457: Object;
    jtbrk90N164457: BOOLEAN;
    jtcont90N164457: BOOLEAN;
  PROCEDURE jtry90N164457();
  BEGIN
                        IF TRUE THEN
                            jr90throw(RuntimeException9090new9009090h());
                            IF jr90exc # NIL THEN RETURN END;
                        END;
  END jtry90N164457;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90319090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N164457 := FALSE; jtcont90N164457 := FALSE; jres90N164457 := NIL;
                    jtry90N164457(); jres90N164457 := jr90takeExc();
                    IF jres90N164457 # NIL THEN
                        jexc90N164457 := jr90excObj(jres90N164457);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N164457) THEN
                            l90e := jexc90N164457;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199748), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N164457);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_31__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9031Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90319090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_31__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9031Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_32 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_32 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9032* = POINTER TO GD0SpecialAnimationConditionGDNodes9032Desc;
  GD0SpecialAnimationConditionGDNodes9032Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9032*: Object;
    f90touchMotionGestureFactory*: Object;
    f90rectangleCollisionUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING901997991*: Object;
    f90runnable*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90329090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90329090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90329090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90329090initFields*(this: GD0SpecialAnimationConditionGDNodes9032);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING901997991 := jr90str("Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,");
    IF jr90exc # NIL THEN RETURN END;
    this.f90runnable := GD0SpecialAnimationConditionGDNodes90339090anew(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90329090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90329090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9032;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9032 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90329090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90329090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9032Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90329090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90currentRunnable := this.f90runnable;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_32__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9032Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90gameLayer: Object;
    l90point: Object;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90329090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jm90size9009090h9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90point := jm90getCurrentPoint9009090h9090cMotionGestureEvent(l90motionGestureEvent);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, jm90getXP9009090h9090cGDGameLayer(l90gameLayer), (jm90getYP9009090h9090cGDGameLayer(l90gameLayer) - 2), jm90getX29009090h9090cGDGameLayer(l90gameLayer), (jm90getY29009090h9090cGDGameLayer(l90gameLayer) + 2), jm90getX9009090h9090cGPoint(l90point), jm90getY9009090h9090cGPoint(l90point)) THEN
                            IF (l90lastMotionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                                RETURN GD0SpecialAnimationConditionGDNodes90329090u90process9009090h(this.jself);
                            ELSIF (l90lastMotionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                                GD0SpecialAnimationConditionGDNodes90329090u90processReleased9009090h(this.jself);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        ELSE
                            GD0SpecialAnimationConditionGDNodes90329090u90processReleased9009090h(this.jself);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9032Desc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90329090super90processReleasedStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (this.f90currentRunnable # NullRunnable9090s90getInstance9009090h()) THEN
                        this.f90currentRunnable := NullRunnable9090s90getInstance9009090h();
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGDGameGlobals(this.f90gameGlobals)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    ELSE
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9032Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N167248: Object;
    jexc90N167248: Object;
    jtbrk90N167248: BOOLEAN;
    jtcont90N167248: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N167248();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90329090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N167248;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90329090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N167248 := FALSE; jtcont90N167248 := FALSE; jres90N167248 := NIL;
                    jtry90N167248(); jres90N167248 := jr90takeExc();
                    IF jres90N167248 # NIL THEN
                        jexc90N167248 := jr90excObj(jres90N167248);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N167248) THEN
                            l90e := jexc90N167248;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING901997991), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N167248);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_32__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9032Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90329090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_32__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9032Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_33 extends ABRunnable*)
(*jouter GD0SpecialAnimationConditionGDNodes_33 GD0SpecialAnimationConditionGDNodes_32 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9033* = POINTER TO GD0SpecialAnimationConditionGDNodes9033Desc;
  GD0SpecialAnimationConditionGDNodes9033Desc* = RECORD (ABRunnableDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9033*: Object;
    f90globals*: Object;
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90339090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90339090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90339090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90339090initFields*(this: GD0SpecialAnimationConditionGDNodes9033);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90339090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90339090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9033;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9033 := l90jouter;
    ABRunnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90339090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90339090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9033Desc) m90run9009090p90rV*();
  VAR
    l90e: Object;
    jres90N165847: Object;
    jexc90N165847: Object;
    jtbrk90N165847: BOOLEAN;
    jtcont90N165847: BOOLEAN;
  PROCEDURE jtry90N165847();
  BEGIN
                            jm90push9029090hII9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, 0, 19791);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90push9029090hII9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, 1, 19791);
                            IF jr90exc # NIL THEN RETURN END;
  END jtry90N165847;
BEGIN
                        jtbrk90N165847 := FALSE; jtcont90N165847 := FALSE; jres90N165847 := NIL;
                        jtry90N165847(); jres90N165847 := jr90takeExc();
                        IF jres90N165847 # NIL THEN
                            jexc90N165847 := jr90excObj(jres90N165847);
                            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N165847) THEN
                                l90e := jexc90N165847;
                            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("Runnable")), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings), l90e);
                            IF jr90exc # NIL THEN RETURN END;
            ELSE
                                jr90throw(jres90N165847);
                                IF jr90exc # NIL THEN RETURN END;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                        END;
END m90run9009090p90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_34 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_34 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9034* = POINTER TO GD0SpecialAnimationConditionGDNodes9034Desc;
  GD0SpecialAnimationConditionGDNodes9034Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9034*: Object;
    f90groupLayerManagerListener*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90199815*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90349090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90349090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90349090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90349090initFields*(this: GD0SpecialAnimationConditionGDNodes9034);
BEGIN
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90199815 := jr90str("Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90349090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90349090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9034;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9034 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90349090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90349090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9034Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90349090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := GD0SpecialAnimationConditionGDNodes90349090u90processC9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90349090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_34__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9034Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90349090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90349090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9034Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N168624: Object;
    jexc90N168624: Object;
    jtbrk90N168624: BOOLEAN;
    jtcont90N168624: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N168624();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90349090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N168624;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90349090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N168624 := FALSE; jtcont90N168624 := FALSE; jres90N168624 := NIL;
                    jtry90N168624(); jres90N168624 := jr90takeExc();
                    IF jres90N168624 # NIL THEN
                        jexc90N168624 := jr90excObj(jres90N168624);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N168624) THEN
                            l90e := jexc90N168624;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90199815), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N168624);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9034Desc) m90processC9009090p90rZ*(): BOOLEAN;
  VAR
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>    l90size: INTEGER;
BEGIN
                    l90size := jm90getGroupSize9019090hO9090cGroupLayerManagerListener(this.f90groupLayerManagerListener, jgetf90BulletGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90size &lt; 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90processC9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_34__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9034Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90349090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_34__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9034Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_35 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_35 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9035* = POINTER TO GD0SpecialAnimationConditionGDNodes9035Desc;
  GD0SpecialAnimationConditionGDNodes9035Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9035*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING901999911*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90359090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90359090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90359090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90359090initFields*(this: GD0SpecialAnimationConditionGDNodes9035);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING901999911 := jr90str("Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90359090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90359090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9035;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9035 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90359090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90359090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9035Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90359090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, this.f90CONDITION90AS90STRING901999911, this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90inputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), Canvas9090sget90LEFT(), GD0SpecialAnimationConditionGDNodes90369090anew(this.jself));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jgetf90MAX9090cInputFactory(InputFactory9090s90getInstance9009090h());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90index # Canvas9090sget90LEFT()) THEN
                            jr90asetObjArray(jgetf90unmappedInputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), l90index, GD0SpecialAnimationConditionGDNodes90379090anew(this.jself));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999119090cGDGameGlobals(this.f90gameGlobals), GDNode9090new9019090hI(19911));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_35__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9035Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90359090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90359090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9035Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N1714998: Object;
    jexc90N1714998: Object;
    jtbrk90N1714998: BOOLEAN;
    jtcont90N1714998: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1714998();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90359090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N1714998;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90359090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1714998 := FALSE; jtcont90N1714998 := FALSE; jres90N1714998 := NIL;
                    jtry90N1714998(); jres90N1714998 := jr90takeExc();
                    IF jres90N1714998 # NIL THEN
                        jexc90N1714998 := jr90excObj(jres90N1714998);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1714998) THEN
                            l90e := jexc90N1714998;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING901999911), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1714998);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_35__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9035Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90359090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_35__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9035Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_36 extends GDRGameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_36 GD0SpecialAnimationConditionGDNodes_35 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9036* = POINTER TO GD0SpecialAnimationConditionGDNodes9036Desc;
  GD0SpecialAnimationConditionGDNodes9036Desc* = RECORD (GDRGameInputProcessorDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9036*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90hasPressed*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90369090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90369090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90369090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90369090initFields*(this: GD0SpecialAnimationConditionGDNodes9036);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90hasPressed := FALSE;
END GD0SpecialAnimationConditionGDNodes90369090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90369090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9036;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9036 := l90jouter;
    GDRGameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90369090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90369090anew;
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>(*jparams GD0SpecialAnimationConditionGDNodes_36__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9036Desc) m90processEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
                            jm90processEvent9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90gameKeyEvent);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
END m90processEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_36__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9036Desc) m90processReleasedEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
                            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90processReleasedEvent9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90gameKeyEvent);
                            IF jr90exc # NIL THEN RETURN END;
END m90processReleasedEvent9029090pOO90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_37 extends GameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_37 GD0SpecialAnimationConditionGDNodes_35 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9037* = POINTER TO GD0SpecialAnimationConditionGDNodes9037Desc;
  GD0SpecialAnimationConditionGDNodes9037Desc* = RECORD (GameInputProcessorDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9037*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90hasPressed*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90379090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90379090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90379090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90379090initFields*(this: GD0SpecialAnimationConditionGDNodes9037);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90hasPressed := FALSE;
END GD0SpecialAnimationConditionGDNodes90379090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90379090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9037;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9037 := l90jouter;
    GameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90379090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90379090anew;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9037Desc) m90processEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
END m90processEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9037Desc) m90processReleasedEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
END m90processReleasedEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9037Desc) m90process9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
BEGIN
END m90process9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9037Desc) m90processReleased9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
BEGIN
END m90processReleased9029090pOO90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_38 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_38 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9038* = POINTER TO GD0SpecialAnimationConditionGDNodes9038Desc;
  GD0SpecialAnimationConditionGDNodes9038Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9038*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING901999930*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90389090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90389090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90389090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90389090initFields*(this: GD0SpecialAnimationConditionGDNodes9038);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING901999930 := jr90str("Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90389090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90389090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9038;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9038 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90389090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90389090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9038Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90ShipGDGameLayer: Object;
    l90Ship: Object;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90389090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jm90size9009090h9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    
                    
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90ShipGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90Ship := jgetf90gdObject9090cGDGameLayer(l90ShipGDGameLayer);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (jm90getXP9009090h9090cGDGameLayer(l90ShipGDGameLayer) &gt; 50) THEN
                            RETURN TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90389090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_38__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9038Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90389090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90389090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9038Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N1730994: Object;
    jexc90N1730994: Object;
    jtbrk90N1730994: BOOLEAN;
    jtcont90N1730994: BOOLEAN;
  PROCEDURE jtry90N1730994();
  BEGIN
                        IF TRUE THEN
                            jr90throw(RuntimeException9090new9009090h());
                            IF jr90exc # NIL THEN RETURN END;
                        END;
  END jtry90N1730994;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90389090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1730994 := FALSE; jtcont90N1730994 := FALSE; jres90N1730994 := NIL;
                    jtry90N1730994(); jres90N1730994 := jr90takeExc();
                    IF jres90N1730994 # NIL THEN
                        jexc90N1730994 := jr90excObj(jres90N1730994);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1730994) THEN
                            l90e := jexc90N1730994;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING901999930), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1730994);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_38__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9038Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90389090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_38__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9038Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_39 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_39 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes90399* = POINTER TO GD0SpecialAnimationConditionGDNodes90399Desc;
  GD0SpecialAnimationConditionGDNodes90399Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes90399*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING901999973*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes903999090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes903999090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes903999090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes903999090initFields*(this: GD0SpecialAnimationConditionGDNodes90399);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING901999973 := jr90str("Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes903999090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes903999090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes90399;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes90399 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes903999090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes903999090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90399Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes903999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, this.f90CONDITION90AS90STRING901999973, this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90inputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), Canvas9090sget90RIGHT(), GD0SpecialAnimationConditionGDNodes90409090anew(this.jself));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jgetf90MAX9090cInputFactory(InputFactory9090s90getInstance9009090h());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90index # Canvas9090sget90RIGHT()) THEN
                            jr90asetObjArray(jgetf90unmappedInputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), l90index, GD0SpecialAnimationConditionGDNodes90419090anew(this.jself));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999739090cGDGameGlobals(this.f90gameGlobals), GDNode9090new9019090hI(19973));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_39__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90399Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes903999090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes903999090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90399Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N175787: Object;
    jexc90N175787: Object;
    jtbrk90N175787: BOOLEAN;
    jtcont90N175787: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N175787();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes903999090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N175787;
BEGIN
                    GD0SpecialAnimationConditionGDNodes903999090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N175787 := FALSE; jtcont90N175787 := FALSE; jres90N175787 := NIL;
                    jtry90N175787(); jres90N175787 := jr90takeExc();
                    IF jres90N175787 # NIL THEN
                        jexc90N175787 := jr90excObj(jres90N175787);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N175787) THEN
                            l90e := jexc90N175787;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING901999973), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N175787);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_39__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90399Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes903999090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_39__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90399Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_40 extends GDRGameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_40 GD0SpecialAnimationConditionGDNodes_39 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9040* = POINTER TO GD0SpecialAnimationConditionGDNodes9040Desc;
  GD0SpecialAnimationConditionGDNodes9040Desc* = RECORD (GDRGameInputProcessorDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9040*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90hasPressed*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90409090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90409090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90409090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90409090initFields*(this: GD0SpecialAnimationConditionGDNodes9040);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90hasPressed := FALSE;
END GD0SpecialAnimationConditionGDNodes90409090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90409090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9040;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9040 := l90jouter;
    GDRGameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90409090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90409090anew;
(*jparams GD0SpecialAnimationConditionGDNodes_40__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9040Desc) m90processEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
                            jm90processEvent9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90gameKeyEvent);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
END m90processEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_40__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9040Desc) m90processReleasedEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
                            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90processReleasedEvent9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90gameKeyEvent);
                            IF jr90exc # NIL THEN RETURN END;
END m90processReleasedEvent9029090pOO90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_41 extends GameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_41 GD0SpecialAnimationConditionGDNodes_39 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9041* = POINTER TO GD0SpecialAnimationConditionGDNodes9041Desc;
  GD0SpecialAnimationConditionGDNodes9041Desc* = RECORD (GameInputProcessorDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9041*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90hasPressed*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90419090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90419090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90419090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90419090initFields*(this: GD0SpecialAnimationConditionGDNodes9041);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90hasPressed := FALSE;
END GD0SpecialAnimationConditionGDNodes90419090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90419090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9041;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9041 := l90jouter;
    GameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90419090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90419090anew;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9041Desc) m90processEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
END m90processEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9041Desc) m90processReleasedEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
END m90processReleasedEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9041Desc) m90process9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
BEGIN
END m90process9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9041Desc) m90processReleased9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
BEGIN
END m90processReleased9029090pOO90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_42 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_42 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9042* = POINTER TO GD0SpecialAnimationConditionGDNodes9042Desc;
  GD0SpecialAnimationConditionGDNodes9042Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9042*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9019999992*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90429090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90429090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90429090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90429090initFields*(this: GD0SpecialAnimationConditionGDNodes9042);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9019999992 := jr90str("Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90429090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90429090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9042;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9042 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90429090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90429090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9042Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90ShipGDGameLayer: Object;
    l90Ship: Object;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90429090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jm90size9009090h9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    
                    
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90ShipGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90Ship := jgetf90gdObject9090cGDGameLayer(l90ShipGDGameLayer);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (jm90getXP9009090h9090cGDGameLayer(l90ShipGDGameLayer) &lt; (jm90SceneWindowWidth9009090h9090cGDUtil(this.f90gdUtil) - 50)) THEN
                            RETURN TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90429090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_42__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9042Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90429090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90429090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9042Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N177407: Object;
    jexc90N177407: Object;
    jtbrk90N177407: BOOLEAN;
    jtcont90N177407: BOOLEAN;
  PROCEDURE jtry90N177407();
  BEGIN
                        IF TRUE THEN
                            jr90throw(RuntimeException9090new9009090h());
                            IF jr90exc # NIL THEN RETURN END;
                        END;
  END jtry90N177407;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90429090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N177407 := FALSE; jtcont90N177407 := FALSE; jres90N177407 := NIL;
                    jtry90N177407(); jres90N177407 := jr90takeExc();
                    IF jres90N177407 # NIL THEN
                        jexc90N177407 := jr90excObj(jres90N177407);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N177407) THEN
                            l90e := jexc90N177407;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9019999992), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N177407);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_42__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9042Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90429090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_42__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9042Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_43 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_43 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9043* = POINTER TO GD0SpecialAnimationConditionGDNodes9043Desc;
  GD0SpecialAnimationConditionGDNodes9043Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9043*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9020035*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90439090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90439090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90439090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90439090initFields*(this: GD0SpecialAnimationConditionGDNodes9043);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020035 := jr90str("Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90439090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90439090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9043;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9043 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90439090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90439090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9043Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90439090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, this.f90CONDITION90AS90STRING9020035, this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90inputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), Canvas9090sget90KEY90NUM0(), GD0SpecialAnimationConditionGDNodes90449090anew(this.jself));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90size := jgetf90MAX9090cInputFactory(InputFactory9090s90getInstance9009090h());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; l90size) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90index # Canvas9090sget90KEY90NUM0()) THEN
                            jr90asetObjArray(jgetf90unmappedInputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), l90index, GD0SpecialAnimationConditionGDNodes90459090anew(this.jself));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200359090cGDGameGlobals(this.f90gameGlobals), GDNode9090new9019090hI(20035));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_43__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9043Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90439090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90439090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9043Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N180100: Object;
    jexc90N180100: Object;
    jtbrk90N180100: BOOLEAN;
    jtcont90N180100: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N180100();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90439090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N180100;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90439090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N180100 := FALSE; jtcont90N180100 := FALSE; jres90N180100 := NIL;
                    jtry90N180100(); jres90N180100 := jr90takeExc();
                    IF jres90N180100 # NIL THEN
                        jexc90N180100 := jr90excObj(jres90N180100);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N180100) THEN
                            l90e := jexc90N180100;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020035), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N180100);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_43__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9043Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90439090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_43__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9043Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_44 extends GDRGameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_44 GD0SpecialAnimationConditionGDNodes_43 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9044* = POINTER TO GD0SpecialAnimationConditionGDNodes9044Desc;
  GD0SpecialAnimationConditionGDNodes9044Desc* = RECORD (GDRGameInputProcessorDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9044*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90hasPressed*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90449090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90449090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90449090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90449090initFields*(this: GD0SpecialAnimationConditionGDNodes9044);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90hasPressed := FALSE;
END GD0SpecialAnimationConditionGDNodes90449090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90449090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9044;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9044 := l90jouter;
    GDRGameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90449090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90449090anew;
(*jparams GD0SpecialAnimationConditionGDNodes_44__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9044Desc) m90processEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
                            jm90processEvent9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90gameKeyEvent);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
END m90processEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_44__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9044Desc) m90processReleasedEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
                            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90processReleasedEvent9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90gameKeyEvent);
                            IF jr90exc # NIL THEN RETURN END;
END m90processReleasedEvent9029090pOO90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_45 extends GameInputProcessor*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>(*jouter GD0SpecialAnimationConditionGDNodes_45 GD0SpecialAnimationConditionGDNodes_43 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9045* = POINTER TO GD0SpecialAnimationConditionGDNodes9045Desc;
  GD0SpecialAnimationConditionGDNodes9045Desc* = RECORD (GameInputProcessorDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9045*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90hasPressed*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90459090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90459090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90459090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90459090initFields*(this: GD0SpecialAnimationConditionGDNodes9045);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90hasPressed := FALSE;
END GD0SpecialAnimationConditionGDNodes90459090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90459090anew*(l90jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9045;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9045 := l90jouter;
    GameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90459090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90459090anew;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9045Desc) m90processEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
END m90processEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9045Desc) m90processReleasedEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
END m90processReleasedEvent9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9045Desc) m90process9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
BEGIN
END m90process9029090pOO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9045Desc) m90processReleased9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
BEGIN
END m90processReleased9029090pOO90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_46 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_46 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9046* = POINTER TO GD0SpecialAnimationConditionGDNodes9046Desc;
  GD0SpecialAnimationConditionGDNodes9046Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9046*: Object;
    f90groupLayerManagerListener*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9020054*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90469090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90469090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90469090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90469090initFields*(this: GD0SpecialAnimationConditionGDNodes9046);
BEGIN
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020054 := jr90str("Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90469090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90469090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9046;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9046 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90469090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90469090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9046Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90469090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := GD0SpecialAnimationConditionGDNodes90469090u90processC9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90469090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_46__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9046Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90469090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90469090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9046Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N181400: Object;
    jexc90N181400: Object;
    jtbrk90N181400: BOOLEAN;
    jtcont90N181400: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N181400();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90469090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N181400;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90469090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N181400 := FALSE; jtcont90N181400 := FALSE; jres90N181400 := NIL;
                    jtry90N181400(); jres90N181400 := jr90takeExc();
                    IF jres90N181400 # NIL THEN
                        jexc90N181400 := jr90excObj(jres90N181400);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N181400) THEN
                            l90e := jexc90N181400;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020054), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N181400);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9046Desc) m90processC9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
BEGIN
                    l90size := jm90getGroupSize9019090hO9090cGroupLayerManagerListener(this.f90groupLayerManagerListener, jgetf90BulletGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90size &lt; 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90processC9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_46__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9046Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90469090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_46__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9046Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_47 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_47 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9047* = POINTER TO GD0SpecialAnimationConditionGDNodes9047Desc;
  GD0SpecialAnimationConditionGDNodes9047Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9047*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90201499*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90479090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90479090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90479090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90479090initFields*(this: GD0SpecialAnimationConditionGDNodes9047);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>    this.f90CONDITION90AS90STRING90201499 := jr90str("Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90479090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90479090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9047;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9047 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90479090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90479090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9047Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90EnemySize3: INTEGER;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
    l90EnemyIndex3: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90479090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemySize3 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemyIndex3 := 0;
                    WHILE (l90EnemyIndex3 &lt; l90EnemySize3) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList := (jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90EnemyIndex3)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := 0;
                        WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := 0;
                            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                    IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90201499, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                        IF jr90exc # NIL THEN RETURN FALSE END;
                                        RETURN l90result;
                                    END;
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 9, l90gameLayer2);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 25, l90gameLayer);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    l90result := TRUE;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                    l90index := l90index - 1;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90index := l90index + 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                                l90index2 := l90index2 - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index2 := l90index2 + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90EnemyIndex3 := l90EnemyIndex3 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90479090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9047Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90EnemySize3: INTEGER;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
    l90EnemyIndex3: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90479090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemySize3 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemyIndex3 := 0;
                    WHILE (l90EnemyIndex3 &lt; l90EnemySize3) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList := (jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90EnemyIndex3)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90201499, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 9, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 25, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90EnemyIndex3 := l90EnemyIndex3 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>                    GD0SpecialAnimationConditionGDNodes90479090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_47__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9047Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90479090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90479090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9047Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90BulletGDGameLayerList: Object;
    l90BulletGDGameLayer: Object;
    l90Bullet: Object;
    l90sizeG25: INTEGER;
    l90EnemyGDGameLayerList25: Object;
    l90EnemyGDGameLayer25: Object;
    l90Enemy25: Object;
    l90indexG25: INTEGER;
    l90e: Object;
    jres90N185152: Object;
    jexc90N185152: Object;
    jtbrk90N185152: BOOLEAN;
    jtcont90N185152: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N185152();
  BEGIN
                        l90BulletGDGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BulletGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BulletGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Bullet := jcast90GD0GDObjectsFactory90Bullet(jgetf90gdObject9090cGDGameLayer(l90BulletGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        l90sizeG25 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                        IF jr90exc # NIL THEN RETURN END;
                        l90indexG25 := 0;
                        WHILE (l90indexG25 &lt; l90sizeG25) DO
                            IF jr90exc # NIL THEN RETURN END;
                            l90EnemyGDGameLayerList25 := jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90indexG25));
                            IF jr90exc # NIL THEN RETURN END;
                            IF (jm90size9009090h9090cBasicArrayList(l90EnemyGDGameLayerList25) = 0) THEN
                                jretv := FALSE; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90EnemyGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90EnemyGDGameLayerList25, 0));
                            IF jr90exc # NIL THEN RETURN END;
                            l90Enemy25 := jcast90GD0GDObjectsFactory90Enemy(jgetf90gdObject9090cGDGameLayer(l90EnemyGDGameLayer25));
                            IF jr90exc # NIL THEN RETURN END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90EnemyGDGameLayer25), l90EnemyGDGameLayer25, l90BulletGDGameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90EnemyGDGameLayer25) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90201499, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN END;
                                    jretv := l90result; jret := TRUE; RETURN;
                                END;
                                IF jr90exc # NIL THEN RETURN END;
                                l90gameLayerArray.a[9] := l90BulletGDGameLayer;
                                l90gameLayerArray.a[25] := l90EnemyGDGameLayer25;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90indexG25 := l90indexG25 + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N185152;
BEGIN
                    l90result := FALSE;
                    jtbrk90N185152 := FALSE; jtcont90N185152 := FALSE; jres90N185152 := NIL;
                    jtry90N185152(); jres90N185152 := jr90takeExc();
                    IF jres90N185152 # NIL THEN
                        jexc90N185152 := jr90excObj(jres90N185152);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N185152) THEN
                            l90e := jexc90N185152;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90201499), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N185152);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_47__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9047Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90479090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_47__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9047Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_48 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_48 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9048* = POINTER TO GD0SpecialAnimationConditionGDNodes9048Desc;
  GD0SpecialAnimationConditionGDNodes9048Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9048*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9020263*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90489090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90489090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90489090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90489090initFields*(this: GD0SpecialAnimationConditionGDNodes9048);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020263 := jr90str("Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90489090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90489090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9048;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9048 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90489090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90489090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9048Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90489090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index2 := 0;
                    WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020263, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 9, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 41, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                            l90index2 := l90index2 - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := l90index2 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90489090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9048Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90489090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020263, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                RETURN l90result;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 9, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 41, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                            l90index := l90index - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90489090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_48__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9048Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90489090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90489090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9048Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90BulletGDGameLayerList: Object;
    l90BulletGDGameLayer: Object;
    l90Bullet: Object;
    l90BombGDGameLayerList: Object;
    l90BombGDGameLayer25: Object;
    l90Bomb25: Object;
    l90e: Object;
    jres90N1899245: Object;
    jexc90N1899245: Object;
    jtbrk90N1899245: BOOLEAN;
    jtcont90N1899245: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1899245();
  BEGIN
                        l90BulletGDGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BulletGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BulletGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Bullet := jcast90GD0GDObjectsFactory90Bullet(jgetf90gdObject9090cGDGameLayer(l90BulletGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        l90BombGDGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BombGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BombGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BombGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Bomb25 := jcast90Bomb(jgetf90gdObject9090cGDGameLayer(l90BombGDGameLayer25));
                        IF jr90exc # NIL THEN RETURN END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90BombGDGameLayer25), l90BombGDGameLayer25, l90BulletGDGameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90BombGDGameLayer25) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020263, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN END;
                                jretv := l90result; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90gameLayerArray.a[9] := l90BulletGDGameLayer;
                            l90gameLayerArray.a[41] := l90BombGDGameLayer25;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1899245;
BEGIN
                    l90result := FALSE;
                    jtbrk90N1899245 := FALSE; jtcont90N1899245 := FALSE; jres90N1899245 := NIL;
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>                    jtry90N1899245(); jres90N1899245 := jr90takeExc();
                    IF jres90N1899245 # NIL THEN
                        jexc90N1899245 := jr90excObj(jres90N1899245);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1899245) THEN
                            l90e := jexc90N1899245;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020263), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1899245);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_48__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9048Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90489090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_48__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9048Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_49 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_49 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes90499* = POINTER TO GD0SpecialAnimationConditionGDNodes90499Desc;
  GD0SpecialAnimationConditionGDNodes90499Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes90499*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90203599*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes904999090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes904999090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes904999090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes904999090initFields*(this: GD0SpecialAnimationConditionGDNodes90499);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90203599 := jr90str("Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes904999090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes904999090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes90499;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes90499 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes904999090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes904999090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90499Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes904999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index2 := 0;
                    WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90203599, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 9, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 44, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                            l90index2 := l90index2 - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := l90index2 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes904999090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90499Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes904999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90203599, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>                                IF jr90exc # NIL THEN RETURN FALSE END;
                                RETURN l90result;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 9, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 44, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                            l90index := l90index - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes904999090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_49__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90499Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes904999090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes904999090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90499Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90BulletGDGameLayerList: Object;
    l90BulletGDGameLayer: Object;
    l90Bullet: Object;
    l90BaseGDGameLayerList: Object;
    l90BaseGDGameLayer25: Object;
    l90Base25: Object;
    l90e: Object;
    jres90N19931992: Object;
    jexc90N19931992: Object;
    jtbrk90N19931992: BOOLEAN;
    jtcont90N19931992: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N19931992();
  BEGIN
                        l90BulletGDGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BulletGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BulletGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Bullet := jcast90GD0GDObjectsFactory90Bullet(jgetf90gdObject9090cGDGameLayer(l90BulletGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        l90BaseGDGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BaseGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BaseGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BaseGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Base25 := jcast90Base(jgetf90gdObject9090cGDGameLayer(l90BaseGDGameLayer25));
                        IF jr90exc # NIL THEN RETURN END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90BaseGDGameLayer25), l90BaseGDGameLayer25, l90BulletGDGameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90BaseGDGameLayer25) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90203599, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN END;
                                jretv := l90result; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90gameLayerArray.a[9] := l90BulletGDGameLayer;
                            l90gameLayerArray.a[44] := l90BaseGDGameLayer25;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N19931992;
BEGIN
                    l90result := FALSE;
                    jtbrk90N19931992 := FALSE; jtcont90N19931992 := FALSE; jres90N19931992 := NIL;
                    jtry90N19931992(); jres90N19931992 := jr90takeExc();
                    IF jres90N19931992 # NIL THEN
                        jexc90N19931992 := jr90excObj(jres90N19931992);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N19931992) THEN
                            l90e := jexc90N19931992;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90203599), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N19931992);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_49__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90499Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes904999090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_49__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90499Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_50 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_50 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9050* = POINTER TO GD0SpecialAnimationConditionGDNodes9050Desc;
  GD0SpecialAnimationConditionGDNodes9050Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9050*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9020460*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90509090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90509090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90509090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90509090initFields*(this: GD0SpecialAnimationConditionGDNodes9050);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020460 := jr90str("Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90509090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90509090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9050;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9050 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90509090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90509090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9050Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90509090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90509090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_50__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9050Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90509090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90509090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9050Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90BulletGDGameLayer: Object;
    l90Bullet: Object;
    l90e: Object;
    jres90N1995176: Object;
    jexc90N1995176: Object;
    jtbrk90N1995176: BOOLEAN;
    jtcont90N1995176: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1995176();
  BEGIN
                        l90BulletGDGameLayer := l90gameLayerArray.a[9];
                        l90Bullet := jcast90GD0GDObjectsFactory90Bullet(jgetf90gdObject9090cGDGameLayer(l90BulletGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90getYP9009090h9090cGDGameLayer(l90BulletGDGameLayer) &lt; (-jm90Height9019090hN9090cGD0GDObjectsFactory90Bullet(l90Bullet, NIL))) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1995176;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90509090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1995176 := FALSE; jtcont90N1995176 := FALSE; jres90N1995176 := NIL;
                    jtry90N1995176(); jres90N1995176 := jr90takeExc();
                    IF jres90N1995176 # NIL THEN
                        jexc90N1995176 := jr90excObj(jres90N1995176);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1995176) THEN
                            l90e := jexc90N1995176;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020460), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1995176);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_50__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9050Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90509090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_50__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9050Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_51 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_51 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9051* = POINTER TO GD0SpecialAnimationConditionGDNodes9051Desc;
  GD0SpecialAnimationConditionGDNodes9051Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9051*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9020548*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90519090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90519090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90519090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90519090initFields*(this: GD0SpecialAnimationConditionGDNodes9051);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020548 := jr90str("Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90519090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90519090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9051;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9051 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90519090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90519090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9051Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90519090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90519090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_51__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9051Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90519090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90519090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9051Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90BombGDGameLayer: Object;
    l90Bomb: Object;
    l90e: Object;
    jres90N1996607: Object;
    jexc90N1996607: Object;
    jtbrk90N1996607: BOOLEAN;
    jtcont90N1996607: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1996607();
  BEGIN
                        l90BombGDGameLayer := l90gameLayerArray.a[16];
                        l90Bomb := jcast90Bomb(jgetf90gdObject9090cGDGameLayer(l90BombGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90getYP9009090h9090cGDGameLayer(l90BombGDGameLayer) &gt; jm90SceneWindowHeight9009090h9090cGDUtil(this.f90gdUtil)) THEN
                            jretv := TRUE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N1996607;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90519090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N1996607 := FALSE; jtcont90N1996607 := FALSE; jres90N1996607 := NIL;
                    jtry90N1996607(); jres90N1996607 := jr90takeExc();
                    IF jres90N1996607 # NIL THEN
                        jexc90N1996607 := jr90excObj(jres90N1996607);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1996607) THEN
                            l90e := jexc90N1996607;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020548), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1996607);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_51__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9051Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90519090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_51__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9051Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_52 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_52 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9052* = POINTER TO GD0SpecialAnimationConditionGDNodes9052Desc;
  GD0SpecialAnimationConditionGDNodes9052Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9052*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9020608*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90529090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90529090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90529090clinit;
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>PROCEDURE GD0SpecialAnimationConditionGDNodes90529090initFields*(this: GD0SpecialAnimationConditionGDNodes9052);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020608 := jr90str("Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90529090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90529090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9052;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9052 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90529090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90529090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9052Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90529090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index2 := 0;
                    WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020608, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 16, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 44, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                            l90index2 := l90index2 - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := l90index2 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90529090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9052Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90529090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020608, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                RETURN l90result;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 16, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 44, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                            l90index := l90index - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90529090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_52__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9052Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90529090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90529090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9052Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90BombGDGameLayerList: Object;
    l90BombGDGameLayer: Object;
    l90Bomb: Object;
    l90BaseGDGameLayerList: Object;
    l90BaseGDGameLayer25: Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>    l90Base25: Object;
    l90e: Object;
    jres90N2000099: Object;
    jexc90N2000099: Object;
    jtbrk90N2000099: BOOLEAN;
    jtcont90N2000099: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N2000099();
  BEGIN
                        l90BombGDGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BombGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BombGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BombGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Bomb := jcast90Bomb(jgetf90gdObject9090cGDGameLayer(l90BombGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        l90BaseGDGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BaseGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BaseGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BaseGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Base25 := jcast90Base(jgetf90gdObject9090cGDGameLayer(l90BaseGDGameLayer25));
                        IF jr90exc # NIL THEN RETURN END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90BaseGDGameLayer25), l90BaseGDGameLayer25, l90BombGDGameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90BaseGDGameLayer25) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020608, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN END;
                                jretv := l90result; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90gameLayerArray.a[16] := l90BombGDGameLayer;
                            l90gameLayerArray.a[44] := l90BaseGDGameLayer25;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N2000099;
BEGIN
                    l90result := FALSE;
                    jtbrk90N2000099 := FALSE; jtcont90N2000099 := FALSE; jres90N2000099 := NIL;
                    jtry90N2000099(); jres90N2000099 := jr90takeExc();
                    IF jres90N2000099 # NIL THEN
                        jexc90N2000099 := jr90excObj(jres90N2000099);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N2000099) THEN
                            l90e := jexc90N2000099;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020608), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N2000099);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_52__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9052Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90529090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_52__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9052Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_53 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_53 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9053* = POINTER TO GD0SpecialAnimationConditionGDNodes9053Desc;
  GD0SpecialAnimationConditionGDNodes9053Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9053*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90resources*: Object;
    f90EVENT90AS90STRING9020722*: Object;
    f90CONDITION90AS90STRING9020727*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90539090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90539090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90539090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90539090initFields*(this: GD0SpecialAnimationConditionGDNodes9053);
BEGIN
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD0SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020722 := jr90str("Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020727 := jr90str("Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90539090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90539090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9053;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9053 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90539090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90539090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9053Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90539090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90setget(jgetf90delay9090cTimeDelayHelper(jgetf90UFOTimerTimeDelayHelper9090cGD0SpecialAnimationGlobals(this.f90globals)), ((1000 * 15)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isTime9019090hJ9090cTimeDelayHelper(jgetf90UFOTimerTimeDelayHelper9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90startTime9090cGameTickTimeDelayHelper(this.f90gameTickTimeDelayHelper)) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_53__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9053Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90539090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90539090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9053Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N202226: Object;
    jexc90N202226: Object;
    jtbrk90N202226: BOOLEAN;
    jtcont90N202226: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N202226();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90539090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N202226;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90539090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N202226 := FALSE; jtcont90N202226 := FALSE; jres90N202226 := NIL;
                    jtry90N202226(); jres90N202226 := jr90takeExc();
                    IF jres90N202226 # NIL THEN
                        jexc90N202226 := jr90excObj(jres90N202226);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N202226) THEN
                            l90e := jexc90N202226;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020727), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N202226);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_53__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9053Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90539090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_53__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9053Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_54 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_54 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9054* = POINTER TO GD0SpecialAnimationConditionGDNodes9054Desc;
  GD0SpecialAnimationConditionGDNodes9054Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9054*: Object;
    f90groupLayerManagerListener*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90207499*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90549090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90549090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90549090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90549090initFields*(this: GD0SpecialAnimationConditionGDNodes9054);
BEGIN
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90207499 := jr90str("Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90549090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90549090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9054;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9054 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90549090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90549090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9054Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90549090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := GD0SpecialAnimationConditionGDNodes90549090u90processC9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90549090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_54__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9054Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90549090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90549090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9054Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N203526: Object;
    jexc90N203526: Object;
    jtbrk90N203526: BOOLEAN;
    jtcont90N203526: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N203526();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90549090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N203526;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90549090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N203526 := FALSE; jtcont90N203526 := FALSE; jres90N203526 := NIL;
                    jtry90N203526(); jres90N203526 := jr90takeExc();
                    IF jres90N203526 # NIL THEN
                        jexc90N203526 := jr90excObj(jres90N203526);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N203526) THEN
                            l90e := jexc90N203526;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90207499), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N203526);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9054Desc) m90processC9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
BEGIN
                    l90size := jm90getGroupSize9019090hO9090cGroupLayerManagerListener(this.f90groupLayerManagerListener, jgetf90UFOGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90size &lt; 1) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90processC9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_54__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9054Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90549090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_54__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9054Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_55 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_55 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9055* = POINTER TO GD0SpecialAnimationConditionGDNodes9055Desc;
  GD0SpecialAnimationConditionGDNodes9055Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9055*: Object;
    f90CONDITION90AS90STRING9020833*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90559090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90559090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90559090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90559090initFields*(this: GD0SpecialAnimationConditionGDNodes9055);
BEGIN
    this.f90CONDITION90AS90STRING9020833 := jr90str("Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90559090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90559090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9055;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9055 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90559090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90559090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9055Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90559090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_55__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9055Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90559090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90559090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9055Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N204760: Object;
    jexc90N204760: Object;
    jtbrk90N204760: BOOLEAN;
    jtcont90N204760: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>  PROCEDURE jtry90N204760();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90559090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N204760;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90559090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N204760 := FALSE; jtcont90N204760 := FALSE; jres90N204760 := NIL;
                    jtry90N204760(); jres90N204760 := jr90takeExc();
                    IF jres90N204760 # NIL THEN
                        jexc90N204760 := jr90excObj(jres90N204760);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N204760) THEN
                            l90e := jexc90N204760;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020833), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N204760);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_55__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9055Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90559090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_55__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9055Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_56 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_56 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9056* = POINTER TO GD0SpecialAnimationConditionGDNodes9056Desc;
  GD0SpecialAnimationConditionGDNodes9056Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9056*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9020882*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90569090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90569090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90569090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90569090initFields*(this: GD0SpecialAnimationConditionGDNodes9056);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9020882 := jr90str("Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90569090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90569090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9056;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9056 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90569090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90569090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9056Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90569090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index2 := 0;
                    WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020882, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 15, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 34, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                            l90index2 := l90index2 - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := l90index2 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90569090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9056Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90569090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020882, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                RETURN l90result;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 15, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 34, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                            l90index := l90index - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90569090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_56__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9056Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90569090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90569090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9056Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90BulletGDGameLayerList: Object;
    l90BulletGDGameLayer25: Object;
    l90Bullet25: Object;
    l90UFOGDGameLayerList: Object;
    l90UFOGDGameLayer: Object;
    l90UFO: Object;
    l90e: Object;
    jres90N2079982: Object;
    jexc90N2079982: Object;
    jtbrk90N2079982: BOOLEAN;
    jtcont90N2079982: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N2079982();
  BEGIN
                        l90BulletGDGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BulletGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BulletGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Bullet25 := jcast90GD0GDObjectsFactory90Bullet(jgetf90gdObject9090cGDGameLayer(l90BulletGDGameLayer25));
                        IF jr90exc # NIL THEN RETURN END;
                        l90UFOGDGameLayerList := jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90UFOGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90UFOGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90UFOGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90UFO := jcast90UFO(jgetf90gdObject9090cGDGameLayer(l90UFOGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90BulletGDGameLayer25), l90BulletGDGameLayer25, l90UFOGDGameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90BulletGDGameLayer25) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING9020882, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN END;
                                jretv := l90result; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90gameLayerArray.a[15] := l90UFOGDGameLayer;
                            l90gameLayerArray.a[34] := l90BulletGDGameLayer25;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N2079982;
BEGIN
                    l90result := FALSE;
                    jtbrk90N2079982 := FALSE; jtcont90N2079982 := FALSE; jres90N2079982 := NIL;
                    jtry90N2079982(); jres90N2079982 := jr90takeExc();
                    IF jres90N2079982 # NIL THEN
                        jexc90N2079982 := jr90excObj(jres90N2079982);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N2079982) THEN
                            l90e := jexc90N2079982;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9020882), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N2079982);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_56__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9056Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90569090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_56__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9056Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_57 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_57 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9057* = POINTER TO GD0SpecialAnimationConditionGDNodes9057Desc;
  GD0SpecialAnimationConditionGDNodes9057Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9057*: Object;
    f90groupLayerManagerListener*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90210199*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90579090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90579090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90579090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90579090initFields*(this: GD0SpecialAnimationConditionGDNodes9057);
BEGIN
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90210199 := jr90str("Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90579090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90579090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9057;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9057 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90579090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90579090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9057Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90579090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := GD0SpecialAnimationConditionGDNodes90579090u90processC9009090h(this.jself);
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90579090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_57__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9057Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90579090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90579090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9057Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N210007: Object;
    jexc90N210007: Object;
    jtbrk90N210007: BOOLEAN;
    jtcont90N210007: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N210007();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes90579090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N210007;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90579090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N210007 := FALSE; jtcont90N210007 := FALSE; jres90N210007 := NIL;
                    jtry90N210007(); jres90N210007 := jr90takeExc();
                    IF jres90N210007 # NIL THEN
                        jexc90N210007 := jr90excObj(jres90N210007);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N210007) THEN
                            l90e := jexc90N210007;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90210199), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N210007);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9057Desc) m90processC9009090p90rZ*(): BOOLEAN;
  VAR
    l90size: INTEGER;
BEGIN
                    l90size := jm90getGroupSize9019090hO9090cGroupLayerManagerListener(this.f90groupLayerManagerListener, jgetf90EnemyGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90size = 0) THEN
                        RETURN TRUE;
                    ELSE
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90processC9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_57__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9057Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90579090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_57__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9057Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_58 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_58 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9058* = POINTER TO GD0SpecialAnimationConditionGDNodes9058Desc;
  GD0SpecialAnimationConditionGDNodes9058Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9058*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING9021177*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90589090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90589090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90589090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90589090initFields*(this: GD0SpecialAnimationConditionGDNodes9058);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9021177 := jr90str("Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90589090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90589090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9058;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9058 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90589090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90589090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90589090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902117999090cGDGameGlobals(this.f90gameGlobals))) THEN
                        l90result := TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90589090u90processSub9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN l90result;
                    END;
                    IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902119989090cGDGameGlobals(this.f90gameGlobals))) THEN
                        l90result := TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90result THEN
                        GD0SpecialAnimationConditionGDNodes90589090u90processSub9009090h(this.jself);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN l90result;
                    END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90589090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902117999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                        GD0SpecialAnimationConditionGDNodes90589090u90processMotionSub9029090hOO(this.jself, l90motionGestureEvent, l90lastMotionGestureInput);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902119989090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                        GD0SpecialAnimationConditionGDNodes90589090u90processMotionSub9029090hOO(this.jself, l90motionGestureEvent, l90lastMotionGestureInput);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90589090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902117999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                        GD0SpecialAnimationConditionGDNodes90589090u90processArraySub9019090hAO(this.jself, l90gameLayerArray);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902119989090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                        GD0SpecialAnimationConditionGDNodes90589090u90processArraySub9019090hAO(this.jself, l90gameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90processSub9009090p90rV*();
BEGIN
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212249090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN END;
END m90processSub9009090p90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90processMotionSub9029090pOO90rV*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object);
BEGIN
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212249090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN END;
END m90processMotionSub9029090pOO90rV;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90processArraySub9019090pAO90rV*(l90gameLayerArray: JObjArray);
BEGIN
                    jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212249090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN END;
END m90processArraySub9019090pAO90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90589090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9058Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_59 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_59 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes90599* = POINTER TO GD0SpecialAnimationConditionGDNodes90599Desc;
  GD0SpecialAnimationConditionGDNodes90599Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes90599*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90211799*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes905999090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes905999090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes905999090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes905999090initFields*(this: GD0SpecialAnimationConditionGDNodes90599);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90211799 := jr90str("Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes905999090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes905999090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes90599;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes90599 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes905999090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes905999090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90599Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90EnemySize3: INTEGER;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
    l90EnemyIndex3: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes905999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemySize3 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemyIndex3 := 0;
                    WHILE (l90EnemyIndex3 &lt; l90EnemySize3) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList := (jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90EnemyIndex3)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := 0;
                        WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := 0;
                            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                    IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90211799, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                        IF jr90exc # NIL THEN RETURN FALSE END;
                                        RETURN l90result;
                                    END;
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 7, l90gameLayer2);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 25, l90gameLayer);
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    l90result := TRUE;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                    l90index := l90index - 1;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90index := l90index + 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                                l90index2 := l90index2 - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index2 := l90index2 + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90EnemyIndex3 := l90EnemyIndex3 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes905999090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90599Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90EnemySize3: INTEGER;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
    l90EnemyIndex3: INTEGER;
BEGIN
                    GD0SpecialAnimationConditionGDNodes905999090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemySize3 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90EnemyIndex3 := 0;
                    WHILE (l90EnemyIndex3 &lt; l90EnemySize3) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gdGameLayerList := (jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90EnemyIndex3)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90211799, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 7, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 25, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90EnemyIndex3 := l90EnemyIndex3 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes905999090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_59__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90599Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes905999090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes905999090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90599Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90ShipGDGameLayerList: Object;
    l90ShipGDGameLayer: Object;
    l90Ship90j1: Object;
    l90sizeG25: INTEGER;
    l90EnemyGDGameLayerList25: Object;
    l90EnemyGDGameLayer25: Object;
    l90Enemy25: Object;
    l90indexG25: INTEGER;
    l90e: Object;
    jres90N2159985: Object;
    jexc90N2159985: Object;
    jtbrk90N2159985: BOOLEAN;
    jtcont90N2159985: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N2159985();
  BEGIN
                        l90ShipGDGameLayerList := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90ShipGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90ShipGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90ShipGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Ship90j1 := jcast90Ship(jgetf90gdObject9090cGDGameLayer(l90ShipGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        l90sizeG25 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
                        IF jr90exc # NIL THEN RETURN END;
                        l90indexG25 := 0;
                        WHILE (l90indexG25 &lt; l90sizeG25) DO
                            IF jr90exc # NIL THEN RETURN END;
                            l90EnemyGDGameLayerList25 := jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90indexG25));
                            IF jr90exc # NIL THEN RETURN END;
                            IF (jm90size9009090h9090cBasicArrayList(l90EnemyGDGameLayerList25) = 0) THEN
                                jretv := FALSE; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90EnemyGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90EnemyGDGameLayerList25, 0));
                            IF jr90exc # NIL THEN RETURN END;
                            l90Enemy25 := jcast90GD0GDObjectsFactory90Enemy(jgetf90gdObject9090cGDGameLayer(l90EnemyGDGameLayer25));
                            IF jr90exc # NIL THEN RETURN END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90EnemyGDGameLayer25), l90EnemyGDGameLayer25, l90ShipGDGameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90EnemyGDGameLayer25) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90211799, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN END;
                                    jretv := l90result; jret := TRUE; RETURN;
                                END;
                                IF jr90exc # NIL THEN RETURN END;
                                l90gameLayerArray.a[7] := l90ShipGDGameLayer;
                                l90gameLayerArray.a[25] := l90EnemyGDGameLayer25;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90indexG25 := l90indexG25 + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N2159985;
BEGIN
                    l90result := FALSE;
                    jtbrk90N2159985 := FALSE; jtcont90N2159985 := FALSE; jres90N2159985 := NIL;
                    jtry90N2159985(); jres90N2159985 := jr90takeExc();
                    IF jres90N2159985 # NIL THEN
                        jexc90N2159985 := jr90excObj(jres90N2159985);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N2159985) THEN
                            l90e := jexc90N2159985;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90211799), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N2159985);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_59__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90599Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes905999090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_59__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes90599Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
</xsl:text>
</xsl:template>

<xsl:template name="fragment48">
<xsl:text>BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD0SpecialAnimationConditionGDNodes_60 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_60 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes9060* = POINTER TO GD0SpecialAnimationConditionGDNodes9060Desc;
  GD0SpecialAnimationConditionGDNodes9060Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationConditionGDNodes9060*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90211998*: Object;
  END;
VAR
  GD0SpecialAnimationConditionGDNodes90609090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationConditionGDNodes90609090clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes90609090clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes90609090initFields*(this: GD0SpecialAnimationConditionGDNodes9060);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90211998 := jr90str("Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationConditionGDNodes90609090initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes90609090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes9060;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationConditionGDNodes9060 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationConditionGDNodes90609090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationConditionGDNodes90609090anew;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9060Desc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90index2: INTEGER;
    l90initialSize2: INTEGER;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90609090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index2 := 0;
                    WHILE (l90index2 &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize2 := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index2));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := 0;
                        WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                                IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90211998, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                    IF jr90exc # NIL THEN RETURN FALSE END;
                                    RETURN l90result;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 7, l90gameLayer2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 41, l90gameLayer);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90result := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                                l90index := l90index - 1;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90index := l90index + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize2 &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList2)) THEN
                            l90index2 := l90index2 - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index2 := l90index2 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90609090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9060Desc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90gdGameLayerList2: Object;
    l90gdGameLayerList: Object;
    l90gameLayer2: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
    l90gameLayer: Object;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90609090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := FALSE;
                    l90gdGameLayerList2 := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gdGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90gameLayer2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList2, l90index3));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90index := 0;
                    WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90gameLayer2), l90gameLayer2, l90gameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90gameLayer2) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90211998, jr90str(" Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                RETURN l90result;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 1, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 7, l90gameLayer2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 41, l90gameLayer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                            l90index := l90index - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GD0SpecialAnimationConditionGDNodes90609090super90processStatsE9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90result;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_60__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment49">
<xsl:text>PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9060Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes90609090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD0SpecialAnimationConditionGDNodes90609090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9060Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90result: BOOLEAN;
    l90ShipGDGameLayerList: Object;
    l90ShipGDGameLayer: Object;
    l90Ship90j1: Object;
    l90BombGDGameLayerList: Object;
    l90BombGDGameLayer25: Object;
    l90Bomb25: Object;
    l90e: Object;
    jres90N2200994: Object;
    jexc90N2200994: Object;
    jtbrk90N2200994: BOOLEAN;
    jtcont90N2200994: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N2200994();
  BEGIN
                        l90ShipGDGameLayerList := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90ShipGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90ShipGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90ShipGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Ship90j1 := jcast90Ship(jgetf90gdObject9090cGDGameLayer(l90ShipGDGameLayer));
                        IF jr90exc # NIL THEN RETURN END;
                        l90BombGDGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90size9009090h9090cBasicArrayList(l90BombGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90BombGDGameLayer25 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90BombGDGameLayerList, 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90Bomb25 := jcast90Bomb(jgetf90gdObject9090cGDGameLayer(l90BombGDGameLayer25));
                        IF jr90exc # NIL THEN RETURN END;
                        IF jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90BombGDGameLayer25), l90BombGDGameLayer25, l90ShipGDGameLayer) THEN
                            IF jm90isDestroyed9009090h9090cGDGameLayer(l90BombGDGameLayer25) THEN
                                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90CONDITION90AS90STRING90211998, jr90str(" GD Collision not allowed is already destroyed")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                                IF jr90exc # NIL THEN RETURN END;
                                jretv := l90result; jret := TRUE; RETURN;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90gameLayerArray.a[7] := l90ShipGDGameLayer;
                            l90gameLayerArray.a[41] := l90BombGDGameLayer25;
                            l90result := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N2200994;
BEGIN
                    l90result := FALSE;
                    jtbrk90N2200994 := FALSE; jtcont90N2200994 := FALSE; jres90N2200994 := NIL;
                    jtry90N2200994(); jres90N2200994 := jr90takeExc();
                    IF jres90N2200994 # NIL THEN
                        jexc90N2200994 := jr90excObj(jres90N2200994);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N2200994) THEN
                            l90e := jexc90N2200994;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90211998), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N2200994);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN l90result;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_60__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9060Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD0SpecialAnimationConditionGDNodes90609090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD0SpecialAnimationConditionGDNodes_60__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationConditionGDNodes9060Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment50">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationConditionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationConditionGDNodes* = POINTER TO GD1SpecialAnimationConditionGDNodesDesc;
  GD1SpecialAnimationConditionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90touchScreenFactory*: Object;
    f90touchMotionGestureFactory*: Object;
    f90rectangleCollisionUtil*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90groupLayerManagerListener*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdNodes*: Object;
    f90objectStrings*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
  END;
VAR
  GD1SpecialAnimationConditionGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationConditionGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationConditionGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationConditionGDNodes9090clinit(); RETURN GD1SpecialAnimationConditionGDNodes9090sv90instance END GD1SpecialAnimationConditionGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationConditionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationConditionGDNodes9090clinit(); GD1SpecialAnimationConditionGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationConditionGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationConditionGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationConditionGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationConditionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationConditionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationConditionGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes9090initFields*(this: GD1SpecialAnimationConditionGDNodes);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchScreenFactory := TouchScreenFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodes := jm90getOrCreateInstance9019090hI9090cGDNodeUtil(GDNodeUtil9090s90getInstance9009090h(), 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD1SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD1SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationConditionGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationConditionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationConditionGDNodes9090sget90instance(), GD1SpecialAnimationConditionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationConditionGDNodes(GD1SpecialAnimationConditionGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationConditionGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationConditionGDNodes9090init9009090p*(this: GD1SpecialAnimationConditionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90NODE9022255: Object;
    l90NODE90223992: Object;
    l90NODE90224299: Object;
    l90e: Object;
    jres90N10998995: Object;
    jexc90N10998995: Object;
    jtbrk90N10998995: BOOLEAN;
    jtcont90N10998995: BOOLEAN;
  PROCEDURE jtry90N10998995();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE9022255 := GD1SpecialAnimationConditionGDNodes9019090anew(this, 22255);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222559090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22255")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222559090cGDGameGlobals(this.f90gameGlobals), l90NODE9022255);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90223992 := GD1SpecialAnimationConditionGDNodes9029090anew(this, 22392);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902239929090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22392")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902239929090cGDGameGlobals(this.f90gameGlobals), l90NODE90223992);
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90224299 := GD1SpecialAnimationConditionGDNodes9039090anew(this, 22429);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902242999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22429")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902242999090cGDGameGlobals(this.f90gameGlobals), l90NODE90224299);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N10998995;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationConditionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N10998995 := FALSE; jtcont90N10998995 := FALSE; jres90N10998995 := NIL;
        jtry90N10998995(); jres90N10998995 := jr90takeExc();
        IF jres90N10998995 # NIL THEN
            jexc90N10998995 := jr90excObj(jres90N10998995);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N10998995) THEN
                l90e := jexc90N10998995;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N10998995);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationConditionGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationConditionGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes;
BEGIN
    GD1SpecialAnimationConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationConditionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationConditionGDNodes9090new9009090p;

(*jclass GD1SpecialAnimationConditionGDNodes_1 extends GDNode*)
(*jouter GD1SpecialAnimationConditionGDNodes_1 GD1SpecialAnimationConditionGDNodes inner*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment51">
<xsl:text>TYPE
  GD1SpecialAnimationConditionGDNodes901* = POINTER TO GD1SpecialAnimationConditionGDNodes901Desc;
  GD1SpecialAnimationConditionGDNodes901Desc* = RECORD (GDNodeDesc)
    f90jouter90GD1SpecialAnimationConditionGDNodes901*: Object;
    f90gameGlobalsFactory*: Object;
    f90CONDITION90AS90STRING9022255*: Object;
  END;
VAR
  GD1SpecialAnimationConditionGDNodes9019090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationConditionGDNodes9019090clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes9019090clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes9019090initFields*(this: GD1SpecialAnimationConditionGDNodes901);
BEGIN
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING9022255 := jr90str("Condition nodeId=N87791 - 22255 type=DepartScene parameters=,");
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationConditionGDNodes9019090initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes9019090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationConditionGDNodes901 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationConditionGDNodes9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationConditionGDNodes9019090anew;
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes901Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9019090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jgetf90newCanvas9090cGameGlobalsFactory(this.f90gameGlobalsFactory) THEN
                        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, this.f90CONDITION90AS90STRING9022255, this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN FALSE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes901Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9019090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD1SpecialAnimationConditionGDNodes9019090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes901Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N110604: Object;
    jexc90N110604: Object;
    jtbrk90N110604: BOOLEAN;
    jtcont90N110604: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N110604();
  BEGIN
                        jretv := GD1SpecialAnimationConditionGDNodes9019090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N110604;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9019090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N110604 := FALSE; jtcont90N110604 := FALSE; jres90N110604 := NIL;
                    jtry90N110604(); jres90N110604 := jr90takeExc();
                    IF jres90N110604 # NIL THEN
                        jexc90N110604 := jr90excObj(jres90N110604);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N110604) THEN
                            l90e := jexc90N110604;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING9022255), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N110604);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_1__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes901Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD1SpecialAnimationConditionGDNodes9019090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD1SpecialAnimationConditionGDNodes_1__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes901Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD1SpecialAnimationConditionGDNodes_2 extends GDNode*)
(*jouter GD1SpecialAnimationConditionGDNodes_2 GD1SpecialAnimationConditionGDNodes inner*)
TYPE
  GD1SpecialAnimationConditionGDNodes902* = POINTER TO GD1SpecialAnimationConditionGDNodes902Desc;
  GD1SpecialAnimationConditionGDNodes902Desc* = RECORD (GDNodeDesc)
    f90jouter90GD1SpecialAnimationConditionGDNodes902*: Object;
    f90touchMotionGestureFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90223992*: Object;
    f90released*: BOOLEAN;
  END;
VAR
  GD1SpecialAnimationConditionGDNodes9029090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationConditionGDNodes9029090clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes9029090clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes9029090initFields*(this: GD1SpecialAnimationConditionGDNodes902);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90223992 := jr90str("Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,");
    IF jr90exc # NIL THEN RETURN END;
    this.f90released := TRUE;
END GD1SpecialAnimationConditionGDNodes9029090initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes9029090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationConditionGDNodes902 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationConditionGDNodes9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationConditionGDNodes9029090anew;
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes902Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9029090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes902Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9029090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent) = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                        this.f90released := TRUE;
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent) = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                        this.f90released := FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF this.f90released THEN
                        RETURN FALSE;
                    END;
                    jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes902Desc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9029090u90processReleasedStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes902Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment52">
<xsl:text>  VAR
    l90e: Object;
    jres90N1122799: Object;
    jexc90N1122799: Object;
    jtbrk90N1122799: BOOLEAN;
    jtcont90N1122799: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1122799();
  BEGIN
                        jretv := GD1SpecialAnimationConditionGDNodes9029090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N1122799;
BEGIN
                    jtbrk90N1122799 := FALSE; jtcont90N1122799 := FALSE; jres90N1122799 := NIL;
                    jtry90N1122799(); jres90N1122799 := jr90takeExc();
                    IF jres90N1122799 # NIL THEN
                        jexc90N1122799 := jr90excObj(jres90N1122799);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N1122799) THEN
                            l90e := jexc90N1122799;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90223992), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N1122799);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_2__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes902Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD1SpecialAnimationConditionGDNodes9029090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD1SpecialAnimationConditionGDNodes_2__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes902Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD1SpecialAnimationConditionGDNodes_3 extends GDNode*)
(*jouter GD1SpecialAnimationConditionGDNodes_3 GD1SpecialAnimationConditionGDNodes inner*)
TYPE
  GD1SpecialAnimationConditionGDNodes903* = POINTER TO GD1SpecialAnimationConditionGDNodes903Desc;
  GD1SpecialAnimationConditionGDNodes903Desc* = RECORD (GDNodeDesc)
    f90jouter90GD1SpecialAnimationConditionGDNodes903*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90CONDITION90AS90STRING90224299*: Object;
  END;
VAR
  GD1SpecialAnimationConditionGDNodes9039090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationConditionGDNodes9039090clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes9039090clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes9039090initFields*(this: GD1SpecialAnimationConditionGDNodes903);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CONDITION90AS90STRING90224299 := jr90str("Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,");
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationConditionGDNodes9039090initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes9039090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes903;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationConditionGDNodes903 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationConditionGDNodes9039090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationConditionGDNodes9039090anew;
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes903Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9039090super90processStats9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, this.f90CONDITION90AS90STRING90224299, this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90anyKeyProcessorArray9090cGD1SpecialAnimationGlobals(this.f90globals), 0, GD1SpecialAnimationConditionGDNodes9049090anew(this.jself));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902242999090cGDGameGlobals(this.f90gameGlobals), GDNode9090new9019090hI(22429));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_3__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes903Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9039090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN GD1SpecialAnimationConditionGDNodes9039090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes903Desc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90e: Object;
    jres90N114181: Object;
    jexc90N114181: Object;
    jtbrk90N114181: BOOLEAN;
    jtcont90N114181: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N114181();
  BEGIN
                        jretv := GD1SpecialAnimationConditionGDNodes9039090u90process9009090h(this.jself); jret := TRUE; RETURN;
  END jtry90N114181;
BEGIN
                    GD1SpecialAnimationConditionGDNodes9039090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jtbrk90N114181 := FALSE; jtcont90N114181 := FALSE; jres90N114181 := NIL;
                    jtry90N114181(); jres90N114181 := jr90takeExc();
                    IF jres90N114181 # NIL THEN
                        jexc90N114181 := jr90excObj(jres90N114181);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N114181) THEN
                            l90e := jexc90N114181;
                        jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), this.f90CONDITION90AS90STRING90224299), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
                        IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                            jr90throw(jres90N114181);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jret THEN RETURN jretv END;
                    RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_3__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes903Desc) m90processGDGameLayer9039090pOII90rV*(l90gameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90gdObject: Object;
BEGIN
                    l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    GD1SpecialAnimationConditionGDNodes9039090u90processGDObject9039090hOII(this.jself, l90gdObject, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDGameLayer9039090pOII90rV;
(*jparams GD1SpecialAnimationConditionGDNodes_3__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes903Desc) m90processGDObject9039090pOII90rV*(l90gdObject: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
                    jr90throw(RuntimeException9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
END m90processGDObject9039090pOII90rV;

(*jclass GD1SpecialAnimationConditionGDNodes_4 extends GDRGameInputProcessor*)
(*jouter GD1SpecialAnimationConditionGDNodes_4 GD1SpecialAnimationConditionGDNodes_3 inner*)
TYPE
  GD1SpecialAnimationConditionGDNodes904* = POINTER TO GD1SpecialAnimationConditionGDNodes904Desc;
  GD1SpecialAnimationConditionGDNodes904Desc* = RECORD (GDRGameInputProcessorDesc)
    f90jouter90GD1SpecialAnimationConditionGDNodes904*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
  END;
VAR
  GD1SpecialAnimationConditionGDNodes9049090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationConditionGDNodes9049090clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes9049090clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes9049090initFields*(this: GD1SpecialAnimationConditionGDNodes904);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationConditionGDNodes9049090initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes9049090anew*(l90jouter: Object): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes904;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationConditionGDNodes904 := l90jouter;
    GDRGameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationConditionGDNodes9049090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationConditionGDNodes9049090anew;
(*jparams GD1SpecialAnimationConditionGDNodes_4__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes904Desc) m90process9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
</xsl:text>
</xsl:template>

<xsl:template name="fragment53">
<xsl:text>BEGIN
                            jm90process9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90keyAsInteger);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
END m90process9029090pOO90rV;
(*jparams GD1SpecialAnimationConditionGDNodes_4__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (VAR this: GD1SpecialAnimationConditionGDNodes904Desc) m90processReleased9029090pOO90rV*(l90allbinaryLayerManager: Object; l90keyAsInteger: Object);
BEGIN
                            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGDGameGlobals(this.f90gameGlobals)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90processReleased9029090hOO(this.f90releasedGameInputProcessor, l90allbinaryLayerManager, l90keyAsInteger);
                            IF jr90exc # NIL THEN RETURN END;
END m90processReleased9029090pOO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
