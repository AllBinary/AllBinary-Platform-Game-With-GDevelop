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
% import java.util.Date
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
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
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDUtil':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'commonSeps_pGDUtil'}, 'CommonSeps':getInstance()),
    allbinary_java:rput({This,'smallIntegerSingletonFactory_pGDUtil'}, 'SmallIntegerSingletonFactory':getInstance()),
    allbinary_java:rput({This,'randomFactory_pGDUtil'}, 'MyRandomFactory':getInstance()),
    allbinary_java:rput({This,'gameGlobalsFactory_pGDUtil'}, 'GameGlobalsFactory':getInstance()),
    allbinary_java:rput({This,'gameTickDisplayInfoSingleton_pGDUtil'}, 'GameTickDisplayInfoSingleton':getInstance()),
    allbinary_java:rput({This,globalsGameTickTimeDelayHelper}, 'GameTickTimeDelayHelper':new(erlang:system_time(millisecond))),
    allbinary_java:init_field(This, 'adaptResolution_pGDUtil', false),
    erlang:put({This,'resizeMode_pGDUtil'}, ""),
    allbinary_java:init_field(This, 'resolutionWidth_pGDUtil', 0),
    allbinary_java:init_field(This, 'resolutionHeight_pGDUtil', 0),
    erlang:put({This,'currentSceneName_pGDUtil'}, ""),
    allbinary_java:rput({This,'fStringMaker_pGDUtil'}, 'StringMaker':new()),
    ok.

'$fields'() -> ['commonSeps_pGDUtil', 'smallIntegerSingletonFactory_pGDUtil', 'randomFactory_pGDUtil', 'gameGlobalsFactory_pGDUtil', 'gameTickDisplayInfoSingleton_pGDUtil', globalsGameTickTimeDelayHelper, 'adaptResolution_pGDUtil', 'resizeMode_pGDUtil', 'resolutionWidth_pGDUtil', 'resolutionHeight_pGDUtil', 'currentSceneName_pGDUtil', 'fStringMaker_pGDUtil'].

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

setAdaptResolution(This, Enabled, ProjectWidth, ProjectHeight) when is_boolean(Enabled), is_integer(ProjectWidth), is_integer(ProjectHeight) ->
        case (Enabled andalso (erlang:get({This, 'resolutionWidth_pGDUtil'}) =:= 0)) of
            true ->
            (erlang:get({This, '$class'})):setResolution(This, ProjectWidth, ProjectHeight);
            false -> ok
        end,
        erlang:put({This, 'adaptResolution_pGDUtil'}, Enabled).

setResizeMode(This, Mode) when (is_list(Mode) orelse Mode =:= undefined) ->
        allbinary_java:rput({This, 'resizeMode_pGDUtil'}, Mode).

mouseInsideCanvas(This) ->
        X = (erlang:get({This, '$class'})):'MouseX'(This),
        Y = (erlang:get({This, '$class'})):'MouseY'(This),
        ((((X >= 0) andalso (Y >= 0)) andalso (X < (erlang:get({This, '$class'})):'ScreenWidth'(This))) andalso (Y < (fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):getLastHeight(Target_N66944) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})))).

setResolution(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        case ((Width > 0) andalso (Height > 0)) of
            true ->
            erlang:put({This, 'resolutionWidth_pGDUtil'}, Width),
            erlang:put({This, 'resolutionHeight_pGDUtil'}, Height);
            false -> ok
        end.

resetResolution(This) ->
        erlang:put({This, 'adaptResolution_pGDUtil'}, false),
        erlang:put({This, 'resizeMode_pGDUtil'}, ""),
        erlang:put({This, 'resolutionWidth_pGDUtil'}, 0),
        erlang:put({This, 'resolutionHeight_pGDUtil'}, 0).

'ScreenWidth'(This) ->
        (fun(Target_N67342) -> (erlang:get({Target_N67342, '$class'})):getLastWidth(Target_N67342) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})).

setCurrentSceneName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        allbinary_java:rput({This, 'currentSceneName_pGDUtil'}, Name).

'CurrentSceneName'(This) ->
        erlang:get({This, 'currentSceneName_pGDUtil'}).

'SceneWindowWidth'(This) ->
        try
        Physical = (fun(Target_N67565) -> (erlang:get({Target_N67565, '$class'})):getLastWidth(Target_N67565) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})),
        Other = (fun(Target_N67614) -> (erlang:get({Target_N67614, '$class'})):getLastHeight(Target_N67614) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})),
        case ((((erlang:get({This, 'adaptResolution_pGDUtil'}) andalso (erlang:get({This, 'resolutionHeight_pGDUtil'}) > 0)) andalso (Physical > 0)) andalso (Other > 0)) andalso ((("adaptWidth" =:= erlang:get({This, 'resizeMode_pGDUtil'})) orelse ((("scaleOuter" =:= erlang:get({This, 'resizeMode_pGDUtil'})) andalso ((((Physical * erlang:get({This, 'resolutionHeight_pGDUtil'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) > (((Other * erlang:get({This, 'resolutionWidth_pGDUtil'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))))))) of
            true ->
            throw({'$return', (((((((((erlang:get({This, 'resolutionHeight_pGDUtil'}) * Physical) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) div Other) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)});
            false -> ok
        end,
        case (erlang:get({This, 'resolutionWidth_pGDUtil'}) > 0) of true -> erlang:get({This, 'resolutionWidth_pGDUtil'}); false -> Physical end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getWindowHeightScale(This, DesignHeight) when is_integer(DesignHeight) ->
        Height = (fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):getLastHeight(Target_N68032) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})),
        case (Height > 0) of true -> ((float(Height)) / float(DesignHeight)); false -> 1.0 end.

'SceneWindowHeight'(This) ->
        try
        Physical = (fun(Target_N68196) -> (erlang:get({Target_N68196, '$class'})):getLastHeight(Target_N68196) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})),
        Other = (fun(Target_N68245) -> (erlang:get({Target_N68245, '$class'})):getLastWidth(Target_N68245) end)(erlang:get({This, 'gameTickDisplayInfoSingleton_pGDUtil'})),
        case ((((erlang:get({This, 'adaptResolution_pGDUtil'}) andalso (erlang:get({This, 'resolutionWidth_pGDUtil'}) > 0)) andalso (Physical > 0)) andalso (Other > 0)) andalso ((("adaptHeight" =:= erlang:get({This, 'resizeMode_pGDUtil'})) orelse ((("scaleOuter" =:= erlang:get({This, 'resizeMode_pGDUtil'})) andalso ((((Physical * erlang:get({This, 'resolutionWidth_pGDUtil'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) > (((Other * erlang:get({This, 'resolutionHeight_pGDUtil'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))))))) of
            true ->
            throw({'$return', (((((((((erlang:get({This, 'resolutionWidth_pGDUtil'}) * Physical) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) div Other) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)});
            false -> ok
        end,
        case (erlang:get({This, 'resolutionHeight_pGDUtil'}) > 0) of true -> erlang:get({This, 'resolutionHeight_pGDUtil'}); false -> Physical end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createTint(This, Argb) when is_integer(Argb) ->
        (fun(Target_N68648) -> (erlang:get({Target_N68648, '$class'})):createInstanceA(Target_N68648, (Argb band 16#ff000000), (Argb band 16#ffffff)) end)('BasicColorFactory':getInstance()).

'RandomInRange'(This, A, B) when is_integer(A), is_integer(B) ->
        (erlang:min(A, B) + (erlang:get({This, '$class'})):'Random'(This, erlang:abs((((B - A) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))).

'CameraBorderLeft'(This) ->
        ((((erlang:get({This, '$class'})):'CameraX'(This, "", 0) - ((erlang:get({This, '$class'})):'SceneWindowWidth'(This) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderLeft'(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (erlang:get({This, '$class'})):'CameraBorderLeft'(This, Layer, 0).

'CameraBorderTop'(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (erlang:get({This, '$class'})):'CameraBorderTop'(This, Layer, 0).

'CameraBorderBottom'(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (erlang:get({This, '$class'})):'CameraBorderBottom'(This, Layer, 0).

'CameraZoom'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        case 'GDSceneGlobals':hasCurrent() of true -> (fun(Target_N69286) -> (erlang:get({Target_N69286, '$class'})):cameraZoom(Target_N69286, Layer) end)(erlang:get({'GDSceneGlobals':current(), instructions})); false -> 1.0 end.

'CameraBorderLeft'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((((erlang:get({This, '$class'})):'CameraX'(This, Layer, Camera) - ((erlang:get({This, '$class'})):'SceneWindowWidth'(This) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderTop'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((((erlang:get({This, '$class'})):'CameraY'(This, Layer, Camera) - ((erlang:get({This, '$class'})):'SceneWindowHeight'(This) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderRight'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((((erlang:get({This, '$class'})):'CameraBorderLeft'(This, Layer, Camera) + (erlang:get({This, '$class'})):'SceneWindowWidth'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderBottom'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((((erlang:get({This, '$class'})):'CameraBorderTop'(This, Layer, Camera) + (erlang:get({This, '$class'})):'SceneWindowHeight'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderTop'(This) ->
        ((((erlang:get({This, '$class'})):'CameraY'(This, "", 0) - ((erlang:get({This, '$class'})):'SceneWindowHeight'(This) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderRight'(This) ->
        ((((erlang:get({This, '$class'})):'CameraBorderLeft'(This) + (erlang:get({This, '$class'})):'SceneWindowWidth'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderRight'(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        Width = (erlang:get({This, '$class'})):'SceneWindowWidth'(This),
        (((((erlang:get({This, '$class'})):'CameraX'(This, Layer, 0) - (Width div 2)) + Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraBorderBottom'(This) ->
        ((((erlang:get({This, '$class'})):'CameraBorderTop'(This) + (erlang:get({This, '$class'})):'SceneWindowHeight'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CursorX'(This) ->
        ((((erlang:get({This, '$class'})):'MouseX'(This) + (erlang:get({This, '$class'})):'CameraBorderLeft'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CursorY'(This) ->
        ((((erlang:get({This, '$class'})):'MouseY'(This) + (erlang:get({This, '$class'})):'CameraBorderTop'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CursorX'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((((erlang:get({This, '$class'})):'MouseX'(This) + (erlang:get({This, '$class'})):'CameraBorderLeft'(This, Layer, Camera)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CursorY'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((((erlang:get({This, '$class'})):'MouseY'(This) + (erlang:get({This, '$class'})):'CameraBorderTop'(This, Layer, Camera)) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'Random'(This, Range) when is_integer(Range) ->
        (fun(Target_N70627) -> (erlang:get({Target_N70627, '$class'})):getAbsoluteNextInt(Target_N70627, (((Range + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'randomFactory_pGDUtil'}));
'Random'(This, Range) when is_number(Range) ->
        ((float((fun(Target_N72209) -> (erlang:get({Target_N72209, '$class'})):getAbsoluteNextInt(Target_N72209, allbinary_java:d2i(((Range * 1000.0)))) end)(erlang:get({This, 'randomFactory_pGDUtil'})))) / 1000.0).

'DistanceBetweenPositions'(This, X, Y, OtherX, OtherY) when is_number(X), is_number(Y), is_number(OtherX), is_number(OtherY) ->
        Dx = (OtherX - X),
        Dy = (OtherY - Y),
        math:sqrt(((Dx * Dx) + (Dy * Dy))).

lerp(This, Start, End, Fraction) when is_integer(Start), is_integer(End), is_number(Fraction) ->
        trunc(erlang:round((float(Start) + (((float(End) - float(Start))) * Fraction)))).

'RandomWithStep'(This, Min, Max, Step) when is_number(Min), is_number(Max), is_number(Step) ->
        try
        case ((Max =< Min) orelse (Step =< 0.0)) of
            true ->
            throw({'$return', Min});
            false -> ok
        end,
        Intervals = (((Max - Min)) / Step),
        Choices = (erlang:floor((Intervals + allbinary_java:math_ulp(Intervals))) + 1),
        erlang:min(Max, (Min + (erlang:floor((rand:uniform() * Choices)) * Step)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
'RandomWithStep'(This, Min, Max, Step) when is_integer(Min), is_integer(Max), is_integer(Step) ->
        try
        case (Max =< Min) of
            true ->
            throw({'$return', Min});
            false -> ok
        end,
        Stride = erlang:max(1, Step),
        Choices = ((((((((Max - Min) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) div Stride) + 1) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000),
        case (Choices =< 'Integer':'MAX_VALUE'()) of
            true ->
            throw({'$return', trunc(((Min + ((erlang:get({This, '$class'})):'Random'(This, (((((Choices + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * Stride))))});
            false -> ok
        end,
        ((((((Min + (trunc(((rand:uniform() * Choices))) * Stride)) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


'RandomFloat'(This, Range) when is_number(Range) ->
        try
        case (Range =< 0.0) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        (erlang:get({This, '$class'})):'Random'(This, Range)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


'RandomFloatInRange'(This, Min, Max) when is_number(Min), is_number(Max) ->
        Next = ((Max - Min)),
        NextF = (Next * 1000.0),
        NextI = erlang:round(NextF),
        Random = (fun(Target_N72514) -> (erlang:get({Target_N72514, '$class'})):getAbsoluteNextInt(Target_N72514, NextI) end)(erlang:get({This, 'randomFactory_pGDUtil'})),
        RandomF = float(Random),
        Result = (Min + ((RandomF / 1000.0))),
        Result
% unreachable Java overload RandomFloatInRange(FLOAT min, FLOAT max) has the same guards as an earlier clause
.

'RandomFloatInRange__DD'(This, Min, Max) when is_number(Min), is_number(Max) ->
        Next = ((Max - Min)),
        NextF = (Next * 1000.0),
        NextI = erlang:round(NextF),
        Random = (fun(Target_N72514) -> (erlang:get({Target_N72514, '$class'})):getAbsoluteNextInt(Target_N72514, NextI) end)(erlang:get({This, 'randomFactory_pGDUtil'})),
        RandomF = float(Random),
        Result = (Min + ((RandomF / 1000.0))),
        Result.

'RandomFloatInRange__FF'(This, Min, Max) when is_number(Min), is_number(Max) ->
        NextF = (((Max - Min)) * 1000.0),
        NextI = erlang:round(NextF),
        Random = (fun(Target_N72922) -> (erlang:get({Target_N72922, '$class'})):getAbsoluteNextInt(Target_N72922, NextI) end)(erlang:get({This, 'randomFactory_pGDUtil'})),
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




'GlobalVariableString'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value)
% unreachable Java overload GlobalVariableString(LONG value) has the same guards as an earlier clause
;
'GlobalVariableString'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'GlobalVariableString__I'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).

'GlobalVariableString__J'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).

'GlobalVariableString__LString_2'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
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
        (fun(Target_N75193) -> (erlang:get({Target_N75193, '$class'})):getX(Target_N75193) end)(erlang:get({erlang:get({This, 'gameGlobalsFactory_pGDUtil'}), point})).

'MouseY'(This) ->
        (fun(Target_N75250) -> (erlang:get({Target_N75250, '$class'})):getY(Target_N75250) end)(erlang:get({erlang:get({This, 'gameGlobalsFactory_pGDUtil'}), point})).

'MouseX'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        Zoom = case 'GDSceneGlobals':hasCurrent() of true -> (fun(Target_N75345) -> (erlang:get({Target_N75345, '$class'})):cameraZoom(Target_N75345, Layer) end)(erlang:get({'GDSceneGlobals':current(), instructions})); false -> 1.0 end,
        Offset = ((((erlang:get({This, '$class'})):'MouseX'(This) - ((erlang:get({This, '$class'})):'SceneWindowWidth'(This) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        ((((erlang:get({This, '$class'})):'CameraX'(This, Layer, Camera) + trunc(erlang:round((float(Offset) / Zoom)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'MouseY'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        Zoom = case 'GDSceneGlobals':hasCurrent() of true -> (fun(Target_N75668) -> (erlang:get({Target_N75668, '$class'})):cameraZoom(Target_N75668, Layer) end)(erlang:get({'GDSceneGlobals':current(), instructions})); false -> 1.0 end,
        Offset = ((((erlang:get({This, '$class'})):'MouseY'(This) - ((erlang:get({This, '$class'})):'SceneWindowHeight'(This) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        ((((erlang:get({This, '$class'})):'CameraY'(This, Layer, Camera) + trunc(erlang:round((float(Offset) / Zoom)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'CameraCenterX'(This) ->
        (erlang:get({This, '$class'})):'CameraX'(This, "", 0).

'CameraCenterY'(This) ->
        (erlang:get({This, '$class'})):'CameraY'(This, "", 0).

'CameraCenterX'(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (erlang:get({This, '$class'})):'CameraX'(This, Layer, 0).

'CameraCenterY'(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (erlang:get({This, '$class'})):'CameraY'(This, Layer, 0).

'CameraCenterX'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        (erlang:get({This, '$class'})):'CameraX'(This, Layer, Camera).

'CameraCenterY'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        (erlang:get({This, '$class'})):'CameraY'(This, Layer, Camera).

'CameraX'(This) ->
        (erlang:get({This, '$class'})):'CameraX'(This, "", 0).

'CameraX'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((case 'GDSceneGlobals':hasCurrent() of true -> (fun(Target_N76519) -> (erlang:get({Target_N76519, '$class'})):cameraLeft(Target_N76519, Layer) end)(erlang:get({'GDSceneGlobals':current(), instructions})); false -> 0 end) + ((erlang:get({This, '$class'})):'SceneWindowWidth'(This) div 2)).

'CameraY'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        ((case 'GDSceneGlobals':hasCurrent() of true -> (fun(Target_N76692) -> (erlang:get({Target_N76692, '$class'})):cameraTop(Target_N76692, Layer) end)(erlang:get({'GDSceneGlobals':current(), instructions})); false -> 0 end) + ((erlang:get({This, '$class'})):'SceneWindowHeight'(This) div 2)).

'CameraWidth'(This) ->
        (erlang:get({This, '$class'})):'CameraWidth'(This, "", 0).

'CameraHeight'(This) ->
        (erlang:get({This, '$class'})):'CameraHeight'(This, "", 0).

'CameraWidth'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        (erlang:get({This, '$class'})):'SceneWindowWidth'(This).

'CameraHeight'(This, Layer, Camera) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Camera) ->
        (erlang:get({This, '$class'})):'SceneWindowHeight'(This).

'TimerElapsedTime'(This, TimeDelayHelper) ->
        allbinary_java:divide((erlang:get({TimeDelayHelper, '$class'})):getElapsed(TimeDelayHelper, allbinary_java:handout({erlang:get({This, globalsGameTickTimeDelayHelper}), lastStartTime})), 1000).

'GetArgumentAsNumber'(This, Value) when is_integer(Value) ->
        Value.

trunc(This, Value) when is_number(Value) ->
        allbinary_java:d2i(Value).

floor(This, Value) when is_integer(Value) ->
        Value
% unreachable Java overload floor(LONG value) has the same guards as an earlier clause
;
floor(This, Value) when is_number(Value) ->
        float(erlang:floor(Value))
% unreachable Java overload floor(DOUBLE value) has the same guards as an earlier clause
.

floor__I(This, Value) when is_integer(Value) ->
        Value.

floor__J(This, Value) when is_integer(Value) ->
        float(Value).

floor__F(This, Value) when is_number(Value) ->
        float(erlang:floor(Value)).

floor__D(This, Value) when is_number(Value) ->
        trunc(erlang:floor(Value)).




mod(This, Value, Mod) when is_number(Value), is_number(Mod) ->
        ((Value rem Mod));
mod(This, Value, Mod) when is_integer(Value), is_integer(Mod) ->
        (Value rem Mod).


'XFromAngleAndDistance'(This, Degrees, Distance) when is_number(Degrees), is_number(Distance) ->
        (Distance * math:cos(((Degrees) * math:pi() / 180))).

'YFromAngleAndDistance'(This, Degrees, Distance) when is_number(Degrees), is_number(Distance) ->
        (Distance * math:sin(((Degrees) * math:pi() / 180))).

'AngleDifference'(This, First, Second) when is_number(First), is_number(Second) ->
        allbinary_java:math_IEEEremainder((First - Second), 360.0).

'AngleBetweenPositions'(This, X1, Y1, X2, Y2) when is_number(X1), is_number(Y1), is_number(X2), is_number(Y2) ->
        ((math:atan2((Y2 - Y1), (X2 - X1))) * 180 / math:pi()).

clamp(This, Value, Minimum, Maximum) when is_integer(Value), is_integer(Minimum), is_integer(Maximum) ->
        erlang:min(Maximum, erlang:max(Minimum, Value)).

round(This, Value) when is_integer(Value) ->
        Value
% unreachable Java overload round(LONG value) has the same guards as an earlier clause
;
round(This, Value) when is_number(Value) ->
        erlang:round(Value)
% unreachable Java overload round(FLOAT value) has the same guards as an earlier clause
.

round__I(This, Value) when is_integer(Value) ->
        Value.

round__J(This, Value) when is_integer(Value) ->
        Value.

round__D(This, Value) when is_number(Value) ->
        erlang:round(Value).

round__F(This, Value) when is_number(Value) ->
        float(erlang:round(Value)).




abs(This, Value) when is_integer(Value) ->
        erlang:abs(Value);
abs(This, Value) when is_number(Value) ->
        erlang:abs(Value)
% unreachable Java overload abs(FLOAT value) has the same guards as an earlier clause
.

abs__I(This, Value) when is_integer(Value) ->
        erlang:abs(Value).

abs__D(This, Value) when is_number(Value) ->
        erlang:abs(Value).

abs__F(This, Value) when is_number(Value) ->
        erlang:abs(Value).



log2(This, Value) when is_integer(Value) ->
        math:log(float(Value)).

sqrt(This, Value) when is_number(Value) ->
        math:sqrt(Value).

sin(This, Angle) when is_number(Angle) ->
        math:sin(Angle).

cos(This, Angle) when is_number(Angle) ->
        math:cos(Angle).

min(This, First, Second) when is_number(First), is_number(Second) ->
        erlang:min(First, Second);
min(This, Min, Max) when is_integer(Min), is_integer(Max) ->
        erlang:min(Min, Max).

max(This, First, Second) when is_number(First), is_number(Second) ->
        erlang:max(First, Second);
max(This, Min, Max) when is_integer(Min), is_integer(Max) ->
        erlang:max(Min, Max).



ceil(This, Value) when is_number(Value) ->
        trunc(erlang:ceil(Value)).

'ToRad'(This, Angdeg) when is_number(Angdeg) ->
        Angdeg.

'Time'(This, Field) when (is_list(Field) orelse Field =:= undefined) ->
        try
        Now = 'Date':new(),
        begin
            Switch_N80086 = Field,
            case lists:member(Switch_N80086, ["timestamp"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getTime(Now)}); false ->
            case lists:member(Switch_N80086, ["hour"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getHours(Now)}); false ->
            case lists:member(Switch_N80086, ["min"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getMinutes(Now)}); false ->
            case lists:member(Switch_N80086, ["sec"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getSeconds(Now)}); false ->
            case lists:member(Switch_N80086, ["mday"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getDate(Now)}); false ->
            case lists:member(Switch_N80086, ["mon"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getMonth(Now)}); false ->
            case lists:member(Switch_N80086, ["year"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getYear(Now)}); false ->
            case lists:member(Switch_N80086, ["wday"]) of true ->
                throw({'$return', (erlang:get({Now, '$class'})):getDay(Now)}); false ->
            case lists:member(Switch_N80086, ["yday"]) of true ->
                throw({'$return', allbinary_java:divide((((erlang:get({Now, '$class'})):getTime(Now) - (fun(Target_N80431) -> (erlang:get({Target_N80431, '$class'})):getTime(Target_N80431) end)('Date':new((erlang:get({Now, '$class'})):getYear(Now), 0, 0)))), 86400000)}); false ->
            begin
                throw({'$return', 0}) end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'TimeFromStart'(This) ->
        allbinary_java:divide((fun(Target_N80586) -> (erlang:get({Target_N80586, '$class'})):getTimeFromStart(Target_N80586) end)(erlang:get({This, globalsGameTickTimeDelayHelper})), 100).

'NewLine'(This) ->
        allbinary_java:handout({erlang:get({This, 'commonSeps_pGDUtil'}), 'NEW_LINE'}).

'LastTouchId'(This) ->
        0.

'LastEndedTouchId'(This) ->
        0.

'StartedTouchCount'(This) ->
        (fun(Target_N80761) -> (erlang:get({Target_N80761, '$class'})):startedTouches(Target_N80761) end)(erlang:get({'GDSceneGlobals':current(), instructions})).

'StartedTouchId'(This, Index) when is_integer(Index) ->
        (fun(Target_N80823) -> (erlang:get({Target_N80823, '$class'})):startedId(Target_N80823, Index) end)(erlang:get({'GDSceneGlobals':current(), instructions})).

'TouchX'(This, TouchId) when is_integer(TouchId) ->
        (fun(Target_N80919) -> (erlang:get({Target_N80919, '$class'})):touchCoordinate(Target_N80919, TouchId, true) end)(erlang:get({'GDSceneGlobals':current(), instructions})).

'TouchY'(This, TouchId) when is_integer(TouchId) ->
        (fun(Target_N81019) -> (erlang:get({Target_N81019, '$class'})):touchCoordinate(Target_N81019, TouchId, false) end)(erlang:get({'GDSceneGlobals':current(), instructions})).

'TouchX'(This, TouchId, Name, Unknown) when is_integer(TouchId), (is_list(Name) orelse Name =:= undefined), is_integer(Unknown) ->
        ((erlang:get({This, '$class'})):'TouchX'(This, TouchId) + (fun(Target_N81145) -> (erlang:get({Target_N81145, '$class'})):cameraLeft(Target_N81145, Name) end)(erlang:get({'GDSceneGlobals':current(), instructions}))).

'TouchY'(This, TouchId, Name, Unknown) when is_integer(TouchId), (is_list(Name) orelse Name =:= undefined), is_integer(Unknown) ->
        ((erlang:get({This, '$class'})):'TouchY'(This, TouchId) + (fun(Target_N81312) -> (erlang:get({Target_N81312, '$class'})):cameraTop(Target_N81312, Name) end)(erlang:get({'GDSceneGlobals':current(), instructions}))).

'ToNumber'(This, String) when (is_list(String) orelse String =:= undefined) ->
        'Double':parseDouble(String).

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
            throw({'$return', (fun(Target_N82106) -> (erlang:get({Target_N82106, '$class'})):getString(Target_N82106, Value) end)(erlang:get({This, 'smallIntegerSingletonFactory_pGDUtil'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload ToString(LONG value) has the same guards as an earlier clause
;
'ToString'(This, Value) when is_number(Value) ->
        (fun(Target_N82552) -> (erlang:get({Target_N82552, '$class'})):delete(Target_N82552, 0, (fun(Target_N82576) -> (erlang:get({Target_N82576, '$class'})):length(Target_N82576) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))) end)(erlang:get({This, 'fStringMaker_pGDUtil'})),
        (fun(Target_N82601) -> (erlang:get({Target_N82601, '$class'})):toString(Target_N82601) end)((fun(Target_N82608) -> (erlang:get({Target_N82608, '$class'})):appendfloat(Target_N82608, Value) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))).

'ToString__LString_2'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Value.

'ToString__I'(This, Value) when is_integer(Value) ->
        try
        case ((erlang:get({This, '$class'})):abs(This, Value) > 499) of
            true ->
            throw({'$return', allbinary_java:to_string(Value)});
            false ->
            throw({'$return', (fun(Target_N82106) -> (erlang:get({Target_N82106, '$class'})):getString(Target_N82106, Value) end)(erlang:get({This, 'smallIntegerSingletonFactory_pGDUtil'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'ToString__J'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value).

'ToString__F'(This, Value) when is_number(Value) ->
        (fun(Target_N82552) -> (erlang:get({Target_N82552, '$class'})):delete(Target_N82552, 0, (fun(Target_N82576) -> (erlang:get({Target_N82576, '$class'})):length(Target_N82576) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))) end)(erlang:get({This, 'fStringMaker_pGDUtil'})),
        (fun(Target_N82601) -> (erlang:get({Target_N82601, '$class'})):toString(Target_N82601) end)((fun(Target_N82608) -> (erlang:get({Target_N82608, '$class'})):appendfloat(Target_N82608, Value) end)(erlang:get({This, 'fStringMaker_pGDUtil'}))).



'LargeNumberToString'(This, Value) when is_integer(Value) ->
        allbinary_java:to_string(Value);
'LargeNumberToString'(This, Value) when is_number(Value) ->
        allbinary_java:to_string(allbinary_java:d2l(Value)).



'ToNotString'(This, Value) when is_integer(Value) ->
        Value.

