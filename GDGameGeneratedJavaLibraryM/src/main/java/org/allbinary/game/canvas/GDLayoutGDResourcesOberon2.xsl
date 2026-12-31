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
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationGDResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationGDResources* = POINTER TO GD0SpecialAnimationGDResourcesDesc;
  GD0SpecialAnimationGDResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90pointFactory*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90globals*: Object;
    f90specialAnimationResources*: Object;
    f90animationInterfaceFactoryInterfaceFactory*: Object;
    f90EnemyGDGameLayerFactoryList*: Object;
    f90Invader1AnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Invader1ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Invader1LayerInfo*: Object;
    f90Invader1RectangleArrayOfArrays*: JObjArray;
    f90Invader2AnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Invader2ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Invader2LayerInfo*: Object;
    f90Invader2RectangleArrayOfArrays*: JObjArray;
    f90Invader3AnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Invader3ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Invader3LayerInfo*: Object;
    f90Invader3RectangleArrayOfArrays*: JObjArray;
    f90ShipAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90ShipProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90ShipLayerInfo*: Object;
    f90ShipRectangleArrayOfArrays*: JObjArray;
    f90BackgroundAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BackgroundLayerInfo*: Object;
    f90BackgroundRectangleArrayOfArrays*: JObjArray;
    f90BulletAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BulletProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BulletLayerInfo*: Object;
    f90BulletRectangleArrayOfArrays*: JObjArray;
    f90LeftAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90LeftProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90LeftLayerInfo*: Object;
    f90LeftRectangleArrayOfArrays*: JObjArray;
    f90RightAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90RightProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90RightLayerInfo*: Object;
    f90RightRectangleArrayOfArrays*: JObjArray;
    f90FireAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90FireProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90FireLayerInfo*: Object;
    f90FireRectangleArrayOfArrays*: JObjArray;
    f90ScoreTEXTAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90ScoreTEXTLayerInfo*: Object;
    f90ScoreTEXTRectangleArrayOfArrays*: JObjArray;
    f90ScoreNUMAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90ScoreNUMLayerInfo*: Object;
    f90ScoreNUMRectangleArrayOfArrays*: JObjArray;
    f90UFOAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90UFOProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90UFOLayerInfo*: Object;
    f90UFORectangleArrayOfArrays*: JObjArray;
    f90BombAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BombProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BombLayerInfo*: Object;
    f90BombRectangleArrayOfArrays*: JObjArray;
    f90CountAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90CountProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90CountLayerInfo*: Object;
    f90CountRectangleArrayOfArrays*: JObjArray;
    f90BombTextNUMAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BombTextNUMLayerInfo*: Object;
    f90BombTextNUMRectangleArrayOfArrays*: JObjArray;
    f90BaseAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BaseProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BaseLayerInfo*: Object;
    f90BaseRectangleArrayOfArrays*: JObjArray;
    f90Invader1GDGameLayerFactory*: Object;
    f90Invader2GDGameLayerFactory*: Object;
    f90Invader3GDGameLayerFactory*: Object;
    f90ShipGDGameLayerFactory*: Object;
    f90BackgroundGDGameLayerFactory*: Object;
    f90BulletGDGameLayerFactory*: Object;
    f90LeftGDGameLayerFactory*: Object;
    f90RightGDGameLayerFactory*: Object;
    f90FireGDGameLayerFactory*: Object;
    f90ScoreTEXTGDGameLayerFactory*: Object;
    f90ScoreNUMGDGameLayerFactory*: Object;
    f90UFOGDGameLayerFactory*: Object;
    f90BombGDGameLayerFactory*: Object;
    f90CountGDGameLayerFactory*: Object;
    f90BombTextNUMGDGameLayerFactory*: Object;
    f90BaseGDGameLayerFactory*: Object;
  END;
VAR
  GD0SpecialAnimationGDResources9090sinit: BOOLEAN;
  GD0SpecialAnimationGDResources9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationGDResources9090sget90instance*(): Object; BEGIN GD0SpecialAnimationGDResources9090clinit(); RETURN GD0SpecialAnimationGDResources9090sv90instance END GD0SpecialAnimationGDResources9090sget90instance;
PROCEDURE GD0SpecialAnimationGDResources9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationGDResources9090clinit(); GD0SpecialAnimationGDResources9090sv90instance := v; RETURN v END GD0SpecialAnimationGDResources9090sset90instance;
PROCEDURE GD0SpecialAnimationGDResources9090clinit*();
BEGIN
    IF GD0SpecialAnimationGDResources9090sinit THEN RETURN END;
    GD0SpecialAnimationGDResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationGDResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGDResources9090clinit;
PROCEDURE GD0SpecialAnimationGDResources9090initFields*(this: GD0SpecialAnimationGDResources);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GD0SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationInterfaceFactoryInterfaceFactory := GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyGDGameLayerFactoryList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader1GDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader2GDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader3GDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BulletGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFOGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGDResources9090initFields;
PROCEDURE GD0SpecialAnimationGDResources9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD0SpecialAnimationGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationGDResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationGDResources9090sget90instance(), GD0SpecialAnimationGDResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationGDResources(GD0SpecialAnimationGDResources9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationGDResources9090s90getInstanceOrCreate9009090p;
PROCEDURE GD0SpecialAnimationGDResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationGDResources(GD0SpecialAnimationGDResources9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationGDResources9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationGDResources9090init9009090p*(this: GD0SpecialAnimationGDResources);
  VAR
    l90scale: REAL;
    l90colorAsInt: INTEGER;
    l90basicColor: Object;
    l90size: INTEGER;
    l90animationInterfaceFactoryInterfaceComposite1: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite1: Object;
    l90Invader1BehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite2: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite2: Object;
    l90Invader2BehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite3: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite3: Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    l90Invader3BehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite4: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite4: Object;
    l90ShipBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite5: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite5: Object;
    l90BackgroundBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite6: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite6: Object;
    l90BulletBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite7: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite7: Object;
    l90LeftBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite8: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite8: Object;
    l90RightBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite99: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite99: Object;
    l90FireBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite10: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite10: Object;
    l90ScoreTEXTBehaviorList: Object;
    l90ScoreTEXTCustomTextAnimationFactory: Object;
    l90animationInterfaceFactoryInterfaceComposite11: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite11: Object;
    l90ScoreNUMBehaviorList: Object;
    l90ScoreNUMCustomTextAnimationFactory: Object;
    l90animationInterfaceFactoryInterfaceComposite12: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite12: Object;
    l90UFOBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite13: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite13: Object;
    l90BombBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite14: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite14: Object;
    l90CountBehaviorList: Object;
    l90CountCustomTextAnimationFactory: Object;
    l90animationInterfaceFactoryInterfaceComposite15: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite15: Object;
    l90BombTextNUMBehaviorList: Object;
    l90BombTextNUMCustomTextAnimationFactory: Object;
    l90animationInterfaceFactoryInterfaceComposite16: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite16: Object;
    l90BaseBehaviorList: Object;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationGDResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jm90getScaleThreed9019090hF9090cGDConfig(GDConfig9090s90getInstance9009090h(), jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        jm90init9019090hI9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, 0);
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := 0;
        
        l90size := 0;
        l90animationInterfaceFactoryInterfaceComposite1 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER190ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader1AnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite1));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite1 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER190PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader1ProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite1));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader1LayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER190RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader1RectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER190ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader1BehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader1GDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90Invader1GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90Invader1GDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90putObj(jr90newObjArray(2), 0, jgetf90EnemyGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), 1, jgetf90Invader1GroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90Invader1BehaviorList, this.f90Invader1AnimationInterfaceFactoryInterfaceArray, this.f90Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, this.f90Invader1LayerInfo, this.f90Invader1RectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite2 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER290ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2AnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite2));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite2 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER290PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2ProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite2));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2LayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER290RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2RectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER290ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader2BehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2GDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90Invader2GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90Invader2GDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90putObj(jr90newObjArray(2), 0, jgetf90EnemyGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), 1, jgetf90Invader2GroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90Invader2BehaviorList, this.f90Invader2AnimationInterfaceFactoryInterfaceArray, this.f90Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, this.f90Invader2LayerInfo, this.f90Invader2RectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite3 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER390ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3AnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite3));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite3 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER390PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3ProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite3));
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.f90Invader3LayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER390RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3RectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INVADER390ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Invader3BehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3GDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90Invader3GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90Invader3GDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90putObj(jr90newObjArray(2), 0, jgetf90EnemyGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), 1, jgetf90Invader3GroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90Invader3BehaviorList, this.f90Invader3AnimationInterfaceFactoryInterfaceArray, this.f90Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, this.f90Invader3LayerInfo, this.f90Invader3RectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite4 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SHIP90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite4));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite4 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SHIP90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite4));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SHIP90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SHIP90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90ShipBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90ShipGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90ShipGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90ShipBehaviorList, this.f90ShipAnimationInterfaceFactoryInterfaceArray, this.f90ShipProceduralAnimationInterfaceFactoryInterfaceArray, this.f90ShipLayerInfo, this.f90ShipRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite5 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite5));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite5 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite5));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BackgroundGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90BackgroundGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90BackgroundBehaviorList, this.f90BackgroundAnimationInterfaceFactoryInterfaceArray, this.f90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.f90BackgroundLayerInfo, this.f90BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite6 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BULLET90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite6));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite6 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BULLET90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite6));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BULLET90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BULLET90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BulletBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BulletGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90BulletGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90BulletBehaviorList, this.f90BulletAnimationInterfaceFactoryInterfaceArray, this.f90BulletProceduralAnimationInterfaceFactoryInterfaceArray, this.f90BulletLayerInfo, this.f90BulletRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite7 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90LEFT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite7));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite7 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90LEFT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite7));
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90LEFT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90LEFT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90LeftBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90LeftGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90LeftGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90LeftBehaviorList, this.f90LeftAnimationInterfaceFactoryInterfaceArray, this.f90LeftProceduralAnimationInterfaceFactoryInterfaceArray, this.f90LeftLayerInfo, this.f90LeftRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite8 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90RIGHT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite8));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite8 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90RIGHT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite8));
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90RIGHT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90RIGHT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90RightBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90RightGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90RightGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90RightBehaviorList, this.f90RightAnimationInterfaceFactoryInterfaceArray, this.f90RightProceduralAnimationInterfaceFactoryInterfaceArray, this.f90RightLayerInfo, this.f90RightRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite99 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90FIRE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite99));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite99 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90FIRE90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite99));
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90FIRE90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90FIRE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90FireBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90FireGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90FireGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90FireBehaviorList, this.f90FireAnimationInterfaceFactoryInterfaceArray, this.f90FireProceduralAnimationInterfaceFactoryInterfaceArray, this.f90FireLayerInfo, this.f90FireRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite10 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORETEXT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreTEXTAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite10));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite10 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORETEXT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite10));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreTEXTLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORETEXT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreTEXTRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORETEXT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreTEXTBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 255, 255, 255);
        IF jr90exc # NIL THEN RETURN END;
        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        l90ScoreTEXTCustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90ScoreTEXTAnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90ScoreTEXTCustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90ScoreTEXTLayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90ScoreTEXTCustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90ScoreTEXTLayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90ScoreTEXTCustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreTEXTGDGameLayerFactory := GD0SpecialAnimationGDResources9019090anew(this, l90ScoreTEXTCustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90ScoreTEXTGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90ScoreTEXTGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90ScoreTEXTBehaviorList, this.f90ScoreTEXTAnimationInterfaceFactoryInterfaceArray, this.f90ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, this.f90ScoreTEXTLayerInfo, this.f90ScoreTEXTRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite11 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORENUM90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreNUMAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite11));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite11 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORENUM90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite11));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreNUMLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORENUM90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreNUMRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90SCORENUM90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreNUMBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 255, 255, 255);
        IF jr90exc # NIL THEN RETURN END;
        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
        IF jr90exc # NIL THEN RETURN END;
        l90ScoreNUMCustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90ScoreNUMAnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90ScoreNUMCustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90ScoreNUMLayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90ScoreNUMCustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90ScoreNUMLayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90ScoreNUMCustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreNUMGDGameLayerFactory := GD0SpecialAnimationGDResources9029090anew(this, l90ScoreNUMCustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90ScoreNUMGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90ScoreNUMGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90ScoreNUMBehaviorList, this.f90ScoreNUMAnimationInterfaceFactoryInterfaceArray, this.f90ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.f90ScoreNUMLayerInfo, this.f90ScoreNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite12 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90UFO90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFOAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite12));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite12 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90UFO90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFOProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite12));
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFOLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90UFO90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFORectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90UFO90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90UFOBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFOGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90UFOGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90UFOGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90UFOBehaviorList, this.f90UFOAnimationInterfaceFactoryInterfaceArray, this.f90UFOProceduralAnimationInterfaceFactoryInterfaceArray, this.f90UFOLayerInfo, this.f90UFORectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite13 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMB90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite13));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite13 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMB90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite13));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMB90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMB90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        l90BombBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BombGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90BombGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90BombBehaviorList, this.f90BombAnimationInterfaceFactoryInterfaceArray, this.f90BombProceduralAnimationInterfaceFactoryInterfaceArray, this.f90BombLayerInfo, this.f90BombRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite14 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90COUNT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90CountAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite14));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite14 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90COUNT90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90CountProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite14));
        IF jr90exc # NIL THEN RETURN END;
        this.f90CountLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90COUNT90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90CountRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90COUNT90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90CountBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 255, 255, 255);
        IF jr90exc # NIL THEN RETURN END;
        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
        IF jr90exc # NIL THEN RETURN END;
        l90CountCustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90CountAnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90CountCustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90CountLayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90CountCustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90CountLayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90CountCustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90CountGDGameLayerFactory := GD0SpecialAnimationGDResources9039090anew(this, l90CountCustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90CountGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90CountGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90CountBehaviorList, this.f90CountAnimationInterfaceFactoryInterfaceArray, this.f90CountProceduralAnimationInterfaceFactoryInterfaceArray, this.f90CountLayerInfo, this.f90CountRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite15 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMBTEXTNUM90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombTextNUMAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite15));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite15 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMBTEXTNUM90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite15));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombTextNUMLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMBTEXTNUM90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombTextNUMRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BOMBTEXTNUM90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BombTextNUMBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 255, 255, 255);
        IF jr90exc # NIL THEN RETURN END;
        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
        IF jr90exc # NIL THEN RETURN END;
        l90BombTextNUMCustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90BombTextNUMAnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90BombTextNUMCustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90BombTextNUMLayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90BombTextNUMCustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90BombTextNUMLayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90BombTextNUMCustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombTextNUMGDGameLayerFactory := GD0SpecialAnimationGDResources9049090anew(this, l90BombTextNUMCustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BombTextNUMGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90BombTextNUMGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90BombTextNUMBehaviorList, this.f90BombTextNUMAnimationInterfaceFactoryInterfaceArray, this.f90BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.f90BombTextNUMLayerInfo, this.f90BombTextNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite16 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BASE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite16));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite16 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BASE90PROCEDURAL90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite16));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseLayerInfo := jm90getRectangle9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BASE90RECTANGLE90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BASE90ANIMATION90NAME9090cGD0SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BaseBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90BaseGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), jgetf90BaseGDGameLayerDestroyedList9090cGD0SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90BaseGroupInterface9090cGD0SpecialAnimationGlobals(this.f90globals)), l90BaseBehaviorList, this.f90BaseAnimationInterfaceFactoryInterfaceArray, this.f90BaseProceduralAnimationInterfaceFactoryInterfaceArray, this.f90BaseLayerInfo, this.f90BaseRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerFactoryList, this.f90Invader1GDGameLayerFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerFactoryList, this.f90Invader2GDGameLayerFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerFactoryList, this.f90Invader3GDGameLayerFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGDResources9090init9009090p;
PROCEDURE GD0SpecialAnimationGDResources9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationGDResources;
BEGIN
    GD0SpecialAnimationGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationGDResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationGDResources9090new9009090p;

(*jclass GD0SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_1 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources901* = POINTER TO GD0SpecialAnimationGDResources901Desc;
  GD0SpecialAnimationGDResources901Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD0SpecialAnimationGDResources901*: Object;
    f90c90ScoreTEXTCustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD0SpecialAnimationGDResources9019090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationGDResources9019090clinit*(); BEGIN END GD0SpecialAnimationGDResources9019090clinit;
PROCEDURE GD0SpecialAnimationGDResources9019090initFields*(this: GD0SpecialAnimationGDResources901);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGDResources9019090initFields;
PROCEDURE GD0SpecialAnimationGDResources9019090anew*(l90jouter: Object; c90ScoreTEXTCustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationGDResources901 := l90jouter;
    this.f90c90ScoreTEXTCustomTextAnimationFactory := c90ScoreTEXTCustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationGDResources9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationGDResources9019090anew;
(*jparams GD0SpecialAnimationGDResources_1__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationGDResources901Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90ScoreTEXTCustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

(*jclass GD0SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_2 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources902* = POINTER TO GD0SpecialAnimationGDResources902Desc;
  GD0SpecialAnimationGDResources902Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD0SpecialAnimationGDResources902*: Object;
    f90c90ScoreNUMCustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD0SpecialAnimationGDResources9029090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationGDResources9029090clinit*(); BEGIN END GD0SpecialAnimationGDResources9029090clinit;
PROCEDURE GD0SpecialAnimationGDResources9029090initFields*(this: GD0SpecialAnimationGDResources902);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGDResources9029090initFields;
PROCEDURE GD0SpecialAnimationGDResources9029090anew*(l90jouter: Object; c90ScoreNUMCustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationGDResources902 := l90jouter;
    this.f90c90ScoreNUMCustomTextAnimationFactory := c90ScoreNUMCustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationGDResources9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationGDResources9029090anew;
(*jparams GD0SpecialAnimationGDResources_2__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationGDResources902Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90ScoreNUMCustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

(*jclass GD0SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_3 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources903* = POINTER TO GD0SpecialAnimationGDResources903Desc;
  GD0SpecialAnimationGDResources903Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD0SpecialAnimationGDResources903*: Object;
    f90c90CountCustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD0SpecialAnimationGDResources9039090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationGDResources9039090clinit*(); BEGIN END GD0SpecialAnimationGDResources9039090clinit;
PROCEDURE GD0SpecialAnimationGDResources9039090initFields*(this: GD0SpecialAnimationGDResources903);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGDResources9039090initFields;
PROCEDURE GD0SpecialAnimationGDResources9039090anew*(l90jouter: Object; c90CountCustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources903;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationGDResources903 := l90jouter;
    this.f90c90CountCustomTextAnimationFactory := c90CountCustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationGDResources9039090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationGDResources9039090anew;
(*jparams GD0SpecialAnimationGDResources_3__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationGDResources903Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90CountCustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

(*jclass GD0SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_4 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources904* = POINTER TO GD0SpecialAnimationGDResources904Desc;
  GD0SpecialAnimationGDResources904Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD0SpecialAnimationGDResources904*: Object;
    f90c90BombTextNUMCustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD0SpecialAnimationGDResources9049090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationGDResources9049090clinit*(); BEGIN END GD0SpecialAnimationGDResources9049090clinit;
PROCEDURE GD0SpecialAnimationGDResources9049090initFields*(this: GD0SpecialAnimationGDResources904);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGDResources9049090initFields;
PROCEDURE GD0SpecialAnimationGDResources9049090anew*(l90jouter: Object; c90BombTextNUMCustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources904;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0SpecialAnimationGDResources904 := l90jouter;
    this.f90c90BombTextNUMCustomTextAnimationFactory := c90BombTextNUMCustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0SpecialAnimationGDResources9049090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationGDResources9049090anew;
(*jparams GD0SpecialAnimationGDResources_4__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD0SpecialAnimationGDResources904Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90BombTextNUMCustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationGDResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationGDResources* = POINTER TO GD1SpecialAnimationGDResourcesDesc;
  GD1SpecialAnimationGDResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90pointFactory*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90globals*: Object;
    f90specialAnimationResources*: Object;
    f90animationInterfaceFactoryInterfaceFactory*: Object;
    f90BackgroundAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90BackgroundLayerInfo*: Object;
    f90BackgroundRectangleArrayOfArrays*: JObjArray;
    f90TitleAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90TitleProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90TitleLayerInfo*: Object;
    f90TitleRectangleArrayOfArrays*: JObjArray;
    f90Instruction1AnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Instruction1LayerInfo*: Object;
    f90Instruction1RectangleArrayOfArrays*: JObjArray;
    f90Instruction2AnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Instruction2LayerInfo*: Object;
    f90Instruction2RectangleArrayOfArrays*: JObjArray;
    f90Instruction1bAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90Instruction1bLayerInfo*: Object;
    f90Instruction1bRectangleArrayOfArrays*: JObjArray;
    f90BackgroundGDGameLayerFactory*: Object;
    f90TitleGDGameLayerFactory*: Object;
    f90Instruction1GDGameLayerFactory*: Object;
    f90Instruction2GDGameLayerFactory*: Object;
    f90Instruction1bGDGameLayerFactory*: Object;
  END;
VAR
  GD1SpecialAnimationGDResources9090sinit: BOOLEAN;
  GD1SpecialAnimationGDResources9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationGDResources9090sget90instance*(): Object; BEGIN GD1SpecialAnimationGDResources9090clinit(); RETURN GD1SpecialAnimationGDResources9090sv90instance END GD1SpecialAnimationGDResources9090sget90instance;
PROCEDURE GD1SpecialAnimationGDResources9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationGDResources9090clinit(); GD1SpecialAnimationGDResources9090sv90instance := v; RETURN v END GD1SpecialAnimationGDResources9090sset90instance;
PROCEDURE GD1SpecialAnimationGDResources9090clinit*();
BEGIN
    IF GD1SpecialAnimationGDResources9090sinit THEN RETURN END;
    GD1SpecialAnimationGDResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationGDResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGDResources9090clinit;
PROCEDURE GD1SpecialAnimationGDResources9090initFields*(this: GD1SpecialAnimationGDResources);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GD1SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationInterfaceFactoryInterfaceFactory := GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1GDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2GDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bGDGameLayerFactory := NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGDResources9090initFields;
PROCEDURE GD1SpecialAnimationGDResources9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD1SpecialAnimationGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationGDResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationGDResources9090sget90instance(), GD1SpecialAnimationGDResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationGDResources(GD1SpecialAnimationGDResources9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationGDResources9090s90getInstanceOrCreate9009090p;
PROCEDURE GD1SpecialAnimationGDResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationGDResources(GD1SpecialAnimationGDResources9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationGDResources9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationGDResources9090init9009090p*(this: GD1SpecialAnimationGDResources);
  VAR
    l90scale: REAL;
    l90colorAsInt: INTEGER;
    l90basicColor: Object;
    l90size: INTEGER;
    l90animationInterfaceFactoryInterfaceComposite1: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite1: Object;
    l90BackgroundBehaviorList: Object;
    l90animationInterfaceFactoryInterfaceComposite2: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite2: Object;
    l90TitleBehaviorList: Object;
    l90TitleCustomTextAnimationFactory: Object;
    l90animationInterfaceFactoryInterfaceComposite3: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite3: Object;
    l90Instruction1BehaviorList: Object;
    l90Instruction1CustomTextAnimationFactory: Object;
    l90animationInterfaceFactoryInterfaceComposite4: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite4: Object;
    l90Instruction2BehaviorList: Object;
    l90Instruction2CustomTextAnimationFactory: Object;
    l90animationInterfaceFactoryInterfaceComposite5: Object;
    l90baseAnimationInterfaceFactoryInterfaceComposite5: Object;
    l90Instruction1bBehaviorList: Object;
    l90Instruction1bCustomTextAnimationFactory: Object;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationGDResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jm90getScaleThreed9019090hF9090cGDConfig(GDConfig9090s90getInstance9009090h(), jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        jm90init9019090hI9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, 1);
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := 0;
        
        l90size := 0;
        l90animationInterfaceFactoryInterfaceComposite1 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite1));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite1 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite1));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundLayerInfo := jm90getRectangle9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90BACKGROUND90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90BackgroundBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundGDGameLayerFactory := GDCustomGameLayerFactory9090new90109090hOOOAOOAOAOOAO2O(NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90BackgroundGDGameLayerDestroyedList9090cGD1SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90BackgroundGroupInterface9090cGD1SpecialAnimationGlobals(this.f90globals)), l90BackgroundBehaviorList, this.f90BackgroundAnimationInterfaceFactoryInterfaceArray, this.f90BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.f90BackgroundLayerInfo, this.f90BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h());
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite2 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90TITLE90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90TitleAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite2));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite2 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90TITLE90PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90TitleProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite2));
        IF jr90exc # NIL THEN RETURN END;
        this.f90TitleLayerInfo := jm90getRectangle9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90TITLE90RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90TitleRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90TITLE90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90TitleBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 178, 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
        IF jr90exc # NIL THEN RETURN END;
        l90TitleCustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90TitleAnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90TitleCustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90TitleLayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90TitleCustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90TitleLayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90TitleCustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90TitleGDGameLayerFactory := GD1SpecialAnimationGDResources9019090anew(this, l90TitleCustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90TitleGDGameLayerDestroyedList9090cGD1SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90TitleGroupInterface9090cGD1SpecialAnimationGlobals(this.f90globals)), l90TitleBehaviorList, this.f90TitleAnimationInterfaceFactoryInterfaceArray, this.f90TitleProceduralAnimationInterfaceFactoryInterfaceArray, this.f90TitleLayerInfo, this.f90TitleRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite3 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION190ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1AnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite3));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite3 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION190PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite3));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1LayerInfo := jm90getRectangle9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION190RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1RectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION190ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1BehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 250, 251, 133);
        IF jr90exc # NIL THEN RETURN END;
        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1CustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90Instruction1AnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90Instruction1CustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90Instruction1LayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90Instruction1CustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90Instruction1LayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90Instruction1CustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1GDGameLayerFactory := GD1SpecialAnimationGDResources9029090anew(this, l90Instruction1CustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90Instruction1GDGameLayerDestroyedList9090cGD1SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90Instruction1GroupInterface9090cGD1SpecialAnimationGlobals(this.f90globals)), l90Instruction1BehaviorList, this.f90Instruction1AnimationInterfaceFactoryInterfaceArray, this.f90Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, this.f90Instruction1LayerInfo, this.f90Instruction1RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite4 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION290ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction2AnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite4));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite4 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION290PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite4));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction2LayerInfo := jm90getRectangle9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION290RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction2RectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION290ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction2BehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 145, 218, 76);
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction2CustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90Instruction2AnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90Instruction2CustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90Instruction2LayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90Instruction2CustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90Instruction2LayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90Instruction2CustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction2GDGameLayerFactory := GD1SpecialAnimationGDResources9039090anew(this, l90Instruction2CustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90Instruction2GDGameLayerDestroyedList9090cGD1SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90Instruction2GroupInterface9090cGD1SpecialAnimationGlobals(this.f90globals)), l90Instruction2BehaviorList, this.f90Instruction2AnimationInterfaceFactoryInterfaceArray, this.f90Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, this.f90Instruction2LayerInfo, this.f90Instruction2RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90animationInterfaceFactoryInterfaceComposite5 := jcast90AnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION1B90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1bAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getAnimationInterfaceFactoryInterfaceArray9009090h9090cAnimationInterfaceFactoryInterfaceComposite(l90animationInterfaceFactoryInterfaceComposite5));
        IF jr90exc # NIL THEN RETURN END;
        l90baseAnimationInterfaceFactoryInterfaceComposite5 := (jcast90BaseAnimationInterfaceFactoryInterfaceComposite(jm90getBasicAnimationInterfaceFactoryInstance9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION1B90PROCEDURAL90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray := jr90toObjArray(jm90getBasicAnimationInterfaceFactoryInterfaceArray9009090h9090cBaseAnimationInterfaceFactoryInterfaceComposite(l90baseAnimationInterfaceFactoryInterfaceComposite5));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1bLayerInfo := jm90getRectangle9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION1B90RECTANGLE90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1bRectangleArrayOfArrays := jm90getRectangleArrayOfArrays9019090hT9090cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, jgetf90INSTRUCTION1B90ANIMATION90NAME9090cGD1SpecialAnimationResources(this.f90specialAnimationResources));
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1bBehaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 250, 251, 133);
        IF jr90exc # NIL THEN RETURN END;
        l90basicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, l90colorAsInt);
        IF jr90exc # NIL THEN RETURN END;
        l90Instruction1bCustomTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90Instruction1bAnimationInterfaceFactoryInterfaceArray.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cCustomTextAnimationFactory(l90Instruction1bCustomTextAnimationFactory), l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cRectangle(this.f90Instruction1bLayerInfo, jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(l90Instruction1bCustomTextAnimationFactory)))) / l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cRectangle(this.f90Instruction1bLayerInfo, (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90Instruction1bCustomTextAnimationFactory)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1bGDGameLayerFactory := GD1SpecialAnimationGDResources9049090anew(this, l90Instruction1bCustomTextAnimationFactory, l90scale, NullAnimationFactory9090s90getFactoryInstance9009090h(), jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), jgetf90Instruction1bGDGameLayerDestroyedList9090cGD1SpecialAnimationGlobals(this.f90globals), jr90putObj(jr90newObjArray(1), 0, jgetf90Instruction1bGroupInterface9090cGD1SpecialAnimationGlobals(this.f90globals)), l90Instruction1bBehaviorList, this.f90Instruction1bAnimationInterfaceFactoryInterfaceArray, this.f90Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, this.f90Instruction1bLayerInfo, this.f90Instruction1bRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGDResources9090init9009090p;
PROCEDURE GD1SpecialAnimationGDResources9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationGDResources;
BEGIN
    GD1SpecialAnimationGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationGDResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationGDResources9090new9009090p;

(*jclass GD1SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_1 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources901* = POINTER TO GD1SpecialAnimationGDResources901Desc;
  GD1SpecialAnimationGDResources901Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD1SpecialAnimationGDResources901*: Object;
    f90c90TitleCustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD1SpecialAnimationGDResources9019090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationGDResources9019090clinit*(); BEGIN END GD1SpecialAnimationGDResources9019090clinit;
PROCEDURE GD1SpecialAnimationGDResources9019090initFields*(this: GD1SpecialAnimationGDResources901);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGDResources9019090initFields;
PROCEDURE GD1SpecialAnimationGDResources9019090anew*(l90jouter: Object; c90TitleCustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationGDResources901 := l90jouter;
    this.f90c90TitleCustomTextAnimationFactory := c90TitleCustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationGDResources9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationGDResources9019090anew;
(*jparams GD1SpecialAnimationGDResources_1__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationGDResources901Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90TitleCustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

(*jclass GD1SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_2 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources902* = POINTER TO GD1SpecialAnimationGDResources902Desc;
  GD1SpecialAnimationGDResources902Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD1SpecialAnimationGDResources902*: Object;
    f90c90Instruction1CustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD1SpecialAnimationGDResources9029090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationGDResources9029090clinit*(); BEGIN END GD1SpecialAnimationGDResources9029090clinit;
PROCEDURE GD1SpecialAnimationGDResources9029090initFields*(this: GD1SpecialAnimationGDResources902);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGDResources9029090initFields;
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>PROCEDURE GD1SpecialAnimationGDResources9029090anew*(l90jouter: Object; c90Instruction1CustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationGDResources902 := l90jouter;
    this.f90c90Instruction1CustomTextAnimationFactory := c90Instruction1CustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationGDResources9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationGDResources9029090anew;
(*jparams GD1SpecialAnimationGDResources_2__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationGDResources902Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90Instruction1CustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

(*jclass GD1SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_3 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources903* = POINTER TO GD1SpecialAnimationGDResources903Desc;
  GD1SpecialAnimationGDResources903Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD1SpecialAnimationGDResources903*: Object;
    f90c90Instruction2CustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD1SpecialAnimationGDResources9039090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationGDResources9039090clinit*(); BEGIN END GD1SpecialAnimationGDResources9039090clinit;
PROCEDURE GD1SpecialAnimationGDResources9039090initFields*(this: GD1SpecialAnimationGDResources903);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGDResources9039090initFields;
PROCEDURE GD1SpecialAnimationGDResources9039090anew*(l90jouter: Object; c90Instruction2CustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources903;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationGDResources903 := l90jouter;
    this.f90c90Instruction2CustomTextAnimationFactory := c90Instruction2CustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationGDResources9039090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationGDResources9039090anew;
(*jparams GD1SpecialAnimationGDResources_3__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationGDResources903Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90Instruction2CustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

(*jclass GD1SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_4 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources904* = POINTER TO GD1SpecialAnimationGDResources904Desc;
  GD1SpecialAnimationGDResources904Desc* = RECORD (GDCustomGameLayerFactoryDesc)
    f90jouter90GD1SpecialAnimationGDResources904*: Object;
    f90c90Instruction1bCustomTextAnimationFactory*: Object;
    f90c90scale*: REAL;
    f90pointFactory*: Object;
  END;
VAR
  GD1SpecialAnimationGDResources9049090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationGDResources9049090clinit*(); BEGIN END GD1SpecialAnimationGDResources9049090clinit;
PROCEDURE GD1SpecialAnimationGDResources9049090initFields*(this: GD1SpecialAnimationGDResources904);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGDResources9049090initFields;
PROCEDURE GD1SpecialAnimationGDResources9049090anew*(l90jouter: Object; c90Instruction1bCustomTextAnimationFactory: Object; c90scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a99: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources904;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD1SpecialAnimationGDResources904 := l90jouter;
    this.f90c90Instruction1bCustomTextAnimationFactory := c90Instruction1bCustomTextAnimationFactory;
    this.f90c90scale := c90scale;
    GDCustomGameLayerFactory9090init90109090hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a99, a10);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD1SpecialAnimationGDResources9049090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationGDResources9049090anew;
(*jparams GD1SpecialAnimationGDResources_4__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GD1SpecialAnimationGDResources904Desc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90customTextAnimationFactory: Object;
    l90rectangle: Object;
BEGIN
                l90customTextAnimationFactory := jcast90CustomTextAnimationFactory(this.f90animationInterfaceFactoryInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90width9090cGDObject(l90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cCustomTextAnimationFactory(this.f90c90Instruction1bCustomTextAnimationFactory)))) / this.f90c90scale))));
                IF jr90exc # NIL THEN RETURN NIL END;
                jr90setget(jgetf90height9090cGDObject(l90gdObject), (jm90getHeight9009090h9090cCustomTextAnimationFactory(l90customTextAnimationFactory)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(this.f90pointFactory), (jm90getWidth9009090h(this.f90layerInfo)), (jm90getHeight9009090h(this.f90layerInfo)));
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
