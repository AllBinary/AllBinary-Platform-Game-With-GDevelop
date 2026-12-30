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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;


#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDLazyResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDLazyResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDLazyResources;
    private static function get_instance() : GDLazyResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDLazyResources
    #else
    private static final instance : GDLazyResources = new GDLazyResources()
    #end
    ;
    public static function getInstance() : GDLazyResources {
        return GDLazyResources.instance;
    }

    public final gdResources : GDResources = GDResources.getInstance();
    public final imageResourceWidthArray : haxe.ds.Vector&lt;Int&gt; = haxe.ds.Vector.fromArrayCopy(([32, 5, 512, 512, 512, 2048, 64, 2048, 48, 8, 16, 48, 48, 48] : Array&lt;Int&gt;));
    public final imageResourceHeightArray : haxe.ds.Vector&lt;Int&gt; = haxe.ds.Vector.fromArrayCopy(([32, 8, 512, 512, 512, 1365, 64, 1583, 48, 8, 16, 48, 48, 48] : Array&lt;Int&gt;));
    public final requiredResourcesBeforeLoadingArray : haxe.ds.Vector&lt;String&gt; = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
    public function new() {
    }
}</xsl:text>
</xsl:template>
</xsl:stylesheet>
