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
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDUtil;
using StringTools;
using jre.lang.JavaStringMethods;

//LayoutGlobals name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD0SpecialAnimationGlobals extends GDSceneGlobals {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstanceOrCreate() : GD0SpecialAnimationGlobals {
        if (GD0SpecialAnimationGlobals.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationGlobals.instance = new GD0SpecialAnimationGlobals();
        }
        return (cast GD0SpecialAnimationGlobals.instance : GD0SpecialAnimationGlobals);
    }

    public static function getInstance() : GD0SpecialAnimationGlobals {
        return (cast GD0SpecialAnimationGlobals.instance : GD0SpecialAnimationGlobals);
    }

    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final stringUtil : StringUtil;
    private final EMPTY_STRING : String;
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final groupFactory : GroupFactory;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final pointFactory : PointFactory;
    private final gdNodeUtil : GDNodeUtil;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    public final PROCESS_RELEASE : String = "processReleased";
    public var highscoreSubmissionComplete : Bool;
    public var LandscapeBasesGDNode : GDNode;
    public var PortraitBasesGDNode : GDNode;
    public final graphics : Graphics;
    public final ENEMY_OBJECT_GROUPS_NAME : String = "Enemy";
    public final EnemyGroupInterface : Group;
    public final EnemyGDGameLayerListOfList : BasicArrayList;
    public final EnemyGDGameLayerRemoveListOfList : BasicArrayList;
    public final EnemyCacheGDGameLayerListOfList : BasicArrayList;
    public final EnemyGDConditionWithGroupActionsList : BasicArrayList;
    public final Invader1GDGameLayerList : BasicArrayList;
    public final Invader1RemoveList : BasicArrayList;
    public final Invader1RectangleList : BasicArrayList;
    public final INVADER : String = "Invader";
    public final Invader2GDGameLayerList : BasicArrayList;
    public final Invader2RemoveList : BasicArrayList;
    public final Invader2RectangleList : BasicArrayList;
    public final Invader3GDGameLayerList : BasicArrayList;
    public final Invader3RemoveList : BasicArrayList;
    public final Invader3RectangleList : BasicArrayList;
    public final ShipGDGameLayerList : BasicArrayList;
    public final ShipRemoveList : BasicArrayList;
    public final ShipRectangleList : BasicArrayList;
    public final SHIP : String = "Ship";
    public final BackgroundGDGameLayerList : BasicArrayList;
    public final BackgroundRemoveList : BasicArrayList;
    public final BackgroundRectangleList : BasicArrayList;
    public final BulletGDGameLayerList : BasicArrayList;
    public final BulletRemoveList : BasicArrayList;
    public final BulletRectangleList : BasicArrayList;
    public final LeftGDGameLayerList : BasicArrayList;
    public final LeftRemoveList : BasicArrayList;
    public final LeftRectangleList : BasicArrayList;
    public final RightGDGameLayerList : BasicArrayList;
    public final RightRemoveList : BasicArrayList;
    public final RightRectangleList : BasicArrayList;
    public final FireGDGameLayerList : BasicArrayList;
    public final FireRemoveList : BasicArrayList;
    public final FireRectangleList : BasicArrayList;
    public final ScoreTEXTGDGameLayerList : BasicArrayList;
    public final ScoreTEXTRemoveList : BasicArrayList;
    public final ScoreTEXTRectangleList : BasicArrayList;
    public final ScoreNUMGDGameLayerList : BasicArrayList;
    public final ScoreNUMRemoveList : BasicArrayList;
    public final ScoreNUMRectangleList : BasicArrayList;
    public final UFOGDGameLayerList : BasicArrayList;
    public final UFORemoveList : BasicArrayList;
    public final UFORectangleList : BasicArrayList;
    public final BombGDGameLayerList : BasicArrayList;
    public final BombRemoveList : BasicArrayList;
    public final BombRectangleList : BasicArrayList;
    public final CountGDGameLayerList : BasicArrayList;
    public final CountRemoveList : BasicArrayList;
    public final CountRectangleList : BasicArrayList;
    public final BombTextNUMGDGameLayerList : BasicArrayList;
    public final BombTextNUMRemoveList : BasicArrayList;
    public final BombTextNUMRectangleList : BasicArrayList;
    public final BaseGDGameLayerList : BasicArrayList;
    public final BaseRemoveList : BasicArrayList;
    public final BaseRectangleList : BasicArrayList;
    public final ShipGDInstanceGDGameLayerList : BasicArrayList;
    public final BackgroundGDInstanceGDGameLayerList : BasicArrayList;
    public final LeftGDInstanceGDGameLayerList : BasicArrayList;
    public final RightGDInstanceGDGameLayerList : BasicArrayList;
    public final FireGDInstanceGDGameLayerList : BasicArrayList;
    public final ScoreTEXTGDInstanceGDGameLayerList : BasicArrayList;
    public final ScoreNUMGDInstanceGDGameLayerList : BasicArrayList;
    public final CountGDInstanceGDGameLayerList : BasicArrayList;
    public final BombTextNUMGDInstanceGDGameLayerList : BasicArrayList;
    public final BaseGDInstanceGDGameLayerList : BasicArrayList;
    public final destroyOutsideBehavior : GDBehavior;
    public final Invader1CacheGDGameLayerList : BasicArrayList;
    public final Invader2CacheGDGameLayerList : BasicArrayList;
    public final Invader3CacheGDGameLayerList : BasicArrayList;
    public final ShipCacheGDGameLayerList : BasicArrayList;
    public final BackgroundCacheGDGameLayerList : BasicArrayList;
    public final BulletCacheGDGameLayerList : BasicArrayList;
    public final LeftCacheGDGameLayerList : BasicArrayList;
    public final RightCacheGDGameLayerList : BasicArrayList;
    public final FireCacheGDGameLayerList : BasicArrayList;
    public final ScoreTEXTCacheGDGameLayerList : BasicArrayList;
    public final ScoreNUMCacheGDGameLayerList : BasicArrayList;
    public final UFOCacheGDGameLayerList : BasicArrayList;
    public final BombCacheGDGameLayerList : BasicArrayList;
    public final CountCacheGDGameLayerList : BasicArrayList;
    public final BombTextNUMCacheGDGameLayerList : BasicArrayList;
    public final BaseCacheGDGameLayerList : BasicArrayList;
    public final INVADER1_OBJECT_NAME : String = "Invader1";
    public final INVADER2_OBJECT_NAME : String = "Invader2";
    public final INVADER3_OBJECT_NAME : String = "Invader3";
    public final SHIP_OBJECT_NAME : String = "Ship";
    public final BACKGROUND_OBJECT_NAME : String = "Background";
    public final BULLET_OBJECT_NAME : String = "Bullet";
    public final LEFT_OBJECT_NAME : String = "Left";
    public final RIGHT_OBJECT_NAME : String = "Right";
    public final FIRE_OBJECT_NAME : String = "Fire";
    public final SCORETEXT_OBJECT_NAME : String = "ScoreTEXT";
    public final SCORENUM_OBJECT_NAME : String = "ScoreNUM";
    public final UFO_OBJECT_NAME : String = "UFO";
    public final BOMB_OBJECT_NAME : String = "Bomb";
    public final COUNT_OBJECT_NAME : String = "Count";
    public final BOMBTEXTNUM_OBJECT_NAME : String = "BombTextNUM";
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    public final BASE_OBJECT_NAME : String = "Base";
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    public final SPRITE : String;
    public final TEXTOBJECT__TEXT : String;
    public var enemyDirection : Int;
    public var enemyCount : Int;
    public var delayNominator : Int;
    public var enemyRow : Int;
    public var invader1Count : Int;
    public var invader2Count : Int;
    public var invader3Count : Int;
    public var UFOTime : haxe.Int64;
    public var bombCount : Int;
    public var randomValue : Int;
    public var BOMB_MAX : Int;
    public var bombFrequency : Int;
    public function reset() : Void {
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

    public var InvaderTimerTimeDelayHelper : TimeDelayHelper;
    public var mouseButtonGDNode_19564 : GDNode;
    public var UFOTimerTimeDelayHelper : TimeDelayHelper;
    public var eventListenerInterfaceLastPoint : GDMotionGestureEventListener;
    public var lastPointGDNode : GDNode;
    public var inUseMotionEventListIndex : Int;
    public var processingMotionEventListIndex : Int;
    public var motionEventListOfList : haxe.ds.Vector&lt;BasicArrayList&gt;;
    public var inUseScrollingMotionEventListIndex : Int;
    public var processingScrollingMotionEventListIndex : Int;
    public var scrollingMotionEventListOfList : haxe.ds.Vector&lt;BasicArrayList&gt;;
    public var lastMotionGestureInput : MotionGestureInput;
    public var lastScrollingMotionGestureInput : MotionGestureInput;
    public final Invader1GroupInterface : Group;
    public final Invader2GroupInterface : Group;
    public final Invader3GroupInterface : Group;
    public final ShipGroupInterface : Group;
    public final BackgroundGroupInterface : Group;
    public final BulletGroupInterface : Group;
    public final LeftGroupInterface : Group;
    public final RightGroupInterface : Group;
    public final FireGroupInterface : Group;
    public final ScoreTEXTGroupInterface : Group;
    public final ScoreNUMGroupInterface : Group;
    public final UFOGroupInterface : Group;
    public final BombGroupInterface : Group;
    public final CountGroupInterface : Group;
    public final BombTextNUMGroupInterface : Group;
    public final BaseGroupInterface : Group;
    public final Invader1GDGameLayerDestroyedList : BasicArrayList;
    public final Invader2GDGameLayerDestroyedList : BasicArrayList;
    public final Invader3GDGameLayerDestroyedList : BasicArrayList;
    public final ShipGDGameLayerDestroyedList : BasicArrayList;
    public final BackgroundGDGameLayerDestroyedList : BasicArrayList;
    public final BulletGDGameLayerDestroyedList : BasicArrayList;
    public final LeftGDGameLayerDestroyedList : BasicArrayList;
    public final RightGDGameLayerDestroyedList : BasicArrayList;
    public final FireGDGameLayerDestroyedList : BasicArrayList;
    public final ScoreTEXTGDGameLayerDestroyedList : BasicArrayList;
    public final ScoreNUMGDGameLayerDestroyedList : BasicArrayList;
    public final UFOGDGameLayerDestroyedList : BasicArrayList;
    public final BombGDGameLayerDestroyedList : BasicArrayList;
    public final CountGDGameLayerDestroyedList : BasicArrayList;
    public final BombTextNUMGDGameLayerDestroyedList : BasicArrayList;
    public final BaseGDGameLayerDestroyedList : BasicArrayList;
    private final layerManagerEventListener : LayerManagerEventListener;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.groupFactory = GroupFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.gdNodeUtil = GDNodeUtil.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.highscoreSubmissionComplete = false;
        this.LandscapeBasesGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.PortraitBasesGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.graphics = new Graphics();
        this.EnemyGroupInterface = this.groupFactory.getNextGroupByName(this.ENEMY_OBJECT_GROUPS_NAME);
        this.EnemyGDGameLayerListOfList = new BasicArrayListD();
        this.EnemyGDGameLayerRemoveListOfList = new BasicArrayListD();
        this.EnemyCacheGDGameLayerListOfList = new BasicArrayListD();
        this.EnemyGDConditionWithGroupActionsList = new BasicArrayListD();
        this.Invader1GDGameLayerList = new BasicArrayListD();
        this.Invader1RemoveList = new BasicArrayListD();
        this.Invader1RectangleList = new BasicArrayListD();
        this.Invader2GDGameLayerList = new BasicArrayListD();
        this.Invader2RemoveList = new BasicArrayListD();
        this.Invader2RectangleList = new BasicArrayListD();
        this.Invader3GDGameLayerList = new BasicArrayListD();
        this.Invader3RemoveList = new BasicArrayListD();
        this.Invader3RectangleList = new BasicArrayListD();
        this.ShipGDGameLayerList = new BasicArrayListD();
        this.ShipRemoveList = new BasicArrayListD();
        this.ShipRectangleList = new BasicArrayListD();
        this.BackgroundGDGameLayerList = new BasicArrayListD();
        this.BackgroundRemoveList = new BasicArrayListD();
        this.BackgroundRectangleList = new BasicArrayListD();
        this.BulletGDGameLayerList = new BasicArrayListD();
        this.BulletRemoveList = new BasicArrayListD();
        this.BulletRectangleList = new BasicArrayListD();
        this.LeftGDGameLayerList = new BasicArrayListD();
        this.LeftRemoveList = new BasicArrayListD();
        this.LeftRectangleList = new BasicArrayListD();
        this.RightGDGameLayerList = new BasicArrayListD();
        this.RightRemoveList = new BasicArrayListD();
        this.RightRectangleList = new BasicArrayListD();
        this.FireGDGameLayerList = new BasicArrayListD();
        this.FireRemoveList = new BasicArrayListD();
        this.FireRectangleList = new BasicArrayListD();
        this.ScoreTEXTGDGameLayerList = new BasicArrayListD();
        this.ScoreTEXTRemoveList = new BasicArrayListD();
        this.ScoreTEXTRectangleList = new BasicArrayListD();
        this.ScoreNUMGDGameLayerList = new BasicArrayListD();
        this.ScoreNUMRemoveList = new BasicArrayListD();
        this.ScoreNUMRectangleList = new BasicArrayListD();
        this.UFOGDGameLayerList = new BasicArrayListD();
        this.UFORemoveList = new BasicArrayListD();
        this.UFORectangleList = new BasicArrayListD();
        this.BombGDGameLayerList = new BasicArrayListD();
        this.BombRemoveList = new BasicArrayListD();
        this.BombRectangleList = new BasicArrayListD();
        this.CountGDGameLayerList = new BasicArrayListD();
        this.CountRemoveList = new BasicArrayListD();
        this.CountRectangleList = new BasicArrayListD();
        this.BombTextNUMGDGameLayerList = new BasicArrayListD();
        this.BombTextNUMRemoveList = new BasicArrayListD();
        this.BombTextNUMRectangleList = new BasicArrayListD();
        this.BaseGDGameLayerList = new BasicArrayListD();
        this.BaseRemoveList = new BasicArrayListD();
        this.BaseRectangleList = new BasicArrayListD();
        this.ShipGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BackgroundGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.LeftGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.RightGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.FireGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreTEXTGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreNUMGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.CountGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombTextNUMGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BaseGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.destroyOutsideBehavior = new DestroyOutsideBehavior();
        this.Invader1CacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader2CacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader3CacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ShipCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BackgroundCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BulletCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.LeftCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.RightCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.FireCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreTEXTCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreNUMCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.UFOCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.CountCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombTextNUMCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BaseCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.SPRITE = this.gameGlobals.SPRITE;
        this.TEXTOBJECT__TEXT = this.gameGlobals.TEXTOBJECT__TEXT;
        this.enemyDirection = 0;
        this.enemyCount = 0;
        this.delayNominator = 0;
        this.enemyRow = 0;
        this.invader1Count = 0;
        this.invader2Count = 0;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.invader3Count = 0;
        this.UFOTime = 0;
        this.bombCount = 0;
        this.randomValue = 0;
        this.BOMB_MAX = 0;
        this.bombFrequency = 0;
        this.InvaderTimerTimeDelayHelper = new TimeDelayHelper(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.divide(1000 * this.gdUtil.Variable_int(this.delayNominator), this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator)))));
        this.mouseButtonGDNode_19564 = this.gdNodeUtil.NULL_GDNODE;
        this.UFOTimerTimeDelayHelper = new TimeDelayHelper((1000 * 15));
        this.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
        this.lastPointGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = haxe.ds.Vector.fromArrayCopy(([new BasicArrayListD(), new BasicArrayListD()] : Array&lt;BasicArrayList&gt;));
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = haxe.ds.Vector.fromArrayCopy(([new BasicArrayListD(), new BasicArrayListD()] : Array&lt;BasicArrayList&gt;));
        this.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        this.Invader1GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader2GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Invader3GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ShipGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BackgroundGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BulletGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.LeftGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.RightGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.FireGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreTEXTGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.ScoreNUMGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.UFOGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.CountGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BombTextNUMGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.BaseGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = 1.0;
        this.Invader1GroupInterface = this.groupFactory.getNextGroupByName(this.INVADER1_OBJECT_NAME);
        this.Invader2GroupInterface = this.groupFactory.getNextGroupByName(this.INVADER2_OBJECT_NAME);
        this.Invader3GroupInterface = this.groupFactory.getNextGroupByName(this.INVADER3_OBJECT_NAME);
        this.ShipGroupInterface = this.groupFactory.getNextGroupByName(this.SHIP_OBJECT_NAME);
        this.BackgroundGroupInterface = this.groupFactory.getNextGroupByName(this.BACKGROUND_OBJECT_NAME);
        this.BulletGroupInterface = this.groupFactory.getNextGroupByName(this.BULLET_OBJECT_NAME);
        this.LeftGroupInterface = this.groupFactory.getNextGroupByName(this.LEFT_OBJECT_NAME);
        this.RightGroupInterface = this.groupFactory.getNextGroupByName(this.RIGHT_OBJECT_NAME);
        this.FireGroupInterface = this.groupFactory.getNextGroupByName(this.FIRE_OBJECT_NAME);
        this.ScoreTEXTGroupInterface = this.groupFactory.getNextGroupByName(this.SCORETEXT_OBJECT_NAME);
        this.ScoreNUMGroupInterface = this.groupFactory.getNextGroupByName(this.SCORENUM_OBJECT_NAME);
        this.UFOGroupInterface = this.groupFactory.getNextGroupByName(this.UFO_OBJECT_NAME);
        this.BombGroupInterface = this.groupFactory.getNextGroupByName(this.BOMB_OBJECT_NAME);
        this.CountGroupInterface = this.groupFactory.getNextGroupByName(this.COUNT_OBJECT_NAME);
        this.BombTextNUMGroupInterface = this.groupFactory.getNextGroupByName(this.BOMBTEXTNUM_OBJECT_NAME);
        this.BaseGroupInterface = this.groupFactory.getNextGroupByName(this.BASE_OBJECT_NAME);
        this.EnemyGDGameLayerListOfList.add(this.Invader1GDGameLayerList);
        this.EnemyGDGameLayerRemoveListOfList.add(this.Invader1RemoveList);
        this.EnemyCacheGDGameLayerListOfList.add(this.Invader1CacheGDGameLayerList);
        this.EnemyGDGameLayerListOfList.add(this.Invader2GDGameLayerList);
        this.EnemyGDGameLayerRemoveListOfList.add(this.Invader2RemoveList);
        this.EnemyCacheGDGameLayerListOfList.add(this.Invader2CacheGDGameLayerList);
        this.EnemyGDGameLayerListOfList.add(this.Invader3GDGameLayerList);
        this.EnemyGDGameLayerRemoveListOfList.add(this.Invader3RemoveList);
        this.EnemyCacheGDGameLayerListOfList.add(this.Invader3CacheGDGameLayerList);
        final layerManagerEventHandler : LayerManagerEventHandler = LayerManagerEventHandler.getInstance();
        this.layerManagerEventListener = new GD0SAG_LayoutSceneLayerManagerEv_1fshwjk(this, this);
        layerManagerEventHandler.addListener(this.layerManagerEventListener);
    }

    public function layerManagerEventListenerRemove(layerInterface : AllBinaryLayer) : Void {
        if (this.Invader1GDGameLayerDestroyedList.contains(layerInterface)) {
            this.Invader1GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.Invader1CacheGDGameLayerList.contains(layerInterface)) {
                this.Invader1CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.Invader2GDGameLayerDestroyedList.contains(layerInterface)) {
            this.Invader2GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.Invader2CacheGDGameLayerList.contains(layerInterface)) {
                this.Invader2CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.Invader3GDGameLayerDestroyedList.contains(layerInterface)) {
            this.Invader3GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.Invader3CacheGDGameLayerList.contains(layerInterface)) {
                this.Invader3CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.ShipGDGameLayerDestroyedList.contains(layerInterface)) {
            this.ShipGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.ShipCacheGDGameLayerList.contains(layerInterface)) {
                this.ShipCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.BackgroundGDGameLayerDestroyedList.contains(layerInterface)) {
            this.BackgroundGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.BackgroundCacheGDGameLayerList.contains(layerInterface)) {
                this.BackgroundCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.BulletGDGameLayerDestroyedList.contains(layerInterface)) {
            this.BulletGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.BulletCacheGDGameLayerList.contains(layerInterface)) {
                this.BulletCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.LeftGDGameLayerDestroyedList.contains(layerInterface)) {
            this.LeftGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.LeftCacheGDGameLayerList.contains(layerInterface)) {
                this.LeftCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.RightGDGameLayerDestroyedList.contains(layerInterface)) {
            this.RightGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.RightCacheGDGameLayerList.contains(layerInterface)) {
                this.RightCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.FireGDGameLayerDestroyedList.contains(layerInterface)) {
            this.FireGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.FireCacheGDGameLayerList.contains(layerInterface)) {
                this.FireCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.UFOGDGameLayerDestroyedList.contains(layerInterface)) {
            this.UFOGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.UFOCacheGDGameLayerList.contains(layerInterface)) {
                this.UFOCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.BombGDGameLayerDestroyedList.contains(layerInterface)) {
            this.BombGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.BombCacheGDGameLayerList.contains(layerInterface)) {
                this.BombCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        if (this.BaseGDGameLayerDestroyedList.contains(layerInterface)) {
            this.BaseGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.BaseCacheGDGameLayerList.contains(layerInterface)) {
                this.BaseCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
    }

}
// GD_MODULE GD0SAG_LayoutSceneLayerManagerEv_1fshwjk
/*
 *game
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD0SAG_LayoutSceneLayerManagerEv_1fshwjk extends LayerManagerEventListener {
    public var jouter : GD0SpecialAnimationGlobals;
    private final gdGameGlobals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0SpecialAnimationGlobals, gdGameGlobals : GD0SpecialAnimationGlobals) {
        super();
        this.jouter = jouter;
        this.gdGameGlobals = gdGameGlobals;
    }

    // throws Exception
    public override function onDeleteLayerManagerEvent(layerManagerEvent : LayerManagerEvent) : Void {
        final layerInterface : AllBinaryLayer = layerManagerEvent.getLayerInterface();
        this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface);
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDUtil;
using StringTools;
using jre.lang.JavaStringMethods;

//LayoutGlobals name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD1SpecialAnimationGlobals extends GDSceneGlobals {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstanceOrCreate() : GD1SpecialAnimationGlobals {
        if (GD1SpecialAnimationGlobals.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationGlobals.instance = new GD1SpecialAnimationGlobals();
        }
        return (cast GD1SpecialAnimationGlobals.instance : GD1SpecialAnimationGlobals);
    }

    public static function getInstance() : GD1SpecialAnimationGlobals {
        return (cast GD1SpecialAnimationGlobals.instance : GD1SpecialAnimationGlobals);
    }

    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final stringUtil : StringUtil;
    private final EMPTY_STRING : String;
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final groupFactory : GroupFactory;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final pointFactory : PointFactory;
    private final gdNodeUtil : GDNodeUtil;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    public final PROCESS_RELEASE : String = "processReleased";
    public var highscoreSubmissionComplete : Bool;
    public final graphics : Graphics;
    public final BackgroundGDGameLayerList : BasicArrayList;
    public final BackgroundRemoveList : BasicArrayList;
    public final BackgroundRectangleList : BasicArrayList;
    public final TitleGDGameLayerList : BasicArrayList;
    public final TitleRemoveList : BasicArrayList;
    public final TitleRectangleList : BasicArrayList;
    public final Instruction1GDGameLayerList : BasicArrayList;
    public final Instruction1RemoveList : BasicArrayList;
    public final Instruction1RectangleList : BasicArrayList;
    public final Instruction2GDGameLayerList : BasicArrayList;
    public final Instruction2RemoveList : BasicArrayList;
    public final Instruction2RectangleList : BasicArrayList;
    public final Instruction1bGDGameLayerList : BasicArrayList;
    public final Instruction1bRemoveList : BasicArrayList;
    public final Instruction1bRectangleList : BasicArrayList;
    public final BackgroundGDInstanceGDGameLayerList : BasicArrayList;
    public final TitleGDInstanceGDGameLayerList : BasicArrayList;
    public final Instruction1GDInstanceGDGameLayerList : BasicArrayList;
    public final Instruction2GDInstanceGDGameLayerList : BasicArrayList;
    public final Instruction1bGDInstanceGDGameLayerList : BasicArrayList;
    public final BackgroundCacheGDGameLayerList : BasicArrayList;
    public final TitleCacheGDGameLayerList : BasicArrayList;
    public final Instruction1CacheGDGameLayerList : BasicArrayList;
    public final Instruction2CacheGDGameLayerList : BasicArrayList;
    public final Instruction1bCacheGDGameLayerList : BasicArrayList;
    public final BACKGROUND_OBJECT_NAME : String = "Background";
    public final TITLE_OBJECT_NAME : String = "Title";
    public final INSTRUCTION1_OBJECT_NAME : String = "Instruction1";
    public final INSTRUCTION2_OBJECT_NAME : String = "Instruction2";
    public final INSTRUCTION1B_OBJECT_NAME : String = "Instruction1b";
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    public final SPRITE : String;
    public final TEXTOBJECT__TEXT : String;
    public function reset() : Void {
    }

    public var mouseButtonGDNode_22392 : GDNode;
    public var eventListenerInterfaceLastPoint : GDMotionGestureEventListener;
    public var lastPointGDNode : GDNode;
    public var inUseMotionEventListIndex : Int;
    public var processingMotionEventListIndex : Int;
    public var motionEventListOfList : haxe.ds.Vector&lt;BasicArrayList&gt;;
    public var inUseScrollingMotionEventListIndex : Int;
    public var processingScrollingMotionEventListIndex : Int;
    public var scrollingMotionEventListOfList : haxe.ds.Vector&lt;BasicArrayList&gt;;
    public var lastMotionGestureInput : MotionGestureInput;
    public var lastScrollingMotionGestureInput : MotionGestureInput;
    public final BackgroundGroupInterface : Group;
    public final TitleGroupInterface : Group;
    public final Instruction1GroupInterface : Group;
    public final Instruction2GroupInterface : Group;
    public final Instruction1bGroupInterface : Group;
    public final BackgroundGDGameLayerDestroyedList : BasicArrayList;
    public final TitleGDGameLayerDestroyedList : BasicArrayList;
    public final Instruction1GDGameLayerDestroyedList : BasicArrayList;
    public final Instruction2GDGameLayerDestroyedList : BasicArrayList;
    public final Instruction1bGDGameLayerDestroyedList : BasicArrayList;
    private final layerManagerEventListener : LayerManagerEventListener;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.groupFactory = GroupFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.gdNodeUtil = GDNodeUtil.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.highscoreSubmissionComplete = false;
        this.graphics = new Graphics();
        this.BackgroundGDGameLayerList = new BasicArrayListD();
        this.BackgroundRemoveList = new BasicArrayListD();
        this.BackgroundRectangleList = new BasicArrayListD();
        this.TitleGDGameLayerList = new BasicArrayListD();
        this.TitleRemoveList = new BasicArrayListD();
        this.TitleRectangleList = new BasicArrayListD();
        this.Instruction1GDGameLayerList = new BasicArrayListD();
        this.Instruction1RemoveList = new BasicArrayListD();
        this.Instruction1RectangleList = new BasicArrayListD();
        this.Instruction2GDGameLayerList = new BasicArrayListD();
        this.Instruction2RemoveList = new BasicArrayListD();
        this.Instruction2RectangleList = new BasicArrayListD();
        this.Instruction1bGDGameLayerList = new BasicArrayListD();
        this.Instruction1bRemoveList = new BasicArrayListD();
        this.Instruction1bRectangleList = new BasicArrayListD();
        this.BackgroundGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.TitleGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction2GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1bGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        this.BackgroundCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.TitleCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1CacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction2CacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1bCacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.SPRITE = this.gameGlobals.SPRITE;
        this.TEXTOBJECT__TEXT = this.gameGlobals.TEXTOBJECT__TEXT;
        this.mouseButtonGDNode_22392 = this.gdNodeUtil.NULL_GDNODE;
        this.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
        this.lastPointGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = haxe.ds.Vector.fromArrayCopy(([new BasicArrayListD(), new BasicArrayListD()] : Array&lt;BasicArrayList&gt;));
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = haxe.ds.Vector.fromArrayCopy(([new BasicArrayListD(), new BasicArrayListD()] : Array&lt;BasicArrayList&gt;));
        this.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        this.BackgroundGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.TitleGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction2GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.Instruction1bGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        this.BackgroundGroupInterface = this.groupFactory.getNextGroupByName(this.BACKGROUND_OBJECT_NAME);
        this.TitleGroupInterface = this.groupFactory.getNextGroupByName(this.TITLE_OBJECT_NAME);
        this.Instruction1GroupInterface = this.groupFactory.getNextGroupByName(this.INSTRUCTION1_OBJECT_NAME);
        this.Instruction2GroupInterface = this.groupFactory.getNextGroupByName(this.INSTRUCTION2_OBJECT_NAME);
        this.Instruction1bGroupInterface = this.groupFactory.getNextGroupByName(this.INSTRUCTION1B_OBJECT_NAME);
        final layerManagerEventHandler : LayerManagerEventHandler = LayerManagerEventHandler.getInstance();
        this.layerManagerEventListener = new GD1SAG_LayoutSceneLayerManagerEv_1jbo2m7(this, this);
        layerManagerEventHandler.addListener(this.layerManagerEventListener);
    }

    public function layerManagerEventListenerRemove(layerInterface : AllBinaryLayer) : Void {
        if (this.BackgroundGDGameLayerDestroyedList.contains(layerInterface)) {
            this.BackgroundGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.BackgroundCacheGDGameLayerList.contains(layerInterface)) {
                this.BackgroundCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
    }

}
// GD_MODULE GD1SAG_LayoutSceneLayerManagerEv_1jbo2m7
/*
 *game
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD1SAG_LayoutSceneLayerManagerEv_1jbo2m7 extends LayerManagerEventListener {
    public var jouter : GD1SpecialAnimationGlobals;
    private final gdGameGlobals : GD1SpecialAnimationGlobals;
    public function new(jouter : GD1SpecialAnimationGlobals, gdGameGlobals : GD1SpecialAnimationGlobals) {
        super();
        this.jouter = jouter;
        this.gdGameGlobals = gdGameGlobals;
    }

    // throws Exception
    public override function onDeleteLayerManagerEvent(layerManagerEvent : LayerManagerEvent) : Void {
        final layerInterface : AllBinaryLayer = layerManagerEvent.getLayerInterface();
        this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface);
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
