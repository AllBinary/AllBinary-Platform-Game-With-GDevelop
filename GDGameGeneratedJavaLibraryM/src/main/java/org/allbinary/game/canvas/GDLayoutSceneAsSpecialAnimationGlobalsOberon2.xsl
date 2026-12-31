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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationGlobals extends GDSceneGlobals*)
TYPE
  GD0SpecialAnimationGlobals* = POINTER TO GD0SpecialAnimationGlobalsDesc;
  GD0SpecialAnimationGlobalsDesc* = RECORD (GDSceneGlobalsDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90groupFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90pointFactory*: Object;
    f90gdNodeUtil*: Object;
    f90touchMotionGestureFactory*: Object;
    f90PROCESS90RELEASE*: Object;
    f90highscoreSubmissionComplete*: BOOLEAN;
    f90LandscapeBasesGDNode*: Object;
    f90PortraitBasesGDNode*: Object;
    f90graphics*: Object;
    f90ENEMY90OBJECT90GROUPS90NAME*: Object;
    f90EnemyGroupInterface*: Object;
    f90EnemyGDGameLayerListOfList*: Object;
    f90EnemyGDGameLayerRemoveListOfList*: Object;
    f90EnemyCacheGDGameLayerListOfList*: Object;
    f90EnemyGDConditionWithGroupActionsList*: Object;
    f90Invader1GDGameLayerList*: Object;
    f90Invader1RemoveList*: Object;
    f90Invader1RectangleList*: Object;
    f90INVADER*: Object;
    f90Invader2GDGameLayerList*: Object;
    f90Invader2RemoveList*: Object;
    f90Invader2RectangleList*: Object;
    f90Invader3GDGameLayerList*: Object;
    f90Invader3RemoveList*: Object;
    f90Invader3RectangleList*: Object;
    f90ShipGDGameLayerList*: Object;
    f90ShipRemoveList*: Object;
    f90ShipRectangleList*: Object;
    f90SHIP*: Object;
    f90BackgroundGDGameLayerList*: Object;
    f90BackgroundRemoveList*: Object;
    f90BackgroundRectangleList*: Object;
    f90BulletGDGameLayerList*: Object;
    f90BulletRemoveList*: Object;
    f90BulletRectangleList*: Object;
    f90LeftGDGameLayerList*: Object;
    f90LeftRemoveList*: Object;
    f90LeftRectangleList*: Object;
    f90RightGDGameLayerList*: Object;
    f90RightRemoveList*: Object;
    f90RightRectangleList*: Object;
    f90FireGDGameLayerList*: Object;
    f90FireRemoveList*: Object;
    f90FireRectangleList*: Object;
    f90ScoreTEXTGDGameLayerList*: Object;
    f90ScoreTEXTRemoveList*: Object;
    f90ScoreTEXTRectangleList*: Object;
    f90ScoreNUMGDGameLayerList*: Object;
    f90ScoreNUMRemoveList*: Object;
    f90ScoreNUMRectangleList*: Object;
    f90UFOGDGameLayerList*: Object;
    f90UFORemoveList*: Object;
    f90UFORectangleList*: Object;
    f90BombGDGameLayerList*: Object;
    f90BombRemoveList*: Object;
    f90BombRectangleList*: Object;
    f90CountGDGameLayerList*: Object;
    f90CountRemoveList*: Object;
    f90CountRectangleList*: Object;
    f90BombTextNUMGDGameLayerList*: Object;
    f90BombTextNUMRemoveList*: Object;
    f90BombTextNUMRectangleList*: Object;
    f90BaseGDGameLayerList*: Object;
    f90BaseRemoveList*: Object;
    f90BaseRectangleList*: Object;
    f90ShipGDInstanceGDGameLayerList*: Object;
    f90BackgroundGDInstanceGDGameLayerList*: Object;
    f90LeftGDInstanceGDGameLayerList*: Object;
    f90RightGDInstanceGDGameLayerList*: Object;
    f90FireGDInstanceGDGameLayerList*: Object;
    f90ScoreTEXTGDInstanceGDGameLayerList*: Object;
    f90ScoreNUMGDInstanceGDGameLayerList*: Object;
    f90CountGDInstanceGDGameLayerList*: Object;
    f90BombTextNUMGDInstanceGDGameLayerList*: Object;
    f90BaseGDInstanceGDGameLayerList*: Object;
    f90destroyOutsideBehavior*: Object;
    f90Invader1CacheGDGameLayerList*: Object;
    f90Invader2CacheGDGameLayerList*: Object;
    f90Invader3CacheGDGameLayerList*: Object;
    f90ShipCacheGDGameLayerList*: Object;
    f90BackgroundCacheGDGameLayerList*: Object;
    f90BulletCacheGDGameLayerList*: Object;
    f90LeftCacheGDGameLayerList*: Object;
    f90RightCacheGDGameLayerList*: Object;
    f90FireCacheGDGameLayerList*: Object;
    f90ScoreTEXTCacheGDGameLayerList*: Object;
    f90ScoreNUMCacheGDGameLayerList*: Object;
    f90UFOCacheGDGameLayerList*: Object;
    f90BombCacheGDGameLayerList*: Object;
    f90CountCacheGDGameLayerList*: Object;
    f90BombTextNUMCacheGDGameLayerList*: Object;
    f90BaseCacheGDGameLayerList*: Object;
    f90INVADER190OBJECT90NAME*: Object;
    f90INVADER290OBJECT90NAME*: Object;
    f90INVADER390OBJECT90NAME*: Object;
    f90SHIP90OBJECT90NAME*: Object;
    f90BACKGROUND90OBJECT90NAME*: Object;
    f90BULLET90OBJECT90NAME*: Object;
    f90LEFT90OBJECT90NAME*: Object;
    f90RIGHT90OBJECT90NAME*: Object;
    f90FIRE90OBJECT90NAME*: Object;
    f90SCORETEXT90OBJECT90NAME*: Object;
    f90SCORENUM90OBJECT90NAME*: Object;
    f90UFO90OBJECT90NAME*: Object;
    f90BOMB90OBJECT90NAME*: Object;
    f90COUNT90OBJECT90NAME*: Object;
    f90BOMBTEXTNUM90OBJECT90NAME*: Object;
    f90BASE90OBJECT90NAME*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90SPRITE*: Object;
    f90TEXTOBJECT9090TEXT*: Object;
    f90enemyDirection*: INTEGER;
    f90enemyCount*: INTEGER;
    f90delayNominator*: INTEGER;
    f90enemyRow*: INTEGER;
    f90invader1Count*: INTEGER;
    f90invader2Count*: INTEGER;
    f90invader3Count*: INTEGER;
    f90UFOTime*: LONGINT;
    f90bombCount*: INTEGER;
    f90randomValue*: INTEGER;
    f90BOMB90MAX*: INTEGER;
    f90bombFrequency*: INTEGER;
    f90InvaderTimerTimeDelayHelper*: Object;
    f90mouseButtonGDNode90199564*: Object;
    f90UFOTimerTimeDelayHelper*: Object;
    f90eventListenerInterfaceLastPoint*: Object;
    f90lastPointGDNode*: Object;
    f90inUseMotionEventListIndex*: INTEGER;
    f90processingMotionEventListIndex*: INTEGER;
    f90motionEventListOfList*: JObjArray;
    f90inUseScrollingMotionEventListIndex*: INTEGER;
    f90processingScrollingMotionEventListIndex*: INTEGER;
    f90scrollingMotionEventListOfList*: JObjArray;
    f90lastMotionGestureInput*: Object;
    f90lastScrollingMotionGestureInput*: Object;
    f90Invader1GroupInterface*: Object;
    f90Invader2GroupInterface*: Object;
    f90Invader3GroupInterface*: Object;
    f90ShipGroupInterface*: Object;
    f90BackgroundGroupInterface*: Object;
    f90BulletGroupInterface*: Object;
    f90LeftGroupInterface*: Object;
    f90RightGroupInterface*: Object;
    f90FireGroupInterface*: Object;
    f90ScoreTEXTGroupInterface*: Object;
    f90ScoreNUMGroupInterface*: Object;
    f90UFOGroupInterface*: Object;
    f90BombGroupInterface*: Object;
    f90CountGroupInterface*: Object;
    f90BombTextNUMGroupInterface*: Object;
    f90BaseGroupInterface*: Object;
    f90Invader1GDGameLayerDestroyedList*: Object;
    f90Invader2GDGameLayerDestroyedList*: Object;
    f90Invader3GDGameLayerDestroyedList*: Object;
    f90ShipGDGameLayerDestroyedList*: Object;
    f90BackgroundGDGameLayerDestroyedList*: Object;
    f90BulletGDGameLayerDestroyedList*: Object;
    f90LeftGDGameLayerDestroyedList*: Object;
    f90RightGDGameLayerDestroyedList*: Object;
    f90FireGDGameLayerDestroyedList*: Object;
    f90ScoreTEXTGDGameLayerDestroyedList*: Object;
    f90ScoreNUMGDGameLayerDestroyedList*: Object;
    f90UFOGDGameLayerDestroyedList*: Object;
    f90BombGDGameLayerDestroyedList*: Object;
    f90CountGDGameLayerDestroyedList*: Object;
    f90BombTextNUMGDGameLayerDestroyedList*: Object;
    f90BaseGDGameLayerDestroyedList*: Object;
    f90layerManagerEventListener*: Object;
  END;
VAR
  GD0SpecialAnimationGlobals9090sinit: BOOLEAN;
  GD0SpecialAnimationGlobals9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationGlobals9090sget90instance*(): Object; BEGIN GD0SpecialAnimationGlobals9090clinit(); RETURN GD0SpecialAnimationGlobals9090sv90instance END GD0SpecialAnimationGlobals9090sget90instance;
PROCEDURE GD0SpecialAnimationGlobals9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationGlobals9090clinit(); GD0SpecialAnimationGlobals9090sv90instance := v; RETURN v END GD0SpecialAnimationGlobals9090sset90instance;
PROCEDURE GD0SpecialAnimationGlobals9090clinit*();
BEGIN
    IF GD0SpecialAnimationGlobals9090sinit THEN RETURN END;
    GD0SpecialAnimationGlobals9090sinit := TRUE;
    GDSceneGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationGlobals9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGlobals9090clinit;
PROCEDURE GD0SpecialAnimationGlobals9090initFields*(this: GD0SpecialAnimationGlobals);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupFactory := GroupFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeUtil := GDNodeUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90PROCESS90RELEASE := jr90str("processReleased");
    IF jr90exc # NIL THEN RETURN END;
    this.f90highscoreSubmissionComplete := FALSE;
    this.f90LandscapeBasesGDNode := jgetf90NULL90GDNODE9090cGDNodeUtil(this.f90gdNodeUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90PortraitBasesGDNode := jgetf90NULL90GDNODE9090cGDNodeUtil(this.f90gdNodeUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90graphics := Graphics9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ENEMY90OBJECT90GROUPS90NAME := jr90str("Enemy");
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90ENEMY90OBJECT90GROUPS90NAME);
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyGDGameLayerListOfList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyGDGameLayerRemoveListOfList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyCacheGDGameLayerListOfList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EnemyGDConditionWithGroupActionsList := BasicArrayListD9090new9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader1GDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader1RemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader1RectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER := jr90str("Invader");
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader2GDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader2RemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader2RectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader3GDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader3RemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader3RectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90SHIP := jr90str("Ship");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BulletGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BulletRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BulletRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFOGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFORemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFORectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90destroyOutsideBehavior := DestroyOutsideBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader1CacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader2CacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader3CacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BulletCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFOCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER190OBJECT90NAME := jr90str("Invader1");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER290OBJECT90NAME := jr90str("Invader2");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER390OBJECT90NAME := jr90str("Invader3");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SHIP90OBJECT90NAME := jr90str("Ship");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90OBJECT90NAME := jr90str("Background");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BULLET90OBJECT90NAME := jr90str("Bullet");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LEFT90OBJECT90NAME := jr90str("Left");
    IF jr90exc # NIL THEN RETURN END;
    this.f90RIGHT90OBJECT90NAME := jr90str("Right");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FIRE90OBJECT90NAME := jr90str("Fire");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORETEXT90OBJECT90NAME := jr90str("ScoreTEXT");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORENUM90OBJECT90NAME := jr90str("ScoreNUM");
    IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    this.f90UFO90OBJECT90NAME := jr90str("UFO");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMB90OBJECT90NAME := jr90str("Bomb");
    IF jr90exc # NIL THEN RETURN END;
    this.f90COUNT90OBJECT90NAME := jr90str("Count");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMBTEXTNUM90OBJECT90NAME := jr90str("BombTextNUM");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BASE90OBJECT90NAME := jr90str("Base");
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90SPRITE := jgetf90SPRITE9090cGDGameGlobals(this.f90gameGlobals);
    IF jr90exc # NIL THEN RETURN END;
    this.f90TEXTOBJECT9090TEXT := jgetf90TEXTOBJECT9090TEXT9090cGDGameGlobals(this.f90gameGlobals);
    IF jr90exc # NIL THEN RETURN END;
    this.f90enemyDirection := 0;
    this.f90enemyCount := 0;
    this.f90delayNominator := 0;
    this.f90enemyRow := 0;
    this.f90invader1Count := 0;
    this.f90invader2Count := 0;
    this.f90invader3Count := 0;
    this.f90UFOTime := 0;
    this.f90bombCount := 0;
    this.f90randomValue := 0;
    this.f90BOMB90MAX := 0;
    this.f90bombFrequency := 0;
    this.f90InvaderTimerTimeDelayHelper := TimeDelayHelper9090new9019090hI(jr90l2i((jr90ldiv((1000 * jm90Variable9019090hI9090cGDUtil(this.f90gdUtil, this.f90delayNominator)), jm90GlobalVariable9019090hI9090cGDUtil(this.f90gdUtil, jgetf90defaultDenominator9090cGDGameGlobals(this.f90gameGlobals))))));
    IF jr90exc # NIL THEN RETURN END;
    this.f90mouseButtonGDNode90199564 := jgetf90NULL90GDNODE9090cGDNodeUtil(this.f90gdNodeUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFOTimerTimeDelayHelper := TimeDelayHelper9090new9019090hI(((1000 * 15)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventListenerInterfaceLastPoint := GDMotionGestureEventListener9090sget90NULL90GD90MOTION90GESTURE90EVENT90LISTENER();
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastPointGDNode := jgetf90NULL90GDNODE9090cGDNodeUtil(this.f90gdNodeUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90inUseMotionEventListIndex := 0;
    this.f90processingMotionEventListIndex := 0;
    this.f90motionEventListOfList := jr90putObj(jr90putObj(jr90newObjArray(2), 0, BasicArrayListD9090new9009090h()), 1, BasicArrayListD9090new9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90inUseScrollingMotionEventListIndex := 0;
    this.f90processingScrollingMotionEventListIndex := 0;
    this.f90scrollingMotionEventListOfList := jr90putObj(jr90putObj(jr90newObjArray(2), 0, BasicArrayListD9090new9009090h()), 1, BasicArrayListD9090new9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastMotionGestureInput := jgetf90NO90MOTION9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastScrollingMotionGestureInput := jgetf90NO90MOTION9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory);
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader1GDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader2GDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Invader3GDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ShipGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BulletGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90LeftGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90RightGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90FireGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreTEXTGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90ScoreNUMGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFOGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90CountGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BombTextNUMGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BaseGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGlobals9090initFields;
PROCEDURE GD0SpecialAnimationGlobals9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD0SpecialAnimationGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationGlobals9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationGlobals9090sget90instance(), GD0SpecialAnimationGlobals9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationGlobals9090s90getInstanceOrCreate9009090p;
PROCEDURE GD0SpecialAnimationGlobals9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationGlobals9090s90getInstance9009090p;
PROCEDURE (VAR this: GD0SpecialAnimationGlobalsDesc) m90reset9009090p90rV*();
BEGIN
        this.f90enemyDirection := 0;
        this.f90enemyCount := 0;
        this.f90delayNominator := 0;
        this.f90enemyRow := 0;
        this.f90invader1Count := 0;
        this.f90invader2Count := 0;
        this.f90invader3Count := 0;
        this.f90UFOTime := 0;
        this.f90bombCount := 0;
        this.f90randomValue := 0;
        this.f90BOMB90MAX := 0;
        this.f90bombFrequency := 0;
END m90reset9009090p90rV;
PROCEDURE GD0SpecialAnimationGlobals9090init9009090p*(this: GD0SpecialAnimationGlobals);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90layerManagerEventHandler: Object;
BEGIN
    GDSceneGlobals9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationGlobals9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := 1.0E0;
        this.f90Invader1GroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90INVADER190OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader2GroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90INVADER290OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Invader3GroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90INVADER390OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90ShipGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90SHIP90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90BACKGROUND90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BulletGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90BULLET90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90LeftGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90LEFT90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90RightGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90RIGHT90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90FireGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90FIRE90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreTEXTGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90SCORETEXT90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90ScoreNUMGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90SCORENUM90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90UFOGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90UFO90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90BOMB90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90CountGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90COUNT90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BombTextNUMGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90BOMBTEXTNUM90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        this.f90BaseGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90BASE90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerListOfList, this.f90Invader1GDGameLayerList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerRemoveListOfList, this.f90Invader1RemoveList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyCacheGDGameLayerListOfList, this.f90Invader1CacheGDGameLayerList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerListOfList, this.f90Invader2GDGameLayerList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerRemoveListOfList, this.f90Invader2RemoveList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyCacheGDGameLayerListOfList, this.f90Invader2CacheGDGameLayerList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerListOfList, this.f90Invader3GDGameLayerList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyGDGameLayerRemoveListOfList, this.f90Invader3RemoveList);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90EnemyCacheGDGameLayerListOfList, this.f90Invader3CacheGDGameLayerList);
        IF jr90exc # NIL THEN RETURN END;
        l90layerManagerEventHandler := LayerManagerEventHandler9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        (* local class GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener *)
        this.f90layerManagerEventListener := GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090new9019090hO(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListener9019090hO9090cLayerManagerEventHandler(l90layerManagerEventHandler, this.f90layerManagerEventListener);
        IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGlobals9090init9009090p;
PROCEDURE GD0SpecialAnimationGlobals9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationGlobals;
BEGIN
    GD0SpecialAnimationGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationGlobals9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationGlobals9090new9009090p;
(*jparams GD0SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1__pO_rV AllBinaryLayer*)
PROCEDURE (VAR this: GD0SpecialAnimationGlobalsDesc) m90layerManagerEventListenerRemove9019090pO90rV*(l90layerInterface: Object);
BEGIN
        IF jm90contains9019090hO9090cBasicArrayList(this.f90Invader1GDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90Invader1GDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90Invader1CacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90Invader1CacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90Invader2GDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90Invader2GDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90Invader2CacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90Invader2CacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90Invader3GDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90Invader3GDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90Invader3CacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90Invader3CacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90ShipGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90ShipGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90ShipCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90ShipCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90BackgroundGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90BackgroundGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90BackgroundCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90BackgroundCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90BulletGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90BulletGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90BulletCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90BulletCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90LeftGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90LeftGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90LeftCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90LeftCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90RightGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90RightGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90RightCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90RightCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90FireGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90FireGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90FireCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90FireCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90UFOGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90UFOGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90UFOCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90UFOCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90BombGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90BombGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90BombCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90BombCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(this.f90BaseGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90BaseGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90BaseCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90BaseCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        END;
        IF jr90exc # NIL THEN RETURN END;
END m90layerManagerEventListenerRemove9019090pO90rV;

(*jclass GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener extends LayerManagerEventListener*)
(*jouter GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener GD0SpecialAnimationGlobals static*)
TYPE
  GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener* = POINTER TO GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListenerDesc;
  GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListenerDesc* = RECORD (LayerManagerEventListenerDesc)
    f90gdGameGlobals*: Object;
  END;
VAR
  GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090sinit: BOOLEAN;
PROCEDURE GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090clinit*();
BEGIN
    IF GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090sinit THEN RETURN END;
    GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090sinit := TRUE;
    LayerManagerEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090clinit;
PROCEDURE GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090initFields*(this: GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener);
BEGIN
END GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090initFields;
PROCEDURE GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090init9019090pO*(this: GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener; l90gdGameGlobals: Object);
BEGIN
    LayerManagerEventListener9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
                this.f90gdGameGlobals := l90gdGameGlobals;
END GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090init9019090pO;
PROCEDURE GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090new9019090pO*(l90gdGameGlobals: Object): Object;
  VAR this: GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener;
BEGIN
    GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090init9019090pO(this, l90gdGameGlobals);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090new9019090pO;
(*jparams GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO_rV LayerManagerEvent*)
PROCEDURE (VAR this: GD0SpecialAnimationGlobals90LayoutSceneLayerManagerEventListenerDesc) m90onDeleteLayerManagerEvent9019090pO90rV*(l90layerManagerEvent: Object);
  VAR
    l90layerInterface: Object;
BEGIN
                l90layerInterface := jm90getLayerInterface9009090h9090cLayerManagerEvent(l90layerManagerEvent);
                IF jr90exc # NIL THEN RETURN END;
                jm90layerManagerEventListenerRemove9019090hO9090cGD0SpecialAnimationGlobals(this.f90gdGameGlobals, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
END m90onDeleteLayerManagerEvent9019090pO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationGlobals extends GDSceneGlobals*)
TYPE
  GD1SpecialAnimationGlobals* = POINTER TO GD1SpecialAnimationGlobalsDesc;
  GD1SpecialAnimationGlobalsDesc* = RECORD (GDSceneGlobalsDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90groupFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90pointFactory*: Object;
    f90gdNodeUtil*: Object;
    f90touchMotionGestureFactory*: Object;
    f90PROCESS90RELEASE*: Object;
    f90highscoreSubmissionComplete*: BOOLEAN;
    f90graphics*: Object;
    f90BackgroundGDGameLayerList*: Object;
    f90BackgroundRemoveList*: Object;
    f90BackgroundRectangleList*: Object;
    f90TitleGDGameLayerList*: Object;
    f90TitleRemoveList*: Object;
    f90TitleRectangleList*: Object;
    f90Instruction1GDGameLayerList*: Object;
    f90Instruction1RemoveList*: Object;
    f90Instruction1RectangleList*: Object;
    f90Instruction2GDGameLayerList*: Object;
    f90Instruction2RemoveList*: Object;
    f90Instruction2RectangleList*: Object;
    f90Instruction1bGDGameLayerList*: Object;
    f90Instruction1bRemoveList*: Object;
    f90Instruction1bRectangleList*: Object;
    f90BackgroundGDInstanceGDGameLayerList*: Object;
    f90TitleGDInstanceGDGameLayerList*: Object;
    f90Instruction1GDInstanceGDGameLayerList*: Object;
    f90Instruction2GDInstanceGDGameLayerList*: Object;
    f90Instruction1bGDInstanceGDGameLayerList*: Object;
    f90BackgroundCacheGDGameLayerList*: Object;
    f90TitleCacheGDGameLayerList*: Object;
    f90Instruction1CacheGDGameLayerList*: Object;
    f90Instruction2CacheGDGameLayerList*: Object;
    f90Instruction1bCacheGDGameLayerList*: Object;
    f90BACKGROUND90OBJECT90NAME*: Object;
    f90TITLE90OBJECT90NAME*: Object;
    f90INSTRUCTION190OBJECT90NAME*: Object;
    f90INSTRUCTION290OBJECT90NAME*: Object;
    f90INSTRUCTION1B90OBJECT90NAME*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90SPRITE*: Object;
    f90TEXTOBJECT9090TEXT*: Object;
    f90mouseButtonGDNode90223992*: Object;
    f90eventListenerInterfaceLastPoint*: Object;
    f90lastPointGDNode*: Object;
    f90inUseMotionEventListIndex*: INTEGER;
    f90processingMotionEventListIndex*: INTEGER;
    f90motionEventListOfList*: JObjArray;
    f90inUseScrollingMotionEventListIndex*: INTEGER;
    f90processingScrollingMotionEventListIndex*: INTEGER;
    f90scrollingMotionEventListOfList*: JObjArray;
    f90lastMotionGestureInput*: Object;
    f90lastScrollingMotionGestureInput*: Object;
    f90BackgroundGroupInterface*: Object;
    f90TitleGroupInterface*: Object;
    f90Instruction1GroupInterface*: Object;
    f90Instruction2GroupInterface*: Object;
    f90Instruction1bGroupInterface*: Object;
    f90BackgroundGDGameLayerDestroyedList*: Object;
    f90TitleGDGameLayerDestroyedList*: Object;
    f90Instruction1GDGameLayerDestroyedList*: Object;
    f90Instruction2GDGameLayerDestroyedList*: Object;
    f90Instruction1bGDGameLayerDestroyedList*: Object;
    f90layerManagerEventListener*: Object;
  END;
VAR
  GD1SpecialAnimationGlobals9090sinit: BOOLEAN;
  GD1SpecialAnimationGlobals9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationGlobals9090sget90instance*(): Object; BEGIN GD1SpecialAnimationGlobals9090clinit(); RETURN GD1SpecialAnimationGlobals9090sv90instance END GD1SpecialAnimationGlobals9090sget90instance;
PROCEDURE GD1SpecialAnimationGlobals9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationGlobals9090clinit(); GD1SpecialAnimationGlobals9090sv90instance := v; RETURN v END GD1SpecialAnimationGlobals9090sset90instance;
PROCEDURE GD1SpecialAnimationGlobals9090clinit*();
BEGIN
    IF GD1SpecialAnimationGlobals9090sinit THEN RETURN END;
    GD1SpecialAnimationGlobals9090sinit := TRUE;
    GDSceneGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationGlobals9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGlobals9090clinit;
PROCEDURE GD1SpecialAnimationGlobals9090initFields*(this: GD1SpecialAnimationGlobals);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupFactory := GroupFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeUtil := GDNodeUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90PROCESS90RELEASE := jr90str("processReleased");
    IF jr90exc # NIL THEN RETURN END;
    this.f90highscoreSubmissionComplete := FALSE;
    this.f90graphics := Graphics9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1GDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1RemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1RectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2GDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2RemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2RectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bRemoveList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bRectangleList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1GDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2GDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bGDInstanceGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1CacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2CacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bCacheGDGameLayerList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90OBJECT90NAME := jr90str("Background");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TITLE90OBJECT90NAME := jr90str("Title");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION190OBJECT90NAME := jr90str("Instruction1");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION290OBJECT90NAME := jr90str("Instruction2");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION1B90OBJECT90NAME := jr90str("Instruction1b");
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90SPRITE := jgetf90SPRITE9090cGDGameGlobals(this.f90gameGlobals);
    IF jr90exc # NIL THEN RETURN END;
    this.f90TEXTOBJECT9090TEXT := jgetf90TEXTOBJECT9090TEXT9090cGDGameGlobals(this.f90gameGlobals);
    IF jr90exc # NIL THEN RETURN END;
    this.f90mouseButtonGDNode90223992 := jgetf90NULL90GDNODE9090cGDNodeUtil(this.f90gdNodeUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventListenerInterfaceLastPoint := GDMotionGestureEventListener9090sget90NULL90GD90MOTION90GESTURE90EVENT90LISTENER();
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastPointGDNode := jgetf90NULL90GDNODE9090cGDNodeUtil(this.f90gdNodeUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90inUseMotionEventListIndex := 0;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    this.f90processingMotionEventListIndex := 0;
    this.f90motionEventListOfList := jr90putObj(jr90putObj(jr90newObjArray(2), 0, BasicArrayListD9090new9009090h()), 1, BasicArrayListD9090new9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90inUseScrollingMotionEventListIndex := 0;
    this.f90processingScrollingMotionEventListIndex := 0;
    this.f90scrollingMotionEventListOfList := jr90putObj(jr90putObj(jr90newObjArray(2), 0, BasicArrayListD9090new9009090h()), 1, BasicArrayListD9090new9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastMotionGestureInput := jgetf90NO90MOTION9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastScrollingMotionGestureInput := jgetf90NO90MOTION9090cTouchMotionGestureFactory(this.f90touchMotionGestureFactory);
    IF jr90exc # NIL THEN RETURN END;
    this.f90BackgroundGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90TitleGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1GDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction2GDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
    this.f90Instruction1bGDGameLayerDestroyedList := BasicArrayList9090new9019090hAO(jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil));
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGlobals9090initFields;
PROCEDURE GD1SpecialAnimationGlobals9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GD1SpecialAnimationGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationGlobals9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationGlobals9090sget90instance(), GD1SpecialAnimationGlobals9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationGlobals(GD1SpecialAnimationGlobals9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationGlobals9090s90getInstanceOrCreate9009090p;
PROCEDURE GD1SpecialAnimationGlobals9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationGlobals(GD1SpecialAnimationGlobals9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationGlobals9090s90getInstance9009090p;
PROCEDURE (VAR this: GD1SpecialAnimationGlobalsDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;
PROCEDURE GD1SpecialAnimationGlobals9090init9009090p*(this: GD1SpecialAnimationGlobals);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90layerManagerEventHandler: Object;
BEGIN
    GDSceneGlobals9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationGlobals9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90scaleLayout := 1;
        l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90BackgroundGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90BACKGROUND90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90TitleGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90TITLE90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1GroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90INSTRUCTION190OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction2GroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90INSTRUCTION290OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        this.f90Instruction1bGroupInterface := jm90getNextGroupByName9019090hT9090cGroupFactory(this.f90groupFactory, this.f90INSTRUCTION1B90OBJECT90NAME);
        IF jr90exc # NIL THEN RETURN END;
        l90layerManagerEventHandler := LayerManagerEventHandler9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        (* local class GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener *)
        this.f90layerManagerEventListener := GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090new9019090hO(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListener9019090hO9090cLayerManagerEventHandler(l90layerManagerEventHandler, this.f90layerManagerEventListener);
        IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGlobals9090init9009090p;
PROCEDURE GD1SpecialAnimationGlobals9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationGlobals;
BEGIN
    GD1SpecialAnimationGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationGlobals9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationGlobals9090new9009090p;
(*jparams GD1SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1__pO_rV AllBinaryLayer*)
PROCEDURE (VAR this: GD1SpecialAnimationGlobalsDesc) m90layerManagerEventListenerRemove9019090pO90rV*(l90layerInterface: Object);
BEGIN
        IF jm90contains9019090hO9090cBasicArrayList(this.f90BackgroundGDGameLayerDestroyedList, l90layerInterface) THEN
            jm90remove9019090hO9090cBasicArrayList(this.f90BackgroundGDGameLayerDestroyedList, l90layerInterface);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90BackgroundCacheGDGameLayerList, l90layerInterface)) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90BackgroundCacheGDGameLayerList, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90layerManagerEventListenerRemove9019090pO90rV;

(*jclass GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener extends LayerManagerEventListener*)
(*jouter GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener GD1SpecialAnimationGlobals static*)
TYPE
  GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener* = POINTER TO GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListenerDesc;
  GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListenerDesc* = RECORD (LayerManagerEventListenerDesc)
    f90gdGameGlobals*: Object;
  END;
VAR
  GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090sinit: BOOLEAN;
PROCEDURE GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090clinit*();
BEGIN
    IF GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090sinit THEN RETURN END;
    GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090sinit := TRUE;
    LayerManagerEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090clinit;
PROCEDURE GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090initFields*(this: GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener);
BEGIN
END GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090initFields;
PROCEDURE GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090init9019090pO*(this: GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener; l90gdGameGlobals: Object);
BEGIN
    LayerManagerEventListener9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
                this.f90gdGameGlobals := l90gdGameGlobals;
END GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090init9019090pO;
PROCEDURE GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090new9019090pO*(l90gdGameGlobals: Object): Object;
  VAR this: GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener;
BEGIN
    GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090init9019090pO(this, l90gdGameGlobals);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListener9090new9019090pO;
(*jparams GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO_rV LayerManagerEvent*)
PROCEDURE (VAR this: GD1SpecialAnimationGlobals90LayoutSceneLayerManagerEventListenerDesc) m90onDeleteLayerManagerEvent9019090pO90rV*(l90layerManagerEvent: Object);
  VAR
    l90layerInterface: Object;
BEGIN
                l90layerInterface := jm90getLayerInterface9009090h9090cLayerManagerEvent(l90layerManagerEvent);
                IF jr90exc # NIL THEN RETURN END;
                jm90layerManagerEventListenerRemove9019090hO9090cGD1SpecialAnimationGlobals(this.f90gdGameGlobals, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
END m90onDeleteLayerManagerEvent9019090pO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
