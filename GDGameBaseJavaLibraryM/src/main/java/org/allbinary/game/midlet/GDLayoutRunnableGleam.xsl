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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.midlet
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGamePhase1CanvasRunnable

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m7__run(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START_RUNNABLE"), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN")])
            jr.call(jr.get_field(this, "demoGameMidlet"), "commandAction_2", [jr.get_field(jr.call_static("MyCommandsFactory", "getInstance_0", []), "SET_DISPLAYABLE"), jr.call_static("ProgressCanvasFactory", "getInstance_0", [])])
            jr.call(jr.get_field(this, "demoGameMidlet"), "stopGameCanvasRunnableInterface_0", [])
            jr.call(jr.get_field(this, "demoGameMidlet"), "setGameCanvasRunnableInterface_1", [jr.call(jr.get_field(this, "demoGameMidlet"), "createGDGamePhase1CanvasRunnableInterface_0", [])])
            jr.call(jr.call(jr.get_field(this, "demoGameMidlet"), "getGameCanvasRunnableInterface_0", []), "setLoadStateHashtable_1", [jr.get_field(this, "hashtable")])
            jr.call(jr.get_field(this, "demoGameMidlet"), "startGameCanvasRunnableInterface_0", [])
            jr.call(jr.call_static("DemoGameMidletEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "startGameMidletEvent")])
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "END_RUNNABLE"), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_demo_game_midlet, l_hashtable] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "demoGameMidlet", l_demo_game_midlet)
        jr.set_field(this, "hashtable", l_hashtable)
        jr.set_field(this, "startGameMidletEvent", jr.new("DemoGameMidletEvent", [this, jr.get_field(jr.call_static("DemoGameMidletStateFactory", "getInstance_0", []), "START_GAME")]))
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGamePhase1CanvasRunnable",
        "org.allbinary.game.midlet.GDGamePhase1CanvasRunnable",
        "Object",
        ["Runnable"],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("demoGameMidlet", jr.JNull), #("hashtable", jr.JNull), #("startGameMidletEvent", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c1_m7__run), 
            jr.Method("jinit_2", ["DemoGameMidlet", "ABHashtable"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.midlet
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGameTitleCanvasRunnable

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m7__run(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START_RUNNABLE"), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN")])
            jr.call(jr.get_field(this, "demoGameMidlet"), "commandAction_2", [jr.get_field(jr.call_static("MyCommandsFactory", "getInstance_0", []), "SET_DISPLAYABLE"), jr.call_static("ProgressCanvasFactory", "getInstance_0", [])])
            jr.call(jr.get_field(this, "demoGameMidlet"), "stopGameCanvasRunnableInterface_0", [])
            jr.call(jr.get_field(this, "demoGameMidlet"), "setGameCanvasRunnableInterface_1", [jr.call(jr.get_field(this, "demoGameMidlet"), "createGDGameTitleCanvasRunnableInterface_0", [])])
            jr.call(jr.call(jr.get_field(this, "demoGameMidlet"), "getGameCanvasRunnableInterface_0", []), "setLoadStateHashtable_1", [jr.get_field(this, "hashtable")])
            jr.call(jr.get_field(this, "demoGameMidlet"), "startGameCanvasRunnableInterface_0", [])
            jr.call(jr.call_static("DemoGameMidletEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "startGameMidletEvent")])
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "END_RUNNABLE"), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_demo_game_midlet, l_hashtable] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "demoGameMidlet", l_demo_game_midlet)
        jr.set_field(this, "hashtable", l_hashtable)
        jr.set_field(this, "startGameMidletEvent", jr.new("DemoGameMidletEvent", [this, jr.get_field(jr.call_static("DemoGameMidletStateFactory", "getInstance_0", []), "START_GAME")]))
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameTitleCanvasRunnable",
        "org.allbinary.game.midlet.GDGameTitleCanvasRunnable",
        "Object",
        ["Runnable"],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("demoGameMidlet", jr.JNull), #("hashtable", jr.JNull), #("startGameMidletEvent", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c1_m7__run), 
            jr.Method("jinit_2", ["DemoGameMidlet", "ABHashtable"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
