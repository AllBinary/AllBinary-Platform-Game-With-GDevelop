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
% package org.allbinary.game.input
% import org.allbinary.game.input.event.DownKeyEventListenerInterface
% import org.allbinary.game.input.event.UpKeyEventListenerInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList

-module('PlayerInput').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DownKeyEventListenerInterface
% implements UpKeyEventListenerInterface
-allbinary_super(['PlayerGameInput']).
-allbinary_implements(['DownKeyEventListenerInterface', 'UpKeyEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'keyEventList_pPlayerInput', undefined),
    allbinary_java:init_field(This, 'removalKeyEventList_pPlayerInput', undefined),
    ok.


new(KeyEventList, RemovalKeyEventList, GameKeyEventList, RemovalGameKeyEventList, PlayerInputId) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, KeyEventList, RemovalKeyEventList, GameKeyEventList, RemovalGameKeyEventList, PlayerInputId),
    This.

'$init'(This, KeyEventList, RemovalKeyEventList, GameKeyEventList, RemovalGameKeyEventList, PlayerInputId) when is_integer(PlayerInputId) ->
        'PlayerGameInput':'$init'(This, GameKeyEventList, RemovalGameKeyEventList, PlayerInputId),
        init_fields(This),
        erlang:put({This, 'keyEventList_pPlayerInput'}, KeyEventList),
        erlang:put({This, 'removalKeyEventList_pPlayerInput'}, RemovalKeyEventList).

onDownKey(This, KeyInteger) ->
        case ((erlang:get({KeyInteger, '$class'})):intValue(KeyInteger) > 0) of
            true ->
            (erlang:get({This, '$class'})):addKey(This, KeyInteger);
            false ->
            ok
        end.

onUpKeyEvent(This, KeyInteger) ->
        case ((erlang:get({KeyInteger, '$class'})):intValue(KeyInteger) > 0) of
            true ->
            (erlang:get({This, '$class'})):addKeyForRemoval(This, KeyInteger);
            false ->
            ok
        end.

addKey(This, KeyInteger) ->
        try
        case (erlang:get({This, isRemoveDuplicateKeyPresses}) andalso (fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):contains(Target_N66342, KeyInteger) end)(erlang:get({This, 'keyEventList_pPlayerInput'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (KeyInteger =/= undefined) of
            true ->
            (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):add(Target_N66479, KeyInteger) end)(erlang:get({This, 'keyEventList_pPlayerInput'}));
            false ->
            (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):putF(Target_N66420, "Danger Passed Null KeyEvent", This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addKeyForRemoval(This, KeyInteger) ->
        (fun(Target_N66565) -> (erlang:get({Target_N66565, '$class'})):add(Target_N66565, KeyInteger) end)(erlang:get({This, 'removalKeyEventList_pPlayerInput'})).

isKeyForRemoval(This, KeyInteger) ->
        (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):contains(Target_N66648, KeyInteger) end)(erlang:get({This, 'removalKeyEventList_pPlayerInput'})).

clear(This) ->
        'PlayerGameInput':clear(This),
        (fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):clear(Target_N66747) end)(erlang:get({This, 'keyEventList_pPlayerInput'})).

removeNonAIInputGameKeyEvents(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66799'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66799'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66799', index}]] end,
        try
        'PlayerGameInput':removeNonAIInputGameKeyEvents(This),
        List = erlang:get({This, 'keyEventList_pPlayerInput'}),
        erlang:put({local, ?MODULE, 'N66799', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66799', index}, erlang:get({local, ?MODULE, 'N66799', index}) - 1), erlang:get({local, ?MODULE, 'N66799', index}) end >= 0) of true ->
            (erlang:get({List, '$class'})):removeAt(List, erlang:get({local, ?MODULE, 'N66799', index})),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66799'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

update(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67009'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67009'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67009', index2}]] end,
        try
        'PlayerGameInput':update(This),
        RemoveList = erlang:get({This, 'removalKeyEventList_pPlayerInput'}),
        List = erlang:get({This, 'keyEventList_pPlayerInput'}),
        Size = (erlang:get({RemoveList, '$class'})):size(RemoveList),
        lists:foreach(fun(Index) ->
            AnyType = array:get(Index, erlang:get({RemoveList, objectArray})),
            erlang:put({local, ?MODULE, 'N67009', index2}, (erlang:get({List, '$class'})):size(List)),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67009', index2}, erlang:get({local, ?MODULE, 'N67009', index2}) - 1), erlang:get({local, ?MODULE, 'N67009', index2}) end >= 0) of true ->
                case (array:get(erlang:get({local, ?MODULE, 'N67009', index2}), erlang:get({List, objectArray})) =:= AnyType) of
                    true ->
                    (erlang:get({List, '$class'})):removeAt(List, erlang:get({local, ?MODULE, 'N67009', index2}));
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        end, allbinary_java:seq(0, Size - 1)),
        (erlang:get({RemoveList, '$class'})):clear(RemoveList)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67009'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

