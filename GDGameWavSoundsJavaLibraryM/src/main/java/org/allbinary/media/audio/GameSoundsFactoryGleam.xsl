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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0GameSoundsFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "soundList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0GameSoundsFactory", "instance", jr.new("GD0GameSoundsFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD0GameSoundsFactory", "instance")
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDLowrandomSound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDLaserretro004Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDBombLaserretro003Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDTwotone2Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDRetroExplosionShort07Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDRetroExplosionShort08Sound", "getInstance_0", [])])
            jr.call(jr.get_field(this, "soundList"), "add_1", [jr.call_static("GDRetroExplosionShort10Sound", "getInstance_0", [])])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0GameSoundsFactory",
        "org.allbinary.media.audio.GD0GameSoundsFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("soundList", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1GameSoundsFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "soundList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1GameSoundsFactory", "instance", jr.new("GD1GameSoundsFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD1GameSoundsFactory", "instance")
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1GameSoundsFactory",
        "org.allbinary.media.audio.GD1GameSoundsFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("soundList", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
