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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGameSounds

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "soundInterfaceArray", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_index = jr.as_i(jr.JInt(0))
        let l_list = jr.new("BasicArrayListD", [])
        jr.call(l_list, "add_1", [jr.call_static("SelectSound", "getInstance_0", [])])
        jr.call(l_list, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
        let l_gd0_game_music_factory = jr.call_static("GD0GameMusicFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd0_game_music_factory, "soundList")])
        let l_gd0_game_sounds_factory = jr.call_static("GD0GameSoundsFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd0_game_sounds_factory, "soundList")])
        let l_gd1_game_music_factory = jr.call_static("GD1GameMusicFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd1_game_music_factory, "soundList")])
        let l_gd1_game_sounds_factory = jr.call_static("GD1GameSoundsFactory", "getInstance_0", [])
        jr.call(l_list, "addAllList_1", [jr.get_field(l_gd1_game_sounds_factory, "soundList")])
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        jr.set_field(this, "soundInterfaceArray", jr.new_array("L", 1, [l_size]))
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_field(this, "soundInterfaceArray"), jr.get(l_index2), jr.call(l_list, "get_1", [jr.get(l_index2)]))
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m3__getsoundinterfacearray(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_field(this, "soundInterfaceArray")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("BaseSoundsFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameSounds",
        "org.allbinary.media.audio.GDGameSounds",
        "BaseSoundsFactory",
        [],
        False,
        [#("soundInterfaceArray", jr.JNull)],
        [],
        [
            jr.Method("init_0", [], False, c1_m2__init), 
            jr.Method("getSoundInterfaceArray_0", [], False, c1_m3__getsoundinterfacearray), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
