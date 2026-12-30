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
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGameSoftwareInfo

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.set_static("GDGameSoftwareInfo", "SINGLETON", jr.new("SoftwareInformation", [jr.JStr("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame"), jr.JStr("1.2.0"), jr.JStr("invaders")]))
    jr.JNull
}

fn c1_m3__settempclientinformation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_client_information] = jargs
        jr.set_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION", l_client_information)
    jr.JNull
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDGameSoftwareInfo", "SINGLETON")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameSoftwareInfo",
        "org.allbinary.game.canvas.GDGameSoftwareInfo",
        "Object",
        [],
        False,
        [],
        [#("USES_RIGHT_MOUSE_BUTTON", jr.JBool(False)), #("TEMP_HACK_CLIENT_INFORMATION", jr.JNull), #("SINGLETON", jr.JNull)],
        [
            jr.Method("setTempClientInformation_1", ["ClientInformation"], True, c1_m3__settempclientinformation), 
            jr.Method("getInstance_0", [], True, c1_m5__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
