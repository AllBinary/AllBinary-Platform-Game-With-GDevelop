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
% package org.allbinary.game.layout
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.NullRunnable

-module('GDNode').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    allbinary_java:rput({This,commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:rput({This,'nodeStatsFactory_pGDNode'}, 'GDNodeStatsFactory':getInstance()),
    allbinary_java:rput({This,currentRunnable}, 'NullRunnable':getInstance()),
    allbinary_java:init_field(This, matchedForElse, false),
    allbinary_java:init_field(This, 'name_pGDNode', 0),
    ok.

'$fields'() -> [logUtil, commonStrings, 'nodeStatsFactory_pGDNode', currentRunnable, matchedForElse, 'name_pGDNode'].


new(Name) when is_integer(Name) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when is_integer(Name) ->
    init_fields(This),
        erlang:put({This, 'name_pGDNode'}, Name),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        ok.

reset(This) ->
        allbinary_java:rput({This, currentRunnable}, 'NullRunnable':getInstance()).

% throws Exception
process(This) ->
        true.

processExtensionParams(This, ObjecArray, IntArray, LongArray, FloatArray) when (is_tuple(ObjecArray) orelse ObjecArray =:= undefined), (is_tuple(IntArray) orelse IntArray =:= undefined), (is_tuple(LongArray) orelse LongArray =:= undefined), (is_tuple(FloatArray) orelse FloatArray =:= undefined) ->
        true.

processStats(This) ->
        (fun(Target_N66468) -> (erlang:get({Target_N66468, '$class'})):push(Target_N66468, 2, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

processStatsE(This) ->
        (fun(Target_N66534) -> (erlang:get({Target_N66534, '$class'})):push(Target_N66534, 3, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

% throws Exception
processReleased(This) ->
        (erlang:get({This, '$class'})):processReleasedStats(This),
        true.

processReleasedStats(This) ->
        (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):push(Target_N66660, 4, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

% throws Exception
processGameKey(This, GameKeyEvent) ->
        false.

% throws Exception
processReleased(This, GameKeyEvent) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(GameKeyEvent, 'Integer')), processReleased__LInteger_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N66787} -> apply(?MODULE, AllBinaryOverload_N66787, [This, GameKeyEvent]);
        false -> processReleased__LGameKeyEvent_2(This, GameKeyEvent)
    end
% unreachable Java overload processReleased(Integer keyAsInteger) has the same guards as an earlier clause
.

% throws Exception
processReleased__LGameKeyEvent_2(This, GameKeyEvent) ->
        false.

% throws Exception
processReleased__LInteger_2(This, KeyAsInteger) ->
        false.

% throws Exception
processKeyAsInteger(This, KeyAsInteger) ->
        false.


% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        false.

% throws Exception
processScrolling(This, MotionGestureEvent, LastMotionGestureInput) ->
        false.

processMotionStats(This, MotionGestureEvent) ->
        (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):push(Target_N67206, 5, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

% throws Exception
processIndex(This, Index) when is_integer(Index) ->
        false.

% throws Exception
processIndexStats(This, Index) when is_integer(Index) ->
        (fun(Target_N67367) -> (erlang:get({Target_N67367, '$class'})):push(Target_N67367, 6, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

% throws Exception
processEnd(This) ->
        ok.

% throws Exception
processIndexEnd(This, Index, CreateIndex) when is_integer(Index), is_integer(CreateIndex) ->
        ok.

% throws Exception
processEndStats(This) ->
        (fun(Target_N67574) -> (erlang:get({Target_N67574, '$class'})):push(Target_N67574, 7, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

% throws Exception
processCreate(This) ->
        case true of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        true.

% throws Exception
processCreateWithGDObject(This, GdObject) ->
        case true of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        true.

% throws Exception
processCreateByName(This, GdObject, CreateString, CreateIndex) when (is_list(CreateString) orelse CreateString =:= undefined), is_integer(CreateIndex) ->
        case true of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        true.

% throws Exception
processCreateGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        case true of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        true.

processCreateStats(This, GdObject) ->
        (fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):push(Target_N68057, 10, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

processReleasedStats(This, GdObject) ->
        (fun(Target_N68150) -> (erlang:get({Target_N68150, '$class'})):push(Target_N68150, 11, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        (erlang:get({This, '$class'})):processGDStats(This, GameLayerArray),
        false.

processGDStats(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        (fun(Target_N68346) -> (erlang:get({Target_N68346, '$class'})):push(Target_N68346, 14, erlang:get({This, 'name_pGDNode'})) end)(erlang:get({This, 'nodeStatsFactory_pGDNode'})).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:error({'RuntimeException'}).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:error({'RuntimeException'}).

% throws Exception
processSub(This) ->
        erlang:error({'RuntimeException'}).

% throws Exception
processMotionSub(This, MotionGestureEvent, LastMotionGestureInput) ->
        erlang:error({'RuntimeException'}).

% throws Exception
processArraySub(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:error({'RuntimeException'}).

% throws Exception
processC(This) ->
        erlang:error({'RuntimeException'}).

getReturnValue(This) ->
        allbinary_java:handout({'NullUtil':getInstance(), 'NULL_OBJECT'}).

getName(This) ->
        erlang:get({This, 'name_pGDNode'}).

