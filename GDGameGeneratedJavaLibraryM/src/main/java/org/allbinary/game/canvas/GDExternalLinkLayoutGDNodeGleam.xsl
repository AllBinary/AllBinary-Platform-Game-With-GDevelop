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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD0Game0ExternalLinkLayoutGDNode

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game0ExternalLinkLayoutGDNode", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game0ExternalLinkLayoutGDNode", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game0ExternalLinkLayoutGDNode", "instance", jr.new("GD0Game0ExternalLinkLayoutGDNode", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game0ExternalLinkLayoutGDNode", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_106")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("106")]))
                Nil
            }
                False -&gt; Nil
            }
            let l__n_o_d_e__106 = jr.new_with("GD0Game0ExternalLinkLayoutGDNode$1", this, [], [jr.JInt(106)])
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_106"), l__n_o_d_e__106)
            jr.set_field(jr.get_field(this, "globals"), "LandscapeBasesGDNode", l__n_o_d_e__106)
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "END"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game0ExternalLinkLayoutGDNode",
        "org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0Game0ExternalLinkLayoutGDNode$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_106", jr.JStr("Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable="))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m4__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call(jr.get_field(jr.outer(this, 1), "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "EVENT_AS_STRING_106"), jr.JStr("LandscapeBases")), this, jr.get_field(jr.get_field(jr.outer(this, 1), "commonStrings"), "PROCESS")])
                    jr.call(jr.call_static("GD0GameExternal0CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal1CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal2CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal3CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal4CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal5CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal6CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal7CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal8CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal9CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal10CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal11CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal12CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal13CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal14CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal15CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal16CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal17CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal18CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal19CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal20CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal21CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal22CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal23CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal24CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal25CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal26CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal27CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal28CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal29CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal30CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal31CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal32CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal33CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal34CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal35CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal36CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal37CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal38CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal39CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal40CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal41CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal42CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal43CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal44CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal45CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal46CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal47CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal48CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal49CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal50CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal51CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal52CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal53CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal54CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal55CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal56CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal57CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal58CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal59CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal60CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal61CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal62CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal63CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal64CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal65CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal66CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal67CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal68CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal69CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal70CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal71CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal72CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal73CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal74CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal75CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal76CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal77CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal78CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal79CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal80CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal81CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal82CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal83CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal84CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal85CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal86CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal87CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal88CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal89CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal90CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal91CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal92CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal93CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal94CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal95CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal96CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal97CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal98CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal99CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal100CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal101CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal102CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal103CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal104CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal105CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal106CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal107CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal108CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal109CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal110CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal111CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal112CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal113CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal114CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal115CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal116CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal117CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal118CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal119CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal120CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal121CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal122CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal123CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal124CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal125CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal126CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal127CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal128CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal129CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal130CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal131CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal132CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal133CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal134CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal135CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal136CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal137CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal138CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal139CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal140CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal141CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal142CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal143CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal144CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal145CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal146CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal147CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal148CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal149CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal150CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal151CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal152CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal153CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal154CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal155CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal156CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal157CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal158CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal159CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal160CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal161CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal162CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal163CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal164CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal165CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal166CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal167CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal168CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal169CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal170CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal171CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal172CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal173CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal174CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal175CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal176CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal177CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal178CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal179CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal180CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal181CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal182CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal183CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal184CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal185CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal186CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal187CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal188CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal189CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal190CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal191CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal192CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal193CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal194CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal195CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal196CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal197CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal198CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal199CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal200CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal201CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal202CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal203CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal204CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal205CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal206CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal207CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal208CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal209CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal210CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal211CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal212CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal213CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal214CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal215CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
    jr.JBool(True)
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game0ExternalLinkLayoutGDNode$1",
        "org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode$1",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("EVENT_AS_STRING_106", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m4__process), 
            jr.Method("jinit_1", ["Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD0Game1ExternalLinkLayoutGDNode

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game1ExternalLinkLayoutGDNode", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game1ExternalLinkLayoutGDNode", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game1ExternalLinkLayoutGDNode", "instance", jr.new("GD0Game1ExternalLinkLayoutGDNode", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game1ExternalLinkLayoutGDNode", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_7074")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("7074")]))
                Nil
            }
                False -&gt; Nil
            }
            let l__n_o_d_e__7074 = jr.new_with("GD0Game1ExternalLinkLayoutGDNode$1", this, [], [jr.JInt(7074)])
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_7074"), l__n_o_d_e__7074)
            jr.set_field(jr.get_field(this, "globals"), "PortraitBasesGDNode", l__n_o_d_e__7074)
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "END"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game1ExternalLinkLayoutGDNode",
        "org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0Game1ExternalLinkLayoutGDNode$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_7074", jr.JStr("Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable="))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m4__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call(jr.get_field(jr.outer(this, 1), "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "EVENT_AS_STRING_7074"), jr.JStr("PortraitBases")), this, jr.get_field(jr.get_field(jr.outer(this, 1), "commonStrings"), "PROCESS")])
                    jr.call(jr.call_static("GD0GameExternal0CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal1CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal2CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal3CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal4CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal5CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal6CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal7CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal8CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal9CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal10CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal11CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal12CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal13CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal14CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal15CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal16CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal17CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal18CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal19CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal20CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal21CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal22CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal23CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal24CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal25CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal26CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal27CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal28CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal29CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal30CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal31CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal32CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal33CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal34CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal35CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal36CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal37CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal38CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal39CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal40CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal41CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal42CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal43CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal44CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal45CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal46CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal47CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal48CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal49CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal50CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal51CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal52CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal53CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal54CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal55CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal56CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal57CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal58CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal59CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal60CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal61CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal62CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal63CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal64CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal65CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal66CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal67CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal68CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal69CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal70CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal71CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal72CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal73CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal74CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal75CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal76CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal77CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal78CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal79CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal80CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal81CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal82CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal83CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal84CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal85CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal86CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal87CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal88CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal89CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal90CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal91CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal92CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal93CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal94CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal95CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal96CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal97CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal98CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal99CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal100CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal101CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal102CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal103CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal104CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal105CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal106CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal107CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal108CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal109CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal110CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal111CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal112CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal113CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal114CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal115CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal116CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal117CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal118CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal119CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal120CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal121CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal122CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal123CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal124CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal125CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal126CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal127CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal128CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal129CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal130CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal131CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal132CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal133CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal134CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal135CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal136CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal137CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal138CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal139CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal140CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal141CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal142CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal143CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal144CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal145CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal146CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal147CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal148CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal149CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal150CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal151CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal152CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal153CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal154CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal155CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal156CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal157CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal158CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal159CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal160CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal161CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal162CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal163CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal164CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal165CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal166CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal167CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal168CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal169CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal170CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal171CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal172CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal173CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal174CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal175CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal176CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal177CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal178CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal179CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal180CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal181CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal182CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal183CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal184CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal185CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal186CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal187CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal188CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal189CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal190CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal191CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal192CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal193CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal194CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal195CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal196CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal197CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal198CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal199CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal200CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal201CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal202CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal203CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal204CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal205CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal206CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal207CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal208CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal209CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal210CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal211CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                    jr.call(jr.call_static("GD0GameExternal212CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal213CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal214CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
                    jr.call(jr.call_static("GD0GameExternal215CreateInstance", "getInstance_0", []), "init_2", [jr.get_field(this, "imageResources"), jr.get_field(this, "resources")])
    jr.JBool(True)
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game1ExternalLinkLayoutGDNode$1",
        "org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode$1",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull), #("EVENT_AS_STRING_7074", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m4__process), 
            jr.Method("jinit_1", ["Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
