<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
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
% package org.allbinary.game
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.Displayable
% import org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas
% import org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnable
% import org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas
% import org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnable
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.game.canvas.GDGameInputMappingHelpPaintable
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.layer.GDGameLayerManager
% import org.allbinary.media.audio.GDGameSoundsFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameMode
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.midlet.LicenseCheckRunnableFactory
% import org.allbinary.game.midlet.LicensedDemoSetupFactory
% import org.allbinary.game.PlayerTypesFactory
% import org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory
% import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.midlet.LicenseLevelUtil
% import org.allbinary.game.midlet.LicenseLoadingTypeFactory
% import org.allbinary.game.midlet.SpecialDemoGameMidlet
% import org.allbinary.game.paint.help.HelpPaintable
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.score.NoHighScoresFactory
% import org.allbinary.game.score.HighScoresPaintable
% import org.allbinary.game.score.displayable.HighScoresCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.image.opengles.OpenGLESImageExclusionUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.ClientInformationFactory
% import org.allbinary.media.audio.AllBinaryMediaManagerShutdown
% import org.allbinary.media.audio.EarlySoundsFactory
% import org.allbinary.midlet.MidletStrings
% import org.allbinary.thread.PrimaryThreadPool
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.util.ABHashtable

-module('GDGameMIDlet').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialDemoGameMidlet']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialDemoGameMidlet', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'gameTickTimeDelayHelper_pGDGameMIDlet'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGDGameMIDlet'}, 'GameGlobalsFactory':getInstance()),
    ok.


new(ClientInformationFactory) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInformationFactory),
    This.

'$init'(This, ClientInformationFactory) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67150'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67150'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67150', groupNames}]] end,
        try
        'SpecialDemoGameMidlet':'$init'(This, ClientInformationFactory, erlang:get({'LicenseLoadingTypeFactory':getIntance(), 'OTHER'}), 'LicensedDemoSetupFactory':new(), 'LicenseCheckRunnableFactory':new()),
        init_fields(This),
        SIZE = 26,
        erlang:put({local, ?MODULE, 'N67150', groupNames}, array:new(SIZE, {default, undefined})),
        GROUP_ = "Group ",
        StringBuilder = 'StringMaker':new(),
        lists:foreach(fun(Index) -&gt;
            (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
            erlang:put({local, ?MODULE, 'N67150', groupNames}, array:set(Index, (fun(Target_N67488) -&gt; (erlang:get({Target_N67488, '$class'})):toString(Target_N67488) end)((fun(Target_N67495) -&gt; (erlang:get({Target_N67495, '$class'})):appendint(Target_N67495, Index) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, GROUP_))), erlang:get({local, ?MODULE, 'N67150', groupNames})))
        end, allbinary_java:seq(0, SIZE - 1)),
        begin erlang:erase({'$out_array', 'init', 2, 2}), erlang:put({'$out_array_taking', 'init', 2, 2}, true), OutArrayCall_N67613 = (fun(Target_N67613) -&gt; (erlang:get({Target_N67613, '$class'})):init(Target_N67613, SIZE, erlang:get({local, ?MODULE, 'N67150', groupNames})) end)('GroupFactory':getInstance()), erlang:erase({'$out_array_taking', 'init', 2, 2}), case erlang:erase({'$out_array', 'init', 2, 2}) of undefined -&gt; ok; OutArray_N67654 -&gt; erlang:put({local, ?MODULE, 'N67150', groupNames}, OutArray_N67654) end, OutArrayCall_N67613 end,
        (fun(Target_N67668) -&gt; (erlang:get({Target_N67668, '$class'})):init(Target_N67668, SIZE) end)('GroupLayerManagerListener':getInstance()),
        OpenGLESImageExclusionUtil = 'OpenGLESImageExclusionUtil':getInstance()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67150'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
getHelpPaintable(This) -&gt;
        'GDGameInputMappingHelpPaintable':getInstance().

% throws Exception
createDemoGameCanvasRunnableInterface(This) -&gt;
        (erlang:get({This, '$class'})):createGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This).

% throws Exception
createGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This) -&gt;
        'GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas':new(erlang:get({This, abeClientInformation}), This, (erlang:get({This, '$class'})):createGameLayerManager(This)).

% throws Exception
createGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This, AllBinaryGameLayerManager) -&gt;
        'GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas':new(erlang:get({This, abeClientInformation}), This, AllBinaryGameLayerManager).

% throws Exception
setGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This) -&gt;
        (fun(Target_N68143) -&gt; (erlang:get({Target_N68143, '$class'})):putF(Target_N68143, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "setGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas") end)(erlang:get({This, logUtil})),
        (fun(Target_N68195) -&gt; (erlang:get({Target_N68195, '$class'})):start(Target_N68195) end)('ProgressCanvasFactory':getInstance()),
        Hashtable = (erlang:get({This, '$class'})):getStartStateHashtable(This),
        (erlang:get({This, '$class'})):setStartStateHashtable(This, erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'})),
        (fun(Target_N68333) -&gt; (erlang:get({Target_N68333, '$class'})):runTask(Target_N68333, 'GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnable':new(This, Hashtable)) end)('PrimaryThreadPool':getInstance()).

% throws Exception
createGameCanvasRunnable(This, AllBinaryGameLayerManager) -&gt;
        (erlang:get({This, '$class'})):createGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This, AllBinaryGameLayerManager).

% throws Exception
createGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This) -&gt;
        'GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas':new(erlang:get({This, abeClientInformation}), This, (erlang:get({This, '$class'})):createGameLayerManager(This)).

% throws Exception
createGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This, AllBinaryGameLayerManager) -&gt;
        'GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas':new(erlang:get({This, abeClientInformation}), This, AllBinaryGameLayerManager).

% throws Exception
setGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This) -&gt;
        (fun(Target_N68729) -&gt; (erlang:get({Target_N68729, '$class'})):putF(Target_N68729, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "setGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas") end)(erlang:get({This, logUtil})),
        (fun(Target_N68781) -&gt; (erlang:get({Target_N68781, '$class'})):start(Target_N68781) end)('ProgressCanvasFactory':getInstance()),
        Hashtable = (erlang:get({This, '$class'})):getStartStateHashtable(This),
        (erlang:get({This, '$class'})):setStartStateHashtable(This, erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'})),
        (fun(Target_N68919) -&gt; (erlang:get({Target_N68919, '$class'})):runTask(Target_N68919, 'GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnable':new(This, Hashtable)) end)('PrimaryThreadPool':getInstance()).

% throws Exception
createHighScoresCanvas(This) -&gt;
        LayerManager = (erlang:get({This, '$class'})):createGameLayerManager(This),
        'HighScoresCanvas':new(This, LayerManager, (erlang:get({LayerManager, '$class'})):getGameInfo(LayerManager), 'HighScoresPaintable':new(), 'NoHighScoresFactory':getInstance(), 'HighScoresCanvasNoInputProcessorFactory':new()).

getHighestLevel(This) -&gt;
        'PreLogUtil':put("******************Demo Level Limited To: 6", This, "getMaxLevel"),
        (fun(Target_N69237) -&gt; (erlang:get({Target_N69237, '$class'})):getMaxLevel(Target_N69237, erlang:get(allbinary_java:static_key('GDGameLayerManager', 'MAX_LEVEL')), 6) end)('LicenseLevelUtil':getInstance()).

createGameLayerManager(This) -&gt;
        GameInfo = 'GameInfo':new(erlang:get({'GameTypeFactory':getInstance(), 'SINGLE_PLAYER'}), erlang:get(allbinary_java:static_key('GameMode', 'SERVER')), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), (erlang:get({This, '$class'})):getHighestLevel(This), 1),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        BackgroundBasicColor = erlang:get({BasicColorFactory, 'BLACK'}),
        ForegroundBasicColor = erlang:get({BasicColorFactory, 'WHITE'}),
        'GDGameLayerManager':new(BackgroundBasicColor, ForegroundBasicColor, GameInfo).

% throws Exception
mediaShutdown(This) -&gt;
        (fun(Target_N69687) -&gt; (erlang:get({Target_N69687, '$class'})):putF(Target_N69687, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "mediaShutdown - postStopGameCanvasRunnableInterface") end)(erlang:get({This, logUtil})),
        'AllBinaryMediaManagerShutdown':shutdown('EarlySoundsFactory':getInstance()),
        'AllBinaryMediaManagerShutdown':shutdown('GDGameSoundsFactory':getInstance()),
        (fun(Target_N69821) -&gt; (erlang:get({Target_N69821, '$class'})):putF(Target_N69821, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, "mediaShutdown - postStopGameCanvasRunnableInterface") end)(erlang:get({This, logUtil})).

setDisplay(This, NewDisplay) -&gt;
        erlang:put({erlang:get({This, 'gameGlobalsFactory_pGDGameMIDlet'}), newDisplaybleTime}, erlang:system_time(millisecond)),
        'SpecialDemoGameMidlet':setDisplay(This, NewDisplay).

% throws Exception
startGameCanvasRunnableInterface(This) -&gt;
        erlang:put({erlang:get({This, 'gameGlobalsFactory_pGDGameMIDlet'}), newCanvas}, true),
        'SpecialDemoGameMidlet':startGameCanvasRunnableInterface(This).

commandAction(This, Command, Displayable2) -&gt;
        try
            GdGameCommandFactory = 'GDGameCommandFactory':getInstance(),
            Displayable = (erlang:get({This, '$class'})):getCurrentDisplayable(This),
            case allbinary_java:instance_of(Displayable, 'RunnableCanvas') of
                true -&gt;
                RunnableCanvas = Displayable,
                (erlang:get({RunnableCanvas, '$class'})):end2(RunnableCanvas);
                false -&gt; ok
            end,
            case (erlang:get({Command, '$class'})):equals(Command, erlang:get({GdGameCommandFactory, '</xsl:text><xsl:value-of select="translate(layouts[1]/name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT'})) of
                true -&gt;
                case (fun(Target_N70618) -&gt; (erlang:get({Target_N70618, '$class'})):isTimeTNT(Target_N70618) end)(erlang:get({This, gameStartTimeHelper})) of
                    true -&gt;
                    (erlang:get({This, '$class'})):setGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This);
                    false -&gt;
                    (fun(Target_N70645) -&gt; (erlang:get({Target_N70645, '$class'})):putF(Target_N70645, "Starting Game Too Often", This, erlang:get({'MidletStrings':getInstance(), 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}))
                end;
                false -&gt;
                case (erlang:get({Command, '$class'})):equals(Command, erlang:get({GdGameCommandFactory, '</xsl:text><xsl:value-of select="translate(layouts[2]/name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT'})) of
                true -&gt;
                case (fun(Target_N70501) -&gt; (erlang:get({Target_N70501, '$class'})):isTimeTNT(Target_N70501) end)(erlang:get({This, gameStartTimeHelper})) of
                    true -&gt;
                    (erlang:get({This, '$class'})):setGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface(This);
                    false -&gt;
                    (fun(Target_N70528) -&gt; (erlang:get({Target_N70528, '$class'})):putF(Target_N70528, "Starting Game Too Often", This, erlang:get({'MidletStrings':getInstance(), 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}))
                end;
                false -&gt;
                'SpecialDemoGameMidlet':commandAction(This, Command, Displayable2)
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70742) -&gt; (erlang:get({Target_N70742, '$class'})):put(Target_N70742, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'MidletStrings':getInstance(), 'COMMAND_ACTION'}), E) end)(erlang:get({This, logUtil})),
            case (Command =/= erlang:get({'GameCommandsFactory':getInstance(), 'EXIT_COMMAND'})) of
                true -&gt;
                (erlang:get({This, '$class'})):exitProgress(This, false);
                false -&gt; ok
            end
        end.

</xsl:text>
</xsl:template></xsl:stylesheet>
