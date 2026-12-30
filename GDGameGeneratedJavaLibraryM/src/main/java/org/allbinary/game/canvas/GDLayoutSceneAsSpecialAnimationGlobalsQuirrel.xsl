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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutGlobals name=Phase1
::GD0SpecialAnimationGlobals &lt;- class(::GDSceneGlobals) {
    static jclassname = "GD0SpecialAnimationGlobals";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationGlobals"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    EMPTY_STRING = null;
    nullUtil = null;
    arrayUtil = null;
    groupFactory = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    pointFactory = null;
    gdNodeUtil = null;
    touchMotionGestureFactory = null;
    PROCESS_RELEASE = null;
    highscoreSubmissionComplete = false;
    LandscapeBasesGDNode = null;
    PortraitBasesGDNode = null;
    graphics = null;
    ENEMY_OBJECT_GROUPS_NAME = null;
    EnemyGroupInterface = null;
    EnemyGDGameLayerListOfList = null;
    EnemyGDGameLayerRemoveListOfList = null;
    EnemyCacheGDGameLayerListOfList = null;
    EnemyGDConditionWithGroupActionsList = null;
    Invader1GDGameLayerList = null;
    Invader1RemoveList = null;
    Invader1RectangleList = null;
    INVADER = null;
    Invader2GDGameLayerList = null;
    Invader2RemoveList = null;
    Invader2RectangleList = null;
    Invader3GDGameLayerList = null;
    Invader3RemoveList = null;
    Invader3RectangleList = null;
    ShipGDGameLayerList = null;
    ShipRemoveList = null;
    ShipRectangleList = null;
    SHIP = null;
    BackgroundGDGameLayerList = null;
    BackgroundRemoveList = null;
    BackgroundRectangleList = null;
    BulletGDGameLayerList = null;
    BulletRemoveList = null;
    BulletRectangleList = null;
    LeftGDGameLayerList = null;
    LeftRemoveList = null;
    LeftRectangleList = null;
    RightGDGameLayerList = null;
    RightRemoveList = null;
    RightRectangleList = null;
    FireGDGameLayerList = null;
    FireRemoveList = null;
    FireRectangleList = null;
    ScoreTEXTGDGameLayerList = null;
    ScoreTEXTRemoveList = null;
    ScoreTEXTRectangleList = null;
    ScoreNUMGDGameLayerList = null;
    ScoreNUMRemoveList = null;
    ScoreNUMRectangleList = null;
    UFOGDGameLayerList = null;
    UFORemoveList = null;
    UFORectangleList = null;
    BombGDGameLayerList = null;
    BombRemoveList = null;
    BombRectangleList = null;
    CountGDGameLayerList = null;
    CountRemoveList = null;
    CountRectangleList = null;
    BombTextNUMGDGameLayerList = null;
    BombTextNUMRemoveList = null;
    BombTextNUMRectangleList = null;
    BaseGDGameLayerList = null;
    BaseRemoveList = null;
    BaseRectangleList = null;
    ShipGDInstanceGDGameLayerList = null;
    BackgroundGDInstanceGDGameLayerList = null;
    LeftGDInstanceGDGameLayerList = null;
    RightGDInstanceGDGameLayerList = null;
    FireGDInstanceGDGameLayerList = null;
    ScoreTEXTGDInstanceGDGameLayerList = null;
    ScoreNUMGDInstanceGDGameLayerList = null;
    CountGDInstanceGDGameLayerList = null;
    BombTextNUMGDInstanceGDGameLayerList = null;
    BaseGDInstanceGDGameLayerList = null;
    destroyOutsideBehavior = null;
    Invader1CacheGDGameLayerList = null;
    Invader2CacheGDGameLayerList = null;
    Invader3CacheGDGameLayerList = null;
    ShipCacheGDGameLayerList = null;
    BackgroundCacheGDGameLayerList = null;
    BulletCacheGDGameLayerList = null;
    LeftCacheGDGameLayerList = null;
    RightCacheGDGameLayerList = null;
    FireCacheGDGameLayerList = null;
    ScoreTEXTCacheGDGameLayerList = null;
    ScoreNUMCacheGDGameLayerList = null;
    UFOCacheGDGameLayerList = null;
    BombCacheGDGameLayerList = null;
    CountCacheGDGameLayerList = null;
    BombTextNUMCacheGDGameLayerList = null;
    BaseCacheGDGameLayerList = null;
    INVADER1_OBJECT_NAME = null;
    INVADER2_OBJECT_NAME = null;
    INVADER3_OBJECT_NAME = null;
    SHIP_OBJECT_NAME = null;
    BACKGROUND_OBJECT_NAME = null;
    BULLET_OBJECT_NAME = null;
    LEFT_OBJECT_NAME = null;
    RIGHT_OBJECT_NAME = null;
    FIRE_OBJECT_NAME = null;
    SCORETEXT_OBJECT_NAME = null;
    SCORENUM_OBJECT_NAME = null;
    UFO_OBJECT_NAME = null;
    BOMB_OBJECT_NAME = null;
    COUNT_OBJECT_NAME = null;
    BOMBTEXTNUM_OBJECT_NAME = null;
    BASE_OBJECT_NAME = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    SPRITE = null;
    TEXTOBJECT__TEXT = null;
    enemyDirection = 0;
    enemyCount = 0;
    delayNominator = 0;
    enemyRow = 0;
    invader1Count = 0;
    invader2Count = 0;
    invader3Count = 0;
    UFOTime = 0;
    bombCount = 0;
    randomValue = 0;
    BOMB_MAX = 0;
    bombFrequency = 0;
    InvaderTimerTimeDelayHelper = null;
    mouseButtonGDNode_19564 = null;
    UFOTimerTimeDelayHelper = null;
    eventListenerInterfaceLastPoint = null;
    lastPointGDNode = null;
    inUseMotionEventListIndex = 0;
    processingMotionEventListIndex = 0;
    motionEventListOfList = null;
    inUseScrollingMotionEventListIndex = 0;
    processingScrollingMotionEventListIndex = 0;
    scrollingMotionEventListOfList = null;
    lastMotionGestureInput = null;
    lastScrollingMotionGestureInput = null;
    Invader1GroupInterface = null;
    Invader2GroupInterface = null;
    Invader3GroupInterface = null;
    ShipGroupInterface = null;
    BackgroundGroupInterface = null;
    BulletGroupInterface = null;
    LeftGroupInterface = null;
    RightGroupInterface = null;
    FireGroupInterface = null;
    ScoreTEXTGroupInterface = null;
    ScoreNUMGroupInterface = null;
    UFOGroupInterface = null;
    BombGroupInterface = null;
    CountGroupInterface = null;
    BombTextNUMGroupInterface = null;
    BaseGroupInterface = null;
    Invader1GDGameLayerDestroyedList = null;
    Invader2GDGameLayerDestroyedList = null;
    Invader3GDGameLayerDestroyedList = null;
    ShipGDGameLayerDestroyedList = null;
    BackgroundGDGameLayerDestroyedList = null;
    BulletGDGameLayerDestroyedList = null;
    LeftGDGameLayerDestroyedList = null;
    RightGDGameLayerDestroyedList = null;
    FireGDGameLayerDestroyedList = null;
    ScoreTEXTGDGameLayerDestroyedList = null;
    ScoreNUMGDGameLayerDestroyedList = null;
    UFOGDGameLayerDestroyedList = null;
    BombGDGameLayerDestroyedList = null;
    CountGDGameLayerDestroyedList = null;
    BombTextNUMGDGameLayerDestroyedList = null;
    BaseGDGameLayerDestroyedList = null;
    layerManagerEventListener = null;

    function initFields_GD0SpecialAnimationGlobals() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.groupFactory = ::GroupFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.gdNodeUtil = ::GDNodeUtil.getInstance_0();
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.PROCESS_RELEASE = "processReleased";
        this.highscoreSubmissionComplete = false;
        this.LandscapeBasesGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.PortraitBasesGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.graphics = ::Graphics().jinit_Graphics_0();
        this.ENEMY_OBJECT_GROUPS_NAME = "Enemy";
        this.EnemyGroupInterface = this.groupFactory.getNextGroupByName_1(this.ENEMY_OBJECT_GROUPS_NAME);
        this.EnemyGDGameLayerListOfList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.EnemyGDGameLayerRemoveListOfList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.EnemyCacheGDGameLayerListOfList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.EnemyGDConditionWithGroupActionsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader1GDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader1RemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader1RectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.INVADER = "Invader";
        this.Invader2GDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader2RemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader2RectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader3GDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader3RemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader3RectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ShipGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ShipRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ShipRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.SHIP = "Ship";
        this.BackgroundGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BackgroundRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BackgroundRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BulletGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BulletRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BulletRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.LeftGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.LeftRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.LeftRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.RightGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.RightRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.RightRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.FireGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.FireRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.FireRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ScoreTEXTGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ScoreTEXTRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ScoreTEXTRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ScoreNUMGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ScoreNUMRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ScoreNUMRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.UFOGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.UFORemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.UFORectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BombGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BombRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BombRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.CountGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.CountRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.CountRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BombTextNUMGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BombTextNUMRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BombTextNUMRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BaseGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BaseRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BaseRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ShipGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BackgroundGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.LeftGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.RightGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.FireGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreTEXTGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreNUMGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.CountGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombTextNUMGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BaseGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.destroyOutsideBehavior = ::DestroyOutsideBehavior().jinit_DestroyOutsideBehavior_0();
        this.Invader1CacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader2CacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader3CacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ShipCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BackgroundCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BulletCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.LeftCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.RightCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.FireCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreTEXTCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreNUMCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.UFOCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.CountCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombTextNUMCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BaseCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.INVADER1_OBJECT_NAME = "Invader1";
        this.INVADER2_OBJECT_NAME = "Invader2";
        this.INVADER3_OBJECT_NAME = "Invader3";
        this.SHIP_OBJECT_NAME = "Ship";
        this.BACKGROUND_OBJECT_NAME = "Background";
        this.BULLET_OBJECT_NAME = "Bullet";
        this.LEFT_OBJECT_NAME = "Left";
        this.RIGHT_OBJECT_NAME = "Right";
        this.FIRE_OBJECT_NAME = "Fire";
        this.SCORETEXT_OBJECT_NAME = "ScoreTEXT";
        this.SCORENUM_OBJECT_NAME = "ScoreNUM";
        this.UFO_OBJECT_NAME = "UFO";
        this.BOMB_OBJECT_NAME = "Bomb";
        this.COUNT_OBJECT_NAME = "Count";
        this.BOMBTEXTNUM_OBJECT_NAME = "BombTextNUM";
        this.BASE_OBJECT_NAME = "Base";
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.SPRITE = this.gameGlobals.SPRITE;
        this.TEXTOBJECT__TEXT = this.gameGlobals.TEXTOBJECT__TEXT;
        this.enemyDirection = 0;
        this.enemyCount = 0;
        this.delayNominator = 0;
        this.enemyRow = 0;
        this.invader1Count = 0;
        this.invader2Count = 0;
        this.invader3Count = 0;
        this.UFOTime = 0;
        this.bombCount = 0;
        this.randomValue = 0;
        this.BOMB_MAX = 0;
        this.bombFrequency = 0;
        this.InvaderTimerTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(::jint((((1000 * this.gdUtil.Variable_1(this.delayNominator)) / this.gdUtil.GlobalVariable_1(this.gameGlobals.defaultDenominator)))));
        this.mouseButtonGDNode_19564 = this.gdNodeUtil.NULL_GDNODE;
        this.UFOTimerTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1((::jint(1000 * 15)));
        this.eventListenerInterfaceLastPoint = ::GDMotionGestureEventListener.staticGet_NULL_GD_MOTION_GESTURE_EVENT_LISTENER();
        this.lastPointGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = [::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0()];
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = [::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0()];
        this.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.Invader1GDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader2GDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader3GDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ShipGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BackgroundGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BulletGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.LeftGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.RightGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.FireGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreTEXTGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreNUMGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.UFOGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.CountGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombTextNUMGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BaseGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        ;
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationGlobals.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationGlobals);
            if (!("GD0SpecialAnimationGlobals.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationGlobals.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationGlobals.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationGlobals.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGlobals);
        ::jstatic["GD0SpecialAnimationGlobals.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationGlobals, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD0SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGlobals);
        if ((::GD0SpecialAnimationGlobals.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationGlobals.staticSet_instance(::GD0SpecialAnimationGlobals().jinit_GD0SpecialAnimationGlobals_0());
        }
        return ::GD0SpecialAnimationGlobals.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGlobals);
        return ::GD0SpecialAnimationGlobals.staticGet_instance();
    }
    

    function reset_0() {
        this.enemyDirection = 0;
        this.enemyCount = 0;
        this.delayNominator = 0;
        this.enemyRow = 0;
        this.invader1Count = 0;
        this.invader2Count = 0;
        this.invader3Count = 0;
        this.UFOTime = 0;
        this.bombCount = 0;
        this.randomValue = 0;
        this.BOMB_MAX = 0;
        this.bombFrequency = 0;
    }
    

    function jinit_GD0SpecialAnimationGlobals_0() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        if (::GD0SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGlobals);
        ::GDSceneGlobals.jinit_GDSceneGlobals_0.call(this);
        this.initFields_GD0SpecialAnimationGlobals();
        local scale = ::GD0LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::jtofloat(1.0);
        this.Invader1GroupInterface = this.groupFactory.getNextGroupByName_1(this.INVADER1_OBJECT_NAME);
        this.Invader2GroupInterface = this.groupFactory.getNextGroupByName_1(this.INVADER2_OBJECT_NAME);
        this.Invader3GroupInterface = this.groupFactory.getNextGroupByName_1(this.INVADER3_OBJECT_NAME);
        this.ShipGroupInterface = this.groupFactory.getNextGroupByName_1(this.SHIP_OBJECT_NAME);
        this.BackgroundGroupInterface = this.groupFactory.getNextGroupByName_1(this.BACKGROUND_OBJECT_NAME);
        this.BulletGroupInterface = this.groupFactory.getNextGroupByName_1(this.BULLET_OBJECT_NAME);
        this.LeftGroupInterface = this.groupFactory.getNextGroupByName_1(this.LEFT_OBJECT_NAME);
        this.RightGroupInterface = this.groupFactory.getNextGroupByName_1(this.RIGHT_OBJECT_NAME);
        this.FireGroupInterface = this.groupFactory.getNextGroupByName_1(this.FIRE_OBJECT_NAME);
        this.ScoreTEXTGroupInterface = this.groupFactory.getNextGroupByName_1(this.SCORETEXT_OBJECT_NAME);
        this.ScoreNUMGroupInterface = this.groupFactory.getNextGroupByName_1(this.SCORENUM_OBJECT_NAME);
        this.UFOGroupInterface = this.groupFactory.getNextGroupByName_1(this.UFO_OBJECT_NAME);
        this.BombGroupInterface = this.groupFactory.getNextGroupByName_1(this.BOMB_OBJECT_NAME);
        this.CountGroupInterface = this.groupFactory.getNextGroupByName_1(this.COUNT_OBJECT_NAME);
        this.BombTextNUMGroupInterface = this.groupFactory.getNextGroupByName_1(this.BOMBTEXTNUM_OBJECT_NAME);
        this.BaseGroupInterface = this.groupFactory.getNextGroupByName_1(this.BASE_OBJECT_NAME);
        this.EnemyGDGameLayerListOfList.add_1(this.Invader1GDGameLayerList);
        this.EnemyGDGameLayerRemoveListOfList.add_1(this.Invader1RemoveList);
        this.EnemyCacheGDGameLayerListOfList.add_1(this.Invader1CacheGDGameLayerList);
        this.EnemyGDGameLayerListOfList.add_1(this.Invader2GDGameLayerList);
        this.EnemyGDGameLayerRemoveListOfList.add_1(this.Invader2RemoveList);
        this.EnemyCacheGDGameLayerListOfList.add_1(this.Invader2CacheGDGameLayerList);
        this.EnemyGDGameLayerListOfList.add_1(this.Invader3GDGameLayerList);
        this.EnemyGDGameLayerRemoveListOfList.add_1(this.Invader3RemoveList);
        this.EnemyCacheGDGameLayerListOfList.add_1(this.Invader3CacheGDGameLayerList);
        local layerManagerEventHandler = ::LayerManagerEventHandler.getInstance_0();
        local jlocalouter_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener = this; ::GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener &lt;- class(::LayerManagerEventListener) {
    static jclassname = "GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdGameGlobals = null;

    function initFields_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener() {
                ;
    }
            

            function jinit_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener_1(gdGameGlobals) {
                ::LayerManagerEventListener.jinit_LayerManagerEventListener_0.call(this);
                this.initFields_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener();
                this.gdGameGlobals = gdGameGlobals;
                return this;
            }
            

            function onDeleteLayerManagerEvent_1(layerManagerEvent) {
                local layerInterface = layerManagerEvent.getLayerInterface_0();
                this.gdGameGlobals.layerManagerEventListenerRemove_1(layerInterface);
            }
};

        this.layerManagerEventListener = ::GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener().jinit_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener_1(this);
        layerManagerEventHandler.addListener_1(this.layerManagerEventListener);
        return this;
    }
    

    function layerManagerEventListenerRemove_1(layerInterface) {
        if (::jcall(this.Invader1GDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.Invader1GDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.Invader1CacheGDGameLayerList, "contains_1", layerInterface)) {
                this.Invader1CacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.Invader2GDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.Invader2GDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.Invader2CacheGDGameLayerList, "contains_1", layerInterface)) {
                this.Invader2CacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.Invader3GDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.Invader3GDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.Invader3CacheGDGameLayerList, "contains_1", layerInterface)) {
                this.Invader3CacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.ShipGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.ShipGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.ShipCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.ShipCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.BackgroundGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.BackgroundGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.BackgroundCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.BackgroundCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.BulletGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.BulletGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.BulletCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.BulletCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.LeftGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.LeftGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.LeftCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.LeftCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.RightGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.RightGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.RightCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.RightCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.FireGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.FireGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.FireCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.FireCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.UFOGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.UFOGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.UFOCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.UFOCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.BombGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.BombGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.BombCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.BombCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
        if (::jcall(this.BaseGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.BaseGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.BaseCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.BaseCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutGlobals name=Title
::GD1SpecialAnimationGlobals &lt;- class(::GDSceneGlobals) {
    static jclassname = "GD1SpecialAnimationGlobals";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationGlobals"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    EMPTY_STRING = null;
    nullUtil = null;
    arrayUtil = null;
    groupFactory = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    pointFactory = null;
    gdNodeUtil = null;
    touchMotionGestureFactory = null;
    PROCESS_RELEASE = null;
    highscoreSubmissionComplete = false;
    graphics = null;
    BackgroundGDGameLayerList = null;
    BackgroundRemoveList = null;
    BackgroundRectangleList = null;
    TitleGDGameLayerList = null;
    TitleRemoveList = null;
    TitleRectangleList = null;
    Instruction1GDGameLayerList = null;
    Instruction1RemoveList = null;
    Instruction1RectangleList = null;
    Instruction2GDGameLayerList = null;
    Instruction2RemoveList = null;
    Instruction2RectangleList = null;
    Instruction1bGDGameLayerList = null;
    Instruction1bRemoveList = null;
    Instruction1bRectangleList = null;
    BackgroundGDInstanceGDGameLayerList = null;
    TitleGDInstanceGDGameLayerList = null;
    Instruction1GDInstanceGDGameLayerList = null;
    Instruction2GDInstanceGDGameLayerList = null;
    Instruction1bGDInstanceGDGameLayerList = null;
    BackgroundCacheGDGameLayerList = null;
    TitleCacheGDGameLayerList = null;
    Instruction1CacheGDGameLayerList = null;
    Instruction2CacheGDGameLayerList = null;
    Instruction1bCacheGDGameLayerList = null;
    BACKGROUND_OBJECT_NAME = null;
    TITLE_OBJECT_NAME = null;
    INSTRUCTION1_OBJECT_NAME = null;
    INSTRUCTION2_OBJECT_NAME = null;
    INSTRUCTION1B_OBJECT_NAME = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    SPRITE = null;
    TEXTOBJECT__TEXT = null;
    mouseButtonGDNode_22392 = null;
    eventListenerInterfaceLastPoint = null;
    lastPointGDNode = null;
    inUseMotionEventListIndex = 0;
    processingMotionEventListIndex = 0;
    motionEventListOfList = null;
    inUseScrollingMotionEventListIndex = 0;
    processingScrollingMotionEventListIndex = 0;
    scrollingMotionEventListOfList = null;
    lastMotionGestureInput = null;
    lastScrollingMotionGestureInput = null;
    BackgroundGroupInterface = null;
    TitleGroupInterface = null;
    Instruction1GroupInterface = null;
    Instruction2GroupInterface = null;
    Instruction1bGroupInterface = null;
    BackgroundGDGameLayerDestroyedList = null;
    TitleGDGameLayerDestroyedList = null;
    Instruction1GDGameLayerDestroyedList = null;
    Instruction2GDGameLayerDestroyedList = null;
    Instruction1bGDGameLayerDestroyedList = null;
    layerManagerEventListener = null;

    function initFields_GD1SpecialAnimationGlobals() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.groupFactory = ::GroupFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.gdNodeUtil = ::GDNodeUtil.getInstance_0();
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.PROCESS_RELEASE = "processReleased";
        this.highscoreSubmissionComplete = false;
        this.graphics = ::Graphics().jinit_Graphics_0();
        this.BackgroundGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BackgroundRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BackgroundRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.TitleGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.TitleRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.TitleRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction1GDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction1RemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction1RectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction2GDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction2RemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction2RectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction1bGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction1bRemoveList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Instruction1bRectangleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BackgroundGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.TitleGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1GDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction2GDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1bGDInstanceGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BackgroundCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.TitleCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1CacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction2CacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1bCacheGDGameLayerList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BACKGROUND_OBJECT_NAME = "Background";
        this.TITLE_OBJECT_NAME = "Title";
        this.INSTRUCTION1_OBJECT_NAME = "Instruction1";
        this.INSTRUCTION2_OBJECT_NAME = "Instruction2";
        this.INSTRUCTION1B_OBJECT_NAME = "Instruction1b";
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.SPRITE = this.gameGlobals.SPRITE;
        this.TEXTOBJECT__TEXT = this.gameGlobals.TEXTOBJECT__TEXT;
        this.mouseButtonGDNode_22392 = this.gdNodeUtil.NULL_GDNODE;
        this.eventListenerInterfaceLastPoint = ::GDMotionGestureEventListener.staticGet_NULL_GD_MOTION_GESTURE_EVENT_LISTENER();
        this.lastPointGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = [::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0()];
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = [::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0()];
        this.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        ;
        ;
        ;
        ;
        ;
        this.BackgroundGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.TitleGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1GDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction2GDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1bGDGameLayerDestroyedList = ::BasicArrayList().jinit_BasicArrayList_1(this.nullUtil.NULL_OBJECT_ARRAY);
        ;
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationGlobals.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationGlobals);
            if (!("GD1SpecialAnimationGlobals.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationGlobals.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationGlobals.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationGlobals.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGlobals);
        ::jstatic["GD1SpecialAnimationGlobals.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationGlobals, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD1SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGlobals);
        if ((::GD1SpecialAnimationGlobals.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationGlobals.staticSet_instance(::GD1SpecialAnimationGlobals().jinit_GD1SpecialAnimationGlobals_0());
        }
        return ::GD1SpecialAnimationGlobals.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGlobals);
        return ::GD1SpecialAnimationGlobals.staticGet_instance();
    }
    

    function reset_0() {
    }
    

    function jinit_GD1SpecialAnimationGlobals_0() {
        if (::GD1SpecialAnimationGlobals.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGlobals);
        ::GDSceneGlobals.jinit_GDSceneGlobals_0.call(this);
        this.initFields_GD1SpecialAnimationGlobals();
        local scale = ::GD1LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.BackgroundGroupInterface = this.groupFactory.getNextGroupByName_1(this.BACKGROUND_OBJECT_NAME);
        this.TitleGroupInterface = this.groupFactory.getNextGroupByName_1(this.TITLE_OBJECT_NAME);
        this.Instruction1GroupInterface = this.groupFactory.getNextGroupByName_1(this.INSTRUCTION1_OBJECT_NAME);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.Instruction2GroupInterface = this.groupFactory.getNextGroupByName_1(this.INSTRUCTION2_OBJECT_NAME);
        this.Instruction1bGroupInterface = this.groupFactory.getNextGroupByName_1(this.INSTRUCTION1B_OBJECT_NAME);
        local layerManagerEventHandler = ::LayerManagerEventHandler.getInstance_0();
        local jlocalouter_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener = this; ::GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener &lt;- class(::LayerManagerEventListener) {
    static jclassname = "GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdGameGlobals = null;

    function initFields_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener() {
                ;
    }
            

            function jinit_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener_1(gdGameGlobals) {
                ::LayerManagerEventListener.jinit_LayerManagerEventListener_0.call(this);
                this.initFields_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener();
                this.gdGameGlobals = gdGameGlobals;
                return this;
            }
            

            function onDeleteLayerManagerEvent_1(layerManagerEvent) {
                local layerInterface = layerManagerEvent.getLayerInterface_0();
                this.gdGameGlobals.layerManagerEventListenerRemove_1(layerInterface);
            }
};

        this.layerManagerEventListener = ::GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener().jinit_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener_1(this);
        layerManagerEventHandler.addListener_1(this.layerManagerEventListener);
        return this;
    }
    

    function layerManagerEventListenerRemove_1(layerInterface) {
        if (::jcall(this.BackgroundGDGameLayerDestroyedList, "contains_1", layerInterface)) {
            this.BackgroundGDGameLayerDestroyedList.remove_1(layerInterface);
            if (!::jcall(this.BackgroundCacheGDGameLayerList, "contains_1", layerInterface)) {
                this.BackgroundCacheGDGameLayerList.add_1(layerInterface);
            } else {
            }
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
