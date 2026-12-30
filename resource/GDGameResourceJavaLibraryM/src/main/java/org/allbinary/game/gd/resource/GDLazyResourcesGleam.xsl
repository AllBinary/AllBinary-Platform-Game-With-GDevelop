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
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDLazyResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "imageResourceWidthArray", jr.array_of("I", [jr.JInt(32), jr.JInt(5), jr.JInt(512), jr.JInt(512), jr.JInt(512), jr.JInt(2048), jr.JInt(64), jr.JInt(2048), jr.JInt(48), jr.JInt(8), jr.JInt(16), jr.JInt(48), jr.JInt(48), jr.JInt(48)]))
    jr.set_field(this, "imageResourceHeightArray", jr.array_of("I", [jr.JInt(32), jr.JInt(8), jr.JInt(512), jr.JInt(512), jr.JInt(512), jr.JInt(1365), jr.JInt(64), jr.JInt(1583), jr.JInt(48), jr.JInt(8), jr.JInt(16), jr.JInt(48), jr.JInt(48), jr.JInt(48)]))
    jr.set_field(this, "requiredResourcesBeforeLoadingArray", jr.array_of("L", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDLazyResources", "instance", jr.new("GDLazyResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDLazyResources", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDLazyResources",
        "org.allbinary.game.gd.resource.GDLazyResources",
        "Object",
        [],
        False,
        [#("gdResources", jr.JNull), #("imageResourceWidthArray", jr.JNull), #("imageResourceHeightArray", jr.JNull), #("requiredResourcesBeforeLoadingArray", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
