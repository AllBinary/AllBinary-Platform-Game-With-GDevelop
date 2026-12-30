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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game0CreateInstance {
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
    public static function getInstance() : GD0Game0CreateInstance {
        if (GD0Game0CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game0CreateInstance.instance = new GD0Game0CreateInstance();
        }
        return (cast GD0Game0CreateInstance.instance : GD0Game0CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.ShipRectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.ShipRectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final ShipX : Int = jre.lang.JavaMath.d2i(tempX);
                final ShipY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.ShipGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.ShipGDGameLayerList.ensureCapacity(1);
                }
                final Ship : GD0GDObjectsFactory_Ship = (cast this.gdObjectsFactory.ShipGDObjectFactory.get(width, height, this.globals.SHIP_OBJECT_NAME) : GD0GDObjectsFactory_Ship);
                Ship.set(StringUtil.getInstance().EMPTY_STRING, ShipX, ShipY, 201);
                Ship.customScale = customScale;
                final index : Int = this.globals.ShipGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final ShipGDGameLayer : GDGameLayer = resources.ShipGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.SHIP_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Ship, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                ShipGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.ShipGDGameLayerList.add(ShipGDGameLayer);
                this.globals.ShipGDInstanceGDGameLayerList.add(ShipGDGameLayer);
                ShipGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(ShipGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game1CreateInstance {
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
    public static function getInstance() : GD0Game1CreateInstance {
        if (GD0Game1CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game1CreateInstance.instance = new GD0Game1CreateInstance();
        }
        return (cast GD0Game1CreateInstance.instance : GD0Game1CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = 128;
                final height : Int = 128;
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final LeftX : Int = jre.lang.JavaMath.d2i(tempX);
                final LeftY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.LeftGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.LeftGDGameLayerList.ensureCapacity(1);
                }
                final Left : GD0GDObjectsFactory_Left = (cast this.gdObjectsFactory.LeftGDObjectFactory.get(width, height, this.globals.LEFT_OBJECT_NAME) : GD0GDObjectsFactory_Left);
                Left.set(StringUtil.getInstance().EMPTY_STRING, LeftX, LeftY, 604);
                Left.customScale = customScale;
                final index : Int = this.globals.LeftGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final LeftGDGameLayer : GDGameLayer = resources.LeftGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.LEFT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Left, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                LeftGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.LeftGDGameLayerList.add(LeftGDGameLayer);
                this.globals.LeftGDInstanceGDGameLayerList.add(LeftGDGameLayer);
                LeftGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(LeftGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game2CreateInstance {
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
    public static function getInstance() : GD0Game2CreateInstance {
        if (GD0Game2CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game2CreateInstance.instance = new GD0Game2CreateInstance();
        }
        return (cast GD0Game2CreateInstance.instance : GD0Game2CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = 128;
                final height : Int = 128;
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final RightX : Int = jre.lang.JavaMath.d2i(tempX);
                final RightY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.RightGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.RightGDGameLayerList.ensureCapacity(1);
                }
                final Right : GD0GDObjectsFactory_Right = (cast this.gdObjectsFactory.RightGDObjectFactory.get(width, height, this.globals.RIGHT_OBJECT_NAME) : GD0GDObjectsFactory_Right);
                Right.set(StringUtil.getInstance().EMPTY_STRING, RightX, RightY, 604);
                Right.customScale = customScale;
                final index : Int = this.globals.RightGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final RightGDGameLayer : GDGameLayer = resources.RightGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.RIGHT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Right, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                RightGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.RightGDGameLayerList.add(RightGDGameLayer);
                this.globals.RightGDInstanceGDGameLayerList.add(RightGDGameLayer);
                RightGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(RightGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game3CreateInstance {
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
    public static function getInstance() : GD0Game3CreateInstance {
        if (GD0Game3CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game3CreateInstance.instance = new GD0Game3CreateInstance();
        }
        return (cast GD0Game3CreateInstance.instance : GD0Game3CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = 128;
                final height : Int = 128;
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final FireX : Int = jre.lang.JavaMath.d2i(tempX);
                final FireY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.FireGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.FireGDGameLayerList.ensureCapacity(1);
                }
                final Fire : GD0GDObjectsFactory_Fire = (cast this.gdObjectsFactory.FireGDObjectFactory.get(width, height, this.globals.FIRE_OBJECT_NAME) : GD0GDObjectsFactory_Fire);
                Fire.set(StringUtil.getInstance().EMPTY_STRING, FireX, FireY, 604);
                Fire.customScale = customScale;
                final index : Int = this.globals.FireGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final FireGDGameLayer : GDGameLayer = resources.FireGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.FIRE_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Fire, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                FireGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.FireGDGameLayerList.add(FireGDGameLayer);
                this.globals.FireGDInstanceGDGameLayerList.add(FireGDGameLayer);
                FireGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(FireGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game4CreateInstance {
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
    public static function getInstance() : GD0Game4CreateInstance {
        if (GD0Game4CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game4CreateInstance.instance = new GD0Game4CreateInstance();
        }
        return (cast GD0Game4CreateInstance.instance : GD0Game4CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.CountRectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.CountRectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final CountX : Int = jre.lang.JavaMath.d2i(tempX);
                final CountY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.CountGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.CountGDGameLayerList.ensureCapacity(1);
                }
                final Count : GD0GDObjectsFactory_Count = (cast this.gdObjectsFactory.CountGDObjectFactory.get(width, height, this.globals.COUNT_OBJECT_NAME) : GD0GDObjectsFactory_Count);
                Count.set(StringUtil.getInstance().EMPTY_STRING, CountX, CountY, 202);
                Count.customScale = customScale;
                final index : Int = this.globals.CountGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final CountGDGameLayer : GDGameLayer = resources.CountGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.COUNT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Count, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                CountGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.CountGDGameLayerList.add(CountGDGameLayer);
                this.globals.CountGDInstanceGDGameLayerList.add(CountGDGameLayer);
                CountGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(CountGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game5CreateInstance {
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
    public static function getInstance() : GD0Game5CreateInstance {
        if (GD0Game5CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game5CreateInstance.instance = new GD0Game5CreateInstance();
        }
        return (cast GD0Game5CreateInstance.instance : GD0Game5CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = 89;
                final height : Int = 20;
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final ScoreNUMX : Int = jre.lang.JavaMath.d2i(tempX);
                final ScoreNUMY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.ScoreNUMGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.ScoreNUMGDGameLayerList.ensureCapacity(1);
                }
                final ScoreNUM : GD0GDObjectsFactory_ScoreNUM = (cast this.gdObjectsFactory.ScoreNUMGDObjectFactory.get(width, height, this.globals.SCORENUM_OBJECT_NAME) : GD0GDObjectsFactory_ScoreNUM);
                ScoreNUM.set(StringUtil.getInstance().EMPTY_STRING, ScoreNUMX, ScoreNUMY, 202);
                ScoreNUM.customScale = customScale;
                final index : Int = this.globals.ScoreNUMGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final ScoreNUMGDGameLayer : GDGameLayer = resources.ScoreNUMGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.SCORENUM_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), ScoreNUM, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                ScoreNUMGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.ScoreNUMGDGameLayerList.add(ScoreNUMGDGameLayer);
                this.globals.ScoreNUMGDInstanceGDGameLayerList.add(ScoreNUMGDGameLayer);
                ScoreNUMGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(ScoreNUMGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game6CreateInstance {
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
    public static function getInstance() : GD0Game6CreateInstance {
        if (GD0Game6CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game6CreateInstance.instance = new GD0Game6CreateInstance();
        }
        return (cast GD0Game6CreateInstance.instance : GD0Game6CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.ScoreTEXTRectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.ScoreTEXTRectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final ScoreTEXTX : Int = jre.lang.JavaMath.d2i(tempX);
                final ScoreTEXTY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.ScoreTEXTGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.ScoreTEXTGDGameLayerList.ensureCapacity(1);
                }
                final ScoreTEXT : GD0GDObjectsFactory_ScoreTEXT = (cast this.gdObjectsFactory.ScoreTEXTGDObjectFactory.get(width, height, this.globals.SCORETEXT_OBJECT_NAME) : GD0GDObjectsFactory_ScoreTEXT);
                ScoreTEXT.set(StringUtil.getInstance().EMPTY_STRING, ScoreTEXTX, ScoreTEXTY, 202);
                ScoreTEXT.customScale = customScale;
                final index : Int = this.globals.ScoreTEXTGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final ScoreTEXTGDGameLayer : GDGameLayer = resources.ScoreTEXTGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.SCORETEXT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), ScoreTEXT, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                ScoreTEXTGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.ScoreTEXTGDGameLayerList.add(ScoreTEXTGDGameLayer);
                this.globals.ScoreTEXTGDInstanceGDGameLayerList.add(ScoreTEXTGDGameLayer);
                ScoreTEXTGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(ScoreTEXTGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game7CreateInstance {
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
    public static function getInstance() : GD0Game7CreateInstance {
        if (GD0Game7CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game7CreateInstance.instance = new GD0Game7CreateInstance();
        }
        return (cast GD0Game7CreateInstance.instance : GD0Game7CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.BombTextNUMRectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.BombTextNUMRectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final BombTextNUMX : Int = jre.lang.JavaMath.d2i(tempX);
                final BombTextNUMY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.BombTextNUMGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.BombTextNUMGDGameLayerList.ensureCapacity(1);
                }
                final BombTextNUM : GD0GDObjectsFactory_BombTextNUM = (cast this.gdObjectsFactory.BombTextNUMGDObjectFactory.get(width, height, this.globals.BOMBTEXTNUM_OBJECT_NAME) : GD0GDObjectsFactory_BombTextNUM);
                BombTextNUM.set(StringUtil.getInstance().EMPTY_STRING, BombTextNUMX, BombTextNUMY, 202);
                BombTextNUM.customScale = customScale;
                final index : Int = this.globals.BombTextNUMGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final BombTextNUMGDGameLayer : GDGameLayer = resources.BombTextNUMGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.BOMBTEXTNUM_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), BombTextNUM, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                BombTextNUMGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.BombTextNUMGDGameLayerList.add(BombTextNUMGDGameLayer);
                this.globals.BombTextNUMGDInstanceGDGameLayerList.add(BombTextNUMGDGameLayer);
                BombTextNUMGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(BombTextNUMGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0Game8CreateInstance {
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
    public static function getInstance() : GD0Game8CreateInstance {
        if (GD0Game8CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game8CreateInstance.instance = new GD0Game8CreateInstance();
        }
        return (cast GD0Game8CreateInstance.instance : GD0Game8CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = 1000;
                final height : Int = 600;
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> * baseLayerScale;
                final BackgroundX : Int = jre.lang.JavaMath.d2i(tempX);
                final BackgroundY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.BackgroundGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.BackgroundGDGameLayerList.ensureCapacity(1);
                }
                final Background : GD0GDObjectsFactory_Background = (cast this.gdObjectsFactory.BackgroundGDObjectFactory.get(width, height, this.globals.BACKGROUND_OBJECT_NAME) : GD0GDObjectsFactory_Background);
                Background.set(StringUtil.getInstance().EMPTY_STRING, BackgroundX, BackgroundY, 0);
                Background.customScale = customScale;
                final index : Int = this.globals.BackgroundGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final BackgroundGDGameLayer : GDGameLayer = resources.BackgroundGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.BACKGROUND_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Background, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                BackgroundGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.BackgroundGDGameLayerList.add(BackgroundGDGameLayer);
                this.globals.BackgroundGDInstanceGDGameLayerList.add(BackgroundGDGameLayer);
                BackgroundGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(BackgroundGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1Game0CreateInstance {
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
    public static function getInstance() : GD1Game0CreateInstance {
        if (GD1Game0CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1Game0CreateInstance.instance = new GD1Game0CreateInstance();
        }
        return (cast GD1Game0CreateInstance.instance : GD1Game0CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD1SpecialAnimationImageResources, resources : GD1SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = 339;
                final height : Int = 40;
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final TitleX : Int = jre.lang.JavaMath.d2i(tempX);
                final TitleY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.TitleGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.TitleGDGameLayerList.ensureCapacity(1);
                }
                final Title : GD1GDObjectsFactory_Title = (cast this.gdObjectsFactory.TitleGDObjectFactory.get(width, height, this.globals.TITLE_OBJECT_NAME) : GD1GDObjectsFactory_Title);
                Title.set(StringUtil.getInstance().EMPTY_STRING, TitleX, TitleY, 201);
                Title.customScale = customScale;
                final index : Int = this.globals.TitleGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final TitleGDGameLayer : GDGameLayer = resources.TitleGDGameLayerFactory.create(1, Std.string(stringBuilder.append(this.globals.TITLE_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Title, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                TitleGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.TitleGDGameLayerList.add(TitleGDGameLayer);
                this.globals.TitleGDInstanceGDGameLayerList.add(TitleGDGameLayer);
                TitleGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(TitleGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1Game1CreateInstance {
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
    public static function getInstance() : GD1Game1CreateInstance {
        if (GD1Game1CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1Game1CreateInstance.instance = new GD1Game1CreateInstance();
        }
        return (cast GD1Game1CreateInstance.instance : GD1Game1CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD1SpecialAnimationImageResources, resources : GD1SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.Instruction2Rectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.Instruction2Rectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final Instruction2X : Int = jre.lang.JavaMath.d2i(tempX);
                final Instruction2Y : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.Instruction2GDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.Instruction2GDGameLayerList.ensureCapacity(1);
                }
                final Instruction2 : GD1GDObjectsFactory_Instruction2 = (cast this.gdObjectsFactory.Instruction2GDObjectFactory.get(width, height, this.globals.INSTRUCTION2_OBJECT_NAME) : GD1GDObjectsFactory_Instruction2);
                Instruction2.set(StringUtil.getInstance().EMPTY_STRING, Instruction2X, Instruction2Y, 202);
                Instruction2.customScale = customScale;
                final index : Int = this.globals.Instruction2GDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final Instruction2GDGameLayer : GDGameLayer = resources.Instruction2GDGameLayerFactory.create(1, Std.string(stringBuilder.append(this.globals.INSTRUCTION2_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Instruction2, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                Instruction2GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.Instruction2GDGameLayerList.add(Instruction2GDGameLayer);
                this.globals.Instruction2GDInstanceGDGameLayerList.add(Instruction2GDGameLayer);
                Instruction2GDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(Instruction2GDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1Game2CreateInstance {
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
    public static function getInstance() : GD1Game2CreateInstance {
        if (GD1Game2CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1Game2CreateInstance.instance = new GD1Game2CreateInstance();
        }
        return (cast GD1Game2CreateInstance.instance : GD1Game2CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD1SpecialAnimationImageResources, resources : GD1SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = 1077;
                final height : Int = 557;
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> * baseLayerScale;
                final BackgroundX : Int = jre.lang.JavaMath.d2i(tempX);
                final BackgroundY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.BackgroundGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.BackgroundGDGameLayerList.ensureCapacity(1);
                }
                final Background : GD1GDObjectsFactory_Background = (cast this.gdObjectsFactory.BackgroundGDObjectFactory.get(width, height, this.globals.BACKGROUND_OBJECT_NAME) : GD1GDObjectsFactory_Background);
                Background.set(StringUtil.getInstance().EMPTY_STRING, BackgroundX, BackgroundY, 197);
                Background.customScale = customScale;
                final index : Int = this.globals.BackgroundGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final BackgroundGDGameLayer : GDGameLayer = resources.BackgroundGDGameLayerFactory.create(1, Std.string(stringBuilder.append(this.globals.BACKGROUND_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Background, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                BackgroundGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.BackgroundGDGameLayerList.add(BackgroundGDGameLayer);
                this.globals.BackgroundGDInstanceGDGameLayerList.add(BackgroundGDGameLayer);
                BackgroundGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(BackgroundGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1Game3CreateInstance {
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
    public static function getInstance() : GD1Game3CreateInstance {
        if (GD1Game3CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1Game3CreateInstance.instance = new GD1Game3CreateInstance();
        }
        return (cast GD1Game3CreateInstance.instance : GD1Game3CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD1SpecialAnimationImageResources, resources : GD1SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.Instruction1Rectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.Instruction1Rectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final Instruction1X : Int = jre.lang.JavaMath.d2i(tempX);
                final Instruction1Y : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.Instruction1GDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.Instruction1GDGameLayerList.ensureCapacity(1);
                }
                final Instruction1 : GD1GDObjectsFactory_Instruction1 = (cast this.gdObjectsFactory.Instruction1GDObjectFactory.get(width, height, this.globals.INSTRUCTION1_OBJECT_NAME) : GD1GDObjectsFactory_Instruction1);
                Instruction1.set(StringUtil.getInstance().EMPTY_STRING, Instruction1X, Instruction1Y, 204);
                Instruction1.customScale = customScale;
                final index : Int = this.globals.Instruction1GDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final Instruction1GDGameLayer : GDGameLayer = resources.Instruction1GDGameLayerFactory.create(1, Std.string(stringBuilder.append(this.globals.INSTRUCTION1_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Instruction1, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                Instruction1GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.Instruction1GDGameLayerList.add(Instruction1GDGameLayer);
                this.globals.Instruction1GDInstanceGDGameLayerList.add(Instruction1GDGameLayer);
                Instruction1GDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(Instruction1GDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//CreateInstance name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1Game4CreateInstance {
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
    public static function getInstance() : GD1Game4CreateInstance {
        if (GD1Game4CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1Game4CreateInstance.instance = new GD1Game4CreateInstance();
        }
        return (cast GD1Game4CreateInstance.instance : GD1Game4CreateInstance);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD1SpecialAnimationImageResources, resources : GD1SpecialAnimationGDResources) : Void {
        try {
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final baseLayerScale : Float = scale;
            final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
            final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.Instruction1bRectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.Instruction1bRectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final Instruction1bX : Int = jre.lang.JavaMath.d2i(tempX);
                final Instruction1bY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.Instruction1bGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.Instruction1bGDGameLayerList.ensureCapacity(1);
                }
                final Instruction1b : GD1GDObjectsFactory_Instruction1b = (cast this.gdObjectsFactory.Instruction1bGDObjectFactory.get(width, height, this.globals.INSTRUCTION1B_OBJECT_NAME) : GD1GDObjectsFactory_Instruction1b);
                Instruction1b.set(StringUtil.getInstance().EMPTY_STRING, Instruction1bX, Instruction1bY, 205);
                Instruction1b.customScale = customScale;
                final index : Int = this.globals.Instruction1bGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final Instruction1bGDGameLayer : GDGameLayer = resources.Instruction1bGDGameLayerFactory.create(1, Std.string(stringBuilder.append(this.globals.INSTRUCTION1B_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Instruction1b, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                Instruction1bGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.Instruction1bGDGameLayerList.add(Instruction1bGDGameLayer);
                this.globals.Instruction1bGDInstanceGDGameLayerList.add(Instruction1bGDGameLayer);
                Instruction1bGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(Instruction1bGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
