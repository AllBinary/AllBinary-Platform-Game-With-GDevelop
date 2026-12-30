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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorSetUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDGlobalsSpecialAnimation extends GDSpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDGlobalsSpecialAnimation();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDGlobalsSpecialAnimation;
    private static function get_instance() : GDGlobalsSpecialAnimation { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDGlobalsSpecialAnimation
    #else
    private static final instance : GDGlobalsSpecialAnimation = new GDGlobalsSpecialAnimation()
    #end
    ;
    public static function getInstance() : GDGlobalsSpecialAnimation {
        return GDGlobalsSpecialAnimation.instance;
    }

    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final pointFactory : PointFactory;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    public function new() {
        super();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
    }

    public function process_long(timeDelta : haxe.Int64) : Void {
        try {
            var size : Int = 0;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        final basicColorUtil : BasicColorSetUtil = BasicColorSetUtil.getInstance();
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().RED));
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
