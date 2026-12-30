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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.thread.NullRunnable;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalCondition name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0SpecialAnimationExternalConditionGDNodes extends SpecialAnimation {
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
    public static function getInstance() : GD0SpecialAnimationExternalConditionGDNodes {
        if (GD0SpecialAnimationExternalConditionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationExternalConditionGDNodes.instance = new GD0SpecialAnimationExternalConditionGDNodes();
        }
        return (cast GD0SpecialAnimationExternalConditionGDNodes.instance : GD0SpecialAnimationExternalConditionGDNodes);
    }

    private final stringUtil : StringUtil;
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final touchScreenFactory : TouchScreenFactory;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final gdNodes : GDNodes;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final gdObjectsFactory : GD0GDObjectsFactory;
    private final imageResources : GD0SpecialAnimationImageResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.stringUtil = StringUtil.getInstance();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.touchScreenFactory = TouchScreenFactory.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0);
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
        this.imageResources = GD0SpecialAnimationImageResources.getInstance();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.thread.NullRunnable;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalCondition name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1SpecialAnimationExternalConditionGDNodes extends SpecialAnimation {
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
    public static function getInstance() : GD1SpecialAnimationExternalConditionGDNodes {
        if (GD1SpecialAnimationExternalConditionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationExternalConditionGDNodes.instance = new GD1SpecialAnimationExternalConditionGDNodes();
        }
        return (cast GD1SpecialAnimationExternalConditionGDNodes.instance : GD1SpecialAnimationExternalConditionGDNodes);
    }

    private final stringUtil : StringUtil;
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final touchScreenFactory : TouchScreenFactory;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final gdNodes : GDNodes;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    private final gdObjectsFactory : GD1GDObjectsFactory;
    private final imageResources : GD1SpecialAnimationImageResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.stringUtil = StringUtil.getInstance();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.touchScreenFactory = TouchScreenFactory.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1);
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
        this.imageResources = GD1SpecialAnimationImageResources.getInstance();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
