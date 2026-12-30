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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

//LayoutBuilder name=Phase1
@:allow(org.allbinary.game.canvas) class GD0SpecialAnimationBuilder extends SpecialAnimation {
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final pointFactory : PointFactory;
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final objectStrings : GDObjectStrings;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final gdGlobalsObjectsFactory : GDGlobalsGDObjectsFactory;
    private final gdObjectsFactory : GD0GDObjectsFactory;
    private function createSpecialAnimationImageResources() : GD0SpecialAnimationImageResources {
        try {
            return GD0SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GD0SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private function createSpecialAnimationTouchImageResources() : GD0SpecialAnimationTouchImageResources {
        try {
            return GD0SpecialAnimationTouchImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GD0SpecialAnimationTouchImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private function createSpecialAnimationGDResources() : GD0SpecialAnimationGDResources {
        try {
            return GD0SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function createGlobalSpecialAnimationImageResources() : GDGlobalSpecialAnimationImageResources {
        try {
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GDGlobalSpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function createGlobalsSpecialAnimationGDResources() : GDGlobalsGDResources {
        try {
            return GDGlobalsGDResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function new() {
        super(AnimationBehavior.getInstance());
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.objectStrings = GDObjectStrings.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
        final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = 1.0;
        this.logUtil.putF(Std.string(new StringMaker().append(this.commonStrings.START).append(":GD0SpecialAnimationBuilder scale: ").appendfloat(scale)), this, this.commonStrings.CONSTRUCTOR);
        this.globals.eventListenerInterfaceLastPoint = new GD0SAB_MouseBaseMotionGestureEve_1lubxoh(this);
        this.globals.lastPointGDNode = new GD0SpecialAnimationBuilder_Anon_init_1(-14489);
        this.globals.mouseButtonGDNode_19564 = new GD0SpecialAnimationBuilder_Anon_init_2(-19564);
        var externalEventNodes : GD0SpecialAnimationExternalEventGDNodes = null;
        var externalLayoutNodes : GD0SpecialAnimationExternalLayoutGDNodes = null;
        var externalActionNodes : GD0SpecialAnimationExternalActionGDNodes = null;
        var externalConditionNodes : GD0SpecialAnimationExternalConditionGDNodes = null;
        var externalOtherEventNodes : GD0SpecialAnimationExternalOtherEventGDNodes = null;
        var externalObjectEventNodes : GD0SpecialAnimationExternalObjectEventGDNodes = null;
        var actionNodes : GD0SpecialAnimationActionGDNodes = null;
        var conditionNodes : GD0SpecialAnimationConditionGDNodes = null;
        var otherEventNodes : GD0SpecialAnimationOtherEventGDNodes = null;
        var objectEventNodes : GD0SpecialAnimationObjectEventGDNodes = null;
        final nodeArray : haxe.ds.Vector&lt;GDNode&gt; = this.gameGlobals.nodeArray;
        var size : Int = nodeArray.length;
        final globalImageResources : GDGlobalSpecialAnimationImageResources = this.createGlobalSpecialAnimationImageResources();
        final imageResources : GD0SpecialAnimationImageResources = this.createSpecialAnimationImageResources();
        final touchImageResources : GD0SpecialAnimationTouchImageResources = this.createSpecialAnimationTouchImageResources();
        final globalResources : GDGlobalsGDResources = this.createGlobalsSpecialAnimationGDResources();
        final resources : GD0SpecialAnimationGDResources = this.createSpecialAnimationGDResources();
        externalEventNodes = GD0SpecialAnimationExternalEventGDNodes.getInstance();
        externalLayoutNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance();
        externalActionNodes = GD0SpecialAnimationExternalActionGDNodes.getInstance();
        externalConditionNodes = GD0SpecialAnimationExternalConditionGDNodes.getInstance();
        externalOtherEventNodes = GD0SpecialAnimationExternalOtherEventGDNodes.getInstance();
        externalObjectEventNodes = GD0SpecialAnimationExternalObjectEventGDNodes.getInstance();
        actionNodes = GD0SpecialAnimationActionGDNodes.getInstance();
        conditionNodes = GD0SpecialAnimationConditionGDNodes.getInstance();
        otherEventNodes = GD0SpecialAnimationOtherEventGDNodes.getInstance();
        objectEventNodes = GD0SpecialAnimationObjectEventGDNodes.getInstance();
        try {
            GD0Game0CreateInstance.getInstance().init(imageResources, resources);
            GD0Game1CreateInstance.getInstance().init(imageResources, resources);
            GD0Game2CreateInstance.getInstance().init(imageResources, resources);
            GD0Game3CreateInstance.getInstance().init(imageResources, resources);
            GD0Game4CreateInstance.getInstance().init(imageResources, resources);
            GD0Game5CreateInstance.getInstance().init(imageResources, resources);
            GD0Game6CreateInstance.getInstance().init(imageResources, resources);
            GD0Game7CreateInstance.getInstance().init(imageResources, resources);
            GD0Game8CreateInstance.getInstance().init(imageResources, resources);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        this.build();
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    }

    public function build() : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process();
            final nodeList19171 : BasicArrayList = new BasicArrayListD();
            final nodeList20149 : BasicArrayList = new BasicArrayListD();
            final nodeList20263 : BasicArrayList = new BasicArrayListD();
            final nodeList20359 : BasicArrayList = new BasicArrayListD();
            final nodeList20608 : BasicArrayList = new BasicArrayListD();
            final nodeList20882 : BasicArrayList = new BasicArrayListD();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].process();
            if (this.globals.anyKeyProcessorArray[0] == null) {
                this.globals.anyKeyProcessorArray[0] = GameInputProcessor.getInstance();
            }
            GameInputProcessorUtil.init(this.globals.inputProcessorArray);
            GameInputProcessorUtil.init(this.globals.unmappedInputProcessorArray);
            this.logUtil.putF("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS);
            this.gameGlobalsFactory.newCanvas = false;
            this.globals.eventListenerInterfaceLastPoint.initialized = true;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.PROCESS);
    }

}
// GD_MODULE GD0SAB_MouseBaseMotionGestureEve_1lubxoh
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD0SAB_MouseBaseMotionGestureEve_1lubxoh extends GDMotionGestureEventListener {
    public var jouter : GD0SpecialAnimationBuilder;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    public override function onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
        try {
            if (!this.initialized) {
                return;
            }
            this.gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint();
            this.globals.motionEventListOfList[this.globals.inUseMotionEventListIndex].add(motionGestureEvent);
        } catch (e : haxe.Exception) {
            final logUtil : LogUtil = LogUtil.getInstance();
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
    }

    public override function onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
        this.globals.scrollingMotionEventListOfList[this.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent);
    }

    public function new(jouter : GD0SpecialAnimationBuilder) {
        super();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0SpecialAnimationBuilder_Anon_init_1
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD0SpecialAnimationBuilder_Anon_init_1 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        return true;
    }

}
// GD_MODULE GD0SpecialAnimationBuilder_Anon_init_2
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD0SpecialAnimationBuilder_Anon_init_2 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        return this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processMotion(motionGestureEvent, lastMotionGestureInput);
    }

    // throws Exception
    public override function processReleased_() : Bool {
        return this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processReleased();
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

//LayoutBuilder name=Title
@:allow(org.allbinary.game.canvas) class GD1SpecialAnimationBuilder extends SpecialAnimation {
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final pointFactory : PointFactory;
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final objectStrings : GDObjectStrings;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    private final gdGlobalsObjectsFactory : GDGlobalsGDObjectsFactory;
    private final gdObjectsFactory : GD1GDObjectsFactory;
    private function createSpecialAnimationImageResources() : GD1SpecialAnimationImageResources {
        try {
            return GD1SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GD1SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private function createSpecialAnimationTouchImageResources() : GD1SpecialAnimationTouchImageResources {
        try {
            return GD1SpecialAnimationTouchImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GD1SpecialAnimationTouchImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private function createSpecialAnimationGDResources() : GD1SpecialAnimationGDResources {
        try {
            return GD1SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function createGlobalSpecialAnimationImageResources() : GDGlobalSpecialAnimationImageResources {
        try {
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GDGlobalSpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function createGlobalsSpecialAnimationGDResources() : GDGlobalsGDResources {
        try {
            return GDGlobalsGDResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function new() {
        super(AnimationBehavior.getInstance());
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.objectStrings = GDObjectStrings.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
        final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        this.logUtil.putF(Std.string(new StringMaker().append(this.commonStrings.START).append(":GD1SpecialAnimationBuilder scale: ").appendfloat(scale)), this, this.commonStrings.CONSTRUCTOR);
        this.globals.eventListenerInterfaceLastPoint = new GD1SAB_MouseBaseMotionGestureEve_07e4f66(this);
        this.globals.lastPointGDNode = new GD1SpecialAnimationBuilder_Anon_init_1(-21310);
        this.globals.mouseButtonGDNode_22392 = new GD1SpecialAnimationBuilder_Anon_init_2(-22392);
        var externalEventNodes : GD1SpecialAnimationExternalEventGDNodes = null;
        var externalLayoutNodes : GD1SpecialAnimationExternalLayoutGDNodes = null;
        var externalActionNodes : GD1SpecialAnimationExternalActionGDNodes = null;
        var externalConditionNodes : GD1SpecialAnimationExternalConditionGDNodes = null;
        var externalOtherEventNodes : GD1SpecialAnimationExternalOtherEventGDNodes = null;
        var externalObjectEventNodes : GD1SpecialAnimationExternalObjectEventGDNodes = null;
        var actionNodes : GD1SpecialAnimationActionGDNodes = null;
        var conditionNodes : GD1SpecialAnimationConditionGDNodes = null;
        var otherEventNodes : GD1SpecialAnimationOtherEventGDNodes = null;
        var objectEventNodes : GD1SpecialAnimationObjectEventGDNodes = null;
        final nodeArray : haxe.ds.Vector&lt;GDNode&gt; = this.gameGlobals.nodeArray;
        var size : Int = nodeArray.length;
        final globalImageResources : GDGlobalSpecialAnimationImageResources = this.createGlobalSpecialAnimationImageResources();
        final imageResources : GD1SpecialAnimationImageResources = this.createSpecialAnimationImageResources();
        final touchImageResources : GD1SpecialAnimationTouchImageResources = this.createSpecialAnimationTouchImageResources();
        final globalResources : GDGlobalsGDResources = this.createGlobalsSpecialAnimationGDResources();
        final resources : GD1SpecialAnimationGDResources = this.createSpecialAnimationGDResources();
        externalEventNodes = GD1SpecialAnimationExternalEventGDNodes.getInstance();
        externalLayoutNodes = GD1SpecialAnimationExternalLayoutGDNodes.getInstance();
        externalActionNodes = GD1SpecialAnimationExternalActionGDNodes.getInstance();
        externalConditionNodes = GD1SpecialAnimationExternalConditionGDNodes.getInstance();
        externalOtherEventNodes = GD1SpecialAnimationExternalOtherEventGDNodes.getInstance();
        externalObjectEventNodes = GD1SpecialAnimationExternalObjectEventGDNodes.getInstance();
        actionNodes = GD1SpecialAnimationActionGDNodes.getInstance();
        conditionNodes = GD1SpecialAnimationConditionGDNodes.getInstance();
        otherEventNodes = GD1SpecialAnimationOtherEventGDNodes.getInstance();
        objectEventNodes = GD1SpecialAnimationObjectEventGDNodes.getInstance();
        try {
            GD1Game0CreateInstance.getInstance().init(imageResources, resources);
            GD1Game1CreateInstance.getInstance().init(imageResources, resources);
            GD1Game2CreateInstance.getInstance().init(imageResources, resources);
            GD1Game3CreateInstance.getInstance().init(imageResources, resources);
            GD1Game4CreateInstance.getInstance().init(imageResources, resources);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        this.build();
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    public function build() : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22250].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].process();
            if (this.globals.anyKeyProcessorArray[0] == null) {
                this.globals.anyKeyProcessorArray[0] = GameInputProcessor.getInstance();
            }
            GameInputProcessorUtil.init(this.globals.inputProcessorArray);
            GameInputProcessorUtil.init(this.globals.unmappedInputProcessorArray);
            this.logUtil.putF("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS);
            this.gameGlobalsFactory.newCanvas = false;
            this.globals.eventListenerInterfaceLastPoint.initialized = true;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.PROCESS);
    }

}
// GD_MODULE GD1SAB_MouseBaseMotionGestureEve_07e4f66
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD1SAB_MouseBaseMotionGestureEve_07e4f66 extends GDMotionGestureEventListener {
    public var jouter : GD1SpecialAnimationBuilder;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final globals : GD1SpecialAnimationGlobals;
    public override function onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
        try {
            if (!this.initialized) {
                return;
            }
            this.gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint();
            this.globals.motionEventListOfList[this.globals.inUseMotionEventListIndex].add(motionGestureEvent);
        } catch (e : haxe.Exception) {
            final logUtil : LogUtil = LogUtil.getInstance();
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
    }

    public override function onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
        this.globals.scrollingMotionEventListOfList[this.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent);
    }

    public function new(jouter : GD1SpecialAnimationBuilder) {
        super();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1SpecialAnimationBuilder_Anon_init_1
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD1SpecialAnimationBuilder_Anon_init_1 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        return true;
    }

}
// GD_MODULE GD1SpecialAnimationBuilder_Anon_init_2
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD1SpecialAnimationBuilder_Anon_init_2 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        return this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processMotion(motionGestureEvent, lastMotionGestureInput);
    }

    // throws Exception
    public override function processReleased_() : Bool {
        return this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processReleased();
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
