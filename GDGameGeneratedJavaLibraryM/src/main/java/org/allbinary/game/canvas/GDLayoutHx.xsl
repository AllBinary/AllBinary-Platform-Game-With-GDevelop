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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutName=Phase1
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.event.RawKeyEventHandler;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.form.GDFormInputProcessor;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorSetUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

//Layout name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0SpecialAnimation extends GDSpecialAnimation {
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
    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return GD0SpecialAnimation.getInstance_MyCanvas_AllBinaryGameLayerManager(args[0], args[1]);
        }
        if (args.length == 0) {
            return GD0SpecialAnimation.getInstance_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public static function getInstance_MyCanvas_AllBinaryGameLayerManager(abCanvas : MyCanvas, allBinaryGameLayerManager : AllBinaryGameLayerManager) : GD0SpecialAnimation {
        final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
        abToGBUtil.abCanvas = abCanvas;
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager;
        if (GD0SpecialAnimation.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimation.instance = new GD0SpecialAnimation();
        } else {
            final myInstance : GD0SpecialAnimation = (cast GD0SpecialAnimation.instance : GD0SpecialAnimation);
            myInstance.reinitInstances();
        }
        return (cast GD0SpecialAnimation.instance : GD0SpecialAnimation);
    }

    public static function getInstance_() : GD0SpecialAnimation {
        return (cast GD0SpecialAnimation.instance : GD0SpecialAnimation);
    }

    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final pointFactory : PointFactory;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final stringBuilder : StringMaker;
    private final gdNodes : GDNodes;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final gdGlobalsSpecialAnimation : GDGlobalsSpecialAnimation;
    private final globals : GD0SpecialAnimationGlobals;
    private final builder : GD0SpecialAnimationBuilder;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private var clear : Bool;
    public function new() {
        super();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.stringBuilder = new StringMaker();
        this.gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.clear = false;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = 1.0;
        this.gdNodeStatsFactory.reset();
        this.globals = GD0SpecialAnimationGlobals.getInstanceOrCreate();
        GD0GDObjectsFactory.getInstanceOrCreate();
        this.builder = new GD0SpecialAnimationBuilder();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    // throws Exception
    private function processMotionEvents() : Void {
        final motionEventList : BasicArrayList = (cast this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex] : BasicArrayList);
        var motionEventSize : Int = motionEventList.size();
        var motionGestureEvent : MotionGestureEvent = null;
        var motionGestureInput : MotionGestureInput = null;
        var pressedAlready : Bool = false;
        for (index in 0...motionEventSize) {
            motionGestureEvent = (cast motionEventList.get(index) : MotionGestureEvent);
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastMotionGestureInput = motionGestureInput;
            }
            this.globals.lastPointGDNode.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput);
            this.globals.mouseButtonGDNode_19564.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput);
            if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                this.globals.mouseButtonGDNode_19564.processReleased();
            }
        }
        for (index in 0...motionEventSize) {
            motionEventList.removeAt(0);
        }
        final scrollingMotionEventList : BasicArrayList = (cast this.globals.scrollingMotionEventListOfList[this.globals.processingMotionEventListIndex] : BasicArrayList);
        motionEventSize = scrollingMotionEventList.size();
        pressedAlready = false;
        for (index in 0...motionEventSize) {
            motionGestureEvent = (cast scrollingMotionEventList.get(index) : MotionGestureEvent);
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastScrollingMotionGestureInput = motionGestureInput;
            }
        }
        for (index in 0...motionEventSize) {
            scrollingMotionEventList.removeAt(0);
        }
    }

    public override function process() : Void {
        try {
            this.gdUtil.globalsGameTickTimeDelayHelper.loop();
            if (this.globals.processingMotionEventListIndex == 0) {
                this.globals.processingMotionEventListIndex = 1;
                this.globals.inUseMotionEventListIndex = 0;
            } else {
                this.globals.processingMotionEventListIndex = 0;
                this.globals.inUseMotionEventListIndex = 1;
            }
            if (this.globals.processingScrollingMotionEventListIndex == 0) {
                this.globals.processingScrollingMotionEventListIndex = 1;
                this.globals.inUseScrollingMotionEventListIndex = 0;
            } else {
                this.globals.processingScrollingMotionEventListIndex = 0;
                this.globals.inUseScrollingMotionEventListIndex = 1;
            }
            this.processMotionEvents();
            this.gdNodes.process();
            this.gdGlobalsSpecialAnimation.process_long(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18188].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18241].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18301].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18375].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19236].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19296].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19356].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19416].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19476].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19559].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19883].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19906].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19968].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20030].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20121].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20144].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20258].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20354].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20432].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20497].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20520].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20603].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20699].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20722].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20805].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20877].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20991].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21014].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21072].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21095].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21172].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21241].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21267].process();
            var size : Int = 0;
            if (this.globals.Invader1GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.Invader1GDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.Invader1GDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.Invader2GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.Invader2GDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.Invader2GDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.Invader3GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.Invader3GDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.Invader3GDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.ShipGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.ShipGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.ShipGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.BackgroundGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.BackgroundGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.BackgroundGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.BulletGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                final removeList : BasicArrayList = new BasicArrayListD();
                size = this.globals.BulletGDGameLayerList.size();
                for (index in 0...size) {
                    if (this.globals.destroyOutsideBehavior.process(this.globals.BulletGDGameLayerList, index, this.globals.graphics)) {
                        removeList.add(this.globals.BulletGDGameLayerList.get(index));
                    }
                }
                var gdGameLayer : GDGameLayer = null;
                for (index in 0...removeList.size()) {
                    gdGameLayer = (cast removeList.get(index) : GDGameLayer);
                    gdGameLayer.setDestroyed(true);
                }
                size = this.globals.BulletGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.BulletGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.LeftGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.LeftGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.LeftGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.RightGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.RightGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.RightGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.FireGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.FireGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.FireGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.ScoreTEXTGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.ScoreTEXTGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.ScoreTEXTGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.ScoreNUMGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.ScoreNUMGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.ScoreNUMGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.UFOGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                final removeList : BasicArrayList = new BasicArrayListD();
                size = this.globals.UFOGDGameLayerList.size();
                for (index in 0...size) {
                    if (this.globals.destroyOutsideBehavior.process(this.globals.UFOGDGameLayerList, index, this.globals.graphics)) {
                        removeList.add(this.globals.UFOGDGameLayerList.get(index));
                    }
                }
                var gdGameLayer : GDGameLayer = null;
                for (index in 0...removeList.size()) {
                    gdGameLayer = (cast removeList.get(index) : GDGameLayer);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    gdGameLayer.setDestroyed(true);
                }
                size = this.globals.UFOGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.UFOGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.BombGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.BombGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.BombGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.CountGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.CountGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.CountGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.BombTextNUMGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.BombTextNUMGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.BombTextNUMGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.BaseGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.BaseGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.BaseGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = this.gameTickTimeDelayHelper.startTime;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        final basicColorUtil : BasicColorSetUtil = BasicColorSetUtil.getInstance();
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().RED));
        this.textObjectText5(x, y);
        this.textObjectText6(x, y);
        this.textObjectText7(x, y);
        this.textObjectText8(x, y);
    }

    private function textObjectText5(x : Int, y : Int) : Void {
        final CountSize : Int = this.globals.CountRectangleList.size();
        if (CountSize != 0) {
            final CountGDGameLayer : GDGameLayer = (cast this.globals.CountGDGameLayerList.get(0) : GDGameLayer);
            final CountGDobject : GD0GDObjectsFactory_Count = (cast CountGDGameLayer.gdObject : GD0GDObjectsFactory_Count);
            final CountX : Int = x + CountGDobject.xP;
            final CountY : Int = y + CountGDobject.yP;
            final CountRectangle : Rectangle = new Rectangle(this.pointFactory.createXY(CountX, CountY), CountGDobject.Width(this.globals.graphics), CountGDobject.Height(this.globals.graphics));
            this.globals.CountRectangleList.add(CountRectangle);
        }
    }

    private function textObjectText6(x : Int, y : Int) : Void {
        final ScoreNUMSize : Int = this.globals.ScoreNUMRectangleList.size();
        if (ScoreNUMSize != 0) {
            final ScoreNUMGDGameLayer : GDGameLayer = (cast this.globals.ScoreNUMGDGameLayerList.get(0) : GDGameLayer);
            final ScoreNUMGDobject : GD0GDObjectsFactory_ScoreNUM = (cast ScoreNUMGDGameLayer.gdObject : GD0GDObjectsFactory_ScoreNUM);
            final ScoreNUMX : Int = x + ScoreNUMGDobject.xP;
            final ScoreNUMY : Int = y + ScoreNUMGDobject.yP;
            final ScoreNUMRectangle : Rectangle = new Rectangle(this.pointFactory.createXY(ScoreNUMX, ScoreNUMY), ScoreNUMGDobject.Width(this.globals.graphics), ScoreNUMGDobject.Height(this.globals.graphics));
            this.globals.ScoreNUMRectangleList.add(ScoreNUMRectangle);
        }
    }

    private function textObjectText7(x : Int, y : Int) : Void {
        final ScoreTEXTSize : Int = this.globals.ScoreTEXTRectangleList.size();
        if (ScoreTEXTSize != 0) {
            final ScoreTEXTGDGameLayer : GDGameLayer = (cast this.globals.ScoreTEXTGDGameLayerList.get(0) : GDGameLayer);
            final ScoreTEXTGDobject : GD0GDObjectsFactory_ScoreTEXT = (cast ScoreTEXTGDGameLayer.gdObject : GD0GDObjectsFactory_ScoreTEXT);
            final ScoreTEXTX : Int = x + ScoreTEXTGDobject.xP;
            final ScoreTEXTY : Int = y + ScoreTEXTGDobject.yP;
            final ScoreTEXTRectangle : Rectangle = new Rectangle(this.pointFactory.createXY(ScoreTEXTX, ScoreTEXTY), ScoreTEXTGDobject.Width(this.globals.graphics), ScoreTEXTGDobject.Height(this.globals.graphics));
            this.globals.ScoreTEXTRectangleList.add(ScoreTEXTRectangle);
        }
    }

    private function textObjectText8(x : Int, y : Int) : Void {
        final BombTextNUMSize : Int = this.globals.BombTextNUMRectangleList.size();
        if (BombTextNUMSize != 0) {
            final BombTextNUMGDGameLayer : GDGameLayer = (cast this.globals.BombTextNUMGDGameLayerList.get(0) : GDGameLayer);
            final BombTextNUMGDobject : GD0GDObjectsFactory_BombTextNUM = (cast BombTextNUMGDGameLayer.gdObject : GD0GDObjectsFactory_BombTextNUM);
            final BombTextNUMX : Int = x + BombTextNUMGDobject.xP;
            final BombTextNUMY : Int = y + BombTextNUMGDobject.yP;
            final BombTextNUMRectangle : Rectangle = new Rectangle(this.pointFactory.createXY(BombTextNUMX, BombTextNUMY), BombTextNUMGDobject.Width(this.globals.graphics), BombTextNUMGDobject.Height(this.globals.graphics));
            this.globals.BombTextNUMRectangleList.add(BombTextNUMRectangle);
        }
    }

    public override function open() : Void {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        GDFormInputProcessor.getInstance().open();
    }

    public override function close() : Void {
        GDFormInputProcessor.getInstance().close();
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        final motionEventListOfList : haxe.ds.Vector&lt;BasicArrayList&gt; = this.globals.motionEventListOfList;
        final size : Int = motionEventListOfList.length;
        for (index in 0...size) {
            final motionEventList : BasicArrayList = motionEventListOfList[index];
            motionEventList.clear();
        }
        this.globals.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
    }

    // throws Exception
    public function reinitInstances() : Void {
        if (!this.clear) {
            return;
        }
        this.globals.reset();
        final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
        final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        var size : Int = 0;
        var gameLayer : GDGameLayer = null;
        size = this.globals.ShipGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.ShipGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.ShipGDGameLayerList.addAllList(this.globals.ShipGDInstanceGDGameLayerList);
        size = this.globals.BackgroundGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.BackgroundGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.BackgroundGDGameLayerList.addAllList(this.globals.BackgroundGDInstanceGDGameLayerList);
        size = this.globals.LeftGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.LeftGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.LeftGDGameLayerList.addAllList(this.globals.LeftGDInstanceGDGameLayerList);
        size = this.globals.RightGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.RightGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.RightGDGameLayerList.addAllList(this.globals.RightGDInstanceGDGameLayerList);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        size = this.globals.FireGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.FireGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.FireGDGameLayerList.addAllList(this.globals.FireGDInstanceGDGameLayerList);
        size = this.globals.ScoreTEXTGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.ScoreTEXTGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.ScoreTEXTGDGameLayerList.addAllList(this.globals.ScoreTEXTGDInstanceGDGameLayerList);
        size = this.globals.ScoreNUMGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.ScoreNUMGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.ScoreNUMGDGameLayerList.addAllList(this.globals.ScoreNUMGDInstanceGDGameLayerList);
        size = this.globals.CountGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.CountGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.CountGDGameLayerList.addAllList(this.globals.CountGDInstanceGDGameLayerList);
        size = this.globals.BombTextNUMGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.BombTextNUMGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.BombTextNUMGDGameLayerList.addAllList(this.globals.BombTextNUMGDInstanceGDGameLayerList);
        this.builder.build();
        this.logUtil.putF("This layout should not be the highscore layout", this, this.commonStrings.PROCESS);
        this.globals.highscoreSubmissionComplete = false;
        this.clear = false;
    }

    public override function reset() : Void {
        this.clear = true;
        GDFormInputProcessor.getInstance().reset();
        this.globals.Invader1GDGameLayerList.clear();
        this.globals.Invader1CacheGDGameLayerList.clear();
        this.globals.Invader2GDGameLayerList.clear();
        this.globals.Invader2CacheGDGameLayerList.clear();
        this.globals.Invader3GDGameLayerList.clear();
        this.globals.Invader3CacheGDGameLayerList.clear();
        this.globals.ShipGDGameLayerList.clear();
        this.globals.ShipCacheGDGameLayerList.clear();
        this.globals.BackgroundGDGameLayerList.clear();
        this.globals.BackgroundCacheGDGameLayerList.clear();
        this.globals.BulletGDGameLayerList.clear();
        this.globals.BulletCacheGDGameLayerList.clear();
        this.globals.LeftGDGameLayerList.clear();
        this.globals.LeftCacheGDGameLayerList.clear();
        this.globals.RightGDGameLayerList.clear();
        this.globals.RightCacheGDGameLayerList.clear();
        this.globals.FireGDGameLayerList.clear();
        this.globals.FireCacheGDGameLayerList.clear();
        this.globals.ScoreTEXTGDGameLayerList.clear();
        this.globals.ScoreTEXTRectangleList.clear();
        this.globals.ScoreTEXTCacheGDGameLayerList.clear();
        this.globals.ScoreNUMGDGameLayerList.clear();
        this.globals.ScoreNUMRectangleList.clear();
        this.globals.ScoreNUMCacheGDGameLayerList.clear();
        this.globals.UFOGDGameLayerList.clear();
        this.globals.UFOCacheGDGameLayerList.clear();
        this.globals.BombGDGameLayerList.clear();
        this.globals.BombCacheGDGameLayerList.clear();
        this.globals.CountGDGameLayerList.clear();
        this.globals.CountRectangleList.clear();
        this.globals.CountCacheGDGameLayerList.clear();
        this.globals.BombTextNUMGDGameLayerList.clear();
        this.globals.BombTextNUMRectangleList.clear();
        this.globals.BombTextNUMCacheGDGameLayerList.clear();
        this.globals.BaseGDGameLayerList.clear();
        this.globals.BaseCacheGDGameLayerList.clear();
        this.gdNodes.clear();
    }

    public override function getGlobals() : GDSceneGlobals {
        return this.globals;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *layoutName=Title
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.event.RawKeyEventHandler;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.form.GDFormInputProcessor;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorSetUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

//Layout name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1SpecialAnimation extends GDSpecialAnimation {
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
    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return GD1SpecialAnimation.getInstance_MyCanvas_AllBinaryGameLayerManager(args[0], args[1]);
        }
        if (args.length == 0) {
            return GD1SpecialAnimation.getInstance_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public static function getInstance_MyCanvas_AllBinaryGameLayerManager(abCanvas : MyCanvas, allBinaryGameLayerManager : AllBinaryGameLayerManager) : GD1SpecialAnimation {
        final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
        abToGBUtil.abCanvas = abCanvas;
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager;
        if (GD1SpecialAnimation.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimation.instance = new GD1SpecialAnimation();
        } else {
            final myInstance : GD1SpecialAnimation = (cast GD1SpecialAnimation.instance : GD1SpecialAnimation);
            myInstance.reinitInstances();
        }
        return (cast GD1SpecialAnimation.instance : GD1SpecialAnimation);
    }

    public static function getInstance_() : GD1SpecialAnimation {
        return (cast GD1SpecialAnimation.instance : GD1SpecialAnimation);
    }

    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final pointFactory : PointFactory;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final stringBuilder : StringMaker;
    private final gdNodes : GDNodes;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final gdGlobalsSpecialAnimation : GDGlobalsSpecialAnimation;
    private final globals : GD1SpecialAnimationGlobals;
    private final builder : GD1SpecialAnimationBuilder;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private var clear : Bool;
    public function new() {
        super();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.stringBuilder = new StringMaker();
        this.gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.clear = false;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        this.gdNodeStatsFactory.reset();
        this.globals = GD1SpecialAnimationGlobals.getInstanceOrCreate();
        GD1GDObjectsFactory.getInstanceOrCreate();
        this.builder = new GD1SpecialAnimationBuilder();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    // throws Exception
    private function processMotionEvents() : Void {
        final motionEventList : BasicArrayList = (cast this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex] : BasicArrayList);
        var motionEventSize : Int = motionEventList.size();
        var motionGestureEvent : MotionGestureEvent = null;
        var motionGestureInput : MotionGestureInput = null;
        var pressedAlready : Bool = false;
        for (index in 0...motionEventSize) {
            motionGestureEvent = (cast motionEventList.get(index) : MotionGestureEvent);
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastMotionGestureInput = motionGestureInput;
            }
            this.globals.lastPointGDNode.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput);
            this.globals.mouseButtonGDNode_22392.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput);
            if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                this.globals.mouseButtonGDNode_22392.processReleased();
            }
        }
        for (index in 0...motionEventSize) {
            motionEventList.removeAt(0);
        }
        final scrollingMotionEventList : BasicArrayList = (cast this.globals.scrollingMotionEventListOfList[this.globals.processingMotionEventListIndex] : BasicArrayList);
        motionEventSize = scrollingMotionEventList.size();
        pressedAlready = false;
        for (index in 0...motionEventSize) {
            motionGestureEvent = (cast scrollingMotionEventList.get(index) : MotionGestureEvent);
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastScrollingMotionGestureInput = motionGestureInput;
            }
        }
        for (index in 0...motionEventSize) {
            scrollingMotionEventList.removeAt(0);
        }
    }

    public override function process() : Void {
        try {
            this.gdUtil.globalsGameTickTimeDelayHelper.loop();
            if (this.globals.processingMotionEventListIndex == 0) {
                this.globals.processingMotionEventListIndex = 1;
                this.globals.inUseMotionEventListIndex = 0;
            } else {
                this.globals.processingMotionEventListIndex = 0;
                this.globals.inUseMotionEventListIndex = 1;
            }
            if (this.globals.processingScrollingMotionEventListIndex == 0) {
                this.globals.processingScrollingMotionEventListIndex = 1;
                this.globals.inUseScrollingMotionEventListIndex = 0;
            } else {
                this.globals.processingScrollingMotionEventListIndex = 0;
                this.globals.inUseScrollingMotionEventListIndex = 1;
            }
            this.processMotionEvents();
            this.gdNodes.process();
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            this.gdGlobalsSpecialAnimation.process_long(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22250].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22387].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22424].process();
            var size : Int = 0;
            if (this.globals.BackgroundGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.BackgroundGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.BackgroundGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.TitleGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.TitleGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.TitleGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.Instruction1GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.Instruction1GDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.Instruction1GDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.Instruction2GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.Instruction2GDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.Instruction2GDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if (this.globals.Instruction1bGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                size = this.globals.Instruction1bGDGameLayerList.size();
                var gameLayer : GDGameLayer = null;
                for (index in 0...size) {
                    gameLayer = ((cast this.globals.Instruction1bGDGameLayerList.get(index) : GDGameLayer));
                    gameLayer.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = this.gameTickTimeDelayHelper.startTime;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        final basicColorUtil : BasicColorSetUtil = BasicColorSetUtil.getInstance();
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().RED));
        this.textObjectText1(x, y);
        this.textObjectText2(x, y);
        this.textObjectText4(x, y);
        this.textObjectText5(x, y);
    }

    private function textObjectText1(x : Int, y : Int) : Void {
        final TitleSize : Int = this.globals.TitleRectangleList.size();
        if (TitleSize != 0) {
            final TitleGDGameLayer : GDGameLayer = (cast this.globals.TitleGDGameLayerList.get(0) : GDGameLayer);
            final TitleGDobject : GD1GDObjectsFactory_Title = (cast TitleGDGameLayer.gdObject : GD1GDObjectsFactory_Title);
            final TitleX : Int = x + TitleGDobject.xP;
            final TitleY : Int = y + TitleGDobject.yP;
            final TitleRectangle : Rectangle = new Rectangle(this.pointFactory.createXY(TitleX, TitleY), TitleGDobject.Width(this.globals.graphics), TitleGDobject.Height(this.globals.graphics));
            this.globals.TitleRectangleList.add(TitleRectangle);
        }
    }

    private function textObjectText2(x : Int, y : Int) : Void {
        final Instruction2Size : Int = this.globals.Instruction2RectangleList.size();
        if (Instruction2Size != 0) {
            final Instruction2GDGameLayer : GDGameLayer = (cast this.globals.Instruction2GDGameLayerList.get(0) : GDGameLayer);
            final Instruction2GDobject : GD1GDObjectsFactory_Instruction2 = (cast Instruction2GDGameLayer.gdObject : GD1GDObjectsFactory_Instruction2);
            final Instruction2X : Int = x + Instruction2GDobject.xP;
            final Instruction2Y : Int = y + Instruction2GDobject.yP;
            final Instruction2Rectangle : Rectangle = new Rectangle(this.pointFactory.createXY(Instruction2X, Instruction2Y), Instruction2GDobject.Width(this.globals.graphics), Instruction2GDobject.Height(this.globals.graphics));
            this.globals.Instruction2RectangleList.add(Instruction2Rectangle);
        }
    }

    private function textObjectText4(x : Int, y : Int) : Void {
        final Instruction1Size : Int = this.globals.Instruction1RectangleList.size();
        if (Instruction1Size != 0) {
            final Instruction1GDGameLayer : GDGameLayer = (cast this.globals.Instruction1GDGameLayerList.get(0) : GDGameLayer);
            final Instruction1GDobject : GD1GDObjectsFactory_Instruction1 = (cast Instruction1GDGameLayer.gdObject : GD1GDObjectsFactory_Instruction1);
            final Instruction1X : Int = x + Instruction1GDobject.xP;
            final Instruction1Y : Int = y + Instruction1GDobject.yP;
            final Instruction1Rectangle : Rectangle = new Rectangle(this.pointFactory.createXY(Instruction1X, Instruction1Y), Instruction1GDobject.Width(this.globals.graphics), Instruction1GDobject.Height(this.globals.graphics));
            this.globals.Instruction1RectangleList.add(Instruction1Rectangle);
        }
    }

    private function textObjectText5(x : Int, y : Int) : Void {
        final Instruction1bSize : Int = this.globals.Instruction1bRectangleList.size();
        if (Instruction1bSize != 0) {
            final Instruction1bGDGameLayer : GDGameLayer = (cast this.globals.Instruction1bGDGameLayerList.get(0) : GDGameLayer);
            final Instruction1bGDobject : GD1GDObjectsFactory_Instruction1b = (cast Instruction1bGDGameLayer.gdObject : GD1GDObjectsFactory_Instruction1b);
            final Instruction1bX : Int = x + Instruction1bGDobject.xP;
            final Instruction1bY : Int = y + Instruction1bGDobject.yP;
            final Instruction1bRectangle : Rectangle = new Rectangle(this.pointFactory.createXY(Instruction1bX, Instruction1bY), Instruction1bGDobject.Width(this.globals.graphics), Instruction1bGDobject.Height(this.globals.graphics));
            this.globals.Instruction1bRectangleList.add(Instruction1bRectangle);
        }
    }

    public override function open() : Void {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        GDFormInputProcessor.getInstance().open();
    }

    public override function close() : Void {
        GDFormInputProcessor.getInstance().close();
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        final motionEventListOfList : haxe.ds.Vector&lt;BasicArrayList&gt; = this.globals.motionEventListOfList;
        final size : Int = motionEventListOfList.length;
        for (index in 0...size) {
            final motionEventList : BasicArrayList = motionEventListOfList[index];
            motionEventList.clear();
        }
        this.globals.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
    }

    // throws Exception
    public function reinitInstances() : Void {
        if (!this.clear) {
            return;
        }
        this.globals.reset();
        final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
        final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        var size : Int = 0;
        var gameLayer : GDGameLayer = null;
        size = this.globals.BackgroundGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.BackgroundGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.BackgroundGDGameLayerList.addAllList(this.globals.BackgroundGDInstanceGDGameLayerList);
        size = this.globals.TitleGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.TitleGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.TitleGDGameLayerList.addAllList(this.globals.TitleGDInstanceGDGameLayerList);
        size = this.globals.Instruction1GDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.Instruction1GDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        }
        this.globals.Instruction1GDGameLayerList.addAllList(this.globals.Instruction1GDInstanceGDGameLayerList);
        size = this.globals.Instruction2GDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.Instruction2GDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.Instruction2GDGameLayerList.addAllList(this.globals.Instruction2GDInstanceGDGameLayerList);
        size = this.globals.Instruction1bGDInstanceGDGameLayerList.size();
        for (index in 0...size) {
            gameLayer = (cast this.globals.Instruction1bGDInstanceGDGameLayerList.get(index) : GDGameLayer);
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.Instruction1bGDGameLayerList.addAllList(this.globals.Instruction1bGDInstanceGDGameLayerList);
        this.builder.build();
        this.logUtil.putF("This layout should not be the highscore layout", this, this.commonStrings.PROCESS);
        this.globals.highscoreSubmissionComplete = false;
        this.clear = false;
    }

    public override function reset() : Void {
        this.clear = true;
        GDFormInputProcessor.getInstance().reset();
        this.globals.BackgroundGDGameLayerList.clear();
        this.globals.BackgroundCacheGDGameLayerList.clear();
        this.globals.TitleGDGameLayerList.clear();
        this.globals.TitleRectangleList.clear();
        this.globals.TitleCacheGDGameLayerList.clear();
        this.globals.Instruction1GDGameLayerList.clear();
        this.globals.Instruction1RectangleList.clear();
        this.globals.Instruction1CacheGDGameLayerList.clear();
        this.globals.Instruction2GDGameLayerList.clear();
        this.globals.Instruction2RectangleList.clear();
        this.globals.Instruction2CacheGDGameLayerList.clear();
        this.globals.Instruction1bGDGameLayerList.clear();
        this.globals.Instruction1bRectangleList.clear();
        this.globals.Instruction1bCacheGDGameLayerList.clear();
        this.gdNodes.clear();
    }

    public override function getGlobals() : GDSceneGlobals {
        return this.globals;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
