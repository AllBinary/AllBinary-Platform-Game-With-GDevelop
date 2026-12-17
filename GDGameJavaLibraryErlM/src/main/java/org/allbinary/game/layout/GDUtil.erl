% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.TimeDelayHelper

-module('GDUtil').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'commonSeps_pGDUtil'}, 'CommonSeps':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGDUtil'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'randomFactory_pGDUtil'}, 'MyRandomFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGDUtil'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGDUtil'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, globalsGameTickTimeDelayHelper}, 'GameTickTimeDelayHelper':new(erlang:system_time(millisecond))),
    erlang:put({This, 'fStringMaker_pGDUtil'}, 'StringMaker':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDUtil', instance)).

'TimeDelta'(This) ->
        (erlang:get({erlang:get({This, globalsGameTickTimeDelayHelper}), timeDelta}) * 0.001).

'SceneWindowWidth'(This) ->
        (fun(Target_N66334) -> (erlang:get({Target_N66334, '$class'})):getLastWidth(Target_N66334) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})).

'SceneWindowHeight'(This) ->
        (fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):getLastHeight(Target_N66383) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})).

'Random'(This, Range) when is_integer(Range) ->
        (fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):getAbsoluteNextInt(Target_N66432, (Range + 1)) end)(erlang:get({This, 'randomFactory_pGDUtil'}));
'Random'(This, Range) when is_number(Range) ->
        ((float((fun(Target_N66534) -> (erlang:get({Target_N66534, '$class'})):getAbsoluteNextInt(Target_N66534, trunc(((Range * 1000.0)))) end)(erlang:get({This, 'randomFactory_pGDUtil'})))) / 1000.0).


'RandomFloatInRange'(This, Min, Max) when is_number(Min), is_number(Max) ->
        Next = ((Max - Min)),
        NextF = (Next * 1000.0),
        NextI = erlang:round(NextF),
        Random = (fun(Target_N66839) -> (erlang:get({Target_N66839, '$class'})):getAbsoluteNextInt(Target_N66839, NextI) end)(erlang:get({This, 'randomFactory_pGDUtil'})),
        RandomF = float(Random),
        Result = (Min + ((RandomF / 1000.0))),
        Result
% unreachable Java overload RandomFloatInRange(FLOAT min, FLOAT max) has the same guards as an earlier clause
.

'RandomFloatInRange__DD'(This, Min, Max) when is_number(Min), is_number(Max) ->
        Next = ((Max - Min)),
        NextF = (Next * 1000.0),
        NextI = erlang:round(NextF),
        Random = (fun(Target_N66839) -> (erlang:get({Target_N66839, '$class'})):getAbsoluteNextInt(Target_N66839, NextI) end)(erlang:get({This, 'randomFactory_pGDUtil'})),
        RandomF = float(Random),
        Result = (Min + ((RandomF / 1000.0))),
        Result.

'RandomFloatInRange__FF'(This, Min, Max) when is_number(Min), is_number(Max) ->
        NextF = (((Max - Min)) * 1000.0),
        NextI = erlang:round(NextF),
        Random = (fun(Target_N67247) -> (erlang:get({Target_N67247, '$class'})):getAbsoluteNextInt(Target_N67247, NextI) end)(erlang:get({This, 'randomFactory_pGDUtil'})),
        RandomF = float(Random),
        Result = (Min + ((RandomF / 1000.0))),
        Result.


'Variable'(This, Value) when is_integer(Value) ->
        Value;
'Variable'(This, Value) when is_number(Value) ->
        Value
% unreachable Java overload Variable(DOUBLE value) has the same guards as an earlier clause
;
'Variable'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'Variable__I'(This, Value) when is_integer(Value) ->
        Value.

'Variable__F'(This, Value) when is_number(Value) ->
        Value.

'Variable__D'(This, Value) when is_number(Value) ->
        Value.

'Variable__LString_2'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.




'VariableString'(This, String) when (is_list(String) orelse String =:= undefined) ->
        String;
'VariableString'(This, Value) when is_integer(Value) ->
        Value;
'VariableString'(This, AnyType) ->
        (erlang:get({AnyType, '$class'})):toString(AnyType).



'VariableChildCount'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array)
% unreachable Java overload VariableChildCount(ArrayType array) has the same guards as an earlier clause
.

'VariableChildCount___3LString_2'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array).

'VariableChildCount___3I'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array).


'GlobalVariable'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value;
'GlobalVariable'(This, Value) when is_number(Value) ->
        Value;
'GlobalVariable'(This, Value) when is_integer(Value) ->
        Value
% unreachable Java overload GlobalVariable(INT value) has the same guards as an earlier clause
.

'GlobalVariable__LString_2'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'GlobalVariable__F'(This, Value) when is_number(Value) ->
        Value.

'GlobalVariable__J'(This, Value) when is_integer(Value) ->
        Value.

'GlobalVariable__I'(This, Value) when is_integer(Value) ->
        Value.




'GlobalVariableString'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'GlobalVariableChildCount'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array)
% unreachable Java overload GlobalVariableChildCount(ArrayType array) has the same guards as an earlier clause

% unreachable Java overload GlobalVariableChildCount(ArrayType array) has the same guards as an earlier clause
.

'GlobalVariableChildCount___3LString_2'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array).

'GlobalVariableChildCount___3I'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array).

'GlobalVariableChildCount___3J'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array).



'GlobalVarToJSON'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value;
'GlobalVarToJSON'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value)
% unreachable Java overload GlobalVarToJSON(LONG value) has the same guards as an earlier clause
.

'GlobalVarToJSON__LString_2'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'GlobalVarToJSON__I'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).

'GlobalVarToJSON__J'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).



'ToJSONType'(This, Value) ->
        (erlang:get({Value, '$class'})):getJSONType(Value).

'ToJSON'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value;
'ToJSON'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value)
% unreachable Java overload ToJSON(LONG value) has the same guards as an earlier clause
;
'ToJSON'(This, Value) ->
        (erlang:get({Value, '$class'})):toJSONAsString(Value).

'ToJSON__LGDStructure_2'(This, Value) ->
        (erlang:get({Value, '$class'})):toJSONAsString(Value).

'ToJSON__LString_2'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'ToJSON__I'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).

'ToJSON__J'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).




'SceneInstancesCount'(This, Size) when is_integer(Size) ->
        Size.

'MouseX'(This) ->
        (fun(Target_N69350) -> (erlang:get({Target_N69350, '$class'})):getX(Target_N69350) end)(erlang:get({erlang:get({This, 'gameGlobalsFactory_pGDUtil'}), point})).

'MouseY'(This) ->
        (fun(Target_N69407) -> (erlang:get({Target_N69407, '$class'})):getY(Target_N69407) end)(erlang:get({erlang:get({This, 'gameGlobalsFactory_pGDUtil'}), point})).

'MouseX'(This, String, Value) when (is_list(String) orelse String =:= undefined), is_integer(Value) ->
        (fun(Target_N69464) -> (erlang:get({Target_N69464, '$class'})):getX(Target_N69464) end)(erlang:get({erlang:get({This, 'gameGlobalsFactory_pGDUtil'}), point})).

'MouseY'(This, String, Value) when (is_list(String) orelse String =:= undefined), is_integer(Value) ->
        (fun(Target_N69561) -> (erlang:get({Target_N69561, '$class'})):getY(Target_N69561) end)(erlang:get({erlang:get({This, 'gameGlobalsFactory_pGDUtil'}), point})).

'CameraX'(This, String, Value) when (is_list(String) orelse String =:= undefined), is_integer(Value) ->
        0.

'CameraY'(This, String, Value) when (is_list(String) orelse String =:= undefined), is_integer(Value) ->
        0.

'CameraWidth'(This, String, Value) when (is_list(String) orelse String =:= undefined), is_integer(Value) ->
        (fun(Target_N69806) -> (erlang:get({Target_N69806, '$class'})):getLastWidth(Target_N69806) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})).

'TimerElapsedTime'(This, TimeDelayHelper) ->
        allbinary_java:divide((erlang:get({TimeDelayHelper, '$class'})):getElapsed(TimeDelayHelper, erlang:get({erlang:get({This, globalsGameTickTimeDelayHelper}), lastStartTime})), 1000).

floor(This, Value) when is_integer(Value) ->
        Value
% unreachable Java overload floor(LONG value) has the same guards as an earlier clause
;
floor(This, Value) when is_number(Value) ->
        float(erlang:floor(Value)).

floor__I(This, Value) when is_integer(Value) ->
        Value.

floor__J(This, Value) when is_integer(Value) ->
        float(Value).

floor__F(This, Value) when is_number(Value) ->
        float(erlang:floor(Value)).



mod(This, Value, Mod) when is_integer(Value), is_integer(Mod) ->
        (Value rem Mod).

round(This, Value) when is_integer(Value) ->
        Value
% unreachable Java overload round(LONG value) has the same guards as an earlier clause
;
round(This, Value) when is_number(Value) ->
        float(erlang:round(Value)).

round__I(This, Value) when is_integer(Value) ->
        Value.

round__J(This, Value) when is_integer(Value) ->
        Value.

round__F(This, Value) when is_number(Value) ->
        float(erlang:round(Value)).



abs(This, Value) when is_integer(Value) ->
        erlang:abs(Value);
abs(This, Value) when is_number(Value) ->
        erlang:abs(Value).


log2(This, Value) when is_integer(Value) ->
        math:log(float(Value)).

sin(This, Angle) when is_number(Angle) ->
        math:sin(Angle).

cos(This, Angle) when is_number(Angle) ->
        math:cos(Angle).

min(This, Min, Max) when is_integer(Min), is_integer(Max) ->
        erlang:min(Min, Max).

max(This, Min, Max) when is_integer(Min), is_integer(Max) ->
        erlang:max(Min, Max).

ceil(This, Value) when is_number(Value) ->
        trunc(erlang:ceil(Value)).

'ToRad'(This, Angdeg) when is_number(Angdeg) ->
        Angdeg.

'TimeFromStart'(This) ->
        allbinary_java:divide((fun(Target_N71310) -> (erlang:get({Target_N71310, '$class'})):getTimeFromStart(Target_N71310) end)(erlang:get({This, globalsGameTickTimeDelayHelper})), 100).

'NewLine'(This) ->
        erlang:get({erlang:get({This, 'commonSeps_pGDUtil'}), 'NEW_LINE'}).

'LastTouchId'(This) ->
        0.

'LastEndedTouchId'(This) ->
        0.

'TouchX'(This, TouchId, Name, Unknown) when is_integer(TouchId), (is_list(Name) orelse Name =:= undefined), is_integer(Unknown) ->
        0.

'TouchY'(This, TouchId, Name, Unknown) when is_integer(TouchId), (is_list(Name) orelse Name =:= undefined), is_integer(Unknown) ->
        0.

'ToNumber'(This, String) when (is_list(String) orelse String =:= undefined) ->
        list_to_float(String).

'StrLength'(This, String) when (is_list(String) orelse String =:= undefined) ->
        string:length(String).

'StrFind'(This, String, Key) when (is_list(String) orelse String =:= undefined), (is_list(Key) orelse Key =:= undefined) ->
        allbinary_java:index_of(String, Key).

'StrReplaceAll'(This, String, Find, Replace) when (is_list(String) orelse String =:= undefined), (is_list(Find) orelse Find =:= undefined), (is_list(Replace) orelse Replace =:= undefined) ->
        (erlang:get({String, '$class'})):replace(String, Find, Replace).

'SubStr'(This, String, StartIndex, EndIndex) when (is_list(String) orelse String =:= undefined), is_integer(StartIndex), is_integer(EndIndex) ->
        string:slice(String, StartIndex, (EndIndex) - (StartIndex)).

'ToString'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value;
'ToString'(This, Value) when is_integer(Value) ->
        try
        case ((erlang:get({This, '$class'})):abs(This, Value) > 499) of
            true ->
            throw({'$return', allbinary_java:to_string(Value)});
            false ->
            throw({'$return', (fun(Target_N72340) -> (erlang:get({Target_N72340, '$class'})):getString(Target_N72340, Value) end)(erlang:get({This, 'smallIntegerSingletonFactory_pGDUtil'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload ToString(LONG value) has the same guards as an earlier clause
;
'ToString'(This, Value) when is_number(Value) ->
        (fun(Target_N72786) -> (erlang:get({Target_N72786, '$class'})):delete(Target_N72786, 0, (fun(Target_N72810) -> (erlang:get({Target_N72810, '$class'})):length(Target_N72810) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))) end)(erlang:get({This, 'fStringMaker_pGDUtil'})),
        (fun(Target_N72835) -> (erlang:get({Target_N72835, '$class'})):toString(Target_N72835) end)((fun(Target_N72842) -> (erlang:get({Target_N72842, '$class'})):appendfloat(Target_N72842, Value) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))).

'ToString__LString_2'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'ToString__I'(This, Value) when is_integer(Value) ->
        try
        case ((erlang:get({This, '$class'})):abs(This, Value) > 499) of
            true ->
            throw({'$return', allbinary_java:to_string(Value)});
            false ->
            throw({'$return', (fun(Target_N72340) -> (erlang:get({Target_N72340, '$class'})):getString(Target_N72340, Value) end)(erlang:get({This, 'smallIntegerSingletonFactory_pGDUtil'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'ToString__J'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).

'ToString__F'(This, Value) when is_number(Value) ->
        (fun(Target_N72786) -> (erlang:get({Target_N72786, '$class'})):delete(Target_N72786, 0, (fun(Target_N72810) -> (erlang:get({Target_N72810, '$class'})):length(Target_N72810) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))) end)(erlang:get({This, 'fStringMaker_pGDUtil'})),
        (fun(Target_N72835) -> (erlang:get({Target_N72835, '$class'})):toString(Target_N72835) end)((fun(Target_N72842) -> (erlang:get({Target_N72842, '$class'})):appendfloat(Target_N72842, Value) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))).



'LargeNumberToString'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value);
'LargeNumberToString'(This, Value) when is_number(Value) ->
        allbinary_java:to_string(trunc(Value)).



'ToNotString'(This, Value) when is_integer(Value) ->
        Value.

