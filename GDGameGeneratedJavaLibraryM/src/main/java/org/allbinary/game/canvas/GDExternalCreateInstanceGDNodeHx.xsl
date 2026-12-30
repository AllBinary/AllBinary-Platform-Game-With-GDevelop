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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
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
class GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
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
    public static function getInstance() : GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
        if (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance = new GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance();
        }
        return (cast GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance : GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance);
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
                final width : Int = jre.lang.JavaNumber.toInt(imageResources.BaseRectangle.getWidth());
                final height : Int = jre.lang.JavaNumber.toInt(imageResources.BaseRectangle.getHeight());
                final customScale : Float = 1.0;
                final tempX : Float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale;
                final tempY : Float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale;
                final BaseX : Int = jre.lang.JavaMath.d2i(tempX);
                final BaseY : Int = jre.lang.JavaMath.d2i(tempY);
                if (this.globals.BaseGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                    this.globals.BaseGDGameLayerList.ensureCapacity(1);
                }
                final Base : GD0GDObjectsFactory_Base = (cast this.gdObjectsFactory.BaseGDObjectFactory.get(width, height, this.globals.BASE_OBJECT_NAME) : GD0GDObjectsFactory_Base);
                Base.set(StringUtil.getInstance().EMPTY_STRING, BaseX, BaseY, 201);
                Base.customScale = customScale;
                final index : Int = this.globals.BaseGDGameLayerList.size();
                final stringBuilder : StringMaker = new StringMaker();
                final BaseGDGameLayer : GDGameLayer = resources.BaseGDGameLayerFactory.create(0, Std.string(stringBuilder.append(this.globals.BASE_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Base, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                BaseGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                this.globals.BaseGDGameLayerList.add(BaseGDGameLayer);
                this.globals.BaseGDInstanceGDGameLayerList.add(BaseGDGameLayer);
                BaseGDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert(BaseGDGameLayer);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
