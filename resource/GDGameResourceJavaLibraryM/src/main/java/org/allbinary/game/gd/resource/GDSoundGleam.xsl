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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDBombLaserretro003Sound

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDBombLaserretro003Sound", "soundInterface", jr.new("GDBombLaserretro003Sound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDBombLaserretro003Sound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDBombLaserretro003Sound",
        "org.allbinary.game.gd.resource.GDBombLaserretro003Sound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDLaserretro004Sound

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDLaserretro004Sound", "soundInterface", jr.new("GDLaserretro004Sound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDLaserretro004Sound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDLaserretro004Sound",
        "org.allbinary.game.gd.resource.GDLaserretro004Sound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDLowrandomSound

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDLowrandomSound", "soundInterface", jr.new("GDLowrandomSound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDLowrandomSound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDLowrandomSound",
        "org.allbinary.game.gd.resource.GDLowrandomSound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDRetroExplosionShort07Sound

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDRetroExplosionShort07Sound", "soundInterface", jr.new("GDRetroExplosionShort07Sound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDRetroExplosionShort07Sound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDRetroExplosionShort07Sound",
        "org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDRetroExplosionShort08Sound

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDRetroExplosionShort08Sound", "soundInterface", jr.new("GDRetroExplosionShort08Sound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDRetroExplosionShort08Sound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDRetroExplosionShort08Sound",
        "org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDRetroExplosionShort10Sound

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDRetroExplosionShort10Sound", "soundInterface", jr.new("GDRetroExplosionShort10Sound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDRetroExplosionShort10Sound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDRetroExplosionShort10Sound",
        "org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDTwotone2Sound

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDTwotone2Sound", "soundInterface", jr.new("GDTwotone2Sound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDTwotone2Sound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDTwotone2Sound",
        "org.allbinary.game.gd.resource.GDTwotone2Sound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
