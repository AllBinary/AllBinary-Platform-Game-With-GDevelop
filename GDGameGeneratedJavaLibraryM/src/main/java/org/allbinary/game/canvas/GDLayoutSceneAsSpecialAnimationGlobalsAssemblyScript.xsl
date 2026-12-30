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
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.text.CustomTextAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.identification.Group
// import org.allbinary.game.identification.GroupFactory
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.InputFactory
// import org.allbinary.game.layer.behavior.DestroyOutsideBehavior
// import org.allbinary.game.layer.behavior.GDBehavior
// import org.allbinary.game.layer.SWTUtil
// import org.allbinary.game.layer.GDGameLayerStrings
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.event.LayerManagerEvent
// import org.allbinary.layer.event.LayerManagerEventHandler
// import org.allbinary.layer.event.LayerManagerEventListener
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.util.event.EventListenerInterface
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.media.audio.Sound
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDUtil

//LayoutGlobals name=Phase1
@global export class GD0SpecialAnimationGlobals extends GDSceneGlobals {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationGlobals";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationGlobals.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationGlobals.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationGlobals.jclinitDone = true;
        GD0SpecialAnimationGlobals.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationGlobals.jclinit();
        return GD0SpecialAnimationGlobals.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationGlobals.jclinit();
        GD0SpecialAnimationGlobals.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationGlobals.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    groupFactory: GroupFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    pointFactory: PointFactory | null = null;
    gdNodeUtil: GDNodeUtil | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    PROCESS_RELEASE: string | null = null;
    highscoreSubmissionComplete: bool = false;
    LandscapeBasesGDNode: GDNode | null = null;
    PortraitBasesGDNode: GDNode | null = null;
    graphics: Graphics | null = null;
    ENEMY_OBJECT_GROUPS_NAME: string | null = null;
    EnemyGroupInterface: Group | null = null;
    EnemyGDGameLayerListOfList: BasicArrayList | null = null;
    EnemyGDGameLayerRemoveListOfList: BasicArrayList | null = null;
    EnemyCacheGDGameLayerListOfList: BasicArrayList | null = null;
    EnemyGDConditionWithGroupActionsList: BasicArrayList | null = null;
    Invader1GDGameLayerList: BasicArrayList | null = null;
    Invader1RemoveList: BasicArrayList | null = null;
    Invader1RectangleList: BasicArrayList | null = null;
    INVADER: string | null = null;
    Invader2GDGameLayerList: BasicArrayList | null = null;
    Invader2RemoveList: BasicArrayList | null = null;
    Invader2RectangleList: BasicArrayList | null = null;
    Invader3GDGameLayerList: BasicArrayList | null = null;
    Invader3RemoveList: BasicArrayList | null = null;
    Invader3RectangleList: BasicArrayList | null = null;
    ShipGDGameLayerList: BasicArrayList | null = null;
    ShipRemoveList: BasicArrayList | null = null;
    ShipRectangleList: BasicArrayList | null = null;
    SHIP: string | null = null;
    BackgroundGDGameLayerList: BasicArrayList | null = null;
    BackgroundRemoveList: BasicArrayList | null = null;
    BackgroundRectangleList: BasicArrayList | null = null;
    BulletGDGameLayerList: BasicArrayList | null = null;
    BulletRemoveList: BasicArrayList | null = null;
    BulletRectangleList: BasicArrayList | null = null;
    LeftGDGameLayerList: BasicArrayList | null = null;
    LeftRemoveList: BasicArrayList | null = null;
    LeftRectangleList: BasicArrayList | null = null;
    RightGDGameLayerList: BasicArrayList | null = null;
    RightRemoveList: BasicArrayList | null = null;
    RightRectangleList: BasicArrayList | null = null;
    FireGDGameLayerList: BasicArrayList | null = null;
    FireRemoveList: BasicArrayList | null = null;
    FireRectangleList: BasicArrayList | null = null;
    ScoreTEXTGDGameLayerList: BasicArrayList | null = null;
    ScoreTEXTRemoveList: BasicArrayList | null = null;
    ScoreTEXTRectangleList: BasicArrayList | null = null;
    ScoreNUMGDGameLayerList: BasicArrayList | null = null;
    ScoreNUMRemoveList: BasicArrayList | null = null;
    ScoreNUMRectangleList: BasicArrayList | null = null;
    UFOGDGameLayerList: BasicArrayList | null = null;
    UFORemoveList: BasicArrayList | null = null;
    UFORectangleList: BasicArrayList | null = null;
    BombGDGameLayerList: BasicArrayList | null = null;
    BombRemoveList: BasicArrayList | null = null;
    BombRectangleList: BasicArrayList | null = null;
    CountGDGameLayerList: BasicArrayList | null = null;
    CountRemoveList: BasicArrayList | null = null;
    CountRectangleList: BasicArrayList | null = null;
    BombTextNUMGDGameLayerList: BasicArrayList | null = null;
    BombTextNUMRemoveList: BasicArrayList | null = null;
    BombTextNUMRectangleList: BasicArrayList | null = null;
    BaseGDGameLayerList: BasicArrayList | null = null;
    BaseRemoveList: BasicArrayList | null = null;
    BaseRectangleList: BasicArrayList | null = null;
    ShipGDInstanceGDGameLayerList: BasicArrayList | null = null;
    BackgroundGDInstanceGDGameLayerList: BasicArrayList | null = null;
    LeftGDInstanceGDGameLayerList: BasicArrayList | null = null;
    RightGDInstanceGDGameLayerList: BasicArrayList | null = null;
    FireGDInstanceGDGameLayerList: BasicArrayList | null = null;
    ScoreTEXTGDInstanceGDGameLayerList: BasicArrayList | null = null;
    ScoreNUMGDInstanceGDGameLayerList: BasicArrayList | null = null;
    CountGDInstanceGDGameLayerList: BasicArrayList | null = null;
    BombTextNUMGDInstanceGDGameLayerList: BasicArrayList | null = null;
    BaseGDInstanceGDGameLayerList: BasicArrayList | null = null;
    destroyOutsideBehavior: GDBehavior | null = null;
    Invader1CacheGDGameLayerList: BasicArrayList | null = null;
    Invader2CacheGDGameLayerList: BasicArrayList | null = null;
    Invader3CacheGDGameLayerList: BasicArrayList | null = null;
    ShipCacheGDGameLayerList: BasicArrayList | null = null;
    BackgroundCacheGDGameLayerList: BasicArrayList | null = null;
    BulletCacheGDGameLayerList: BasicArrayList | null = null;
    LeftCacheGDGameLayerList: BasicArrayList | null = null;
    RightCacheGDGameLayerList: BasicArrayList | null = null;
    FireCacheGDGameLayerList: BasicArrayList | null = null;
    ScoreTEXTCacheGDGameLayerList: BasicArrayList | null = null;
    ScoreNUMCacheGDGameLayerList: BasicArrayList | null = null;
    UFOCacheGDGameLayerList: BasicArrayList | null = null;
    BombCacheGDGameLayerList: BasicArrayList | null = null;
    CountCacheGDGameLayerList: BasicArrayList | null = null;
    BombTextNUMCacheGDGameLayerList: BasicArrayList | null = null;
    BaseCacheGDGameLayerList: BasicArrayList | null = null;
    INVADER1_OBJECT_NAME: string | null = null;
    INVADER2_OBJECT_NAME: string | null = null;
    INVADER3_OBJECT_NAME: string | null = null;
    SHIP_OBJECT_NAME: string | null = null;
    BACKGROUND_OBJECT_NAME: string | null = null;
    BULLET_OBJECT_NAME: string | null = null;
    LEFT_OBJECT_NAME: string | null = null;
    RIGHT_OBJECT_NAME: string | null = null;
    FIRE_OBJECT_NAME: string | null = null;
    SCORETEXT_OBJECT_NAME: string | null = null;
    SCORENUM_OBJECT_NAME: string | null = null;
    UFO_OBJECT_NAME: string | null = null;
    BOMB_OBJECT_NAME: string | null = null;
    COUNT_OBJECT_NAME: string | null = null;
    BOMBTEXTNUM_OBJECT_NAME: string | null = null;
    BASE_OBJECT_NAME: string | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    SPRITE: string | null = null;
    TEXTOBJECT__TEXT: string | null = null;
    enemyDirection: i32 = 0;
    enemyCount: i32 = 0;
    delayNominator: i32 = 0;
    enemyRow: i32 = 0;
    invader1Count: i32 = 0;
    invader2Count: i32 = 0;
    invader3Count: i32 = 0;
    UFOTime: i64 = 0;
    bombCount: i32 = 0;
    randomValue: i32 = 0;
    BOMB_MAX: i32 = 0;
    bombFrequency: i32 = 0;
    InvaderTimerTimeDelayHelper: TimeDelayHelper | null = null;
    mouseButtonGDNode_19564: GDNode | null = null;
    UFOTimerTimeDelayHelper: TimeDelayHelper | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    eventListenerInterfaceLastPoint: GDMotionGestureEventListener | null = null;
    lastPointGDNode: GDNode | null = null;
    inUseMotionEventListIndex: i32 = 0;
    processingMotionEventListIndex: i32 = 0;
    motionEventListOfList: StaticArray&lt;BasicArrayList | null&gt; | null = null;
    inUseScrollingMotionEventListIndex: i32 = 0;
    processingScrollingMotionEventListIndex: i32 = 0;
    scrollingMotionEventListOfList: StaticArray&lt;BasicArrayList | null&gt; | null = null;
    lastMotionGestureInput: MotionGestureInput | null = null;
    lastScrollingMotionGestureInput: MotionGestureInput | null = null;
    Invader1GroupInterface: Group | null = null;
    Invader2GroupInterface: Group | null = null;
    Invader3GroupInterface: Group | null = null;
    ShipGroupInterface: Group | null = null;
    BackgroundGroupInterface: Group | null = null;
    BulletGroupInterface: Group | null = null;
    LeftGroupInterface: Group | null = null;
    RightGroupInterface: Group | null = null;
    FireGroupInterface: Group | null = null;
    ScoreTEXTGroupInterface: Group | null = null;
    ScoreNUMGroupInterface: Group | null = null;
    UFOGroupInterface: Group | null = null;
    BombGroupInterface: Group | null = null;
    CountGroupInterface: Group | null = null;
    BombTextNUMGroupInterface: Group | null = null;
    BaseGroupInterface: Group | null = null;
    Invader1GDGameLayerDestroyedList: BasicArrayList | null = null;
    Invader2GDGameLayerDestroyedList: BasicArrayList | null = null;
    Invader3GDGameLayerDestroyedList: BasicArrayList | null = null;
    ShipGDGameLayerDestroyedList: BasicArrayList | null = null;
    BackgroundGDGameLayerDestroyedList: BasicArrayList | null = null;
    BulletGDGameLayerDestroyedList: BasicArrayList | null = null;
    LeftGDGameLayerDestroyedList: BasicArrayList | null = null;
    RightGDGameLayerDestroyedList: BasicArrayList | null = null;
    FireGDGameLayerDestroyedList: BasicArrayList | null = null;
    ScoreTEXTGDGameLayerDestroyedList: BasicArrayList | null = null;
    ScoreNUMGDGameLayerDestroyedList: BasicArrayList | null = null;
    UFOGDGameLayerDestroyedList: BasicArrayList | null = null;
    BombGDGameLayerDestroyedList: BasicArrayList | null = null;
    CountGDGameLayerDestroyedList: BasicArrayList | null = null;
    BombTextNUMGDGameLayerDestroyedList: BasicArrayList | null = null;
    BaseGDGameLayerDestroyedList: BasicArrayList | null = null;
    layerManagerEventListener: LayerManagerEventListener | null = null;

    jfields_GD0SpecialAnimationGlobals(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.groupFactory = GroupFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.gdNodeUtil = GDNodeUtil.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.PROCESS_RELEASE = "processReleased";
    this.highscoreSubmissionComplete = false;
    this.LandscapeBasesGDNode = this.gdNodeUtil!.NULL_GDNODE;
    this.PortraitBasesGDNode = this.gdNodeUtil!.NULL_GDNODE;
    this.graphics = new Graphics().jinit_Graphics_0();
    this.ENEMY_OBJECT_GROUPS_NAME = "Enemy";
    this.EnemyGroupInterface = this.groupFactory!.getNextGroupByName(this.ENEMY_OBJECT_GROUPS_NAME);
    this.EnemyGDGameLayerListOfList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.EnemyGDGameLayerRemoveListOfList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.EnemyCacheGDGameLayerListOfList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.EnemyGDConditionWithGroupActionsList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader1GDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader1RemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader1RectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.INVADER = "Invader";
    this.Invader2GDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader2RemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader2RectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader3GDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader3RemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Invader3RectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ShipGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ShipRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ShipRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.SHIP = "Ship";
    this.BackgroundGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BackgroundRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BackgroundRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BulletGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BulletRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BulletRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.LeftGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.LeftRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.LeftRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.RightGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.RightRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.RightRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.FireGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.FireRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.FireRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ScoreTEXTGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ScoreTEXTRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ScoreTEXTRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ScoreNUMGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ScoreNUMRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ScoreNUMRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.UFOGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.UFORemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.UFORectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BombGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BombRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BombRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.CountGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.CountRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.CountRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BombTextNUMGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BombTextNUMRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BombTextNUMRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BaseGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BaseRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BaseRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.ShipGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BackgroundGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.LeftGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.RightGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.FireGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ScoreTEXTGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ScoreNUMGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.CountGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BombTextNUMGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BaseGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.destroyOutsideBehavior = new DestroyOutsideBehavior().jinit_DestroyOutsideBehavior_0();
    this.Invader1CacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Invader2CacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Invader3CacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ShipCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BackgroundCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BulletCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.LeftCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.RightCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.FireCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ScoreTEXTCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ScoreNUMCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.UFOCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BombCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.CountCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BombTextNUMCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    this.BaseCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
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
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.SPRITE = this.gameGlobals!.SPRITE;
    this.TEXTOBJECT__TEXT = this.gameGlobals!.TEXTOBJECT__TEXT;
    this.enemyDirection = 0;
    this.enemyCount = 0;
    this.delayNominator = 0;
    this.enemyRow = 0;
    this.invader1Count = 0;
    this.invader2Count = 0;
    this.invader3Count = 0;
    this.UFOTime = (&lt;i64&gt;0);
    this.bombCount = 0;
    this.randomValue = 0;
    this.BOMB_MAX = 0;
    this.bombFrequency = 0;
    this.InvaderTimerTimeDelayHelper = new TimeDelayHelper().jinit_TimeDelayHelper_1((&lt;i32&gt;((1000 * this.gdUtil!.Variable_1_int(this.delayNominator) / this.gdUtil!.GlobalVariable_1_int(this.gameGlobals!.defaultDenominator)))));
    this.mouseButtonGDNode_19564 = this.gdNodeUtil!.NULL_GDNODE;
    this.UFOTimerTimeDelayHelper = new TimeDelayHelper().jinit_TimeDelayHelper_1((1000 * 15));
    this.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
    this.lastPointGDNode = this.gdNodeUtil!.NULL_GDNODE;
    this.inUseMotionEventListIndex = 0;
    this.processingMotionEventListIndex = 0;
    this.motionEventListOfList = StaticArray.fromArray&lt;BasicArrayList | null&gt;([new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0()]);
    this.inUseScrollingMotionEventListIndex = 0;
    this.processingScrollingMotionEventListIndex = 0;
    this.scrollingMotionEventListOfList = StaticArray.fromArray&lt;BasicArrayList | null&gt;([new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0()]);
    this.lastMotionGestureInput = this.touchMotionGestureFactory!.NO_MOTION;
    this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory!.NO_MOTION;
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.Invader1GDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Invader2GDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Invader3GDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ShipGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BackgroundGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BulletGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.LeftGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.RightGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.FireGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ScoreTEXTGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.ScoreNUMGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.UFOGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BombGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.CountGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BombTextNUMGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BaseGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    
    }
    

    static getInstanceOrCreate(): GD0SpecialAnimationGlobals | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationGlobals.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationGlobals().jinit_GD0SpecialAnimationGlobals_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationGlobals.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.instance);
    }
    

    static getInstance(): GD0SpecialAnimationGlobals | null {
        return changetype&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.instance);
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.enemyDirection = 0;
        this.enemyCount = 0;
        this.delayNominator = 0;
        this.enemyRow = 0;
        this.invader1Count = 0;
        this.invader2Count = 0;
        this.invader3Count = 0;
        this.UFOTime = (&lt;i64&gt;0);
        this.bombCount = 0;
        this.randomValue = 0;
        this.BOMB_MAX = 0;
        this.bombFrequency = 0;
    }
    

    jinit_GD0SpecialAnimationGlobals_0(): GD0SpecialAnimationGlobals {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDSceneGlobals_0();
        this.jfields_GD0SpecialAnimationGlobals();
        let scale: f32 = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
        { const jt = this.groupFactory!.getNextGroupByName(this.INVADER1_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.Invader1GroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.INVADER2_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.Invader2GroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.INVADER3_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.Invader3GroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.SHIP_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.ShipGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.BACKGROUND_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.BackgroundGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.BULLET_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.BulletGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.LEFT_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.LeftGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.RIGHT_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.RightGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.FIRE_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.FireGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.SCORETEXT_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.ScoreTEXTGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.SCORENUM_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.ScoreNUMGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.UFO_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.UFOGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.BOMB_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.BombGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.COUNT_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.CountGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.BOMBTEXTNUM_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.BombTextNUMGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.BASE_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.BaseGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerListOfList!.add(this.Invader1GDGameLayerList); if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerRemoveListOfList!.add(this.Invader1RemoveList); if (JThrowable.pending !== null) return this;
        this.EnemyCacheGDGameLayerListOfList!.add(this.Invader1CacheGDGameLayerList); if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerListOfList!.add(this.Invader2GDGameLayerList); if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerRemoveListOfList!.add(this.Invader2RemoveList); if (JThrowable.pending !== null) return this;
        this.EnemyCacheGDGameLayerListOfList!.add(this.Invader2CacheGDGameLayerList); if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerListOfList!.add(this.Invader3GDGameLayerList); if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerRemoveListOfList!.add(this.Invader3RemoveList); if (JThrowable.pending !== null) return this;
        this.EnemyCacheGDGameLayerListOfList!.add(this.Invader3CacheGDGameLayerList); if (JThrowable.pending !== null) return this;
        let layerManagerEventHandler: LayerManagerEventHandler | null = LayerManagerEventHandler.getInstance(); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        /* Java local class LayoutSceneLayerManagerEventListener: hoisted after its class */
        { const jt = new LayoutSceneLayerManagerEventListener().jwithOuter_LayoutSceneLayerManagerEventListener(this).jinit_LayoutSceneLayerManagerEventListener_1(this); if (JThrowable.pending !== null) return this; this.layerManagerEventListener = jt; }; if (JThrowable.pending !== null) return this;
        layerManagerEventHandler!.addListener(this.layerManagerEventListener); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    layerManagerEventListenerRemove(layerInterface: AllBinaryLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.Invader1GDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.Invader1GDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.Invader1CacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.Invader1CacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.Invader2GDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.Invader2GDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.Invader2CacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.Invader2CacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.Invader3GDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.Invader3GDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.Invader3CacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.Invader3CacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.ShipGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.ShipGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.ShipCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.ShipCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.BackgroundGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.BackgroundGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.BackgroundCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.BackgroundCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.BulletGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.BulletGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.BulletCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.BulletCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.LeftGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.LeftGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.LeftCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.LeftCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.RightGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.RightGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.RightCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.RightCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.FireGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.FireGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.FireCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.FireCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.UFOGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.UFOGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.UFOCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.UFOCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.BombGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.BombGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.BombCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.BombCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.BaseGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.BaseGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.BaseCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.BaseCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

export class LayoutSceneLayerManagerEventListener extends LayerManagerEventListener {

    jclassName(): string {
        return "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener";
    }
    jouter_LayoutSceneLayerManagerEventListener: GD0SpecialAnimationGlobals | null = null;
    jwithOuter_LayoutSceneLayerManagerEventListener(outer: GD0SpecialAnimationGlobals | null): LayoutSceneLayerManagerEventListener {
        this.jouter_LayoutSceneLayerManagerEventListener = outer;
        return this;
    }
    gdGameGlobals: GD0SpecialAnimationGlobals | null = null;

    jfields_LayoutSceneLayerManagerEventListener(): void {
            
    }
            

            jinit_LayoutSceneLayerManagerEventListener_1(gdGameGlobals: GD0SpecialAnimationGlobals | null): LayoutSceneLayerManagerEventListener {
                if (JThrowable.pending !== null) return this;
                super.jinit_LayerManagerEventListener_0();
                this.jfields_LayoutSceneLayerManagerEventListener();
                this.gdGameGlobals = gdGameGlobals;
                return this;
            }
            

            onDeleteLayerManagerEvent(layerManagerEvent: LayerManagerEvent | null): void {
                if (JThrowable.pending !== null) return;
                let layerInterface: AllBinaryLayer | null = layerManagerEvent!.getLayerInterface(); if (JThrowable.pending !== null) return;
                this.gdGameGlobals!.layerManagerEventListenerRemove(layerInterface); if (JThrowable.pending !== null) return;
            }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.text.CustomTextAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.identification.Group
// import org.allbinary.game.identification.GroupFactory
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.InputFactory
// import org.allbinary.game.layer.behavior.DestroyOutsideBehavior
// import org.allbinary.game.layer.behavior.GDBehavior
// import org.allbinary.game.layer.SWTUtil
// import org.allbinary.game.layer.GDGameLayerStrings
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.event.LayerManagerEvent
// import org.allbinary.layer.event.LayerManagerEventHandler
// import org.allbinary.layer.event.LayerManagerEventListener
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.util.event.EventListenerInterface
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.media.audio.Sound
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDUtil

//LayoutGlobals name=Title
@global export class GD1SpecialAnimationGlobals extends GDSceneGlobals {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationGlobals";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationGlobals.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationGlobals.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationGlobals.jclinitDone = true;
        GD1SpecialAnimationGlobals.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationGlobals.jclinit();
        return GD1SpecialAnimationGlobals.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationGlobals.jclinit();
        GD1SpecialAnimationGlobals.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationGlobals.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    groupFactory: GroupFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    pointFactory: PointFactory | null = null;
    gdNodeUtil: GDNodeUtil | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    PROCESS_RELEASE: string | null = null;
    highscoreSubmissionComplete: bool = false;
    graphics: Graphics | null = null;
    BackgroundGDGameLayerList: BasicArrayList | null = null;
    BackgroundRemoveList: BasicArrayList | null = null;
    BackgroundRectangleList: BasicArrayList | null = null;
    TitleGDGameLayerList: BasicArrayList | null = null;
    TitleRemoveList: BasicArrayList | null = null;
    TitleRectangleList: BasicArrayList | null = null;
    Instruction1GDGameLayerList: BasicArrayList | null = null;
    Instruction1RemoveList: BasicArrayList | null = null;
    Instruction1RectangleList: BasicArrayList | null = null;
    Instruction2GDGameLayerList: BasicArrayList | null = null;
    Instruction2RemoveList: BasicArrayList | null = null;
    Instruction2RectangleList: BasicArrayList | null = null;
    Instruction1bGDGameLayerList: BasicArrayList | null = null;
    Instruction1bRemoveList: BasicArrayList | null = null;
    Instruction1bRectangleList: BasicArrayList | null = null;
    BackgroundGDInstanceGDGameLayerList: BasicArrayList | null = null;
    TitleGDInstanceGDGameLayerList: BasicArrayList | null = null;
    Instruction1GDInstanceGDGameLayerList: BasicArrayList | null = null;
    Instruction2GDInstanceGDGameLayerList: BasicArrayList | null = null;
    Instruction1bGDInstanceGDGameLayerList: BasicArrayList | null = null;
    BackgroundCacheGDGameLayerList: BasicArrayList | null = null;
    TitleCacheGDGameLayerList: BasicArrayList | null = null;
    Instruction1CacheGDGameLayerList: BasicArrayList | null = null;
    Instruction2CacheGDGameLayerList: BasicArrayList | null = null;
    Instruction1bCacheGDGameLayerList: BasicArrayList | null = null;
    BACKGROUND_OBJECT_NAME: string | null = null;
    TITLE_OBJECT_NAME: string | null = null;
    INSTRUCTION1_OBJECT_NAME: string | null = null;
    INSTRUCTION2_OBJECT_NAME: string | null = null;
    INSTRUCTION1B_OBJECT_NAME: string | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    SPRITE: string | null = null;
    TEXTOBJECT__TEXT: string | null = null;
    mouseButtonGDNode_22392: GDNode | null = null;
    eventListenerInterfaceLastPoint: GDMotionGestureEventListener | null = null;
    lastPointGDNode: GDNode | null = null;
    inUseMotionEventListIndex: i32 = 0;
    processingMotionEventListIndex: i32 = 0;
    motionEventListOfList: StaticArray&lt;BasicArrayList | null&gt; | null = null;
    inUseScrollingMotionEventListIndex: i32 = 0;
    processingScrollingMotionEventListIndex: i32 = 0;
    scrollingMotionEventListOfList: StaticArray&lt;BasicArrayList | null&gt; | null = null;
    lastMotionGestureInput: MotionGestureInput | null = null;
    lastScrollingMotionGestureInput: MotionGestureInput | null = null;
    BackgroundGroupInterface: Group | null = null;
    TitleGroupInterface: Group | null = null;
    Instruction1GroupInterface: Group | null = null;
    Instruction2GroupInterface: Group | null = null;
    Instruction1bGroupInterface: Group | null = null;
    BackgroundGDGameLayerDestroyedList: BasicArrayList | null = null;
    TitleGDGameLayerDestroyedList: BasicArrayList | null = null;
    Instruction1GDGameLayerDestroyedList: BasicArrayList | null = null;
    Instruction2GDGameLayerDestroyedList: BasicArrayList | null = null;
    Instruction1bGDGameLayerDestroyedList: BasicArrayList | null = null;
    layerManagerEventListener: LayerManagerEventListener | null = null;

    jfields_GD1SpecialAnimationGlobals(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.groupFactory = GroupFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.gdNodeUtil = GDNodeUtil.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.PROCESS_RELEASE = "processReleased";
    this.highscoreSubmissionComplete = false;
    this.graphics = new Graphics().jinit_Graphics_0();
    this.BackgroundGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BackgroundRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BackgroundRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.TitleGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.TitleRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.TitleRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction1GDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction1RemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction1RectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction2GDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction2RemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction2RectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction1bGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction1bRemoveList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.Instruction1bRectangleList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.BackgroundGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.TitleGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction1GDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction2GDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction1bGDInstanceGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BackgroundCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.TitleCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    this.Instruction1CacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction2CacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction1bCacheGDGameLayerList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.BACKGROUND_OBJECT_NAME = "Background";
    this.TITLE_OBJECT_NAME = "Title";
    this.INSTRUCTION1_OBJECT_NAME = "Instruction1";
    this.INSTRUCTION2_OBJECT_NAME = "Instruction2";
    this.INSTRUCTION1B_OBJECT_NAME = "Instruction1b";
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.SPRITE = this.gameGlobals!.SPRITE;
    this.TEXTOBJECT__TEXT = this.gameGlobals!.TEXTOBJECT__TEXT;
    this.mouseButtonGDNode_22392 = this.gdNodeUtil!.NULL_GDNODE;
    this.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
    this.lastPointGDNode = this.gdNodeUtil!.NULL_GDNODE;
    this.inUseMotionEventListIndex = 0;
    this.processingMotionEventListIndex = 0;
    this.motionEventListOfList = StaticArray.fromArray&lt;BasicArrayList | null&gt;([new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0()]);
    this.inUseScrollingMotionEventListIndex = 0;
    this.processingScrollingMotionEventListIndex = 0;
    this.scrollingMotionEventListOfList = StaticArray.fromArray&lt;BasicArrayList | null&gt;([new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0()]);
    this.lastMotionGestureInput = this.touchMotionGestureFactory!.NO_MOTION;
    this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory!.NO_MOTION;
    
    
    
    
    
    this.BackgroundGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.TitleGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction1GDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction2GDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    this.Instruction1bGDGameLayerDestroyedList = new BasicArrayList().jinit_BasicArrayList_1(this.nullUtil!.NULL_OBJECT_ARRAY);
    
    }
    

    static getInstanceOrCreate(): GD1SpecialAnimationGlobals | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationGlobals.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationGlobals().jinit_GD1SpecialAnimationGlobals_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationGlobals.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationGlobals | null&gt;(GD1SpecialAnimationGlobals.instance);
    }
    

    static getInstance(): GD1SpecialAnimationGlobals | null {
        return changetype&lt;GD1SpecialAnimationGlobals | null&gt;(GD1SpecialAnimationGlobals.instance);
    }
    

    reset(): void {
    }
    

    jinit_GD1SpecialAnimationGlobals_0(): GD1SpecialAnimationGlobals {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDSceneGlobals_0();
        this.jfields_GD1SpecialAnimationGlobals();
        let scale: f32 = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.BACKGROUND_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.BackgroundGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.TITLE_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.TitleGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.INSTRUCTION1_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.Instruction1GroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.INSTRUCTION2_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.Instruction2GroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.groupFactory!.getNextGroupByName(this.INSTRUCTION1B_OBJECT_NAME); if (JThrowable.pending !== null) return this; this.Instruction1bGroupInterface = jt; }; if (JThrowable.pending !== null) return this;
        let layerManagerEventHandler: LayerManagerEventHandler | null = LayerManagerEventHandler.getInstance(); if (JThrowable.pending !== null) return this;
        /* Java local class LayoutSceneLayerManagerEventListener: hoisted after its class */
        { const jt = new LayoutSceneLayerManagerEventListener().jwithOuter_LayoutSceneLayerManagerEventListener(this).jinit_LayoutSceneLayerManagerEventListener_1(this); if (JThrowable.pending !== null) return this; this.layerManagerEventListener = jt; }; if (JThrowable.pending !== null) return this;
        layerManagerEventHandler!.addListener(this.layerManagerEventListener); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    layerManagerEventListenerRemove(layerInterface: AllBinaryLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.BackgroundGDGameLayerDestroyedList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
            this.BackgroundGDGameLayerDestroyedList!.remove(layerInterface); if (JThrowable.pending !== null) return;
            if (!this.BackgroundCacheGDGameLayerList!.contains(layerInterface)) { if (JThrowable.pending !== null) return;
                this.BackgroundCacheGDGameLayerList!.add(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

export class LayoutSceneLayerManagerEventListener extends LayerManagerEventListener {

    jclassName(): string {
        return "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener";
    }
    jouter_LayoutSceneLayerManagerEventListener: GD1SpecialAnimationGlobals | null = null;
    jwithOuter_LayoutSceneLayerManagerEventListener(outer: GD1SpecialAnimationGlobals | null): LayoutSceneLayerManagerEventListener {
        this.jouter_LayoutSceneLayerManagerEventListener = outer;
        return this;
    }
    gdGameGlobals: GD1SpecialAnimationGlobals | null = null;

    jfields_LayoutSceneLayerManagerEventListener(): void {
            
    }
            

            jinit_LayoutSceneLayerManagerEventListener_1(gdGameGlobals: GD1SpecialAnimationGlobals | null): LayoutSceneLayerManagerEventListener {
                if (JThrowable.pending !== null) return this;
                super.jinit_LayerManagerEventListener_0();
                this.jfields_LayoutSceneLayerManagerEventListener();
                this.gdGameGlobals = gdGameGlobals;
                return this;
            }
            

            onDeleteLayerManagerEvent(layerManagerEvent: LayerManagerEvent | null): void {
                if (JThrowable.pending !== null) return;
                let layerInterface: AllBinaryLayer | null = layerManagerEvent!.getLayerInterface(); if (JThrowable.pending !== null) return;
                this.gdGameGlobals!.layerManagerEventListenerRemove(layerInterface); if (JThrowable.pending !== null) return;
            }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
