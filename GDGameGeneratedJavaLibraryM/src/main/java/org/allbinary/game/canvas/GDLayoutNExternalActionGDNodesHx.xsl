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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0ExternalAction0GDNodes {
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
    public static function getInstance() : GD0ExternalAction0GDNodes {
        if (GD0ExternalAction0GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0ExternalAction0GDNodes.instance = new GD0ExternalAction0GDNodes();
        }
        return (cast GD0ExternalAction0GDNodes.instance : GD0ExternalAction0GDNodes);
    }

    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final EMPTY_STRING : String;
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final basicColorUtil : BasicColorUtil = BasicColorUtil.getInstance();
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private final pointFactory : PointFactory = PointFactory.getInstance();
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdBehaviorUtil : GDBehaviorUtil = GDBehaviorUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    private final imageResources : GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance();
    private final resources : GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance();
    private final abeClientInformation : AbeClientInformationInterface = (cast GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION : AbeClientInformationInterface);
    private final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
    private final halfScale : Float;
    private final scaleTouchButtons : Float = 1.0;
    public function new() {
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.halfScale = (this.scale) / 2.0;
    }
}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0ExternalAction1GDNodes {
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
    public static function getInstance() : GD0ExternalAction1GDNodes {
        if (GD0ExternalAction1GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0ExternalAction1GDNodes.instance = new GD0ExternalAction1GDNodes();
        }
        return (cast GD0ExternalAction1GDNodes.instance : GD0ExternalAction1GDNodes);
    }

    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final EMPTY_STRING : String;
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final basicColorUtil : BasicColorUtil = BasicColorUtil.getInstance();
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private final pointFactory : PointFactory = PointFactory.getInstance();
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdBehaviorUtil : GDBehaviorUtil = GDBehaviorUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    private final imageResources : GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance();
    private final resources : GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance();
    private final abeClientInformation : AbeClientInformationInterface = (cast GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION : AbeClientInformationInterface);
    private final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
    private final halfScale : Float;
    private final scaleTouchButtons : Float = 1.0;
    public function new() {
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.halfScale = (this.scale) / 2.0;
    }
}</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1ExternalAction0GDNodes {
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
    public static function getInstance() : GD1ExternalAction0GDNodes {
        if (GD1ExternalAction0GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1ExternalAction0GDNodes.instance = new GD1ExternalAction0GDNodes();
        }
        return (cast GD1ExternalAction0GDNodes.instance : GD1ExternalAction0GDNodes);
    }

    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final EMPTY_STRING : String;
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final basicColorUtil : BasicColorUtil = BasicColorUtil.getInstance();
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private final pointFactory : PointFactory = PointFactory.getInstance();
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdBehaviorUtil : GDBehaviorUtil = GDBehaviorUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    private final imageResources : GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance();
    private final resources : GD1SpecialAnimationGDResources = GD1SpecialAnimationGDResources.getInstance();
    private final abeClientInformation : AbeClientInformationInterface = (cast GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION : AbeClientInformationInterface);
    private final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
    private final halfScale : Float;
    private final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
    public function new() {
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.halfScale = (this.scale) / 2.0;
    }
}</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1ExternalAction1GDNodes {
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
    public static function getInstance() : GD1ExternalAction1GDNodes {
        if (GD1ExternalAction1GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1ExternalAction1GDNodes.instance = new GD1ExternalAction1GDNodes();
        }
        return (cast GD1ExternalAction1GDNodes.instance : GD1ExternalAction1GDNodes);
    }

    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final EMPTY_STRING : String;
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final basicColorUtil : BasicColorUtil = BasicColorUtil.getInstance();
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private final pointFactory : PointFactory = PointFactory.getInstance();
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdBehaviorUtil : GDBehaviorUtil = GDBehaviorUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    private final imageResources : GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance();
    private final resources : GD1SpecialAnimationGDResources = GD1SpecialAnimationGDResources.getInstance();
    private final abeClientInformation : AbeClientInformationInterface = (cast GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION : AbeClientInformationInterface);
    private final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
    private final halfScale : Float;
    private final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
    public function new() {
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.halfScale = (this.scale) / 2.0;
    }
}</xsl:text>
</xsl:template>
</xsl:stylesheet>
