<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.game.midlet
% import org.allbinary.game.GDGameMIDlet
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.util.ABHashtable

-module('GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable', undefined),
    allbinary_java:init_field(This, 'hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable', undefined),
    allbinary_java:init_field(This, 'startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable', undefined),
    ok.


new(DemoGameMidlet, Hashtable) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DemoGameMidlet, Hashtable),
    This.

'$init'(This, DemoGameMidlet, Hashtable) -&gt;
    init_fields(This),
        erlang:put({This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}, DemoGameMidlet),
        erlang:put({This, 'hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}, Hashtable),
        erlang:put({This, 'startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}, 'DemoGameMidletEvent':new(This, erlang:get({'DemoGameMidletStateFactory':getInstance(), 'START_GAME'}))).

run(This) -&gt;
        try
            (fun(Target_N66227) -&gt; (erlang:get({Target_N66227, '$class'})):putF(Target_N66227, erlang:get({erlang:get({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66294) -&gt; (erlang:get({Target_N66294, '$class'})):commandAction(Target_N66294, erlang:get({'MyCommandsFactory':getInstance(), 'SET_DISPLAYABLE'}), 'ProgressCanvasFactory':getInstance()) end)(erlang:get({This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'})),
            (fun(Target_N66360) -&gt; (erlang:get({Target_N66360, '$class'})):stopGameCanvasRunnableInterface(Target_N66360) end)(erlang:get({This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'})),
            (fun(Target_N66387) -&gt; (erlang:get({Target_N66387, '$class'})):setGameCanvasRunnableInterface(Target_N66387, (fun(Target_N66407) -&gt; (erlang:get({Target_N66407, '$class'})):createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface(Target_N66407) end)(erlang:get({This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}))) end)(erlang:get({This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'})),
            (fun(Target_N66436) -&gt; (erlang:get({Target_N66436, '$class'})):setLoadStateHashtable(Target_N66436, erlang:get({This, 'hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'})) end)((fun(Target_N66443) -&gt; (erlang:get({Target_N66443, '$class'})):getGameCanvasRunnableInterface(Target_N66443) end)(erlang:get({This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}))),
            (fun(Target_N66481) -&gt; (erlang:get({Target_N66481, '$class'})):startGameCanvasRunnableInterface(Target_N66481) end)(erlang:get({This, 'demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'})),
            (fun(Target_N66508) -&gt; (erlang:get({Target_N66508, '$class'})):fireEvent(Target_N66508, erlang:get({This, 'startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'})) end)('DemoGameMidletEventHandler':getInstance()),
            (fun(Target_N66550) -&gt; (erlang:get({Target_N66550, '$class'})):putF(Target_N66550, erlang:get({erlang:get({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66629) -&gt; (erlang:get({Target_N66629, '$class'})):put(Target_N66629, erlang:get({erlang:get({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable'}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
