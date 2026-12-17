% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import org.allbinary.animation.Animation
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.PlayerInput
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDGameInputProcessor').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'gameInputStrings_pGDGameInputProcessor'}, 'GameInputStrings':getInstance()),
    erlang:put({This, 'gameKeyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    erlang:put({This, 'removalGameKeyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    erlang:put({This, 'keyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    erlang:put({This, 'removalKeyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    erlang:put({This, 'playerGameInput_pGDGameInputProcessor'}, 'PlayerInput':new(erlang:get({This, 'keyEventList_pGDGameInputProcessor'}), erlang:get({This, 'removalKeyEventList_pGDGameInputProcessor'}), erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'}), erlang:get({This, 'removalGameKeyEventList_pGDGameInputProcessor'}), 0)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
process(This, AllbinaryLayerManager, SpecialAnimation) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66287'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66287'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66287', gameKeyEvent}, {local, ?MODULE, 'N66287', keyAsInteger}]] end,
        try
        try
        case (SpecialAnimation =:= 'SpecialAnimation':getInstance()) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Globals = (erlang:get({(SpecialAnimation), '$class'})):getGlobals((SpecialAnimation)),
        erlang:put({local, ?MODULE, 'N66287', gameKeyEvent}, undefined),
        Size = (fun(Target_N66462) -> (erlang:get({Target_N66462, '$class'})):size(Target_N66462) end)(erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66287', gameKeyEvent}, (fun(Target_N66519) -> (erlang:get({Target_N66519, '$class'})):get(Target_N66519, Index) end)(erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N66563) -> (erlang:get({Target_N66563, '$class'})):processEvent(Target_N66563, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N66287', gameKeyEvent})) end)(array:get((fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):getKey(Target_N66573) end)(erlang:get({local, ?MODULE, 'N66287', gameKeyEvent})), erlang:get({Globals, inputProcessorArray})))
        end, allbinary_java:seq(0, Size - 1)),
        Size2 = (fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):size(Target_N66719) end)(erlang:get({This, 'removalGameKeyEventList_pGDGameInputProcessor'})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66287', gameKeyEvent}, (fun(Target_N66776) -> (erlang:get({Target_N66776, '$class'})):get(Target_N66776, Index) end)(erlang:get({This, 'removalGameKeyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):processReleasedEvent(Target_N66820, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N66287', gameKeyEvent})) end)(array:get((fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):getKey(Target_N66830) end)(erlang:get({local, ?MODULE, 'N66287', gameKeyEvent})), erlang:get({Globals, inputProcessorArray})))
        end, allbinary_java:seq(0, Size2 - 1)),
        erlang:put({local, ?MODULE, 'N66287', keyAsInteger}, undefined),
        Size3 = (fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):size(Target_N67003) end)(erlang:get({This, 'keyEventList_pGDGameInputProcessor'})),
        case (Size3 > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66287', keyAsInteger}, (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):get(Target_N67077, 0) end)(erlang:get({This, 'keyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N67117) -> (erlang:get({Target_N67117, '$class'})):process(Target_N67117, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N66287', keyAsInteger})) end)(array:get(0, erlang:get({Globals, anyKeyProcessorArray})));
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66287', keyAsInteger}, (fun(Target_N67198) -> (erlang:get({Target_N67198, '$class'})):get(Target_N67198, Index) end)(erlang:get({This, 'keyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N67242) -> (erlang:get({Target_N67242, '$class'})):process(Target_N67242, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N66287', keyAsInteger})) end)(array:get((fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):intValue(Target_N67252) end)(erlang:get({local, ?MODULE, 'N66287', keyAsInteger})), erlang:get({Globals, unmappedInputProcessorArray})))
        end, allbinary_java:seq(0, Size3 - 1)),
        Size4 = (fun(Target_N67398) -> (erlang:get({Target_N67398, '$class'})):size(Target_N67398) end)(erlang:get({This, 'removalKeyEventList_pGDGameInputProcessor'})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66287', keyAsInteger}, (fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):get(Target_N67455, Index) end)(erlang:get({This, 'removalKeyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N67499) -> (erlang:get({Target_N67499, '$class'})):processReleased(Target_N67499, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N66287', keyAsInteger})) end)(array:get((fun(Target_N67509) -> (erlang:get({Target_N67509, '$class'})):intValue(Target_N67509) end)(erlang:get({local, ?MODULE, 'N66287', keyAsInteger})), erlang:get({Globals, unmappedInputProcessorArray})))
        end, allbinary_java:seq(0, Size4 - 1)),
        (erlang:get({This, '$class'})):processInput(This, AllbinaryLayerManager)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66287'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processInput(This, AllbinaryLayerManager) ->
        try
            (fun(Target_N67761) -> (erlang:get({Target_N67761, '$class'})):update(Target_N67761) end)(erlang:get({This, 'playerGameInput_pGDGameInputProcessor'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67846) -> (erlang:get({Target_N67846, '$class'})):putF(Target_N67846, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'gameInputStrings_pGDGameInputProcessor'}), 'PROCESS_INPUT'})) end)(erlang:get({This, logUtil}))
        end.

getPlayerGameInput(This) ->
        erlang:get({This, 'playerGameInput_pGDGameInputProcessor'}).

getGameKeyEventList(This) ->
        erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'}).

