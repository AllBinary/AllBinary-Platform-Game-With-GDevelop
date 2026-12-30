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

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

//LayoutGlobals name=Phase1
type GD0SpecialAnimationGlobals struct {
    GDSceneGlobals
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    EMPTY_STRING string
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GroupFactory *GroupFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    PointFactory *PointFactory
    GdNodeUtil *GDNodeUtil
    TouchMotionGestureFactory *TouchMotionGestureFactory
    PROCESS_RELEASE string
    HighscoreSubmissionComplete bool
    LandscapeBasesGDNode IGDNode
    PortraitBasesGDNode IGDNode
    Graphics IGraphics
    ENEMY_OBJECT_GROUPS_NAME string
    EnemyGroupInterface *Group
    EnemyGDGameLayerListOfList IBasicArrayList
    EnemyGDGameLayerRemoveListOfList IBasicArrayList
    EnemyCacheGDGameLayerListOfList IBasicArrayList
    EnemyGDConditionWithGroupActionsList IBasicArrayList
    Invader1GDGameLayerList IBasicArrayList
    Invader1RemoveList IBasicArrayList
    Invader1RectangleList IBasicArrayList
    INVADER string
    Invader2GDGameLayerList IBasicArrayList
    Invader2RemoveList IBasicArrayList
    Invader2RectangleList IBasicArrayList
    Invader3GDGameLayerList IBasicArrayList
    Invader3RemoveList IBasicArrayList
    Invader3RectangleList IBasicArrayList
    ShipGDGameLayerList IBasicArrayList
    ShipRemoveList IBasicArrayList
    ShipRectangleList IBasicArrayList
    SHIP string
    BackgroundGDGameLayerList IBasicArrayList
    BackgroundRemoveList IBasicArrayList
    BackgroundRectangleList IBasicArrayList
    BulletGDGameLayerList IBasicArrayList
    BulletRemoveList IBasicArrayList
    BulletRectangleList IBasicArrayList
    LeftGDGameLayerList IBasicArrayList
    LeftRemoveList IBasicArrayList
    LeftRectangleList IBasicArrayList
    RightGDGameLayerList IBasicArrayList
    RightRemoveList IBasicArrayList
    RightRectangleList IBasicArrayList
    FireGDGameLayerList IBasicArrayList
    FireRemoveList IBasicArrayList
    FireRectangleList IBasicArrayList
    ScoreTEXTGDGameLayerList IBasicArrayList
    ScoreTEXTRemoveList IBasicArrayList
    ScoreTEXTRectangleList IBasicArrayList
    ScoreNUMGDGameLayerList IBasicArrayList
    ScoreNUMRemoveList IBasicArrayList
    ScoreNUMRectangleList IBasicArrayList
    UFOGDGameLayerList IBasicArrayList
    UFORemoveList IBasicArrayList
    UFORectangleList IBasicArrayList
    BombGDGameLayerList IBasicArrayList
    BombRemoveList IBasicArrayList
    BombRectangleList IBasicArrayList
    CountGDGameLayerList IBasicArrayList
    CountRemoveList IBasicArrayList
    CountRectangleList IBasicArrayList
    BombTextNUMGDGameLayerList IBasicArrayList
    BombTextNUMRemoveList IBasicArrayList
    BombTextNUMRectangleList IBasicArrayList
    BaseGDGameLayerList IBasicArrayList
    BaseRemoveList IBasicArrayList
    BaseRectangleList IBasicArrayList
    ShipGDInstanceGDGameLayerList IBasicArrayList
    BackgroundGDInstanceGDGameLayerList IBasicArrayList
    LeftGDInstanceGDGameLayerList IBasicArrayList
    RightGDInstanceGDGameLayerList IBasicArrayList
    FireGDInstanceGDGameLayerList IBasicArrayList
    ScoreTEXTGDInstanceGDGameLayerList IBasicArrayList
    ScoreNUMGDInstanceGDGameLayerList IBasicArrayList
    CountGDInstanceGDGameLayerList IBasicArrayList
    BombTextNUMGDInstanceGDGameLayerList IBasicArrayList
    BaseGDInstanceGDGameLayerList IBasicArrayList
    DestroyOutsideBehavior IGDBehavior
    Invader1CacheGDGameLayerList IBasicArrayList
    Invader2CacheGDGameLayerList IBasicArrayList
    Invader3CacheGDGameLayerList IBasicArrayList
    ShipCacheGDGameLayerList IBasicArrayList
    BackgroundCacheGDGameLayerList IBasicArrayList
    BulletCacheGDGameLayerList IBasicArrayList
    LeftCacheGDGameLayerList IBasicArrayList
    RightCacheGDGameLayerList IBasicArrayList
    FireCacheGDGameLayerList IBasicArrayList
    ScoreTEXTCacheGDGameLayerList IBasicArrayList
    ScoreNUMCacheGDGameLayerList IBasicArrayList
    UFOCacheGDGameLayerList IBasicArrayList
    BombCacheGDGameLayerList IBasicArrayList
    CountCacheGDGameLayerList IBasicArrayList
    BombTextNUMCacheGDGameLayerList IBasicArrayList
    BaseCacheGDGameLayerList IBasicArrayList
    INVADER1_OBJECT_NAME string
    INVADER2_OBJECT_NAME string
    INVADER3_OBJECT_NAME string
    SHIP_OBJECT_NAME string
    BACKGROUND_OBJECT_NAME string
    BULLET_OBJECT_NAME string
    LEFT_OBJECT_NAME string
    RIGHT_OBJECT_NAME string
    FIRE_OBJECT_NAME string
    SCORETEXT_OBJECT_NAME string
    SCORENUM_OBJECT_NAME string
    UFO_OBJECT_NAME string
    BOMB_OBJECT_NAME string
    COUNT_OBJECT_NAME string
    BOMBTEXTNUM_OBJECT_NAME string
    BASE_OBJECT_NAME string
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    SPRITE string
    TEXTOBJECT__TEXT string
    EnemyDirection int
    EnemyCount int
    DelayNominator int
    EnemyRow int
    Invader1Count int
    Invader2Count int
    Invader3Count int
    UFOTime int64
    BombCount int
    RandomValue int
    BOMB_MAX int
    BombFrequency int
    InvaderTimerTimeDelayHelper ITimeDelayHelper
    MouseButtonGDNode_19564 IGDNode
    UFOTimerTimeDelayHelper ITimeDelayHelper
    EventListenerInterfaceLastPoint IGDMotionGestureEventListener
    LastPointGDNode IGDNode
    InUseMotionEventListIndex int
    ProcessingMotionEventListIndex int
    MotionEventListOfList []IBasicArrayList
    InUseScrollingMotionEventListIndex int
    ProcessingScrollingMotionEventListIndex int
    ScrollingMotionEventListOfList []IBasicArrayList
    LastMotionGestureInput *MotionGestureInput
    LastScrollingMotionGestureInput *MotionGestureInput
    Invader1GroupInterface *Group
    Invader2GroupInterface *Group
    Invader3GroupInterface *Group
    ShipGroupInterface *Group
    BackgroundGroupInterface *Group
    BulletGroupInterface *Group
    LeftGroupInterface *Group
    RightGroupInterface *Group
    FireGroupInterface *Group
    ScoreTEXTGroupInterface *Group
    ScoreNUMGroupInterface *Group
    UFOGroupInterface *Group
    BombGroupInterface *Group
    CountGroupInterface *Group
    BombTextNUMGroupInterface *Group
    BaseGroupInterface *Group
    Invader1GDGameLayerDestroyedList IBasicArrayList
    Invader2GDGameLayerDestroyedList IBasicArrayList
    Invader3GDGameLayerDestroyedList IBasicArrayList
    ShipGDGameLayerDestroyedList IBasicArrayList
    BackgroundGDGameLayerDestroyedList IBasicArrayList
    BulletGDGameLayerDestroyedList IBasicArrayList
    LeftGDGameLayerDestroyedList IBasicArrayList
    RightGDGameLayerDestroyedList IBasicArrayList
    FireGDGameLayerDestroyedList IBasicArrayList
    ScoreTEXTGDGameLayerDestroyedList IBasicArrayList
    ScoreNUMGDGameLayerDestroyedList IBasicArrayList
    UFOGDGameLayerDestroyedList IBasicArrayList
    BombGDGameLayerDestroyedList IBasicArrayList
    CountGDGameLayerDestroyedList IBasicArrayList
    BombTextNUMGDGameLayerDestroyedList IBasicArrayList
    BaseGDGameLayerDestroyedList IBasicArrayList
    LayerManagerEventListener ILayerManagerEventListener
}

var GD0SpecialAnimationGlobals_Instance any 

func (this *GD0SpecialAnimationGlobals) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GroupFactory = GroupFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.GdNodeUtil = GDNodeUtil_GetInstance()
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.PROCESS_RELEASE = "processReleased"
    this.HighscoreSubmissionComplete = false
    this.LandscapeBasesGDNode = this.GdNodeUtil.NULL_GDNODE
    this.PortraitBasesGDNode = this.GdNodeUtil.NULL_GDNODE
    this.Graphics = NewGraphics()
    this.ENEMY_OBJECT_GROUPS_NAME = "Enemy"
    this.EnemyGroupInterface = this.GroupFactory.GetNextGroupByName(this.ENEMY_OBJECT_GROUPS_NAME)
    this.EnemyGDGameLayerListOfList = NewBasicArrayListD()
    this.EnemyGDGameLayerRemoveListOfList = NewBasicArrayListD()
    this.EnemyCacheGDGameLayerListOfList = NewBasicArrayListD()
    this.EnemyGDConditionWithGroupActionsList = NewBasicArrayListD()
    this.Invader1GDGameLayerList = NewBasicArrayListD()
    this.Invader1RemoveList = NewBasicArrayListD()
    this.Invader1RectangleList = NewBasicArrayListD()
    this.INVADER = "Invader"
    this.Invader2GDGameLayerList = NewBasicArrayListD()
    this.Invader2RemoveList = NewBasicArrayListD()
    this.Invader2RectangleList = NewBasicArrayListD()
    this.Invader3GDGameLayerList = NewBasicArrayListD()
    this.Invader3RemoveList = NewBasicArrayListD()
    this.Invader3RectangleList = NewBasicArrayListD()
    this.ShipGDGameLayerList = NewBasicArrayListD()
    this.ShipRemoveList = NewBasicArrayListD()
    this.ShipRectangleList = NewBasicArrayListD()
    this.SHIP = "Ship"
    this.BackgroundGDGameLayerList = NewBasicArrayListD()
    this.BackgroundRemoveList = NewBasicArrayListD()
    this.BackgroundRectangleList = NewBasicArrayListD()
    this.BulletGDGameLayerList = NewBasicArrayListD()
    this.BulletRemoveList = NewBasicArrayListD()
    this.BulletRectangleList = NewBasicArrayListD()
    this.LeftGDGameLayerList = NewBasicArrayListD()
    this.LeftRemoveList = NewBasicArrayListD()
    this.LeftRectangleList = NewBasicArrayListD()
    this.RightGDGameLayerList = NewBasicArrayListD()
    this.RightRemoveList = NewBasicArrayListD()
    this.RightRectangleList = NewBasicArrayListD()
    this.FireGDGameLayerList = NewBasicArrayListD()
    this.FireRemoveList = NewBasicArrayListD()
    this.FireRectangleList = NewBasicArrayListD()
    this.ScoreTEXTGDGameLayerList = NewBasicArrayListD()
    this.ScoreTEXTRemoveList = NewBasicArrayListD()
    this.ScoreTEXTRectangleList = NewBasicArrayListD()
    this.ScoreNUMGDGameLayerList = NewBasicArrayListD()
    this.ScoreNUMRemoveList = NewBasicArrayListD()
    this.ScoreNUMRectangleList = NewBasicArrayListD()
    this.UFOGDGameLayerList = NewBasicArrayListD()
    this.UFORemoveList = NewBasicArrayListD()
    this.UFORectangleList = NewBasicArrayListD()
    this.BombGDGameLayerList = NewBasicArrayListD()
    this.BombRemoveList = NewBasicArrayListD()
    this.BombRectangleList = NewBasicArrayListD()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    this.CountGDGameLayerList = NewBasicArrayListD()
    this.CountRemoveList = NewBasicArrayListD()
    this.CountRectangleList = NewBasicArrayListD()
    this.BombTextNUMGDGameLayerList = NewBasicArrayListD()
    this.BombTextNUMRemoveList = NewBasicArrayListD()
    this.BombTextNUMRectangleList = NewBasicArrayListD()
    this.BaseGDGameLayerList = NewBasicArrayListD()
    this.BaseRemoveList = NewBasicArrayListD()
    this.BaseRectangleList = NewBasicArrayListD()
    this.ShipGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BackgroundGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.LeftGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.RightGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.FireGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ScoreTEXTGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ScoreNUMGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.CountGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BombTextNUMGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BaseGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.DestroyOutsideBehavior = NewDestroyOutsideBehavior()
    this.Invader1CacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Invader2CacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Invader3CacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ShipCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BackgroundCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BulletCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.LeftCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.RightCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.FireCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ScoreTEXTCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ScoreNUMCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.UFOCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BombCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.CountCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BombTextNUMCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BaseCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.INVADER1_OBJECT_NAME = "Invader1"
    this.INVADER2_OBJECT_NAME = "Invader2"
    this.INVADER3_OBJECT_NAME = "Invader3"
    this.SHIP_OBJECT_NAME = "Ship"
    this.BACKGROUND_OBJECT_NAME = "Background"
    this.BULLET_OBJECT_NAME = "Bullet"
    this.LEFT_OBJECT_NAME = "Left"
    this.RIGHT_OBJECT_NAME = "Right"
    this.FIRE_OBJECT_NAME = "Fire"
    this.SCORETEXT_OBJECT_NAME = "ScoreTEXT"
    this.SCORENUM_OBJECT_NAME = "ScoreNUM"
    this.UFO_OBJECT_NAME = "UFO"
    this.BOMB_OBJECT_NAME = "Bomb"
    this.COUNT_OBJECT_NAME = "Count"
    this.BOMBTEXTNUM_OBJECT_NAME = "BombTextNUM"
    this.BASE_OBJECT_NAME = "Base"
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.SPRITE = this.GameGlobals.SPRITE
    this.TEXTOBJECT__TEXT = this.GameGlobals.TEXTOBJECT__TEXT
    this.EnemyDirection = 0
    this.EnemyCount = 0
    this.DelayNominator = 0
    this.EnemyRow = 0
    this.Invader1Count = 0
    this.Invader2Count = 0
    this.Invader3Count = 0
    this.UFOTime = 0
    this.BombCount = 0
    this.RandomValue = 0
    this.BOMB_MAX = 0
    this.BombFrequency = 0
    this.InvaderTimerTimeDelayHelper = NewTimeDelayHelper((1000 * this.GdUtil.Variable(this.DelayNominator).(int) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator).(int)))
    this.MouseButtonGDNode_19564 = this.GdNodeUtil.NULL_GDNODE
    this.UFOTimerTimeDelayHelper = NewTimeDelayHelper((1000 * 15))
    this.EventListenerInterfaceLastPoint = (*GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER_Access())
    this.LastPointGDNode = this.GdNodeUtil.NULL_GDNODE
    this.InUseMotionEventListIndex = 0
    this.ProcessingMotionEventListIndex = 0
    this.MotionEventListOfList = []IBasicArrayList{NewBasicArrayListD(), NewBasicArrayListD()}
    this.InUseScrollingMotionEventListIndex = 0
    this.ProcessingScrollingMotionEventListIndex = 0
    this.ScrollingMotionEventListOfList = []IBasicArrayList{NewBasicArrayListD(), NewBasicArrayListD()}
    this.LastMotionGestureInput = this.TouchMotionGestureFactory.NO_MOTION
    this.LastScrollingMotionGestureInput = this.TouchMotionGestureFactory.NO_MOTION
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.Invader1GDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Invader2GDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Invader3GDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ShipGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BackgroundGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BulletGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.LeftGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.RightGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.FireGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ScoreTEXTGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.ScoreNUMGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.UFOGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BombGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.CountGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BombTextNUMGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BaseGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    
}


func GD0SpecialAnimationGlobals_GetInstanceOrCreate() *GD0SpecialAnimationGlobals {
GD0SpecialAnimationGlobals_EnsureInitialized()

        if (*GD0SpecialAnimationGlobals_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationGlobals_Instance_Access()) = NewGD0SpecialAnimationGlobals()
        }
        return func() *GD0SpecialAnimationGlobals { value := any((*GD0SpecialAnimationGlobals_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationGlobals; return zero }; return value.(*GD0SpecialAnimationGlobals) }()
}


func GD0SpecialAnimationGlobals_GetInstance() *GD0SpecialAnimationGlobals {
GD0SpecialAnimationGlobals_EnsureInitialized()

        return func() *GD0SpecialAnimationGlobals { value := any((*GD0SpecialAnimationGlobals_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationGlobals; return zero }; return value.(*GD0SpecialAnimationGlobals) }()
}


func (this *GD0SpecialAnimationGlobals) Reset() {
        this.EnemyDirection = 0
        this.EnemyCount = 0
        this.DelayNominator = 0
        this.EnemyRow = 0
        this.Invader1Count = 0
        this.Invader2Count = 0
        this.Invader3Count = 0
        this.UFOTime = 0
        this.BombCount = 0
        this.RandomValue = 0
        this.BOMB_MAX = 0
        this.BombFrequency = 0
}


func NewGD0SpecialAnimationGlobals() *GD0SpecialAnimationGlobals {
javaObject := new(GD0SpecialAnimationGlobals)
 return JavaInit_NewGD0SpecialAnimationGlobals(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationGlobals(this *GD0SpecialAnimationGlobals, javaSelf any) *GD0SpecialAnimationGlobals {
GD0SpecialAnimationGlobals_EnsureInitialized()

    
    JavaInit_NewGDSceneGlobals(&amp;this.GDSceneGlobals, javaSelf)
    this.initFields()
        var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
        this.Invader1GroupInterface = this.GroupFactory.GetNextGroupByName(this.INVADER1_OBJECT_NAME)
        this.Invader2GroupInterface = this.GroupFactory.GetNextGroupByName(this.INVADER2_OBJECT_NAME)
        this.Invader3GroupInterface = this.GroupFactory.GetNextGroupByName(this.INVADER3_OBJECT_NAME)
        this.ShipGroupInterface = this.GroupFactory.GetNextGroupByName(this.SHIP_OBJECT_NAME)
        this.BackgroundGroupInterface = this.GroupFactory.GetNextGroupByName(this.BACKGROUND_OBJECT_NAME)
        this.BulletGroupInterface = this.GroupFactory.GetNextGroupByName(this.BULLET_OBJECT_NAME)
        this.LeftGroupInterface = this.GroupFactory.GetNextGroupByName(this.LEFT_OBJECT_NAME)
        this.RightGroupInterface = this.GroupFactory.GetNextGroupByName(this.RIGHT_OBJECT_NAME)
        this.FireGroupInterface = this.GroupFactory.GetNextGroupByName(this.FIRE_OBJECT_NAME)
        this.ScoreTEXTGroupInterface = this.GroupFactory.GetNextGroupByName(this.SCORETEXT_OBJECT_NAME)
        this.ScoreNUMGroupInterface = this.GroupFactory.GetNextGroupByName(this.SCORENUM_OBJECT_NAME)
        this.UFOGroupInterface = this.GroupFactory.GetNextGroupByName(this.UFO_OBJECT_NAME)
        this.BombGroupInterface = this.GroupFactory.GetNextGroupByName(this.BOMB_OBJECT_NAME)
        this.CountGroupInterface = this.GroupFactory.GetNextGroupByName(this.COUNT_OBJECT_NAME)
        this.BombTextNUMGroupInterface = this.GroupFactory.GetNextGroupByName(this.BOMBTEXTNUM_OBJECT_NAME)
        this.BaseGroupInterface = this.GroupFactory.GetNextGroupByName(this.BASE_OBJECT_NAME)
        this.EnemyGDGameLayerListOfList.Add(this.Invader1GDGameLayerList)
        this.EnemyGDGameLayerRemoveListOfList.Add(this.Invader1RemoveList)
        this.EnemyCacheGDGameLayerListOfList.Add(this.Invader1CacheGDGameLayerList)
        this.EnemyGDGameLayerListOfList.Add(this.Invader2GDGameLayerList)
        this.EnemyGDGameLayerRemoveListOfList.Add(this.Invader2RemoveList)
        this.EnemyCacheGDGameLayerListOfList.Add(this.Invader2CacheGDGameLayerList)
        this.EnemyGDGameLayerListOfList.Add(this.Invader3GDGameLayerList)
        this.EnemyGDGameLayerRemoveListOfList.Add(this.Invader3RemoveList)
        this.EnemyCacheGDGameLayerListOfList.Add(this.Invader3CacheGDGameLayerList)
        var layerManagerEventHandler *LayerManagerEventHandler = LayerManagerEventHandler_GetInstance(); _ = layerManagerEventHandler
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.LayerManagerEventListener = NewGD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(this, this)
        layerManagerEventHandler.AddListener(this.LayerManagerEventListener)
    return this
}


func (this *GD0SpecialAnimationGlobals) LayerManagerEventListenerRemove(layerInterface IAllBinaryLayer) {
layerInterface = JavaDesktopDynamic(layerInterface)

        if this.Invader1GDGameLayerDestroyedList.Contains(layerInterface) {
            this.Invader1GDGameLayerDestroyedList.Remove(layerInterface)
            if !this.Invader1CacheGDGameLayerList.Contains(layerInterface) {
                this.Invader1CacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.Invader2GDGameLayerDestroyedList.Contains(layerInterface) {
            this.Invader2GDGameLayerDestroyedList.Remove(layerInterface)
            if !this.Invader2CacheGDGameLayerList.Contains(layerInterface) {
                this.Invader2CacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.Invader3GDGameLayerDestroyedList.Contains(layerInterface) {
            this.Invader3GDGameLayerDestroyedList.Remove(layerInterface)
            if !this.Invader3CacheGDGameLayerList.Contains(layerInterface) {
                this.Invader3CacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.ShipGDGameLayerDestroyedList.Contains(layerInterface) {
            this.ShipGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.ShipCacheGDGameLayerList.Contains(layerInterface) {
                this.ShipCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.BackgroundGDGameLayerDestroyedList.Contains(layerInterface) {
            this.BackgroundGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.BackgroundCacheGDGameLayerList.Contains(layerInterface) {
                this.BackgroundCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.BulletGDGameLayerDestroyedList.Contains(layerInterface) {
            this.BulletGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.BulletCacheGDGameLayerList.Contains(layerInterface) {
                this.BulletCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.LeftGDGameLayerDestroyedList.Contains(layerInterface) {
            this.LeftGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.LeftCacheGDGameLayerList.Contains(layerInterface) {
                this.LeftCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.RightGDGameLayerDestroyedList.Contains(layerInterface) {
            this.RightGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.RightCacheGDGameLayerList.Contains(layerInterface) {
                this.RightCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.FireGDGameLayerDestroyedList.Contains(layerInterface) {
            this.FireGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.FireCacheGDGameLayerList.Contains(layerInterface) {
                this.FireCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.UFOGDGameLayerDestroyedList.Contains(layerInterface) {
            this.UFOGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.UFOCacheGDGameLayerList.Contains(layerInterface) {
                this.UFOCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.BombGDGameLayerDestroyedList.Contains(layerInterface) {
            this.BombGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.BombCacheGDGameLayerList.Contains(layerInterface) {
                this.BombCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
        if this.BaseGDGameLayerDestroyedList.Contains(layerInterface) {
            this.BaseGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.BaseCacheGDGameLayerList.Contains(layerInterface) {
                this.BaseCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
}

type GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener struct {
    Outer *GD0SpecialAnimationGlobals
    LayerManagerEventListener
    GdGameGlobals *GD0SpecialAnimationGlobals
}


func (this *GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) initFields() {
        
}
    

    func NewGD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(outer *GD0SpecialAnimationGlobals, gdGameGlobals *GD0SpecialAnimationGlobals) *GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener {
javaObject := new(GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)
 return JavaInit_NewGD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(javaObject, javaObject, outer, gdGameGlobals) }
func JavaInit_NewGD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(this *GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener, javaSelf any, outer *GD0SpecialAnimationGlobals, gdGameGlobals *GD0SpecialAnimationGlobals) *GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener {
GD0SpecialAnimationGlobals_EnsureInitialized()

        
        this.Outer = outer
        JavaInit_NewLayerManagerEventListener(&amp;this.LayerManagerEventListener, javaSelf)
        this.initFields()
            this.GdGameGlobals = gdGameGlobals
        return this
    }
    

    // throws Exception
    func (this *GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) OnDeleteLayerManagerEvent(layerManagerEvent *LayerManagerEvent) {
            var layerInterface IAllBinaryLayer = layerManagerEvent.GetLayerInterface(); _ = layerInterface
            this.GdGameGlobals.LayerManagerEventListenerRemove(layerInterface)
    }


var GD0SpecialAnimationGlobals_classInit JavaClassInit
func GD0SpecialAnimationGlobals_EnsureInitialized() {
GD0SpecialAnimationGlobals_classInit.Ensure(func() {
GD0SpecialAnimationGlobals_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationGlobals_Instance_Access() *any { GD0SpecialAnimationGlobals_EnsureInitialized(); return &amp;GD0SpecialAnimationGlobals_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

//LayoutGlobals name=Title
type GD1SpecialAnimationGlobals struct {
    GDSceneGlobals
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    EMPTY_STRING string
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GroupFactory *GroupFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    PointFactory *PointFactory
    GdNodeUtil *GDNodeUtil
    TouchMotionGestureFactory *TouchMotionGestureFactory
    PROCESS_RELEASE string
    HighscoreSubmissionComplete bool
    Graphics IGraphics
    BackgroundGDGameLayerList IBasicArrayList
    BackgroundRemoveList IBasicArrayList
    BackgroundRectangleList IBasicArrayList
    TitleGDGameLayerList IBasicArrayList
    TitleRemoveList IBasicArrayList
    TitleRectangleList IBasicArrayList
    Instruction1GDGameLayerList IBasicArrayList
    Instruction1RemoveList IBasicArrayList
    Instruction1RectangleList IBasicArrayList
    Instruction2GDGameLayerList IBasicArrayList
    Instruction2RemoveList IBasicArrayList
    Instruction2RectangleList IBasicArrayList
    Instruction1bGDGameLayerList IBasicArrayList
    Instruction1bRemoveList IBasicArrayList
    Instruction1bRectangleList IBasicArrayList
    BackgroundGDInstanceGDGameLayerList IBasicArrayList
    TitleGDInstanceGDGameLayerList IBasicArrayList
    Instruction1GDInstanceGDGameLayerList IBasicArrayList
    Instruction2GDInstanceGDGameLayerList IBasicArrayList
    Instruction1bGDInstanceGDGameLayerList IBasicArrayList
    BackgroundCacheGDGameLayerList IBasicArrayList
    TitleCacheGDGameLayerList IBasicArrayList
    Instruction1CacheGDGameLayerList IBasicArrayList
    Instruction2CacheGDGameLayerList IBasicArrayList
    Instruction1bCacheGDGameLayerList IBasicArrayList
    BACKGROUND_OBJECT_NAME string
    TITLE_OBJECT_NAME string
    INSTRUCTION1_OBJECT_NAME string
    INSTRUCTION2_OBJECT_NAME string
    INSTRUCTION1B_OBJECT_NAME string
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    SPRITE string
    TEXTOBJECT__TEXT string
    MouseButtonGDNode_22392 IGDNode
    EventListenerInterfaceLastPoint IGDMotionGestureEventListener
    LastPointGDNode IGDNode
    InUseMotionEventListIndex int
    ProcessingMotionEventListIndex int
    MotionEventListOfList []IBasicArrayList
    InUseScrollingMotionEventListIndex int
    ProcessingScrollingMotionEventListIndex int
    ScrollingMotionEventListOfList []IBasicArrayList
    LastMotionGestureInput *MotionGestureInput
    LastScrollingMotionGestureInput *MotionGestureInput
    BackgroundGroupInterface *Group
    TitleGroupInterface *Group
    Instruction1GroupInterface *Group
    Instruction2GroupInterface *Group
    Instruction1bGroupInterface *Group
    BackgroundGDGameLayerDestroyedList IBasicArrayList
    TitleGDGameLayerDestroyedList IBasicArrayList
    Instruction1GDGameLayerDestroyedList IBasicArrayList
    Instruction2GDGameLayerDestroyedList IBasicArrayList
    Instruction1bGDGameLayerDestroyedList IBasicArrayList
    LayerManagerEventListener ILayerManagerEventListener
}

var GD1SpecialAnimationGlobals_Instance any 

func (this *GD1SpecialAnimationGlobals) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GroupFactory = GroupFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.GdNodeUtil = GDNodeUtil_GetInstance()
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.PROCESS_RELEASE = "processReleased"
    this.HighscoreSubmissionComplete = false
    this.Graphics = NewGraphics()
    this.BackgroundGDGameLayerList = NewBasicArrayListD()
    this.BackgroundRemoveList = NewBasicArrayListD()
    this.BackgroundRectangleList = NewBasicArrayListD()
    this.TitleGDGameLayerList = NewBasicArrayListD()
    this.TitleRemoveList = NewBasicArrayListD()
    this.TitleRectangleList = NewBasicArrayListD()
    this.Instruction1GDGameLayerList = NewBasicArrayListD()
    this.Instruction1RemoveList = NewBasicArrayListD()
    this.Instruction1RectangleList = NewBasicArrayListD()
    this.Instruction2GDGameLayerList = NewBasicArrayListD()
    this.Instruction2RemoveList = NewBasicArrayListD()
    this.Instruction2RectangleList = NewBasicArrayListD()
    this.Instruction1bGDGameLayerList = NewBasicArrayListD()
    this.Instruction1bRemoveList = NewBasicArrayListD()
    this.Instruction1bRectangleList = NewBasicArrayListD()
    this.BackgroundGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.TitleGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction1GDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction2GDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction1bGDInstanceGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BackgroundCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.TitleCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction1CacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction2CacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction1bCacheGDGameLayerList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.BACKGROUND_OBJECT_NAME = "Background"
    this.TITLE_OBJECT_NAME = "Title"
    this.INSTRUCTION1_OBJECT_NAME = "Instruction1"
    this.INSTRUCTION2_OBJECT_NAME = "Instruction2"
    this.INSTRUCTION1B_OBJECT_NAME = "Instruction1b"
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.SPRITE = this.GameGlobals.SPRITE
    this.TEXTOBJECT__TEXT = this.GameGlobals.TEXTOBJECT__TEXT
    this.MouseButtonGDNode_22392 = this.GdNodeUtil.NULL_GDNODE
    this.EventListenerInterfaceLastPoint = (*GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER_Access())
    this.LastPointGDNode = this.GdNodeUtil.NULL_GDNODE
    this.InUseMotionEventListIndex = 0
    this.ProcessingMotionEventListIndex = 0
    this.MotionEventListOfList = []IBasicArrayList{NewBasicArrayListD(), NewBasicArrayListD()}
    this.InUseScrollingMotionEventListIndex = 0
    this.ProcessingScrollingMotionEventListIndex = 0
    this.ScrollingMotionEventListOfList = []IBasicArrayList{NewBasicArrayListD(), NewBasicArrayListD()}
    this.LastMotionGestureInput = this.TouchMotionGestureFactory.NO_MOTION
    this.LastScrollingMotionGestureInput = this.TouchMotionGestureFactory.NO_MOTION
    
    
    
    
    
    this.BackgroundGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.TitleGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction1GDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction2GDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    this.Instruction1bGDGameLayerDestroyedList = NewBasicArrayList(this.NullUtil.NULL_OBJECT_ARRAY)
    
}


func GD1SpecialAnimationGlobals_GetInstanceOrCreate() *GD1SpecialAnimationGlobals {
GD1SpecialAnimationGlobals_EnsureInitialized()

        if (*GD1SpecialAnimationGlobals_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationGlobals_Instance_Access()) = NewGD1SpecialAnimationGlobals()
        }
        return func() *GD1SpecialAnimationGlobals { value := any((*GD1SpecialAnimationGlobals_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationGlobals; return zero }; return value.(*GD1SpecialAnimationGlobals) }()
}


func GD1SpecialAnimationGlobals_GetInstance() *GD1SpecialAnimationGlobals {
GD1SpecialAnimationGlobals_EnsureInitialized()

        return func() *GD1SpecialAnimationGlobals { value := any((*GD1SpecialAnimationGlobals_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationGlobals; return zero }; return value.(*GD1SpecialAnimationGlobals) }()
}


func (this *GD1SpecialAnimationGlobals) Reset() {
}


func NewGD1SpecialAnimationGlobals() *GD1SpecialAnimationGlobals {
javaObject := new(GD1SpecialAnimationGlobals)
 return JavaInit_NewGD1SpecialAnimationGlobals(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationGlobals(this *GD1SpecialAnimationGlobals, javaSelf any) *GD1SpecialAnimationGlobals {
GD1SpecialAnimationGlobals_EnsureInitialized()

    
    JavaInit_NewGDSceneGlobals(&amp;this.GDSceneGlobals, javaSelf)
    this.initFields()
        var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
        this.BackgroundGroupInterface = this.GroupFactory.GetNextGroupByName(this.BACKGROUND_OBJECT_NAME)
        this.TitleGroupInterface = this.GroupFactory.GetNextGroupByName(this.TITLE_OBJECT_NAME)
        this.Instruction1GroupInterface = this.GroupFactory.GetNextGroupByName(this.INSTRUCTION1_OBJECT_NAME)
        this.Instruction2GroupInterface = this.GroupFactory.GetNextGroupByName(this.INSTRUCTION2_OBJECT_NAME)
        this.Instruction1bGroupInterface = this.GroupFactory.GetNextGroupByName(this.INSTRUCTION1B_OBJECT_NAME)
        var layerManagerEventHandler *LayerManagerEventHandler = LayerManagerEventHandler_GetInstance(); _ = layerManagerEventHandler
        this.LayerManagerEventListener = NewGD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(this, this)
        layerManagerEventHandler.AddListener(this.LayerManagerEventListener)
    return this
}


func (this *GD1SpecialAnimationGlobals) LayerManagerEventListenerRemove(layerInterface IAllBinaryLayer) {
layerInterface = JavaDesktopDynamic(layerInterface)

        if this.BackgroundGDGameLayerDestroyedList.Contains(layerInterface) {
            this.BackgroundGDGameLayerDestroyedList.Remove(layerInterface)
            if !this.BackgroundCacheGDGameLayerList.Contains(layerInterface) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                this.BackgroundCacheGDGameLayerList.Add(layerInterface)
            } else {
            }
        }
}

type GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener struct {
    Outer *GD1SpecialAnimationGlobals
    LayerManagerEventListener
    GdGameGlobals *GD1SpecialAnimationGlobals
}


func (this *GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) initFields() {
        
}
    

    func NewGD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(outer *GD1SpecialAnimationGlobals, gdGameGlobals *GD1SpecialAnimationGlobals) *GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener {
javaObject := new(GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)
 return JavaInit_NewGD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(javaObject, javaObject, outer, gdGameGlobals) }
func JavaInit_NewGD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener(this *GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener, javaSelf any, outer *GD1SpecialAnimationGlobals, gdGameGlobals *GD1SpecialAnimationGlobals) *GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener {
GD1SpecialAnimationGlobals_EnsureInitialized()

        
        this.Outer = outer
        JavaInit_NewLayerManagerEventListener(&amp;this.LayerManagerEventListener, javaSelf)
        this.initFields()
            this.GdGameGlobals = gdGameGlobals
        return this
    }
    

    // throws Exception
    func (this *GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) OnDeleteLayerManagerEvent(layerManagerEvent *LayerManagerEvent) {
            var layerInterface IAllBinaryLayer = layerManagerEvent.GetLayerInterface(); _ = layerInterface
            this.GdGameGlobals.LayerManagerEventListenerRemove(layerInterface)
    }


var GD1SpecialAnimationGlobals_classInit JavaClassInit
func GD1SpecialAnimationGlobals_EnsureInitialized() {
GD1SpecialAnimationGlobals_classInit.Ensure(func() {
GD1SpecialAnimationGlobals_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationGlobals_Instance_Access() *any { GD1SpecialAnimationGlobals_EnsureInitialized(); return &amp;GD1SpecialAnimationGlobals_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
