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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.logic.NullUtil;
import org.allbinary.logic.system.SoftwareInformation;
import org.allbinary.logic.system.security.licensing.ClientInformation;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDGameSoftwareInfo {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_TEMP_HACK_CLIENT_INFORMATION = NullUtil.getInstance().NULL_OBJECT;
            jvalue_SINGLETON = new SoftwareInformation("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final USES_RIGHT_MOUSE_BUTTON : Bool = false;
    #if cpp
    private static var jvalue_TEMP_HACK_CLIENT_INFORMATION : Any;
    private static function get_TEMP_HACK_CLIENT_INFORMATION() : Any { ensureJavaStaticFields(); return jvalue_TEMP_HACK_CLIENT_INFORMATION; }
    private static function set_TEMP_HACK_CLIENT_INFORMATION(v : Any) : Any { ensureJavaStaticFields(); return jvalue_TEMP_HACK_CLIENT_INFORMATION = v; }
    public static var TEMP_HACK_CLIENT_INFORMATION(get, set) : Any
    #else
    public static var TEMP_HACK_CLIENT_INFORMATION : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function setTempClientInformation(clientInformation : ClientInformation) : Void {
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation;
    }

    #if cpp
    private static var jvalue_SINGLETON : SoftwareInformation;
    private static function get_SINGLETON() : SoftwareInformation { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : SoftwareInformation
    #else
    private static final SINGLETON : SoftwareInformation = new SoftwareInformation("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders")
    #end
    ;
    public static function getInstance() : SoftwareInformation {
        return GDGameSoftwareInfo.SINGLETON;
    }

    public function new() {
    }
}</xsl:text>
</xsl:template>
</xsl:stylesheet>
