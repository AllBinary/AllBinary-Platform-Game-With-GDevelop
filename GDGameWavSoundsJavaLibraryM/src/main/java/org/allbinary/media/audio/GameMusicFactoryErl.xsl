<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/><xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/><xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text>%game
% Generated Code Do Not Modify
% package org.allbinary.media.audio
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'logUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}, 'CommonStrings':getInstance()),
    erlang:put({This, soundList}, 'BasicArrayListD':new()),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        try
            (fun(Target_N66085) -&gt; (erlang:get({Target_N66085, '$class'})):putF(Target_N66085, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}), 'CONSTRUCTOR'})) end)(erlang:get({This, 'logUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66164) -&gt; (erlang:get({Target_N66164, '$class'})):put(Target_N66164, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, 'logUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory'}))
        end.

</xsl:text>
</xsl:template></xsl:stylesheet>
