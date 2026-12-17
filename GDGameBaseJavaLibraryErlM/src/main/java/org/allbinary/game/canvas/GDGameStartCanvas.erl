%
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
% package org.allbinary.game.canvas
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.canvas.GDGameMenuPaintable
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.game.init.GDGameStaticInitializerFactory
% import org.allbinary.game.layer.GDGameLayerManager
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameMode
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.PlayerTypesFactory
% import org.allbinary.game.configuration.GameSpeed
% import org.allbinary.game.displayable.canvas.DemoCanvas
% import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.paint.ColorFillPaintableFactory
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.form.FormPaintable
% import org.allbinary.graphics.paint.NullInitUpdatePaintable
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('GDGameStartCanvas').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['DemoCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DemoCanvas', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'WAIT_pGDGameStartCanvas'}, (((((fun(Target_N66282) -> (erlang:get({Target_N66282, '$class'})):getDelay(Target_N66282) end)('GameSpeed':getInstance()) * 3)) bsr 1))),
    ok.


new(AbeClientInformation, CommandListener) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, CommandListener),
    This.

'$init'(This, AbeClientInformation, CommandListener) ->
        'DemoCanvas':'$init'(This, AbeClientInformation, CommandListener, 'BasicHighScoresFactory':new(AbeClientInformation, 'GDGameSoftwareInfo':getInstance()), 'NullPaintable':getInstance(), 'NullInitUpdatePaintable':getInstance(), 'GDGameStaticInitializerFactory':new(), false),
        init_fields(This),
        (erlang:get({This, '$class'})):setWait(This, erlang:get({This, 'WAIT_pGDGameStartCanvas'})),
        'GD0SpecialAnimation':getInstance(This, 'AllBinaryGameLayerManager':getNullInstance()).

% throws Exception
initPostPaint(This) ->
        (erlang:get({This, '$class'})):setBasicGameDemoPaintable(This, 'GDGameMenuPaintable':new('FormPaintable':new((erlang:get({This, '$class'})):getMenuForm(This)))),
        (erlang:get({This, '$class'})):setSpecialAnimationInterface(This, 'GD0SpecialAnimation':getInstance()),
        (erlang:get({This, '$class'})):setDefaultPaintableInterface(This, (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):getInstance(Target_N66711, erlang:get({'BasicColorFactory':getInstance(), 'RED'}), false) end)('ColorFillPaintableFactory':getInstance())).

getNextRandom(This) ->
        'PreLogUtil':put("******************Demo Next Random Is Always 1", This, "getNextRandom"),
        1.

% throws Exception
createGameLayerManager(This, RandomValue) when is_integer(RandomValue) ->
        GameInfo = 'GameInfo':new(erlang:get({'GameTypeFactory':getInstance(), 'BOT'}), erlang:get(allbinary_java:static_key('GameMode', 'SERVER')), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), erlang:get(allbinary_java:static_key('GDGameLayerManager', 'MAX_LEVEL')), RandomValue),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        'GDGameLayerManager':new(erlang:get({BasicColorFactory, 'NULL_COLOR'}), erlang:get({BasicColorFactory, 'NULL_COLOR'}), GameInfo);
createGameLayerManager(This, Argument1) ->
    'DemoCanvas':createGameLayerManager(This, Argument1).

% throws Exception
createRunnable(This, RandomValue) when is_integer(RandomValue) ->
        'GDGameGameCanvas':new(erlang:get({This, abeClientInformation}), erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER')), (erlang:get({This, '$class'})):createGameLayerManager(This, (erlang:get({This, '$class'})):getNextRandom(This)));
createRunnable(This, Argument1) ->
    'DemoCanvas':createRunnable(This, Argument1).

