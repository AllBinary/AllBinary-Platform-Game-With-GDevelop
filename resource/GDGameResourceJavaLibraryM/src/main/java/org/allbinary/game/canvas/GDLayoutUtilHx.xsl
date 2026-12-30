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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutUtil</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0LayoutUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GD0LayoutUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GD0LayoutUtil;
    private static function get_instance() : GD0LayoutUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GD0LayoutUtil
    #else
    private static final instance : GD0LayoutUtil = new GD0LayoutUtil()
    #end
    ;
    public static function getInstance() : GD0LayoutUtil {
        return GD0LayoutUtil.instance;
    }

    public final scale : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
    public function new() {
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1LayoutUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GD1LayoutUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GD1LayoutUtil;
    private static function get_instance() : GD1LayoutUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GD1LayoutUtil
    #else
    private static final instance : GD1LayoutUtil = new GD1LayoutUtil()
    #end
    ;
    public static function getInstance() : GD1LayoutUtil {
        return GD1LayoutUtil.instance;
    }

    public final scale : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
    public function new() {
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
