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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGameMIDlet

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m4__gethelppaintable(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.call_static("GDGameInputMappingHelpPaintable", "getInstance_0", [])
}

fn c1_m5__createdemogamecanvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.call(this, "createGDGamePhase1CanvasRunnableInterface_0", [])
}

fn c1_m6__creategdgamephase1canvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.new("GDGamePhase1Canvas", [jr.get_inherited(this, "GDGameMIDlet", "abeClientInformation"), this, jr.call(this, "createGameLayerManager_0", [])])
}

fn c1_m7__creategdgamephase1canvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
    jr.new("GDGamePhase1Canvas", [jr.get_inherited(this, "GDGameMIDlet", "abeClientInformation"), this, l_all_binary_game_layer_manager])
}

fn c1_m8__setgdgamephase1canvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(jr.get_inherited(this, "GDGameMIDlet", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameMIDlet", "commonStrings"), "START"), this, jr.JStr("setGDGamePhase1Canvas")])
        jr.call(jr.call_static("ProgressCanvasFactory", "getInstance_0", []), "start_0", [])
        let l_hashtable = jr.call_inherited(this, "GDGameMIDlet", "getStartStateHashtable_0", [])
        jr.call_inherited(this, "GDGameMIDlet", "setStartStateHashtable_1", [jr.get_field(jr.call_static("StdUtil", "getInstance_0", []), "NULL_TABLE")])
        jr.call(jr.call_static("PrimaryThreadPool", "getInstance_0", []), "runTask_1", [jr.new("GDGamePhase1CanvasRunnable", [this, l_hashtable])])
    jr.JNull
}

fn c1_m9__creategamecanvasrunnable(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
    jr.call(this, "createGDGameTitleCanvasRunnableInterface_1", [l_all_binary_game_layer_manager])
}

fn c1_m10__creategdgametitlecanvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.new("GDGameTitleCanvas", [jr.get_inherited(this, "GDGameMIDlet", "abeClientInformation"), this, jr.call(this, "createGameLayerManager_0", [])])
}

fn c1_m11__creategdgametitlecanvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
    jr.new("GDGameTitleCanvas", [jr.get_inherited(this, "GDGameMIDlet", "abeClientInformation"), this, l_all_binary_game_layer_manager])
}

fn c1_m12__setgdgametitlecanvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(jr.get_inherited(this, "GDGameMIDlet", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameMIDlet", "commonStrings"), "START"), this, jr.JStr("setGDGameTitleCanvas")])
        jr.call(jr.call_static("ProgressCanvasFactory", "getInstance_0", []), "start_0", [])
        let l_hashtable = jr.call_inherited(this, "GDGameMIDlet", "getStartStateHashtable_0", [])
        jr.call_inherited(this, "GDGameMIDlet", "setStartStateHashtable_1", [jr.get_field(jr.call_static("StdUtil", "getInstance_0", []), "NULL_TABLE")])
        jr.call(jr.call_static("PrimaryThreadPool", "getInstance_0", []), "runTask_1", [jr.new("GDGameTitleCanvasRunnable", [this, l_hashtable])])
    jr.JNull
}

fn c1_m13__createhighscorescanvas(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_layer_manager = jr.call(this, "createGameLayerManager_0", [])
    jr.new("HighScoresCanvas", [this, l_layer_manager, jr.call(l_layer_manager, "getGameInfo_0", []), jr.new("HighScoresPaintable", []), jr.call_static("NoHighScoresFactory", "getInstance_0", []), jr.new("HighScoresCanvasNoInputProcessorFactory", [])])
}

fn c1_m14__gethighestlevel(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call_static("PreLogUtil", "put_3", [jr.JStr("******************Demo Level Limited To: 6"), this, jr.JStr("getMaxLevel")])
    jr.as_i(jr.call(jr.call_static("LicenseLevelUtil", "getInstance_0", []), "getMaxLevel_2", [jr.get_static("GDGameLayerManager", "MAX_LEVEL"), jr.JInt(6)]))
}

fn c1_m15__creategamelayermanager(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_game_info = jr.new("GameInfo", [jr.get_field(jr.call_static("GameTypeFactory", "getInstance_0", []), "SINGLE_PLAYER"), jr.get_static("GameMode", "SERVER"), jr.get_field(jr.call_static("PlayerTypesFactory", "getInstance_0", []), "PLAYER_TYPE_ONE"), jr.call(this, "getHighestLevel_0", []), jr.JInt(1)])
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        let l_background_basic_color = jr.get_field(l_basic_color_factory, "BLACK")
        let l_foreground_basic_color = jr.get_field(l_basic_color_factory, "WHITE")
    jr.new("GDGameLayerManager", [l_background_basic_color, l_foreground_basic_color, l_game_info])
}

fn c1_m16__mediashutdown(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(jr.get_inherited(this, "GDGameMIDlet", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameMIDlet", "commonStrings"), "START"), this, jr.JStr("mediaShutdown - postStopGameCanvasRunnableInterface")])
        jr.call_static("AllBinaryMediaManagerShutdown", "shutdown_1", [jr.call_static("EarlySoundsFactory", "getInstance_0", [])])
        jr.call_static("AllBinaryMediaManagerShutdown", "shutdown_1", [jr.call_static("GDGameSoundsFactory", "getInstance_0", [])])
        jr.call(jr.get_inherited(this, "GDGameMIDlet", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameMIDlet", "commonStrings"), "END"), this, jr.JStr("mediaShutdown - postStopGameCanvasRunnableInterface")])
    jr.JNull
}

fn c1_m17__setdisplay(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_new_display] = jargs
        jr.set_field(jr.get_field(this, "gameGlobalsFactory"), "newDisplaybleTime", jr.call_static("System", "currentTimeMillis_0", []))
        jr.call_super("SpecialDemoGameMidlet", this, "setDisplay_1", [l_new_display])
    jr.JNull
}

fn c1_m18__startgamecanvasrunnableinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.set_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas", jr.JBool(True))
        jr.call_super("SpecialDemoGameMidlet", this, "startGameCanvasRunnableInterface_0", [])
    jr.JNull
}

fn c1_m19__commandaction(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_command, l_displayable2] = jargs
        jr.try_catch(fn() {
            let l_gd_game_command_factory = jr.call_static("GDGameCommandFactory", "getInstance_0", [])
            let l_displayable = jr.call_inherited(this, "GDGameMIDlet", "getCurrentDisplayable_0", [])
            case jr.truth(jr.instance_of(l_displayable, "RunnableCanvas")) {
                True -&gt; {
                let l_runnable_canvas = l_displayable
                jr.call(l_runnable_canvas, "end2_0", [])
                Nil
            }
                False -&gt; Nil
            }
            case jr.truth(jr.call(l_command, "equals_1", [jr.get_field(l_gd_game_command_factory, "PHASE1_GD_LAYOUT")])) {
                True -&gt; {
                case jr.truth(jr.call(jr.get_inherited(this, "GDGameMIDlet", "gameStartTimeHelper"), "isTimeTNT_0", [])) {
                    True -&gt; {
                    jr.call(this, "setGDGamePhase1CanvasRunnableInterface_0", [])
                    Nil
                }
                    False -&gt; {
                    jr.call(jr.get_inherited(this, "GDGameMIDlet", "logUtil"), "putF_3", [jr.JStr("Starting Game Too Often"), this, jr.get_field(jr.call_static("MidletStrings", "getInstance_0", []), "COMMAND_ACTION")])
                    Nil
                }
                }
                Nil
            }
                False -&gt; case jr.truth(jr.call(l_command, "equals_1", [jr.get_field(l_gd_game_command_factory, "TITLE_GD_LAYOUT")])) {
                True -&gt; {
                case jr.truth(jr.call(jr.get_inherited(this, "GDGameMIDlet", "gameStartTimeHelper"), "isTimeTNT_0", [])) {
                    True -&gt; {
                    jr.call(this, "setGDGameTitleCanvasRunnableInterface_0", [])
                    Nil
                }
                    False -&gt; {
                    jr.call(jr.get_inherited(this, "GDGameMIDlet", "logUtil"), "putF_3", [jr.JStr("Starting Game Too Often"), this, jr.get_field(jr.call_static("MidletStrings", "getInstance_0", []), "COMMAND_ACTION")])
                    Nil
                }
                }
                Nil
            }
                False -&gt; {
                jr.call_super("SpecialDemoGameMidlet", this, "commandAction_2", [l_command, l_displayable2])
                Nil
            }
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameMIDlet", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameMIDlet", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("MidletStrings", "getInstance_0", []), "COMMAND_ACTION"), l_e])
            case jr.truth(jr.ne(l_command, jr.get_field(jr.call_static("GameCommandsFactory", "getInstance_0", []), "EXIT_COMMAND"))) {
                True -&gt; {
                jr.call_inherited(this, "GDGameMIDlet", "exitProgress_1", [jr.JBool(False)])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_client_information_factory] = jargs
        jr.super_init("SpecialDemoGameMidlet", this, [l_client_information_factory, jr.get_field(jr.call_static("LicenseLoadingTypeFactory", "getIntance_0", []), "OTHER"), jr.new("LicensedDemoSetupFactory", []), jr.new("LicenseCheckRunnableFactory", [])])
        c1_jfields(this)
        let l__s_i_z_e = jr.as_i(jr.JInt(26))
        let l_group_names = jr.new_array("L", 1, [l__s_i_z_e])
        let l__g_r_o_u_p__ = jr.JStr("Group ")
        let l_string_builder = jr.new("StringMaker", [])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l__s_i_z_e) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_string_builder, "delete_2", [jr.JInt(0), jr.call(l_string_builder, "length_0", [])])
            jr.aset(l_group_names, jr.get(l_index), jr.call(jr.call(jr.call(l_string_builder, "append_1", [l__g_r_o_u_p__]), "appendint_1", [jr.get(l_index)]), "toString_0", []))
            Nil
        })
            Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        }
        jr.call(jr.call_static("GroupFactory", "getInstance_0", []), "init_2", [jr.to_s(l__s_i_z_e), l_group_names])
        jr.call(jr.call_static("GroupLayerManagerListener", "getInstance_0", []), "init_1", [l__s_i_z_e])
        let l_open_g_l_e_s_image_exclusion_util = jr.call_static("OpenGLESImageExclusionUtil", "getInstance_0", [])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameMIDlet",
        "org.allbinary.game.GDGameMIDlet",
        "SpecialDemoGameMidlet",
        [],
        False,
        [#("gameTickTimeDelayHelper", jr.JNull), #("gameGlobalsFactory", jr.JNull)],
        [],
        [
            jr.Method("getHelpPaintable_0", [], False, c1_m4__gethelppaintable), 
            jr.Method("createDemoGameCanvasRunnableInterface_0", [], False, c1_m5__createdemogamecanvasrunnableinterface), 
            jr.Method("createGDGamePhase1CanvasRunnableInterface_0", [], False, c1_m6__creategdgamephase1canvasrunnableinterface), 
            jr.Method("createGDGamePhase1CanvasRunnableInterface_1", ["AllBinaryGameLayerManager"], False, c1_m7__creategdgamephase1canvasrunnableinterface), 
            jr.Method("setGDGamePhase1CanvasRunnableInterface_0", [], False, c1_m8__setgdgamephase1canvasrunnableinterface), 
            jr.Method("createGameCanvasRunnable_1", ["AllBinaryGameLayerManager"], False, c1_m9__creategamecanvasrunnable), 
            jr.Method("createGDGameTitleCanvasRunnableInterface_0", [], False, c1_m10__creategdgametitlecanvasrunnableinterface), 
            jr.Method("createGDGameTitleCanvasRunnableInterface_1", ["AllBinaryGameLayerManager"], False, c1_m11__creategdgametitlecanvasrunnableinterface), 
            jr.Method("setGDGameTitleCanvasRunnableInterface_0", [], False, c1_m12__setgdgametitlecanvasrunnableinterface), 
            jr.Method("createHighScoresCanvas_0", [], False, c1_m13__createhighscorescanvas), 
            jr.Method("getHighestLevel_0", [], False, c1_m14__gethighestlevel), 
            jr.Method("createGameLayerManager_0", [], False, c1_m15__creategamelayermanager), 
            jr.Method("mediaShutdown_0", [], False, c1_m16__mediashutdown), 
            jr.Method("setDisplay_1", ["Displayable"], False, c1_m17__setdisplay), 
            jr.Method("startGameCanvasRunnableInterface_0", [], False, c1_m18__startgamecanvasrunnableinterface), 
            jr.Method("commandAction_2", ["Command", "Displayable"], False, c1_m19__commandaction), 
            jr.Method("jinit_1", ["ClientInformationFactory"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
