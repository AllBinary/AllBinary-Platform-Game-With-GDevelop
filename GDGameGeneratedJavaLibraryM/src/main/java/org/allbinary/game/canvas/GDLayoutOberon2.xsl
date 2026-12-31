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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimation extends GDSpecialAnimation*)
TYPE
  GD0SpecialAnimation* = POINTER TO GD0SpecialAnimationDesc;
  GD0SpecialAnimationDesc* = RECORD (GDSpecialAnimationDesc)
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90pointFactory*: Object;
    f90rectangleCollisionUtil*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gdNodeStatsFactory*: Object;
    f90stringBuilder*: Object;
    f90gdNodes*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90gdGlobalsSpecialAnimation*: Object;
    f90globals*: Object;
    f90builder*: Object;
    f90touchMotionGestureFactory*: Object;
    f90clear*: BOOLEAN;
  END;
VAR
  GD0SpecialAnimation9090sinit: BOOLEAN;
  GD0SpecialAnimation9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimation9090sget90instance*(): Object; BEGIN GD0SpecialAnimation9090clinit(); RETURN GD0SpecialAnimation9090sv90instance END GD0SpecialAnimation9090sget90instance;
PROCEDURE GD0SpecialAnimation9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimation9090clinit(); GD0SpecialAnimation9090sv90instance := v; RETURN v END GD0SpecialAnimation9090sset90instance;
PROCEDURE GD0SpecialAnimation9090clinit*();
BEGIN
    IF GD0SpecialAnimation9090sinit THEN RETURN END;
    GD0SpecialAnimation9090sinit := TRUE;
    GDSpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimation9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimation9090clinit;
PROCEDURE GD0SpecialAnimation9090initFields*(this: GD0SpecialAnimation);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringBuilder := StringMaker9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodes := jm90getOrCreateInstance9019090hI9090cGDNodeUtil(GDNodeUtil9090s90getInstance9009090h(), 0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdGlobalsSpecialAnimation := GDGlobalsSpecialAnimation9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90clear := FALSE;
END GD0SpecialAnimation9090initFields;
(*jparams GD0SpecialAnimation__s_getInstance_2__pOO MyCanvas,AllBinaryGameLayerManager*)
PROCEDURE GD0SpecialAnimation9090s90getInstance9029090pOO*(l90abCanvas: Object; l90allBinaryGameLayerManager: Object): Object;
  VAR
    l90abToGBUtil: Object;
    l90myInstance: Object;
BEGIN
    GD0SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90abCanvas9090cABToGBUtil(l90abToGBUtil), l90abCanvas);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil), l90allBinaryGameLayerManager);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimation9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimation9090sget90instance(), GD0SpecialAnimation9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            l90myInstance := jcast90GD0SpecialAnimation(GD0SpecialAnimation9090sget90instance());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90reinitInstances9009090h9090cGD0SpecialAnimation(l90myInstance);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimation(GD0SpecialAnimation9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimation9090s90getInstance9029090pOO;
PROCEDURE GD0SpecialAnimation9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimation(GD0SpecialAnimation9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimation9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimation9090init9009090p*(this: GD0SpecialAnimation);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
BEGIN
    GDSpecialAnimation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimation9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := 1.0E0;
        jm90reset9009090h9090cBaseGDNodeStats(this.f90gdNodeStatsFactory);
        IF jr90exc # NIL THEN RETURN END;
        this.f90globals := GD0SpecialAnimationGlobals9090s90getInstanceOrCreate9009090h();
        IF jr90exc # NIL THEN RETURN END;
        GD0GDObjectsFactory9090s90getInstanceOrCreate9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90builder := GD0SpecialAnimationBuilder9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90log9029090hOO9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, this.f90stringBuilder, this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimation9090init9009090p;
PROCEDURE GD0SpecialAnimation9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimation;
BEGIN
    GD0SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimation9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimation9090new9009090p;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90processMotionEvents9009090p90rV*();
  VAR
    l90motionEventList: Object;
    l90motionEventSize: INTEGER;
    l90motionGestureEvent: Object;
    l90motionGestureInput: Object;
    l90pressedAlready: BOOLEAN;
    l90index: INTEGER;
    l90scrollingMotionEventList: Object;
BEGIN
        l90motionEventList := jcast90BasicArrayList(jr90elemObjArray(jgetf90motionEventListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90processingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals)));
        IF jr90exc # NIL THEN RETURN END;
        l90motionEventSize := jm90size9009090h9090cBasicArrayList(l90motionEventList);
        IF jr90exc # NIL THEN RETURN END;
        
        
        l90pressedAlready := FALSE;
        l90index := 0;
        LOOP
            IF ~((l90index &lt; l90motionEventSize)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureEvent := jcast90MotionGestureEvent(jm90get9019090hI9090cBasicArrayList(l90motionEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureInput := jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90motionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                jr90setget(jgetf90lastMotionGestureInput9090cGD0SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
                l90pressedAlready := TRUE;
            ELSIF (l90motionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                IF l90pressedAlready THEN
                    l90motionEventSize := l90index;
                    EXIT;
                END;
                jr90setget(jgetf90lastMotionGestureInput9090cGD0SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90processMotion9029090hOO9090cGDNode(jgetf90lastPointGDNode9090cGD0SpecialAnimationGlobals(this.f90globals), l90motionGestureEvent, jgetf90lastMotionGestureInput9090cGD0SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            jm90processMotion9029090hOO9090cGDNode(jgetf90mouseButtonGDNode901995649090cGD0SpecialAnimationGlobals(this.f90globals), l90motionGestureEvent, jgetf90lastMotionGestureInput9090cGD0SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90motionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                jm90processReleased9009090h9090cGDNode(jgetf90mouseButtonGDNode901995649090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        l90index := 0;
        WHILE (l90index &lt; l90motionEventSize) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90removeAt9019090hI9090cBasicArrayList(l90motionEventList, 0);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90scrollingMotionEventList := jcast90BasicArrayList(jr90elemObjArray(jgetf90scrollingMotionEventListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90processingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals)));
        IF jr90exc # NIL THEN RETURN END;
        l90motionEventSize := jm90size9009090h9090cBasicArrayList(l90scrollingMotionEventList);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        l90pressedAlready := FALSE;
        l90index := 0;
        LOOP
            IF ~((l90index &lt; l90motionEventSize)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureEvent := jcast90MotionGestureEvent(jm90get9019090hI9090cBasicArrayList(l90scrollingMotionEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureInput := jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90motionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                jr90setget(jgetf90lastMotionGestureInput9090cGD0SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
                l90pressedAlready := TRUE;
            ELSIF (l90motionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                IF l90pressedAlready THEN
                    l90motionEventSize := l90index;
                    EXIT;
                END;
                jr90setget(jgetf90lastScrollingMotionGestureInput9090cGD0SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        l90index := 0;
        WHILE (l90index &lt; l90motionEventSize) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90removeAt9019090hI9090cBasicArrayList(l90scrollingMotionEventList, 0);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90processMotionEvents9009090p90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90process9009090p90rV*();
  VAR
    l90size: INTEGER;
    l90gameLayer: Object;
    l90index: INTEGER;
    l90removeList: Object;
    l90gdGameLayer: Object;
    l90e: Object;
    jres90N105373: Object;
    jexc90N105373: Object;
    jtbrk90N105373: BOOLEAN;
    jtcont90N105373: BOOLEAN;
  PROCEDURE jtry90N105373();
  BEGIN
            jm90loop9009090h9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil));
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90processingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals) = 0) THEN
                jr90setget(jgetf90processingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90setget(jgetf90processingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90processingScrollingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals) = 0) THEN
                jr90setget(jgetf90processingScrollingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseScrollingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90setget(jgetf90processingScrollingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseScrollingMotionEventListIndex9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GD0SpecialAnimation9090u90processMotionEvents9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNodes(this.f90gdNodes);
            IF jr90exc # NIL THEN RETURN END;
            jm90process9019090hJ9090cGDGlobalsSpecialAnimation(this.f90gdGlobalsSpecialAnimation, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901709919090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171149090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181889090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182419090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183019090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183759090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992369090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019929969090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993569090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994169090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994769090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995369090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019955999090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998839090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999069090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999689090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200309090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201219090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201449090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202589090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203549090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204329090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902049979090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205209090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206039090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020699999090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207229090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208059090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208779090cGDGameGlobals(this.f90gameGlobals)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020999919090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210149090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210729090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902109959090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902111999090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211729090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212419090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212679090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90Invader1GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90Invader1GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Invader1GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90Invader2GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90Invader2GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Invader2GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90Invader3GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90Invader3GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Invader3GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90removeList := BasicArrayListD9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90process9039090hOIO9090cGDBehavior(jgetf90destroyOutsideBehavior9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
                        jm90add9019090hO9090cBasicArrayList(l90removeList, jm90get9019090hI9090cBasicArrayList(jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90removeList)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gdGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90removeList, l90index));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setDestroyed9019090hZ9090cGDGameLayer(l90gdGameLayer, TRUE);
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                IF jr90exc # NIL THEN RETURN END;
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90removeList := BasicArrayListD9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90process9039090hOIO9090cGDBehavior(jgetf90destroyOutsideBehavior9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)) THEN
                        jm90add9019090hO9090cBasicArrayList(l90removeList, jm90get9019090hI9090cBasicArrayList(jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90removeList)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gdGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90removeList, l90index));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setDestroyed9019090hZ9090cGDGameLayer(l90gdGameLayer, TRUE);
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90lastStartTime9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)), jgetf90startTime9090cGameTickTimeDelayHelper(this.f90gameTickTimeDelayHelper));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N105373;
BEGIN
        jtbrk90N105373 := FALSE; jtcont90N105373 := FALSE; jres90N105373 := NIL;
        jtry90N105373(); jres90N105373 := jr90takeExc();
        IF jres90N105373 # NIL THEN
            jexc90N105373 := jr90excObj(jres90N105373);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N105373) THEN
                l90e := jexc90N105373;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N105373);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90process9009090p90rV;
(*jparams GD0SpecialAnimation__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90basicColorUtil: Object;
BEGIN
        l90basicColorUtil := BasicColorSetUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90setBasicColorP39039090hOOI9090cBasicColorSetUtil(l90basicColorUtil, l90graphics, jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()), jm90intValue9009090h9090cBasicColor(jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())));
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimation9090u90textObjectText59029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimation9090u90textObjectText69029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimation9090u90textObjectText79029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimation9090u90textObjectText89029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90textObjectText59029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90CountSize: INTEGER;
    l90CountGDGameLayer: Object;
    l90CountGDobject: Object;
    l90CountX: INTEGER;
    l90CountY: INTEGER;
    l90CountRectangle: Object;
BEGIN
        l90CountSize := jm90size9009090h9090cBasicArrayList(jgetf90CountRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90CountSize # 0) THEN
            l90CountGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90CountGDobject := jcast90Count(jgetf90gdObject9090cGDGameLayer(l90CountGDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90CountX := (l90x + jgetf90xP9090cCount(l90CountGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90CountY := (l90y + jgetf90yP9090cCount(l90CountGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90CountRectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90CountX, l90CountY), jm90Width9019090hO9090cCount(l90CountGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cCount(l90CountGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90CountRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals), l90CountRectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText59029090pII90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90textObjectText69029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90ScoreNUMSize: INTEGER;
    l90ScoreNUMGDGameLayer: Object;
    l90ScoreNUMGDobject: Object;
    l90ScoreNUMX: INTEGER;
    l90ScoreNUMY: INTEGER;
    l90ScoreNUMRectangle: Object;
BEGIN
        l90ScoreNUMSize := jm90size9009090h9090cBasicArrayList(jgetf90ScoreNUMRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        IF (l90ScoreNUMSize # 0) THEN
            l90ScoreNUMGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreNUMGDobject := jcast90ScoreNUM(jgetf90gdObject9090cGDGameLayer(l90ScoreNUMGDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreNUMX := (l90x + jgetf90xP9090cScoreNUM(l90ScoreNUMGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreNUMY := (l90y + jgetf90yP9090cScoreNUM(l90ScoreNUMGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreNUMRectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90ScoreNUMX, l90ScoreNUMY), jm90Width9019090hO9090cScoreNUM(l90ScoreNUMGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cScoreNUM(l90ScoreNUMGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90ScoreNUMRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ScoreNUMRectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText69029090pII90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90textObjectText79029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90ScoreTEXTSize: INTEGER;
    l90ScoreTEXTGDGameLayer: Object;
    l90ScoreTEXTGDobject: Object;
    l90ScoreTEXTX: INTEGER;
    l90ScoreTEXTY: INTEGER;
    l90ScoreTEXTRectangle: Object;
BEGIN
        l90ScoreTEXTSize := jm90size9009090h9090cBasicArrayList(jgetf90ScoreTEXTRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90ScoreTEXTSize # 0) THEN
            l90ScoreTEXTGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreTEXTGDobject := jcast90ScoreTEXT(jgetf90gdObject9090cGDGameLayer(l90ScoreTEXTGDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreTEXTX := (l90x + jgetf90xP9090cScoreTEXT(l90ScoreTEXTGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreTEXTY := (l90y + jgetf90yP9090cScoreTEXT(l90ScoreTEXTGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90ScoreTEXTRectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90ScoreTEXTX, l90ScoreTEXTY), jm90Width9019090hO9090cScoreTEXT(l90ScoreTEXTGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cScoreTEXT(l90ScoreTEXTGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90ScoreTEXTRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ScoreTEXTRectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText79029090pII90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90textObjectText89029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90BombTextNUMSize: INTEGER;
    l90BombTextNUMGDGameLayer: Object;
    l90BombTextNUMGDobject: Object;
    l90BombTextNUMX: INTEGER;
    l90BombTextNUMY: INTEGER;
    l90BombTextNUMRectangle: Object;
BEGIN
        l90BombTextNUMSize := jm90size9009090h9090cBasicArrayList(jgetf90BombTextNUMRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90BombTextNUMSize # 0) THEN
            l90BombTextNUMGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90BombTextNUMGDobject := jcast90BombTextNUM(jgetf90gdObject9090cGDGameLayer(l90BombTextNUMGDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90BombTextNUMX := (l90x + jgetf90xP9090cBombTextNUM(l90BombTextNUMGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90BombTextNUMY := (l90y + jgetf90yP9090cBombTextNUM(l90BombTextNUMGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90BombTextNUMRectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90BombTextNUMX, l90BombTextNUMY), jm90Width9019090hO9090cBombTextNUM(l90BombTextNUMGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cBombTextNUM(l90BombTextNUMGDobject, jgetf90graphics9090cGD0SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90BombTextNUMRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals), l90BombTextNUMRectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText89029090pII90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90open9009090p90rV*();
BEGIN
        jm90addListenerInterface9019090hO9090cBasicMotionGesturesHandler(BasicMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerInterface9019090hO9090cMovedMotionGesturesHandler(MovedMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerInterface9019090hO9090cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90open9009090h9090cGDFormInputProcessor(GDFormInputProcessor9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90open9009090p90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90close9009090p90rV*();
  VAR
    l90motionEventListOfList: JObjArray;
    l90size: INTEGER;
    l90motionEventList: Object;
    l90index: INTEGER;
BEGIN
        jm90close9009090h9090cGDFormInputProcessor(GDFormInputProcessor9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cMovedMotionGesturesHandler(MovedMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cBasicMotionGesturesHandler(BasicMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90motionEventListOfList := jgetf90motionEventListOfList9090cGD0SpecialAnimationGlobals(this.f90globals);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(l90motionEventListOfList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90motionEventList := l90motionEventListOfList.a[l90index];
            jm90clear9009090h9090cBasicArrayList(l90motionEventList);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90lastMotionGestureInput9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90NO90MOTION9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory));
        IF jr90exc # NIL THEN RETURN END;
END m90close9009090p90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90reinitInstances9009090p90rV*();
  VAR
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90size: INTEGER;
    l90gameLayer: Object;
    l90index: INTEGER;
BEGIN
        IF (~this.f90clear) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGD0SpecialAnimationGlobals(this.f90globals);
        IF jr90exc # NIL THEN RETURN END;
        l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
        IF jr90exc # NIL THEN RETURN END;
        
        
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90ShipGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ShipGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90ShipGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90BackgroundGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BackgroundGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BackgroundGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90LeftGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90LeftGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90LeftGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90RightGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90RightGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90RightGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90FireGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90FireGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90FireGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90ScoreTEXTGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ScoreTEXTGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90ScoreTEXTGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90ScoreNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90ScoreNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90ScoreNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90CountGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90CountGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90CountGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90BombTextNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BombTextNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BombTextNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90build9009090h9090cGD0SpecialAnimationBuilder(this.f90builder);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("This layout should not be the highscore layout"), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90highscoreSubmissionComplete9090cGD0SpecialAnimationGlobals(this.f90globals), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clear := FALSE;
END m90reinitInstances9009090p90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90reset9009090p90rV*();
BEGIN
        this.f90clear := TRUE;
        jm90reset9009090h9090cGDFormInputProcessor(GDFormInputProcessor9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Invader1GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Invader1CacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Invader2GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Invader2CacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Invader3GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Invader3CacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ShipCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BackgroundCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BulletCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90LeftCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90RightCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90FireCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ScoreTEXTRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ScoreTEXTCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ScoreNUMRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90ScoreNUMCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90UFOCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BombCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90CountRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90CountCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BombTextNUMRectangleList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BombTextNUMCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BaseCacheGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cGDNodes(this.f90gdNodes);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GD0SpecialAnimationDesc) m90getGlobals9009090p90rO*(): Object;
BEGIN
        RETURN this.f90globals;
    RETURN NIL;
END m90getGlobals9009090p90rO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimation extends GDSpecialAnimation*)
TYPE
  GD1SpecialAnimation* = POINTER TO GD1SpecialAnimationDesc;
  GD1SpecialAnimationDesc* = RECORD (GDSpecialAnimationDesc)
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90pointFactory*: Object;
    f90rectangleCollisionUtil*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gdNodeStatsFactory*: Object;
    f90stringBuilder*: Object;
    f90gdNodes*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90gdGlobalsSpecialAnimation*: Object;
    f90globals*: Object;
    f90builder*: Object;
    f90touchMotionGestureFactory*: Object;
    f90clear*: BOOLEAN;
  END;
VAR
  GD1SpecialAnimation9090sinit: BOOLEAN;
  GD1SpecialAnimation9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimation9090sget90instance*(): Object; BEGIN GD1SpecialAnimation9090clinit(); RETURN GD1SpecialAnimation9090sv90instance END GD1SpecialAnimation9090sget90instance;
PROCEDURE GD1SpecialAnimation9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimation9090clinit(); GD1SpecialAnimation9090sv90instance := v; RETURN v END GD1SpecialAnimation9090sset90instance;
PROCEDURE GD1SpecialAnimation9090clinit*();
BEGIN
    IF GD1SpecialAnimation9090sinit THEN RETURN END;
    GD1SpecialAnimation9090sinit := TRUE;
    GDSpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimation9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimation9090clinit;
PROCEDURE GD1SpecialAnimation9090initFields*(this: GD1SpecialAnimation);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringBuilder := StringMaker9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodes := jm90getOrCreateInstance9019090hI9090cGDNodeUtil(GDNodeUtil9090s90getInstance9009090h(), 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdGlobalsSpecialAnimation := GDGlobalsSpecialAnimation9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90clear := FALSE;
END GD1SpecialAnimation9090initFields;
(*jparams GD1SpecialAnimation__s_getInstance_2__pOO MyCanvas,AllBinaryGameLayerManager*)
PROCEDURE GD1SpecialAnimation9090s90getInstance9029090pOO*(l90abCanvas: Object; l90allBinaryGameLayerManager: Object): Object;
  VAR
    l90abToGBUtil: Object;
    l90myInstance: Object;
BEGIN
    GD1SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90abCanvas9090cABToGBUtil(l90abToGBUtil), l90abCanvas);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil), l90allBinaryGameLayerManager);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimation9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimation9090sget90instance(), GD1SpecialAnimation9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            l90myInstance := jcast90GD1SpecialAnimation(GD1SpecialAnimation9090sget90instance());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90reinitInstances9009090h9090cGD1SpecialAnimation(l90myInstance);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimation(GD1SpecialAnimation9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimation9090s90getInstance9029090pOO;
PROCEDURE GD1SpecialAnimation9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimation(GD1SpecialAnimation9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimation9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimation9090init9009090p*(this: GD1SpecialAnimation);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
BEGIN
    GDSpecialAnimation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimation9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cBaseGDNodeStats(this.f90gdNodeStatsFactory);
        IF jr90exc # NIL THEN RETURN END;
        this.f90globals := GD1SpecialAnimationGlobals9090s90getInstanceOrCreate9009090h();
        IF jr90exc # NIL THEN RETURN END;
        GD1GDObjectsFactory9090s90getInstanceOrCreate9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90builder := GD1SpecialAnimationBuilder9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90log9029090hOO9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, this.f90stringBuilder, this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimation9090init9009090p;
PROCEDURE GD1SpecialAnimation9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimation;
BEGIN
    GD1SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimation9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimation9090new9009090p;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90processMotionEvents9009090p90rV*();
  VAR
    l90motionEventList: Object;
    l90motionEventSize: INTEGER;
    l90motionGestureEvent: Object;
    l90motionGestureInput: Object;
    l90pressedAlready: BOOLEAN;
    l90index: INTEGER;
    l90scrollingMotionEventList: Object;
BEGIN
        l90motionEventList := jcast90BasicArrayList(jr90elemObjArray(jgetf90motionEventListOfList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90processingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals)));
        IF jr90exc # NIL THEN RETURN END;
        l90motionEventSize := jm90size9009090h9090cBasicArrayList(l90motionEventList);
        IF jr90exc # NIL THEN RETURN END;
        
        
        l90pressedAlready := FALSE;
        l90index := 0;
        LOOP
            IF ~((l90index &lt; l90motionEventSize)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureEvent := jcast90MotionGestureEvent(jm90get9019090hI9090cBasicArrayList(l90motionEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureInput := jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90motionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                jr90setget(jgetf90lastMotionGestureInput9090cGD1SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
                l90pressedAlready := TRUE;
            ELSIF (l90motionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                IF l90pressedAlready THEN
                    l90motionEventSize := l90index;
                    EXIT;
                END;
                jr90setget(jgetf90lastMotionGestureInput9090cGD1SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90processMotion9029090hOO9090cGDNode(jgetf90lastPointGDNode9090cGD1SpecialAnimationGlobals(this.f90globals), l90motionGestureEvent, jgetf90lastMotionGestureInput9090cGD1SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            jm90processMotion9029090hOO9090cGDNode(jgetf90mouseButtonGDNode902239929090cGD1SpecialAnimationGlobals(this.f90globals), l90motionGestureEvent, jgetf90lastMotionGestureInput9090cGD1SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90motionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                jm90processReleased9009090h9090cGDNode(jgetf90mouseButtonGDNode902239929090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        l90index := 0;
        WHILE (l90index &lt; l90motionEventSize) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90removeAt9019090hI9090cBasicArrayList(l90motionEventList, 0);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90scrollingMotionEventList := jcast90BasicArrayList(jr90elemObjArray(jgetf90scrollingMotionEventListOfList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90processingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        l90motionEventSize := jm90size9009090h9090cBasicArrayList(l90scrollingMotionEventList);
        IF jr90exc # NIL THEN RETURN END;
        l90pressedAlready := FALSE;
        l90index := 0;
        LOOP
            IF ~((l90index &lt; l90motionEventSize)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureEvent := jcast90MotionGestureEvent(jm90get9019090hI9090cBasicArrayList(l90scrollingMotionEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90motionGestureInput := jm90getMotionGesture9009090h9090cMotionGestureEvent(l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90motionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                jr90setget(jgetf90lastMotionGestureInput9090cGD1SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
                l90pressedAlready := TRUE;
            ELSIF (l90motionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory)) THEN
                IF l90pressedAlready THEN
                    l90motionEventSize := l90index;
                    EXIT;
                END;
                jr90setget(jgetf90lastScrollingMotionGestureInput9090cGD1SpecialAnimationGlobals(this.f90globals), l90motionGestureInput);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        l90index := 0;
        WHILE (l90index &lt; l90motionEventSize) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90removeAt9019090hI9090cBasicArrayList(l90scrollingMotionEventList, 0);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90processMotionEvents9009090p90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90process9009090p90rV*();
  VAR
    l90size: INTEGER;
    l90gameLayer: Object;
    l90index: INTEGER;
    l90e: Object;
    jres90N104085: Object;
    jexc90N104085: Object;
    jtbrk90N104085: BOOLEAN;
    jtcont90N104085: BOOLEAN;
  PROCEDURE jtry90N104085();
  BEGIN
            jm90loop9009090h9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil));
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90processingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals) = 0) THEN
                jr90setget(jgetf90processingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90setget(jgetf90processingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90processingScrollingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals) = 0) THEN
                jr90setget(jgetf90processingScrollingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseScrollingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90setget(jgetf90processingScrollingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 0);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90inUseScrollingMotionEventListIndex9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GD1SpecialAnimation9090u90processMotionEvents9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNodes(this.f90gdNodes);
            IF jr90exc # NIL THEN RETURN END;
            jm90process9019090hJ9090cGDGlobalsSpecialAnimation(this.f90gdGlobalsSpecialAnimation, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222509090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223879090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224249090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN END;
            
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90objectArray9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) # jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                l90size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index &lt; l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90gameLayer := (jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90process9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90animate9019090hJ9090cGDGameLayer(l90gameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90lastStartTime9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)), jgetf90startTime9090cGameTickTimeDelayHelper(this.f90gameTickTimeDelayHelper));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N104085;
BEGIN
        jtbrk90N104085 := FALSE; jtcont90N104085 := FALSE; jres90N104085 := NIL;
        jtry90N104085(); jres90N104085 := jr90takeExc();
        IF jres90N104085 # NIL THEN
            jexc90N104085 := jr90excObj(jres90N104085);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N104085) THEN
                l90e := jexc90N104085;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N104085);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90process9009090p90rV;
(*jparams GD1SpecialAnimation__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90basicColorUtil: Object;
BEGIN
        l90basicColorUtil := BasicColorSetUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90setBasicColorP39039090hOOI9090cBasicColorSetUtil(l90basicColorUtil, l90graphics, jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()), jm90intValue9009090h9090cBasicColor(jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())));
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimation9090u90textObjectText19029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimation9090u90textObjectText29029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimation9090u90textObjectText49029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimation9090u90textObjectText59029090hII(this.jself, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90textObjectText19029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90TitleSize: INTEGER;
    l90TitleGDGameLayer: Object;
    l90TitleGDobject: Object;
    l90TitleX: INTEGER;
    l90TitleY: INTEGER;
    l90TitleRectangle: Object;
BEGIN
        l90TitleSize := jm90size9009090h9090cBasicArrayList(jgetf90TitleRectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90TitleSize # 0) THEN
            l90TitleGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90TitleGDobject := jcast90Title(jgetf90gdObject9090cGDGameLayer(l90TitleGDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90TitleX := (l90x + jgetf90xP9090cTitle(l90TitleGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90TitleY := (l90y + jgetf90yP9090cTitle(l90TitleGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90TitleRectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90TitleX, l90TitleY), jm90Width9019090hO9090cTitle(l90TitleGDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cTitle(l90TitleGDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90TitleRectangleList9090cGD1SpecialAnimationGlobals(this.f90globals), l90TitleRectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText19029090pII90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90textObjectText29029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90Instruction2Size: INTEGER;
    l90Instruction2GDGameLayer: Object;
    l90Instruction2GDobject: Object;
    l90Instruction2X: INTEGER;
    l90Instruction2Y: INTEGER;
    l90Instruction2Rectangle: Object;
BEGIN
        l90Instruction2Size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction2RectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90Instruction2Size # 0) THEN
            l90Instruction2GDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction2GDobject := jcast90Instruction2(jgetf90gdObject9090cGDGameLayer(l90Instruction2GDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction2X := (l90x + jgetf90xP9090cInstruction2(l90Instruction2GDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction2Y := (l90y + jgetf90yP9090cInstruction2(l90Instruction2GDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction2Rectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90Instruction2X, l90Instruction2Y), jm90Width9019090hO9090cInstruction2(l90Instruction2GDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cInstruction2(l90Instruction2GDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90Instruction2RectangleList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction2Rectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText29029090pII90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90textObjectText49029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90Instruction1Size: INTEGER;
    l90Instruction1GDGameLayer: Object;
    l90Instruction1GDobject: Object;
    l90Instruction1X: INTEGER;
    l90Instruction1Y: INTEGER;
    l90Instruction1Rectangle: Object;
BEGIN
        l90Instruction1Size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1RectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90Instruction1Size # 0) THEN
            l90Instruction1GDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1GDobject := jcast90Instruction1(jgetf90gdObject9090cGDGameLayer(l90Instruction1GDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1X := (l90x + jgetf90xP9090cInstruction1(l90Instruction1GDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1Y := (l90y + jgetf90yP9090cInstruction1(l90Instruction1GDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1Rectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90Instruction1X, l90Instruction1Y), jm90Width9019090hO9090cInstruction1(l90Instruction1GDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cInstruction1(l90Instruction1GDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90Instruction1RectangleList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction1Rectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText49029090pII90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90textObjectText59029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90Instruction1bSize: INTEGER;
    l90Instruction1bGDGameLayer: Object;
    l90Instruction1bGDobject: Object;
    l90Instruction1bX: INTEGER;
    l90Instruction1bY: INTEGER;
    l90Instruction1bRectangle: Object;
BEGIN
        l90Instruction1bSize := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1bRectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90Instruction1bSize # 0) THEN
            l90Instruction1bGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 0));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1bGDobject := jcast90Instruction1b(jgetf90gdObject9090cGDGameLayer(l90Instruction1bGDGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1bX := (l90x + jgetf90xP9090cInstruction1b(l90Instruction1bGDobject));
            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1bY := (l90y + jgetf90yP9090cInstruction1b(l90Instruction1bGDobject));
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            l90Instruction1bRectangle := Rectangle9090new9039090hOII(jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90Instruction1bX, l90Instruction1bY), jm90Width9019090hO9090cInstruction1b(l90Instruction1bGDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)), jm90Height9019090hO9090cInstruction1b(l90Instruction1bGDobject, jgetf90graphics9090cGD1SpecialAnimationGlobals(this.f90globals)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(jgetf90Instruction1bRectangleList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction1bRectangle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90textObjectText59029090pII90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90open9009090p90rV*();
BEGIN
        jm90addListenerInterface9019090hO9090cBasicMotionGesturesHandler(BasicMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerInterface9019090hO9090cMovedMotionGesturesHandler(MovedMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerInterface9019090hO9090cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90open9009090h9090cGDFormInputProcessor(GDFormInputProcessor9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90open9009090p90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90close9009090p90rV*();
  VAR
    l90motionEventListOfList: JObjArray;
    l90size: INTEGER;
    l90motionEventList: Object;
    l90index: INTEGER;
BEGIN
        jm90close9009090h9090cGDFormInputProcessor(GDFormInputProcessor9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cMovedMotionGesturesHandler(MovedMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cBasicMotionGesturesHandler(BasicMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler9090s90getInstance9009090h(), jgetf90eventListenerInterfaceLastPoint9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90motionEventListOfList := jgetf90motionEventListOfList9090cGD1SpecialAnimationGlobals(this.f90globals);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(l90motionEventListOfList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90motionEventList := l90motionEventListOfList.a[l90index];
            jm90clear9009090h9090cBasicArrayList(l90motionEventList);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90lastMotionGestureInput9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90NO90MOTION9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory));
        IF jr90exc # NIL THEN RETURN END;
END m90close9009090p90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90reinitInstances9009090p90rV*();
  VAR
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90size: INTEGER;
    l90gameLayer: Object;
    l90index: INTEGER;
BEGIN
        IF (~this.f90clear) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGD1SpecialAnimationGlobals(this.f90globals);
        IF jr90exc # NIL THEN RETURN END;
        l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
        IF jr90exc # NIL THEN RETURN END;
        
        
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90BackgroundGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90BackgroundGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90BackgroundGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90TitleGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90TitleGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90TitleGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction1GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90Instruction1GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction2GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction2GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90Instruction2GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1bGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90Instruction1bGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90gameLayer)), l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90gameLayer));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90gameLayer, l90allBinaryGameLayerManager);
            IF jr90exc # NIL THEN RETURN END;
            jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90Instruction1bGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90build9009090h9090cGD1SpecialAnimationBuilder(this.f90builder);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("This layout should not be the highscore layout"), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90highscoreSubmissionComplete9090cGD1SpecialAnimationGlobals(this.f90globals), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clear := FALSE;
END m90reinitInstances9009090p90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90reset9009090p90rV*();
BEGIN
        this.f90clear := TRUE;
        jm90reset9009090h9090cGDFormInputProcessor(GDFormInputProcessor9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90BackgroundCacheGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90TitleRectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90TitleCacheGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction1RectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction1CacheGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction2RectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction2CacheGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction1bRectangleList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(jgetf90Instruction1bCacheGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cGDNodes(this.f90gdNodes);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GD1SpecialAnimationDesc) m90getGlobals9009090p90rO*(): Object;
BEGIN
        RETURN this.f90globals;
    RETURN NIL;
END m90getGlobals9009090p90rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
