<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text>%game
% Generated Code Do Not Modify
% package org.allbinary.media.audio
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDGameSounds').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseSoundsFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('BaseSoundsFactory', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'soundInterfaceArray_pGDGameSounds'}, array:new(0, {default, undefined})),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'BaseSoundsFactory':'$init'(This),
    init_fields(This).


init(This) -&gt;
        Index = 0,
        List = 'BasicArrayListD':new(),
        (erlang:get({List, '$class'})):add(List, 'SelectSound':getInstance()),
        (erlang:get({List, '$class'})):add(List, 'ErrorSound':getInstance()),
</xsl:text><xsl:for-each select="layouts"><xsl:text>        Gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory = 'GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory':getInstance(),
        (erlang:get({List, '$class'})):addAllList(List, erlang:get({Gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory, soundList})),
        Gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory = 'GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory':getInstance(),
        (erlang:get({List, '$class'})):addAllList(List, erlang:get({Gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory, soundList})),
</xsl:text></xsl:for-each><xsl:text>        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({This, 'soundInterfaceArray_pGDGameSounds'}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index2) -&gt;
            OutFieldOld_N66329 = erlang:get({This, 'soundInterfaceArray_pGDGameSounds'}),
            erlang:put({This, 'soundInterfaceArray_pGDGameSounds'}, array:set(Index2, (erlang:get({List, '$class'})):get(List, Index2), erlang:get({This, 'soundInterfaceArray_pGDGameSounds'}))), allbinary_java:publish_array_update(OutFieldOld_N66329, erlang:get({This, 'soundInterfaceArray_pGDGameSounds'}))
        end, allbinary_java:seq(0, Size - 1)).

% throws Exception
getSoundInterfaceArray(This) -&gt;
        erlang:get({This, 'soundInterfaceArray_pGDGameSounds'}).

</xsl:text>
</xsl:template></xsl:stylesheet>
