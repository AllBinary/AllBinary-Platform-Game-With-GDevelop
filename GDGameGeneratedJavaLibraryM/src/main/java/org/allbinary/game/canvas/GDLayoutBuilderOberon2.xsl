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
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationBuilder extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationBuilder* = POINTER TO GD0SpecialAnimationBuilderDesc;
  GD0SpecialAnimationBuilderDesc* = RECORD (SpecialAnimationDesc)
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90pointFactory*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameGlobalsFactory*: Object;
    f90objectStrings*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdGlobalsObjectsFactory*: Object;
    f90gdObjectsFactory*: Object;
  END;
VAR
  GD0SpecialAnimationBuilder9090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationBuilder9090clinit*();
BEGIN
    IF GD0SpecialAnimationBuilder9090sinit THEN RETURN END;
    GD0SpecialAnimationBuilder9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder9090clinit;
PROCEDURE GD0SpecialAnimationBuilder9090initFields*(this: GD0SpecialAnimationBuilder);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdGlobalsObjectsFactory := GDGlobalsGDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder9090initFields;
PROCEDURE (VAR this: GD0SpecialAnimationBuilderDesc) m90createSpecialAnimationImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N110814: Object;
    jexc90N110814: Object;
    jtbrk90N110814: BOOLEAN;
    jtcont90N110814: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N110814();
  BEGIN
            jretv := GD0SpecialAnimationImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N110814;
BEGIN
        jtbrk90N110814 := FALSE; jtcont90N110814 := FALSE; jres90N110814 := NIL;
        jtry90N110814(); jres90N110814 := jr90takeExc();
        IF jres90N110814 # NIL THEN
            jexc90N110814 := jr90excObj(jres90N110814);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N110814) THEN
                l90e := jexc90N110814;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GD0SpecialAnimationImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N110814);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationImageResources9009090p90rO;
PROCEDURE (VAR this: GD0SpecialAnimationBuilderDesc) m90createSpecialAnimationTouchImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N11099997: Object;
    jexc90N11099997: Object;
    jtbrk90N11099997: BOOLEAN;
    jtcont90N11099997: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N11099997();
  BEGIN
            jretv := GD0SpecialAnimationTouchImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N11099997;
BEGIN
        jtbrk90N11099997 := FALSE; jtcont90N11099997 := FALSE; jres90N11099997 := NIL;
        jtry90N11099997(); jres90N11099997 := jr90takeExc();
        IF jres90N11099997 # NIL THEN
            jexc90N11099997 := jr90excObj(jres90N11099997);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N11099997) THEN
                l90e := jexc90N11099997;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GD0SpecialAnimationTouchImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N11099997);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationTouchImageResources9009090p90rO;
PROCEDURE (VAR this: GD0SpecialAnimationBuilderDesc) m90createSpecialAnimationGDResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N111180: Object;
    jexc90N111180: Object;
    jtbrk90N111180: BOOLEAN;
    jtcont90N111180: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N111180();
  BEGIN
            jretv := GD0SpecialAnimationGDResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N111180;
BEGIN
        jtbrk90N111180 := FALSE; jtcont90N111180 := FALSE; jres90N111180 := NIL;
        jtry90N111180(); jres90N111180 := jr90takeExc();
        IF jres90N111180 # NIL THEN
            jexc90N111180 := jr90excObj(jres90N111180);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N111180) THEN
                l90e := jexc90N111180;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N111180);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationGDResources9009090p90rO;
PROCEDURE (VAR this: GD0SpecialAnimationBuilderDesc) m90createGlobalSpecialAnimationImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N111354: Object;
    jexc90N111354: Object;
    jtbrk90N111354: BOOLEAN;
    jtcont90N111354: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N111354();
  BEGIN
            jretv := GDGlobalSpecialAnimationImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N111354;
BEGIN
        jtbrk90N111354 := FALSE; jtcont90N111354 := FALSE; jres90N111354 := NIL;
        jtry90N111354(); jres90N111354 := jr90takeExc();
        IF jres90N111354 # NIL THEN
            jexc90N111354 := jr90excObj(jres90N111354);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N111354) THEN
                l90e := jexc90N111354;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GDGlobalSpecialAnimationImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N111354);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createGlobalSpecialAnimationImageResources9009090p90rO;
PROCEDURE (VAR this: GD0SpecialAnimationBuilderDesc) m90createGlobalsSpecialAnimationGDResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N111537: Object;
    jexc90N111537: Object;
    jtbrk90N111537: BOOLEAN;
    jtcont90N111537: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N111537();
  BEGIN
            jretv := GDGlobalsGDResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N111537;
BEGIN
        jtbrk90N111537 := FALSE; jtcont90N111537 := FALSE; jres90N111537 := NIL;
        jtry90N111537(); jres90N111537 := jr90takeExc();
        IF jres90N111537 # NIL THEN
            jexc90N111537 := jr90excObj(jres90N111537);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N111537) THEN
                l90e := jexc90N111537;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N111537);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createGlobalsSpecialAnimationGDResources9009090p90rO;
PROCEDURE GD0SpecialAnimationBuilder9090init9009090p*(this: GD0SpecialAnimationBuilder);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90externalEventNodes: Object;
    l90externalLayoutNodes: Object;
    l90externalActionNodes: Object;
    l90externalConditionNodes: Object;
    l90externalOtherEventNodes: Object;
    l90externalObjectEventNodes: Object;
    l90actionNodes: Object;
    l90conditionNodes: Object;
    l90otherEventNodes: Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    l90objectEventNodes: Object;
    l90nodeArray: JObjArray;
    l90size: INTEGER;
    l90globalImageResources: Object;
    l90imageResources: Object;
    l90touchImageResources: Object;
    l90globalResources: Object;
    l90resources: Object;
    l90e: Object;
    jres90N114352: Object;
    jexc90N114352: Object;
    jtbrk90N114352: BOOLEAN;
    jtcont90N114352: BOOLEAN;
  PROCEDURE jtry90N114352();
  BEGIN
            jm90init9029090hOO9090cGD0Game0CreateInstance(GD0Game0CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game1CreateInstance(GD0Game1CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game2CreateInstance(GD0Game2CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game3CreateInstance(GD0Game3CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game4CreateInstance(GD0Game4CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game5CreateInstance(GD0Game5CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game6CreateInstance(GD0Game6CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game7CreateInstance(GD0Game7CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game8CreateInstance(GD0Game8CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N114352;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationBuilder9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := 1.0E0;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendfloat9019090hF9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), jgetf90START9090cCommonStrings(this.f90commonStrings)), jr90str(":GD0SpecialAnimationBuilder scale: ")), l90scale)), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        (* local class GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener *)
        jr90setget(jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals), GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90lastPointGDNode9090cGD0SpecialAnimationGlobals(this.f90globals), GD0SpecialAnimationBuilder9019090anew(this, (-14489)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90mouseButtonGDNode901995649090cGD0SpecialAnimationGlobals(this.f90globals), GD0SpecialAnimationBuilder9029090anew(this, (-19564)));
        IF jr90exc # NIL THEN RETURN END;
        
        
        
        
        
        
        
        
        
        
        l90nodeArray := jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(l90nodeArray);
        IF jr90exc # NIL THEN RETURN END;
        l90globalImageResources := GD0SpecialAnimationBuilder9090u90createGlobalSpecialAnimationImageResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90imageResources := GD0SpecialAnimationBuilder9090u90createSpecialAnimationImageResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90touchImageResources := GD0SpecialAnimationBuilder9090u90createSpecialAnimationTouchImageResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90globalResources := GD0SpecialAnimationBuilder9090u90createGlobalsSpecialAnimationGDResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90resources := GD0SpecialAnimationBuilder9090u90createSpecialAnimationGDResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90externalEventNodes := GD0SpecialAnimationExternalEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalLayoutNodes := GD0SpecialAnimationExternalLayoutGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalActionNodes := GD0SpecialAnimationExternalActionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalConditionNodes := GD0SpecialAnimationExternalConditionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalOtherEventNodes := GD0SpecialAnimationExternalOtherEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalObjectEventNodes := GD0SpecialAnimationExternalObjectEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90actionNodes := GD0SpecialAnimationActionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90conditionNodes := GD0SpecialAnimationConditionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90otherEventNodes := GD0SpecialAnimationOtherEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90objectEventNodes := GD0SpecialAnimationObjectEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N114352 := FALSE; jtcont90N114352 := FALSE; jres90N114352 := NIL;
        jtry90N114352(); jres90N114352 := jr90takeExc();
        IF jres90N114352 # NIL THEN
            jexc90N114352 := jr90excObj(jres90N114352);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N114352) THEN
                l90e := jexc90N114352;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N114352);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        GD0SpecialAnimationBuilder9090u90build9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder9090init9009090p;
PROCEDURE GD0SpecialAnimationBuilder9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationBuilder;
BEGIN
    GD0SpecialAnimationBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationBuilder9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationBuilder9090new9009090p;
PROCEDURE (VAR this: GD0SpecialAnimationBuilderDesc) m90build9009090p90rV*();
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90tempGameLayerUtil: Object;
    l90nodeList199171: Object;
    l90nodeList201499: Object;
    l90nodeList20263: Object;
    l90nodeList203599: Object;
    l90nodeList20608: Object;
    l90nodeList20882: Object;
    l90e: Object;
    jres90N115036: Object;
    jexc90N115036: Object;
    jtbrk90N115036: BOOLEAN;
    jtcont90N115036: BOOLEAN;
  PROCEDURE jtry90N115036();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90tempGameLayerUtil := TempGameLayerUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171149090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            l90nodeList199171 := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90nodeList201499 := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90nodeList20263 := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90nodeList203599 := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90nodeList20608 := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90nodeList20882 := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999119090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999739090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200359090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90anyKeyProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), 0) = NIL) THEN
                jr90asetObjArray(jgetf90anyKeyProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals), 0, GameInputProcessor9090s90getInstance9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GameInputProcessorUtil9090s90init9019090hAO(jgetf90inputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            GameInputProcessorUtil9090s90init9019090hAO(jgetf90unmappedInputProcessorArray9090cGD0SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("DepartScene - completed newCanvas is now false"), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90newCanvas9090cGameGlobalsFactory(this.f90gameGlobalsFactory), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90initialized9090cGDMotionGestureEventListener(jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals)), TRUE);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N115036;
BEGIN
        jtbrk90N115036 := FALSE; jtcont90N115036 := FALSE; jres90N115036 := NIL;
        jtry90N115036(); jres90N115036 := jr90takeExc();
        IF jres90N115036 # NIL THEN
            jexc90N115036 := jr90excObj(jres90N115036);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N115036) THEN
                l90e := jexc90N115036;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N115036);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END m90build9009090p90rV;

(*jclass GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener*)
(*jouter GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener GD0SpecialAnimationBuilder static*)
TYPE
  GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener* = POINTER TO GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc;
  GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc* = RECORD (GDMotionGestureEventListenerDesc)
    f90gameGlobalsFactory*: Object;
    f90globals*: Object;
  END;
VAR
  GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090clinit*();
BEGIN
    IF GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090sinit THEN RETURN END;
    GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090sinit := TRUE;
    GDMotionGestureEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090clinit;
PROCEDURE GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090initFields*(this: GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener);
BEGIN
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090initFields;
PROCEDURE GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090init9009090p*(this: GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener);
BEGIN
    GDMotionGestureEventListener9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090init9009090p;
PROCEDURE GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener;
BEGIN
    GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090new9009090p;
(*jparams GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc) m90onMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
  VAR
    l90logUtil: Object;
    l90commonStrings: Object;
    l90e: Object;
    jres90N112133: Object;
    jexc90N112133: Object;
    jtbrk90N112133: BOOLEAN;
    jtcont90N112133: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N112133();
  BEGIN
                    IF (~this.f90initialized) THEN
                        jret := TRUE; RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90point9090cGameGlobalsFactory(this.f90gameGlobalsFactory), jm90getCurrentPoint9009090h9090cMotionGestureEvent(l90motionGestureEvent));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90add9019090hO9090cBasicArrayList(jr90elemObjArray(jgetf90motionEventListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90inUseMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals)), l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN END;
  END jtry90N112133;
BEGIN
                jtbrk90N112133 := FALSE; jtcont90N112133 := FALSE; jres90N112133 := NIL;
                jtry90N112133(); jres90N112133 := jr90takeExc();
                IF jres90N112133 # NIL THEN
                    jexc90N112133 := jr90excObj(jres90N112133);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jisa90Exception(jexc90N112133) THEN
                        l90e := jexc90N112133;
                    l90logUtil := LogUtil9090s90getInstance9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    l90commonStrings := CommonStrings9090s90getInstance9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90put9049090hTOTU9090cLogUtil(l90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(l90commonStrings), l90e);
                    IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        jr90throw(jres90N112133);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jret THEN RETURN END;
END m90onMotionGestureEvent9019090pO90rV;
(*jparams GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc) m90onScrolledMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
                jm90add9019090hO9090cBasicArrayList(jr90elemObjArray(jgetf90scrollingMotionEventListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90inUseScrollingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals)), l90motionGestureEvent);
                IF jr90exc # NIL THEN RETURN END;
END m90onScrolledMotionGestureEvent9019090pO90rV;

(*jclass GD0SpecialAnimationBuilder_1 extends GDNode*)
(*jouter GD0SpecialAnimationBuilder_1 GD0SpecialAnimationBuilder inner*)
TYPE
  GD0SpecialAnimationBuilder901* = POINTER TO GD0SpecialAnimationBuilder901Desc;
  GD0SpecialAnimationBuilder901Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationBuilder901*: Object;
    f90touchMotionGestureFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
  END;
VAR
  GD0SpecialAnimationBuilder9019090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationBuilder9019090clinit*(); BEGIN END GD0SpecialAnimationBuilder9019090clinit;
PROCEDURE GD0SpecialAnimationBuilder9019090initFields*(this: GD0SpecialAnimationBuilder901);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder9019090initFields;
PROCEDURE GD0SpecialAnimationBuilder9019090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationBuilder901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationBuilder901 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationBuilder9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationBuilder9019090anew;
(*jparams GD0SpecialAnimationBuilder_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationBuilder901Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;

(*jclass GD0SpecialAnimationBuilder_2 extends GDNode*)
(*jouter GD0SpecialAnimationBuilder_2 GD0SpecialAnimationBuilder inner*)
TYPE
  GD0SpecialAnimationBuilder902* = POINTER TO GD0SpecialAnimationBuilder902Desc;
  GD0SpecialAnimationBuilder902Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0SpecialAnimationBuilder902*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
  END;
VAR
  GD0SpecialAnimationBuilder9029090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationBuilder9029090clinit*(); BEGIN END GD0SpecialAnimationBuilder9029090clinit;
PROCEDURE GD0SpecialAnimationBuilder9029090initFields*(this: GD0SpecialAnimationBuilder902);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationBuilder9029090initFields;
PROCEDURE GD0SpecialAnimationBuilder9029090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0SpecialAnimationBuilder902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationBuilder902 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationBuilder9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationBuilder9029090anew;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(*jparams GD0SpecialAnimationBuilder_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD0SpecialAnimationBuilder902Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995649090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD0SpecialAnimationBuilder902Desc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
                RETURN jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995649090cGDGameGlobals(this.f90gameGlobals)));
    RETURN FALSE;
END m90processReleased9009090p90rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationBuilder extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationBuilder* = POINTER TO GD1SpecialAnimationBuilderDesc;
  GD1SpecialAnimationBuilderDesc* = RECORD (SpecialAnimationDesc)
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90pointFactory*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameGlobalsFactory*: Object;
    f90objectStrings*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdGlobalsObjectsFactory*: Object;
    f90gdObjectsFactory*: Object;
  END;
VAR
  GD1SpecialAnimationBuilder9090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationBuilder9090clinit*();
BEGIN
    IF GD1SpecialAnimationBuilder9090sinit THEN RETURN END;
    GD1SpecialAnimationBuilder9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder9090clinit;
PROCEDURE GD1SpecialAnimationBuilder9090initFields*(this: GD1SpecialAnimationBuilder);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdGlobalsObjectsFactory := GDGlobalsGDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder9090initFields;
PROCEDURE (VAR this: GD1SpecialAnimationBuilderDesc) m90createSpecialAnimationImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N1099035: Object;
    jexc90N1099035: Object;
    jtbrk90N1099035: BOOLEAN;
    jtcont90N1099035: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N1099035();
  BEGIN
            jretv := GD1SpecialAnimationImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N1099035;
BEGIN
        jtbrk90N1099035 := FALSE; jtcont90N1099035 := FALSE; jres90N1099035 := NIL;
        jtry90N1099035(); jres90N1099035 := jr90takeExc();
        IF jres90N1099035 # NIL THEN
            jexc90N1099035 := jr90excObj(jres90N1099035);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N1099035) THEN
                l90e := jexc90N1099035;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GD1SpecialAnimationImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N1099035);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationImageResources9009090p90rO;
PROCEDURE (VAR this: GD1SpecialAnimationBuilderDesc) m90createSpecialAnimationTouchImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N1099218: Object;
    jexc90N1099218: Object;
    jtbrk90N1099218: BOOLEAN;
    jtcont90N1099218: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N1099218();
  BEGIN
            jretv := GD1SpecialAnimationTouchImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N1099218;
BEGIN
        jtbrk90N1099218 := FALSE; jtcont90N1099218 := FALSE; jres90N1099218 := NIL;
        jtry90N1099218(); jres90N1099218 := jr90takeExc();
        IF jres90N1099218 # NIL THEN
            jexc90N1099218 := jr90excObj(jres90N1099218);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N1099218) THEN
                l90e := jexc90N1099218;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GD1SpecialAnimationTouchImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N1099218);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationTouchImageResources9009090p90rO;
PROCEDURE (VAR this: GD1SpecialAnimationBuilderDesc) m90createSpecialAnimationGDResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N1099401: Object;
    jexc90N1099401: Object;
    jtbrk90N1099401: BOOLEAN;
    jtcont90N1099401: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N1099401();
  BEGIN
            jretv := GD1SpecialAnimationGDResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N1099401;
BEGIN
        jtbrk90N1099401 := FALSE; jtcont90N1099401 := FALSE; jres90N1099401 := NIL;
        jtry90N1099401(); jres90N1099401 := jr90takeExc();
        IF jres90N1099401 # NIL THEN
            jexc90N1099401 := jr90excObj(jres90N1099401);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N1099401) THEN
                l90e := jexc90N1099401;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N1099401);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationGDResources9009090p90rO;
PROCEDURE (VAR this: GD1SpecialAnimationBuilderDesc) m90createGlobalSpecialAnimationImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N1099575: Object;
    jexc90N1099575: Object;
    jtbrk90N1099575: BOOLEAN;
    jtcont90N1099575: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N1099575();
  BEGIN
            jretv := GDGlobalSpecialAnimationImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N1099575;
BEGIN
        jtbrk90N1099575 := FALSE; jtcont90N1099575 := FALSE; jres90N1099575 := NIL;
        jtry90N1099575(); jres90N1099575 := jr90takeExc();
        IF jres90N1099575 # NIL THEN
            jexc90N1099575 := jr90excObj(jres90N1099575);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N1099575) THEN
                l90e := jexc90N1099575;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GDGlobalSpecialAnimationImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N1099575);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createGlobalSpecialAnimationImageResources9009090p90rO;
PROCEDURE (VAR this: GD1SpecialAnimationBuilderDesc) m90createGlobalsSpecialAnimationGDResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N1099758: Object;
    jexc90N1099758: Object;
    jtbrk90N1099758: BOOLEAN;
    jtcont90N1099758: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N1099758();
  BEGIN
            jretv := GDGlobalsGDResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N1099758;
BEGIN
        jtbrk90N1099758 := FALSE; jtcont90N1099758 := FALSE; jres90N1099758 := NIL;
        jtry90N1099758(); jres90N1099758 := jr90takeExc();
        IF jres90N1099758 # NIL THEN
            jexc90N1099758 := jr90excObj(jres90N1099758);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N1099758) THEN
                l90e := jexc90N1099758;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N1099758);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createGlobalsSpecialAnimationGDResources9009090p90rO;
PROCEDURE GD1SpecialAnimationBuilder9090init9009090p*(this: GD1SpecialAnimationBuilder);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90externalEventNodes: Object;
    l90externalLayoutNodes: Object;
    l90externalActionNodes: Object;
    l90externalConditionNodes: Object;
    l90externalOtherEventNodes: Object;
    l90externalObjectEventNodes: Object;
    l90actionNodes: Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    l90conditionNodes: Object;
    l90otherEventNodes: Object;
    l90objectEventNodes: Object;
    l90nodeArray: JObjArray;
    l90size: INTEGER;
    l90globalImageResources: Object;
    l90imageResources: Object;
    l90touchImageResources: Object;
    l90globalResources: Object;
    l90resources: Object;
    l90e: Object;
    jres90N112608: Object;
    jexc90N112608: Object;
    jtbrk90N112608: BOOLEAN;
    jtcont90N112608: BOOLEAN;
  PROCEDURE jtry90N112608();
  BEGIN
            jm90init9029090hOO9090cGD1Game0CreateInstance(GD1Game0CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD1Game1CreateInstance(GD1Game1CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD1Game2CreateInstance(GD1Game2CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD1Game3CreateInstance(GD1Game3CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD1Game4CreateInstance(GD1Game4CreateInstance9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N112608;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationBuilder9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendfloat9019090hF9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), jgetf90START9090cCommonStrings(this.f90commonStrings)), jr90str(":GD1SpecialAnimationBuilder scale: ")), l90scale)), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        (* local class GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener *)
        jr90setget(jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals), GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90lastPointGDNode9090cGD1SpecialAnimationGlobals(this.f90globals), GD1SpecialAnimationBuilder9019090anew(this, (-21310)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90mouseButtonGDNode902239929090cGD1SpecialAnimationGlobals(this.f90globals), GD1SpecialAnimationBuilder9029090anew(this, (-22392)));
        IF jr90exc # NIL THEN RETURN END;
        
        
        
        
        
        
        
        
        
        
        l90nodeArray := jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(l90nodeArray);
        IF jr90exc # NIL THEN RETURN END;
        l90globalImageResources := GD1SpecialAnimationBuilder9090u90createGlobalSpecialAnimationImageResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90imageResources := GD1SpecialAnimationBuilder9090u90createSpecialAnimationImageResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90touchImageResources := GD1SpecialAnimationBuilder9090u90createSpecialAnimationTouchImageResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90globalResources := GD1SpecialAnimationBuilder9090u90createGlobalsSpecialAnimationGDResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90resources := GD1SpecialAnimationBuilder9090u90createSpecialAnimationGDResources9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        l90externalEventNodes := GD1SpecialAnimationExternalEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalLayoutNodes := GD1SpecialAnimationExternalLayoutGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalActionNodes := GD1SpecialAnimationExternalActionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalConditionNodes := GD1SpecialAnimationExternalConditionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalOtherEventNodes := GD1SpecialAnimationExternalOtherEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90externalObjectEventNodes := GD1SpecialAnimationExternalObjectEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90actionNodes := GD1SpecialAnimationActionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90conditionNodes := GD1SpecialAnimationConditionGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90otherEventNodes := GD1SpecialAnimationOtherEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90objectEventNodes := GD1SpecialAnimationObjectEventGDNodes9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N112608 := FALSE; jtcont90N112608 := FALSE; jres90N112608 := NIL;
        jtry90N112608(); jres90N112608 := jr90takeExc();
        IF jres90N112608 # NIL THEN
            jexc90N112608 := jr90excObj(jres90N112608);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N112608) THEN
                l90e := jexc90N112608;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N112608);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        GD1SpecialAnimationBuilder9090u90build9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder9090init9009090p;
PROCEDURE GD1SpecialAnimationBuilder9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationBuilder;
BEGIN
    GD1SpecialAnimationBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationBuilder9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationBuilder9090new9009090p;
PROCEDURE (VAR this: GD1SpecialAnimationBuilderDesc) m90build9009090p90rV*();
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90tempGameLayerUtil: Object;
    l90e: Object;
    jres90N113088: Object;
    jexc90N113088: Object;
    jtbrk90N113088: BOOLEAN;
    jtcont90N113088: BOOLEAN;
  PROCEDURE jtry90N113088();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90tempGameLayerUtil := TempGameLayerUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222509090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902242999090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90anyKeyProcessorArray9090cGD1SpecialAnimationGlobals(this.f90globals), 0) = NIL) THEN
                jr90asetObjArray(jgetf90anyKeyProcessorArray9090cGD1SpecialAnimationGlobals(this.f90globals), 0, GameInputProcessor9090s90getInstance9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GameInputProcessorUtil9090s90init9019090hAO(jgetf90inputProcessorArray9090cGD1SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            GameInputProcessorUtil9090s90init9019090hAO(jgetf90unmappedInputProcessorArray9090cGD1SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("DepartScene - completed newCanvas is now false"), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90newCanvas9090cGameGlobalsFactory(this.f90gameGlobalsFactory), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90initialized9090cGDMotionGestureEventListener(jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals)), TRUE);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N113088;
BEGIN
        jtbrk90N113088 := FALSE; jtcont90N113088 := FALSE; jres90N113088 := NIL;
        jtry90N113088(); jres90N113088 := jr90takeExc();
        IF jres90N113088 # NIL THEN
            jexc90N113088 := jr90excObj(jres90N113088);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N113088) THEN
                l90e := jexc90N113088;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N113088);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END m90build9009090p90rV;

(*jclass GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener*)
(*jouter GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener GD1SpecialAnimationBuilder static*)
TYPE
  GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener* = POINTER TO GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc;
  GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc* = RECORD (GDMotionGestureEventListenerDesc)
    f90gameGlobalsFactory*: Object;
    f90globals*: Object;
  END;
VAR
  GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090clinit*();
BEGIN
    IF GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090sinit THEN RETURN END;
    GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090sinit := TRUE;
    GDMotionGestureEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090clinit;
PROCEDURE GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090initFields*(this: GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener);
BEGIN
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090initFields;
PROCEDURE GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090init9009090p*(this: GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener);
BEGIN
    GDMotionGestureEventListener9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090init9009090p;
PROCEDURE GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener;
BEGIN
    GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListener9090new9009090p;
(*jparams GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc) m90onMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
  VAR
    l90logUtil: Object;
    l90commonStrings: Object;
    l90e: Object;
    jres90N1103899: Object;
    jexc90N1103899: Object;
    jtbrk90N1103899: BOOLEAN;
    jtcont90N1103899: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N1103899();
  BEGIN
                    IF (~this.f90initialized) THEN
                        jret := TRUE; RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90point9090cGameGlobalsFactory(this.f90gameGlobalsFactory), jm90getCurrentPoint9009090h9090cMotionGestureEvent(l90motionGestureEvent));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90add9019090hO9090cBasicArrayList(jr90elemObjArray(jgetf90motionEventListOfList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90inUseMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals)), l90motionGestureEvent);
                    IF jr90exc # NIL THEN RETURN END;
  END jtry90N1103899;
BEGIN
                jtbrk90N1103899 := FALSE; jtcont90N1103899 := FALSE; jres90N1103899 := NIL;
                jtry90N1103899(); jres90N1103899 := jr90takeExc();
                IF jres90N1103899 # NIL THEN
                    jexc90N1103899 := jr90excObj(jres90N1103899);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jisa90Exception(jexc90N1103899) THEN
                        l90e := jexc90N1103899;
                    l90logUtil := LogUtil9090s90getInstance9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    l90commonStrings := CommonStrings9090s90getInstance9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90put9049090hTOTU9090cLogUtil(l90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(l90commonStrings), l90e);
                    IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        jr90throw(jres90N1103899);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jret THEN RETURN END;
END m90onMotionGestureEvent9019090pO90rV;
(*jparams GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GD1SpecialAnimationBuilder90MouseBaseMotionGestureEventListenerDesc) m90onScrolledMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
                jm90add9019090hO9090cBasicArrayList(jr90elemObjArray(jgetf90scrollingMotionEventListOfList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90inUseScrollingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals)), l90motionGestureEvent);
                IF jr90exc # NIL THEN RETURN END;
END m90onScrolledMotionGestureEvent9019090pO90rV;

(*jclass GD1SpecialAnimationBuilder_1 extends GDNode*)
(*jouter GD1SpecialAnimationBuilder_1 GD1SpecialAnimationBuilder inner*)
TYPE
  GD1SpecialAnimationBuilder901* = POINTER TO GD1SpecialAnimationBuilder901Desc;
  GD1SpecialAnimationBuilder901Desc* = RECORD (GDNodeDesc)
    f90jouter90GD1SpecialAnimationBuilder901*: Object;
    f90touchMotionGestureFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
  END;
VAR
  GD1SpecialAnimationBuilder9019090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationBuilder9019090clinit*(); BEGIN END GD1SpecialAnimationBuilder9019090clinit;
PROCEDURE GD1SpecialAnimationBuilder9019090initFields*(this: GD1SpecialAnimationBuilder901);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder9019090initFields;
PROCEDURE GD1SpecialAnimationBuilder9019090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD1SpecialAnimationBuilder901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationBuilder901 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationBuilder9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationBuilder9019090anew;
(*jparams GD1SpecialAnimationBuilder_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1SpecialAnimationBuilder901Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;

(*jclass GD1SpecialAnimationBuilder_2 extends GDNode*)
(*jouter GD1SpecialAnimationBuilder_2 GD1SpecialAnimationBuilder inner*)
TYPE
  GD1SpecialAnimationBuilder902* = POINTER TO GD1SpecialAnimationBuilder902Desc;
  GD1SpecialAnimationBuilder902Desc* = RECORD (GDNodeDesc)
    f90jouter90GD1SpecialAnimationBuilder902*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
  END;
VAR
  GD1SpecialAnimationBuilder9029090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationBuilder9029090clinit*(); BEGIN END GD1SpecialAnimationBuilder9029090clinit;
PROCEDURE GD1SpecialAnimationBuilder9029090initFields*(this: GD1SpecialAnimationBuilder902);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationBuilder9029090initFields;
PROCEDURE GD1SpecialAnimationBuilder9029090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD1SpecialAnimationBuilder902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationBuilder902 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationBuilder9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationBuilder9029090anew;
(*jparams GD1SpecialAnimationBuilder_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1SpecialAnimationBuilder902Desc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902239929090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1SpecialAnimationBuilder902Desc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
                RETURN jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902239929090cGDGameGlobals(this.f90gameGlobals)));
    RETURN FALSE;
END m90processReleased9009090p90rZ;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
