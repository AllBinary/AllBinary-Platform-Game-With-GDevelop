<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/><xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/><xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text></xsl:text><xsl:variable name="used" select="$scene//actions[type/value='PlaySound' or type/value='PlaySoundCanal' or type/value='PreloadSound' or type/value='PlaySoundOnChannel']/parameters"/><xsl:text>%game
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
% import org.allbinary.game.gd.resource.GDLowrandomSound
% import org.allbinary.game.gd.resource.GDLaserretro004Sound
% import org.allbinary.game.gd.resource.GDBombLaserretro003Sound
% import org.allbinary.game.gd.resource.GDTwotone2Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'logUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}, 'CommonStrings':getInstance()),
    erlang:put({This, soundList}, 'BasicArrayListD':new()),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        try
            (fun(Target_N66358) -&gt; (erlang:get({Target_N66358, '$class'})):putF(Target_N66358, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}), 'CONSTRUCTOR'})) end)(erlang:get({This, 'logUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}))</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>,
            (fun(Target_N66425) -&gt; (erlang:get({Target_N66425, '$class'})):add(Target_N66425, 'GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound':getInstance()) end)(erlang:get({This, soundList}))</xsl:text></xsl:if></xsl:for-each><xsl:text>
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66759) -&gt; (erlang:get({Target_N66759, '$class'})):put(Target_N66759, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, 'logUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory'}))
        end.

</xsl:text>
</xsl:template></xsl:stylesheet>
