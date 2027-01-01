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
% package org.allbinary.game.canvas.GDGameInputProcessor
% import java.util.WeakHashMap
% import java.util.concurrent.ConcurrentLinkedQueue
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.animation.Animation
% import org.allbinary.game.input.GDRGameInputProcessor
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
% import org.allbinary.game.canvas.GDGameInputProcessor
% import org.allbinary.game.canvas.GDSceneGlobals

-module('PhysicalKey').
-allbinary_package('org.allbinary.game.canvas.GDGameInputProcessor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'code_pPhysicalKey', 0),
    allbinary_java:rput({This,'edges_pPhysicalKey'}, 'ConcurrentLinkedQueue':new()),
    allbinary_java:init_field(This, 'bound_pPhysicalKey', false),
    allbinary_java:init_field(This, 'held_pPhysicalKey', false),
    ok.

'$fields'() -> ['code_pPhysicalKey', 'edges_pPhysicalKey', 'bound_pPhysicalKey', 'held_pPhysicalKey'].


new(Code) when is_integer(Code) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Code),
    This.

'$init'(This, Code) when is_integer(Code) ->
    init_fields(This),
        erlang:put({This, 'code_pPhysicalKey'}, Code).

enqueue(This, Down) when is_boolean(Down) ->
        try
        case (not erlang:get({This, 'bound_pPhysicalKey'})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):offer(Target_N66301, Down) end)(erlang:get({This, 'edges_pPhysicalKey'})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
process(This, Globals, Manager, Key) ->
        try
        HasHandler = allbinary_java:instance_of(array:get(erlang:get({This, 'code_pPhysicalKey'}), erlang:get({Globals, inputProcessorArray})), 'GDRGameInputProcessor'),
        case ((not HasHandler) andalso (not (fun(Target_N66486) -> (erlang:get({Target_N66486, '$class'})):pollsPhysicalKey(Target_N66486, erlang:get({This, 'code_pPhysicalKey'})) end)(erlang:get({Globals, instructions})))) of
            true ->
            case erlang:get({This, 'bound_pPhysicalKey'}) of
                true ->
                erlang:put({This, 'bound_pPhysicalKey'}, false),
                (fun(Target_N66577) -> (erlang:get({Target_N66577, '$class'})):clear(Target_N66577) end)(erlang:get({This, 'edges_pPhysicalKey'}));
                false -> ok
            end,
            erlang:put({This, 'held_pPhysicalKey'}, false),
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'bound_pPhysicalKey'}, true),
        Edge = (fun(Target_N66672) -> (erlang:get({Target_N66672, '$class'})):poll(Target_N66672) end)(erlang:get({This, 'edges_pPhysicalKey'})),
        case (Edge =/= undefined) of
            true ->
            erlang:put({This, 'held_pPhysicalKey'}, Edge),
            (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):key(Target_N66766, erlang:get({This, 'code_pPhysicalKey'}), erlang:get({This, 'held_pPhysicalKey'})) end)(erlang:get({Globals, instructions})),
            case ((not erlang:get({This, 'held_pPhysicalKey'})) andalso HasHandler) of
                true ->
                (fun(Target_N66856) -> (erlang:get({Target_N66856, '$class'})):processReleasedEvent(Target_N66856, Manager, Key) end)(array:get(erlang:get({This, 'code_pPhysicalKey'}), erlang:get({Globals, inputProcessorArray})));
                false -> ok
            end;
            false -> ok
        end,
        case (erlang:get({This, 'held_pPhysicalKey'}) andalso HasHandler) of
            true ->
            (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):processEvent(Target_N66956, Manager, Key) end)(array:get(erlang:get({This, 'code_pPhysicalKey'}), erlang:get({Globals, inputProcessorArray})));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

