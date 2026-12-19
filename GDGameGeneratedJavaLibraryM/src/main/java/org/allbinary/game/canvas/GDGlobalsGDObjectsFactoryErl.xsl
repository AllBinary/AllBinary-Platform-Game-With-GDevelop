<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.canvas.GDGameGlobals

-module('GDGlobalsGDObjectsFactory').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GDGlobalsGDObjectsFactory':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGDGlobalsGDObjectsFactory'}, 'StringUtil':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGDGlobalsGDObjectsFactory'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGDGlobalsGDObjectsFactory'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGDGlobalsGDObjectsFactory'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGDGlobalsGDObjectsFactory'}, 'GDExtensionGDNodes':getInstance()),
    ok.


getInstanceOrCreate() -&gt;
        erlang:get(allbinary_java:static_key('GDGlobalsGDObjectsFactory', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDGlobalsGDObjectsFactory', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        ok.

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
