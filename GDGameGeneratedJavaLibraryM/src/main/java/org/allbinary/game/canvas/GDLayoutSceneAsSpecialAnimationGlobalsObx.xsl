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
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationGlobals extends GDSceneGlobals*)
TYPE
  GD0SpecialAnimationGlobals* = POINTER TO RECORD (GDSceneGlobals)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_groupFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_pointFactory*: Object
    f_gdNodeUtil*: Object
    f_touchMotionGestureFactory*: Object
    f_PROCESS_RELEASE*: Object
    f_highscoreSubmissionComplete*: BOOLEAN
    f_LandscapeBasesGDNode*: Object
    f_PortraitBasesGDNode*: Object
    f_graphics*: Object
    f_ENEMY_OBJECT_GROUPS_NAME*: Object
    f_EnemyGroupInterface*: Object
    f_EnemyGDGameLayerListOfList*: Object
    f_EnemyGDGameLayerRemoveListOfList*: Object
    f_EnemyCacheGDGameLayerListOfList*: Object
    f_EnemyGDConditionWithGroupActionsList*: Object
    f_Invader1GDGameLayerList*: Object
    f_Invader1RemoveList*: Object
    f_Invader1RectangleList*: Object
    f_INVADER*: Object
    f_Invader2GDGameLayerList*: Object
    f_Invader2RemoveList*: Object
    f_Invader2RectangleList*: Object
    f_Invader3GDGameLayerList*: Object
    f_Invader3RemoveList*: Object
    f_Invader3RectangleList*: Object
    f_ShipGDGameLayerList*: Object
    f_ShipRemoveList*: Object
    f_ShipRectangleList*: Object
    f_SHIP*: Object
    f_BackgroundGDGameLayerList*: Object
    f_BackgroundRemoveList*: Object
    f_BackgroundRectangleList*: Object
    f_BulletGDGameLayerList*: Object
    f_BulletRemoveList*: Object
    f_BulletRectangleList*: Object
    f_LeftGDGameLayerList*: Object
    f_LeftRemoveList*: Object
    f_LeftRectangleList*: Object
    f_RightGDGameLayerList*: Object
    f_RightRemoveList*: Object
    f_RightRectangleList*: Object
    f_FireGDGameLayerList*: Object
    f_FireRemoveList*: Object
    f_FireRectangleList*: Object
    f_ScoreTEXTGDGameLayerList*: Object
    f_ScoreTEXTRemoveList*: Object
    f_ScoreTEXTRectangleList*: Object
    f_ScoreNUMGDGameLayerList*: Object
    f_ScoreNUMRemoveList*: Object
    f_ScoreNUMRectangleList*: Object
    f_UFOGDGameLayerList*: Object
    f_UFORemoveList*: Object
    f_UFORectangleList*: Object
    f_BombGDGameLayerList*: Object
    f_BombRemoveList*: Object
    f_BombRectangleList*: Object
    f_CountGDGameLayerList*: Object
    f_CountRemoveList*: Object
    f_CountRectangleList*: Object
    f_BombTextNUMGDGameLayerList*: Object
    f_BombTextNUMRemoveList*: Object
    f_BombTextNUMRectangleList*: Object
    f_BaseGDGameLayerList*: Object
    f_BaseRemoveList*: Object
    f_BaseRectangleList*: Object
    f_ShipGDInstanceGDGameLayerList*: Object
    f_BackgroundGDInstanceGDGameLayerList*: Object
    f_LeftGDInstanceGDGameLayerList*: Object
    f_RightGDInstanceGDGameLayerList*: Object
    f_FireGDInstanceGDGameLayerList*: Object
    f_ScoreTEXTGDInstanceGDGameLayerList*: Object
    f_ScoreNUMGDInstanceGDGameLayerList*: Object
    f_CountGDInstanceGDGameLayerList*: Object
    f_BombTextNUMGDInstanceGDGameLayerList*: Object
    f_BaseGDInstanceGDGameLayerList*: Object
    f_destroyOutsideBehavior*: Object
    f_Invader1CacheGDGameLayerList*: Object
    f_Invader2CacheGDGameLayerList*: Object
    f_Invader3CacheGDGameLayerList*: Object
    f_ShipCacheGDGameLayerList*: Object
    f_BackgroundCacheGDGameLayerList*: Object
    f_BulletCacheGDGameLayerList*: Object
    f_LeftCacheGDGameLayerList*: Object
    f_RightCacheGDGameLayerList*: Object
    f_FireCacheGDGameLayerList*: Object
    f_ScoreTEXTCacheGDGameLayerList*: Object
    f_ScoreNUMCacheGDGameLayerList*: Object
    f_UFOCacheGDGameLayerList*: Object
    f_BombCacheGDGameLayerList*: Object
    f_CountCacheGDGameLayerList*: Object
    f_BombTextNUMCacheGDGameLayerList*: Object
    f_BaseCacheGDGameLayerList*: Object
    f_INVADER1_OBJECT_NAME*: Object
    f_INVADER2_OBJECT_NAME*: Object
    f_INVADER3_OBJECT_NAME*: Object
    f_SHIP_OBJECT_NAME*: Object
    f_BACKGROUND_OBJECT_NAME*: Object
    f_BULLET_OBJECT_NAME*: Object
    f_LEFT_OBJECT_NAME*: Object
    f_RIGHT_OBJECT_NAME*: Object
    f_FIRE_OBJECT_NAME*: Object
    f_SCORETEXT_OBJECT_NAME*: Object
    f_SCORENUM_OBJECT_NAME*: Object
    f_UFO_OBJECT_NAME*: Object
    f_BOMB_OBJECT_NAME*: Object
    f_COUNT_OBJECT_NAME*: Object
    f_BOMBTEXTNUM_OBJECT_NAME*: Object
    f_BASE_OBJECT_NAME*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_SPRITE*: Object
    f_TEXTOBJECT__TEXT*: Object
    f_enemyDirection*: INT32
    f_enemyCount*: INT32
    f_delayNominator*: INT32
    f_enemyRow*: INT32
    f_invader1Count*: INT32
    f_invader2Count*: INT32
    f_invader3Count*: INT32
    f_UFOTime*: INT64
    f_bombCount*: INT32
    f_randomValue*: INT32
    f_BOMB_MAX*: INT32
    f_bombFrequency*: INT32
    f_InvaderTimerTimeDelayHelper*: Object
    f_mouseButtonGDNode_19564*: Object
    f_UFOTimerTimeDelayHelper*: Object
    f_eventListenerInterfaceLastPoint*: Object
    f_lastPointGDNode*: Object
    f_inUseMotionEventListIndex*: INT32
    f_processingMotionEventListIndex*: INT32
    f_motionEventListOfList*: JObjArray
    f_inUseScrollingMotionEventListIndex*: INT32
    f_processingScrollingMotionEventListIndex*: INT32
    f_scrollingMotionEventListOfList*: JObjArray
    f_lastMotionGestureInput*: Object
    f_lastScrollingMotionGestureInput*: Object
    f_Invader1GroupInterface*: Object
    f_Invader2GroupInterface*: Object
    f_Invader3GroupInterface*: Object
    f_ShipGroupInterface*: Object
    f_BackgroundGroupInterface*: Object
    f_BulletGroupInterface*: Object
    f_LeftGroupInterface*: Object
    f_RightGroupInterface*: Object
    f_FireGroupInterface*: Object
    f_ScoreTEXTGroupInterface*: Object
    f_ScoreNUMGroupInterface*: Object
    f_UFOGroupInterface*: Object
    f_BombGroupInterface*: Object
    f_CountGroupInterface*: Object
    f_BombTextNUMGroupInterface*: Object
    f_BaseGroupInterface*: Object
    f_Invader1GDGameLayerDestroyedList*: Object
    f_Invader2GDGameLayerDestroyedList*: Object
    f_Invader3GDGameLayerDestroyedList*: Object
    f_ShipGDGameLayerDestroyedList*: Object
    f_BackgroundGDGameLayerDestroyedList*: Object
    f_BulletGDGameLayerDestroyedList*: Object
    f_LeftGDGameLayerDestroyedList*: Object
    f_RightGDGameLayerDestroyedList*: Object
    f_FireGDGameLayerDestroyedList*: Object
    f_ScoreTEXTGDGameLayerDestroyedList*: Object
    f_ScoreNUMGDGameLayerDestroyedList*: Object
    f_UFOGDGameLayerDestroyedList*: Object
    f_BombGDGameLayerDestroyedList*: Object
    f_CountGDGameLayerDestroyedList*: Object
    f_BombTextNUMGDGameLayerDestroyedList*: Object
    f_BaseGDGameLayerDestroyedList*: Object
    f_layerManagerEventListener*: Object
  END
VAR
  GD0SpecialAnimationGlobals__sinit: BOOLEAN
  GD0SpecialAnimationGlobals__sv_instance*: Object
PROCEDURE GD0SpecialAnimationGlobals__sget_instance*(): Object; BEGIN GD0SpecialAnimationGlobals__clinit(); RETURN GD0SpecialAnimationGlobals__sv_instance END GD0SpecialAnimationGlobals__sget_instance;
PROCEDURE GD0SpecialAnimationGlobals__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationGlobals__clinit(); GD0SpecialAnimationGlobals__sv_instance := v; RETURN v END GD0SpecialAnimationGlobals__sset_instance;
PROCEDURE GD0SpecialAnimationGlobals__clinit*();
BEGIN
    IF GD0SpecialAnimationGlobals__sinit THEN RETURN END
    GD0SpecialAnimationGlobals__sinit := TRUE
    GDSceneGlobals__clinit()
    GD0SpecialAnimationGlobals__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationGlobals__clinit;
PROCEDURE GD0SpecialAnimationGlobals__initFields*(this: GD0SpecialAnimationGlobals);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_groupFactory := GroupFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_gdNodeUtil := GDNodeUtil__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_PROCESS_RELEASE := jr_str("processReleased")
    this.f_highscoreSubmissionComplete := FALSE
    this.f_LandscapeBasesGDNode := jgetf_NULL_GDNODE__cGDNodeUtil(this.f_gdNodeUtil)
    this.f_PortraitBasesGDNode := jgetf_NULL_GDNODE__cGDNodeUtil(this.f_gdNodeUtil)
    this.f_graphics := Graphics__new_0__h()
    this.f_ENEMY_OBJECT_GROUPS_NAME := jr_str("Enemy")
    this.f_EnemyGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_ENEMY_OBJECT_GROUPS_NAME)
    this.f_EnemyGDGameLayerListOfList := BasicArrayListD__new_0__h()
    this.f_EnemyGDGameLayerRemoveListOfList := BasicArrayListD__new_0__h()
    this.f_EnemyCacheGDGameLayerListOfList := BasicArrayListD__new_0__h()
    this.f_EnemyGDConditionWithGroupActionsList := BasicArrayListD__new_0__h()
    this.f_Invader1GDGameLayerList := BasicArrayListD__new_0__h()
    this.f_Invader1RemoveList := BasicArrayListD__new_0__h()
    this.f_Invader1RectangleList := BasicArrayListD__new_0__h()
    this.f_INVADER := jr_str("Invader")
    this.f_Invader2GDGameLayerList := BasicArrayListD__new_0__h()
    this.f_Invader2RemoveList := BasicArrayListD__new_0__h()
    this.f_Invader2RectangleList := BasicArrayListD__new_0__h()
    this.f_Invader3GDGameLayerList := BasicArrayListD__new_0__h()
    this.f_Invader3RemoveList := BasicArrayListD__new_0__h()
    this.f_Invader3RectangleList := BasicArrayListD__new_0__h()
    this.f_ShipGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_ShipRemoveList := BasicArrayListD__new_0__h()
    this.f_ShipRectangleList := BasicArrayListD__new_0__h()
    this.f_SHIP := jr_str("Ship")
    this.f_BackgroundGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_BackgroundRemoveList := BasicArrayListD__new_0__h()
    this.f_BackgroundRectangleList := BasicArrayListD__new_0__h()
    this.f_BulletGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_BulletRemoveList := BasicArrayListD__new_0__h()
    this.f_BulletRectangleList := BasicArrayListD__new_0__h()
    this.f_LeftGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_LeftRemoveList := BasicArrayListD__new_0__h()
    this.f_LeftRectangleList := BasicArrayListD__new_0__h()
    this.f_RightGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_RightRemoveList := BasicArrayListD__new_0__h()
    this.f_RightRectangleList := BasicArrayListD__new_0__h()
    this.f_FireGDGameLayerList := BasicArrayListD__new_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    this.f_FireRemoveList := BasicArrayListD__new_0__h()
    this.f_FireRectangleList := BasicArrayListD__new_0__h()
    this.f_ScoreTEXTGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_ScoreTEXTRemoveList := BasicArrayListD__new_0__h()
    this.f_ScoreTEXTRectangleList := BasicArrayListD__new_0__h()
    this.f_ScoreNUMGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_ScoreNUMRemoveList := BasicArrayListD__new_0__h()
    this.f_ScoreNUMRectangleList := BasicArrayListD__new_0__h()
    this.f_UFOGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_UFORemoveList := BasicArrayListD__new_0__h()
    this.f_UFORectangleList := BasicArrayListD__new_0__h()
    this.f_BombGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_BombRemoveList := BasicArrayListD__new_0__h()
    this.f_BombRectangleList := BasicArrayListD__new_0__h()
    this.f_CountGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_CountRemoveList := BasicArrayListD__new_0__h()
    this.f_CountRectangleList := BasicArrayListD__new_0__h()
    this.f_BombTextNUMGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_BombTextNUMRemoveList := BasicArrayListD__new_0__h()
    this.f_BombTextNUMRectangleList := BasicArrayListD__new_0__h()
    this.f_BaseGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_BaseRemoveList := BasicArrayListD__new_0__h()
    this.f_BaseRectangleList := BasicArrayListD__new_0__h()
    this.f_ShipGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BackgroundGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_LeftGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_RightGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_FireGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ScoreTEXTGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ScoreNUMGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_CountGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BombTextNUMGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BaseGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_destroyOutsideBehavior := DestroyOutsideBehavior__new_0__h()
    this.f_Invader1CacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Invader2CacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Invader3CacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ShipCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BackgroundCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BulletCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_LeftCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_RightCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_FireCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ScoreTEXTCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ScoreNUMCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_UFOCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BombCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_CountCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BombTextNUMCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BaseCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_INVADER1_OBJECT_NAME := jr_str("Invader1")
    this.f_INVADER2_OBJECT_NAME := jr_str("Invader2")
    this.f_INVADER3_OBJECT_NAME := jr_str("Invader3")
    this.f_SHIP_OBJECT_NAME := jr_str("Ship")
    this.f_BACKGROUND_OBJECT_NAME := jr_str("Background")
    this.f_BULLET_OBJECT_NAME := jr_str("Bullet")
    this.f_LEFT_OBJECT_NAME := jr_str("Left")
    this.f_RIGHT_OBJECT_NAME := jr_str("Right")
    this.f_FIRE_OBJECT_NAME := jr_str("Fire")
    this.f_SCORETEXT_OBJECT_NAME := jr_str("ScoreTEXT")
    this.f_SCORENUM_OBJECT_NAME := jr_str("ScoreNUM")
    this.f_UFO_OBJECT_NAME := jr_str("UFO")
    this.f_BOMB_OBJECT_NAME := jr_str("Bomb")
    this.f_COUNT_OBJECT_NAME := jr_str("Count")
    this.f_BOMBTEXTNUM_OBJECT_NAME := jr_str("BombTextNUM")
    this.f_BASE_OBJECT_NAME := jr_str("Base")
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_SPRITE := jgetf_SPRITE__cGDGameGlobals(this.f_gameGlobals)
    this.f_TEXTOBJECT__TEXT := jgetf_TEXTOBJECT__TEXT__cGDGameGlobals(this.f_gameGlobals)
    this.f_enemyDirection := 0
    this.f_enemyCount := 0
    this.f_delayNominator := 0
    this.f_enemyRow := 0
    this.f_invader1Count := 0
    this.f_invader2Count := 0
    this.f_invader3Count := 0
    this.f_UFOTime := 0
    this.f_bombCount := 0
    this.f_randomValue := 0
    this.f_BOMB_MAX := 0
    this.f_bombFrequency := 0
    this.f_InvaderTimerTimeDelayHelper := TimeDelayHelper__new_1__hI(jr_l2i((jr_ldiv((1000 * jm_Variable_1__hI__cGDUtil(this.f_gdUtil, this.f_delayNominator)), jm_GlobalVariable_1__hI__cGDUtil(this.f_gdUtil, jgetf_defaultDenominator__cGDGameGlobals(this.f_gameGlobals))))))
    this.f_mouseButtonGDNode_19564 := jgetf_NULL_GDNODE__cGDNodeUtil(this.f_gdNodeUtil)
    this.f_UFOTimerTimeDelayHelper := TimeDelayHelper__new_1__hI(((1000 * 15)))
    this.f_eventListenerInterfaceLastPoint := GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER()
    this.f_lastPointGDNode := jgetf_NULL_GDNODE__cGDNodeUtil(this.f_gdNodeUtil)
    this.f_inUseMotionEventListIndex := 0
    this.f_processingMotionEventListIndex := 0
    this.f_motionEventListOfList := jr_putObj(jr_putObj(jr_newObjArray(2), 0, BasicArrayListD__new_0__h()), 1, BasicArrayListD__new_0__h())
    this.f_inUseScrollingMotionEventListIndex := 0
    this.f_processingScrollingMotionEventListIndex := 0
    this.f_scrollingMotionEventListOfList := jr_putObj(jr_putObj(jr_newObjArray(2), 0, BasicArrayListD__new_0__h()), 1, BasicArrayListD__new_0__h())
    this.f_lastMotionGestureInput := jgetf_NO_MOTION__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)
    this.f_lastScrollingMotionGestureInput := jgetf_NO_MOTION__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)
    this.f_Invader1GDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Invader2GDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Invader3GDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ShipGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BackgroundGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BulletGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_LeftGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_RightGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_FireGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ScoreTEXTGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_ScoreNUMGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_UFOGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BombGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_CountGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BombTextNUMGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BaseGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
END GD0SpecialAnimationGlobals__initFields;
PROCEDURE GD0SpecialAnimationGlobals__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD0SpecialAnimationGlobals__clinit()
        IF (GD0SpecialAnimationGlobals__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationGlobals__sget_instance() := GD0SpecialAnimationGlobals__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__sget_instance())
    RETURN NIL
END GD0SpecialAnimationGlobals__s_getInstanceOrCreate_0__p;
PROCEDURE GD0SpecialAnimationGlobals__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationGlobals__clinit()
        RETURN jcast_GD0SpecialAnimationGlobals(GD0SpecialAnimationGlobals__sget_instance())
    RETURN NIL
END GD0SpecialAnimationGlobals__s_getInstance_0__p;
PROCEDURE (this: GD0SpecialAnimationGlobals) m_reset_0__p_rV*();
BEGIN
        this.f_enemyDirection := 0
        this.f_enemyCount := 0
        this.f_delayNominator := 0
        this.f_enemyRow := 0
        this.f_invader1Count := 0
        this.f_invader2Count := 0
        this.f_invader3Count := 0
        this.f_UFOTime := 0
        this.f_bombCount := 0
        this.f_randomValue := 0
        this.f_BOMB_MAX := 0
        this.f_bombFrequency := 0
END m_reset_0__p_rV;
PROCEDURE GD0SpecialAnimationGlobals__init_0__p*(this: GD0SpecialAnimationGlobals);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    l_scaleTouchButtons: REAL
    l_layerManagerEventHandler: Object
BEGIN
    GDSceneGlobals__init_0__h(this)
    GD0SpecialAnimationGlobals__initFields(this)
        l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := 1.0S0
        this.f_Invader1GroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_INVADER1_OBJECT_NAME)
        this.f_Invader2GroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_INVADER2_OBJECT_NAME)
        this.f_Invader3GroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_INVADER3_OBJECT_NAME)
        this.f_ShipGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_SHIP_OBJECT_NAME)
        this.f_BackgroundGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_BACKGROUND_OBJECT_NAME)
        this.f_BulletGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_BULLET_OBJECT_NAME)
        this.f_LeftGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_LEFT_OBJECT_NAME)
        this.f_RightGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_RIGHT_OBJECT_NAME)
        this.f_FireGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_FIRE_OBJECT_NAME)
        this.f_ScoreTEXTGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_SCORETEXT_OBJECT_NAME)
        this.f_ScoreNUMGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_SCORENUM_OBJECT_NAME)
        this.f_UFOGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_UFO_OBJECT_NAME)
        this.f_BombGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_BOMB_OBJECT_NAME)
        this.f_CountGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_COUNT_OBJECT_NAME)
        this.f_BombTextNUMGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_BOMBTEXTNUM_OBJECT_NAME)
        this.f_BaseGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_BASE_OBJECT_NAME)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerListOfList, this.f_Invader1GDGameLayerList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerRemoveListOfList, this.f_Invader1RemoveList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyCacheGDGameLayerListOfList, this.f_Invader1CacheGDGameLayerList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerListOfList, this.f_Invader2GDGameLayerList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerRemoveListOfList, this.f_Invader2RemoveList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyCacheGDGameLayerListOfList, this.f_Invader2CacheGDGameLayerList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerListOfList, this.f_Invader3GDGameLayerList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerRemoveListOfList, this.f_Invader3RemoveList)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyCacheGDGameLayerListOfList, this.f_Invader3CacheGDGameLayerList)
        l_layerManagerEventHandler := LayerManagerEventHandler__s_getInstance_0__h()
        (* local class GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener *)
        this.f_layerManagerEventListener := GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__new_1__hO(this)
        jm_addListener_1__hO__cLayerManagerEventHandler(l_layerManagerEventHandler, this.f_layerManagerEventListener)
END GD0SpecialAnimationGlobals__init_0__p;
PROCEDURE GD0SpecialAnimationGlobals__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationGlobals
BEGIN
    GD0SpecialAnimationGlobals__clinit()
    NEW(this)
    GD0SpecialAnimationGlobals__init_0__p(this)
    RETURN this
END GD0SpecialAnimationGlobals__new_0__p;
(*jparams GD0SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1__pO_rV AllBinaryLayer*)
PROCEDURE (this: GD0SpecialAnimationGlobals) m_layerManagerEventListenerRemove_1__pO_rV*(l_layerInterface: Object);
BEGIN
        IF jm_contains_1__hO__cBasicArrayList(this.f_Invader1GDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_Invader1GDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_Invader1CacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_Invader1CacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_Invader2GDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_Invader2GDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_Invader2CacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_Invader2CacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_Invader3GDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_Invader3GDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_Invader3CacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_Invader3CacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_ShipGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_ShipGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_ShipCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_ShipCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_BackgroundGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_BackgroundGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_BackgroundCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_BackgroundCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_BulletGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_BulletGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_BulletCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_BulletCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_LeftGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_LeftGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_LeftCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_LeftCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_RightGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_RightGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_RightCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_RightCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_FireGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_FireGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_FireCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_FireCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_UFOGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_UFOGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_UFOCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_UFOCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_BombGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_BombGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_BombCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_BombCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
        IF jm_contains_1__hO__cBasicArrayList(this.f_BaseGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_BaseGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_BaseCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_BaseCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
END m_layerManagerEventListenerRemove_1__pO_rV;

(*jclass GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener extends LayerManagerEventListener*)
(*jouter GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener GD0SpecialAnimationGlobals static*)
TYPE
  GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener* = POINTER TO RECORD (LayerManagerEventListener)
    f_gdGameGlobals*: Object
  END
VAR
  GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__clinit*();
BEGIN
    IF GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__sinit THEN RETURN END
    GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__sinit := TRUE
    LayerManagerEventListener__clinit()
END GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__clinit;
PROCEDURE GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__initFields*(this: GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener);
BEGIN
END GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__initFields;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>PROCEDURE GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__init_1__pO*(this: GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener; l_gdGameGlobals: Object);
BEGIN
    LayerManagerEventListener__init_0__h(this)
    GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__initFields(this)
                this.f_gdGameGlobals := l_gdGameGlobals
END GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__init_1__pO;
PROCEDURE GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__new_1__pO*(l_gdGameGlobals: Object): Object;
  VAR this: GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener
BEGIN
    GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__clinit()
    NEW(this)
    GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__init_1__pO(this, l_gdGameGlobals)
    RETURN this
END GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__new_1__pO;
(*jparams GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO_rV LayerManagerEvent*)
PROCEDURE (this: GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) m_onDeleteLayerManagerEvent_1__pO_rV*(l_layerManagerEvent: Object);
  VAR
    l_layerInterface: Object
BEGIN
                l_layerInterface := jm_getLayerInterface_0__h__cLayerManagerEvent(l_layerManagerEvent)
                jm_layerManagerEventListenerRemove_1__hO__cGD0SpecialAnimationGlobals(this.f_gdGameGlobals, l_layerInterface)
END m_onDeleteLayerManagerEvent_1__pO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationGlobals extends GDSceneGlobals*)
TYPE
  GD1SpecialAnimationGlobals* = POINTER TO RECORD (GDSceneGlobals)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_groupFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_pointFactory*: Object
    f_gdNodeUtil*: Object
    f_touchMotionGestureFactory*: Object
    f_PROCESS_RELEASE*: Object
    f_highscoreSubmissionComplete*: BOOLEAN
    f_graphics*: Object
    f_BackgroundGDGameLayerList*: Object
    f_BackgroundRemoveList*: Object
    f_BackgroundRectangleList*: Object
    f_TitleGDGameLayerList*: Object
    f_TitleRemoveList*: Object
    f_TitleRectangleList*: Object
    f_Instruction1GDGameLayerList*: Object
    f_Instruction1RemoveList*: Object
    f_Instruction1RectangleList*: Object
    f_Instruction2GDGameLayerList*: Object
    f_Instruction2RemoveList*: Object
    f_Instruction2RectangleList*: Object
    f_Instruction1bGDGameLayerList*: Object
    f_Instruction1bRemoveList*: Object
    f_Instruction1bRectangleList*: Object
    f_BackgroundGDInstanceGDGameLayerList*: Object
    f_TitleGDInstanceGDGameLayerList*: Object
    f_Instruction1GDInstanceGDGameLayerList*: Object
    f_Instruction2GDInstanceGDGameLayerList*: Object
    f_Instruction1bGDInstanceGDGameLayerList*: Object
    f_BackgroundCacheGDGameLayerList*: Object
    f_TitleCacheGDGameLayerList*: Object
    f_Instruction1CacheGDGameLayerList*: Object
    f_Instruction2CacheGDGameLayerList*: Object
    f_Instruction1bCacheGDGameLayerList*: Object
    f_BACKGROUND_OBJECT_NAME*: Object
    f_TITLE_OBJECT_NAME*: Object
    f_INSTRUCTION1_OBJECT_NAME*: Object
    f_INSTRUCTION2_OBJECT_NAME*: Object
    f_INSTRUCTION1B_OBJECT_NAME*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_SPRITE*: Object
    f_TEXTOBJECT__TEXT*: Object
    f_mouseButtonGDNode_22392*: Object
    f_eventListenerInterfaceLastPoint*: Object
    f_lastPointGDNode*: Object
    f_inUseMotionEventListIndex*: INT32
    f_processingMotionEventListIndex*: INT32
    f_motionEventListOfList*: JObjArray
    f_inUseScrollingMotionEventListIndex*: INT32
    f_processingScrollingMotionEventListIndex*: INT32
    f_scrollingMotionEventListOfList*: JObjArray
    f_lastMotionGestureInput*: Object
    f_lastScrollingMotionGestureInput*: Object
    f_BackgroundGroupInterface*: Object
    f_TitleGroupInterface*: Object
    f_Instruction1GroupInterface*: Object
    f_Instruction2GroupInterface*: Object
    f_Instruction1bGroupInterface*: Object
    f_BackgroundGDGameLayerDestroyedList*: Object
    f_TitleGDGameLayerDestroyedList*: Object
    f_Instruction1GDGameLayerDestroyedList*: Object
    f_Instruction2GDGameLayerDestroyedList*: Object
    f_Instruction1bGDGameLayerDestroyedList*: Object
    f_layerManagerEventListener*: Object
  END
VAR
  GD1SpecialAnimationGlobals__sinit: BOOLEAN
  GD1SpecialAnimationGlobals__sv_instance*: Object
PROCEDURE GD1SpecialAnimationGlobals__sget_instance*(): Object; BEGIN GD1SpecialAnimationGlobals__clinit(); RETURN GD1SpecialAnimationGlobals__sv_instance END GD1SpecialAnimationGlobals__sget_instance;
PROCEDURE GD1SpecialAnimationGlobals__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationGlobals__clinit(); GD1SpecialAnimationGlobals__sv_instance := v; RETURN v END GD1SpecialAnimationGlobals__sset_instance;
PROCEDURE GD1SpecialAnimationGlobals__clinit*();
BEGIN
    IF GD1SpecialAnimationGlobals__sinit THEN RETURN END
    GD1SpecialAnimationGlobals__sinit := TRUE
    GDSceneGlobals__clinit()
    GD1SpecialAnimationGlobals__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationGlobals__clinit;
PROCEDURE GD1SpecialAnimationGlobals__initFields*(this: GD1SpecialAnimationGlobals);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_groupFactory := GroupFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_gdNodeUtil := GDNodeUtil__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_PROCESS_RELEASE := jr_str("processReleased")
    this.f_highscoreSubmissionComplete := FALSE
    this.f_graphics := Graphics__new_0__h()
    this.f_BackgroundGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_BackgroundRemoveList := BasicArrayListD__new_0__h()
    this.f_BackgroundRectangleList := BasicArrayListD__new_0__h()
    this.f_TitleGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_TitleRemoveList := BasicArrayListD__new_0__h()
    this.f_TitleRectangleList := BasicArrayListD__new_0__h()
    this.f_Instruction1GDGameLayerList := BasicArrayListD__new_0__h()
    this.f_Instruction1RemoveList := BasicArrayListD__new_0__h()
    this.f_Instruction1RectangleList := BasicArrayListD__new_0__h()
    this.f_Instruction2GDGameLayerList := BasicArrayListD__new_0__h()
    this.f_Instruction2RemoveList := BasicArrayListD__new_0__h()
    this.f_Instruction2RectangleList := BasicArrayListD__new_0__h()
    this.f_Instruction1bGDGameLayerList := BasicArrayListD__new_0__h()
    this.f_Instruction1bRemoveList := BasicArrayListD__new_0__h()
    this.f_Instruction1bRectangleList := BasicArrayListD__new_0__h()
    this.f_BackgroundGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_TitleGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction1GDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction2GDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction1bGDInstanceGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BackgroundCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_TitleCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction1CacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction2CacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction1bCacheGDGameLayerList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_BACKGROUND_OBJECT_NAME := jr_str("Background")
    this.f_TITLE_OBJECT_NAME := jr_str("Title")
    this.f_INSTRUCTION1_OBJECT_NAME := jr_str("Instruction1")
    this.f_INSTRUCTION2_OBJECT_NAME := jr_str("Instruction2")
    this.f_INSTRUCTION1B_OBJECT_NAME := jr_str("Instruction1b")
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_SPRITE := jgetf_SPRITE__cGDGameGlobals(this.f_gameGlobals)
    this.f_TEXTOBJECT__TEXT := jgetf_TEXTOBJECT__TEXT__cGDGameGlobals(this.f_gameGlobals)
    this.f_mouseButtonGDNode_22392 := jgetf_NULL_GDNODE__cGDNodeUtil(this.f_gdNodeUtil)
    this.f_eventListenerInterfaceLastPoint := GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER()
    this.f_lastPointGDNode := jgetf_NULL_GDNODE__cGDNodeUtil(this.f_gdNodeUtil)
    this.f_inUseMotionEventListIndex := 0
    this.f_processingMotionEventListIndex := 0
    this.f_motionEventListOfList := jr_putObj(jr_putObj(jr_newObjArray(2), 0, BasicArrayListD__new_0__h()), 1, BasicArrayListD__new_0__h())
    this.f_inUseScrollingMotionEventListIndex := 0
    this.f_processingScrollingMotionEventListIndex := 0
    this.f_scrollingMotionEventListOfList := jr_putObj(jr_putObj(jr_newObjArray(2), 0, BasicArrayListD__new_0__h()), 1, BasicArrayListD__new_0__h())
    this.f_lastMotionGestureInput := jgetf_NO_MOTION__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)
    this.f_lastScrollingMotionGestureInput := jgetf_NO_MOTION__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)
    this.f_BackgroundGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_TitleGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction1GDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction2GDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
    this.f_Instruction1bGDGameLayerDestroyedList := BasicArrayList__new_1__hAO(jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil))
END GD1SpecialAnimationGlobals__initFields;
PROCEDURE GD1SpecialAnimationGlobals__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD1SpecialAnimationGlobals__clinit()
        IF (GD1SpecialAnimationGlobals__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationGlobals__sget_instance() := GD1SpecialAnimationGlobals__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationGlobals(GD1SpecialAnimationGlobals__sget_instance())
    RETURN NIL
END GD1SpecialAnimationGlobals__s_getInstanceOrCreate_0__p;
PROCEDURE GD1SpecialAnimationGlobals__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationGlobals__clinit()
        RETURN jcast_GD1SpecialAnimationGlobals(GD1SpecialAnimationGlobals__sget_instance())
    RETURN NIL
END GD1SpecialAnimationGlobals__s_getInstance_0__p;
PROCEDURE (this: GD1SpecialAnimationGlobals) m_reset_0__p_rV*();
BEGIN
END m_reset_0__p_rV;
PROCEDURE GD1SpecialAnimationGlobals__init_0__p*(this: GD1SpecialAnimationGlobals);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_layerManagerEventHandler: Object
BEGIN
    GDSceneGlobals__init_0__h(this)
    GD1SpecialAnimationGlobals__initFields(this)
        l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        this.f_BackgroundGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_BACKGROUND_OBJECT_NAME)
        this.f_TitleGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_TITLE_OBJECT_NAME)
        this.f_Instruction1GroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_INSTRUCTION1_OBJECT_NAME)
        this.f_Instruction2GroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_INSTRUCTION2_OBJECT_NAME)
        this.f_Instruction1bGroupInterface := jm_getNextGroupByName_1__hT__cGroupFactory(this.f_groupFactory, this.f_INSTRUCTION1B_OBJECT_NAME)
        l_layerManagerEventHandler := LayerManagerEventHandler__s_getInstance_0__h()
        (* local class GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener *)
        this.f_layerManagerEventListener := GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__new_1__hO(this)
        jm_addListener_1__hO__cLayerManagerEventHandler(l_layerManagerEventHandler, this.f_layerManagerEventListener)
END GD1SpecialAnimationGlobals__init_0__p;
PROCEDURE GD1SpecialAnimationGlobals__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationGlobals
BEGIN
    GD1SpecialAnimationGlobals__clinit()
    NEW(this)
    GD1SpecialAnimationGlobals__init_0__p(this)
    RETURN this
END GD1SpecialAnimationGlobals__new_0__p;
(*jparams GD1SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1__pO_rV AllBinaryLayer*)
PROCEDURE (this: GD1SpecialAnimationGlobals) m_layerManagerEventListenerRemove_1__pO_rV*(l_layerInterface: Object);
BEGIN
        IF jm_contains_1__hO__cBasicArrayList(this.f_BackgroundGDGameLayerDestroyedList, l_layerInterface) THEN
            jm_remove_1__hO__cBasicArrayList(this.f_BackgroundGDGameLayerDestroyedList, l_layerInterface)
            IF (~jm_contains_1__hO__cBasicArrayList(this.f_BackgroundCacheGDGameLayerList, l_layerInterface)) THEN
                jm_add_1__hO__cBasicArrayList(this.f_BackgroundCacheGDGameLayerList, l_layerInterface)
            ELSE
            END
        END
END m_layerManagerEventListenerRemove_1__pO_rV;

(*jclass GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener extends LayerManagerEventListener*)
(*jouter GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener GD1SpecialAnimationGlobals static*)
TYPE
  GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener* = POINTER TO RECORD (LayerManagerEventListener)
    f_gdGameGlobals*: Object
  END
VAR
  GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__clinit*();
BEGIN
    IF GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__sinit THEN RETURN END
    GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__sinit := TRUE
    LayerManagerEventListener__clinit()
END GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__clinit;
PROCEDURE GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__initFields*(this: GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener);
BEGIN
END GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__initFields;
PROCEDURE GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__init_1__pO*(this: GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener; l_gdGameGlobals: Object);
BEGIN
    LayerManagerEventListener__init_0__h(this)
    GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__initFields(this)
                this.f_gdGameGlobals := l_gdGameGlobals
END GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__init_1__pO;
PROCEDURE GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__new_1__pO*(l_gdGameGlobals: Object): Object;
  VAR this: GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener
BEGIN
    GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__clinit()
    NEW(this)
    GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__init_1__pO(this, l_gdGameGlobals)
    RETURN this
END GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__new_1__pO;
(*jparams GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO_rV LayerManagerEvent*)
PROCEDURE (this: GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) m_onDeleteLayerManagerEvent_1__pO_rV*(l_layerManagerEvent: Object);
  VAR
    l_layerInterface: Object
BEGIN
                l_layerInterface := jm_getLayerInterface_0__h__cLayerManagerEvent(l_layerManagerEvent)
                jm_layerManagerEventListenerRemove_1__hO__cGD1SpecialAnimationGlobals(this.f_gdGameGlobals, l_layerInterface)
END m_onDeleteLayerManagerEvent_1__pO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
