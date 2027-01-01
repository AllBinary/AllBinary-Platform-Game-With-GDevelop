% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDInstructionState
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import java.io.OutputStream
% import java.net.HttpURLConnection
% import java.net.URL
% import java.util.ArrayList
% import java.util.ArrayDeque
% import java.util.HashMap
% import java.util.Iterator
% import java.util.HashSet
% import java.util.Random
% import java.util.WeakHashMap
% import java.util.concurrent.ConcurrentLinkedQueue
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDStrokeSurface
% import org.allbinary.game.layer.GDLightMap
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.game.layer.GDViewControl
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.layer.GDButtonEffect
% import org.allbinary.game.layer.GDBitmapText
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDPointer
% import org.allbinary.graphics.GPoint
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.game.canvas.GDInstructionState

-module('Swipe').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, enabled, false),
    allbinary_java:init_field(This, active, false),
    allbinary_java:init_field(This, pointer, 0),
    allbinary_java:init_field(This, start, 0),
    allbinary_java:init_field(This, 'end', 0),
    allbinary_java:rput({This,endFrame}, (-1)),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    allbinary_java:init_field(This, lastX, 0),
    allbinary_java:init_field(This, lastY, 0),
    erlang:put({This,layer}, ""),
    ok.

'$fields'() -> [enabled, active, pointer, start, 'end', endFrame, x, y, lastX, lastY, layer].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


'begin'(This, Pointer, Point, Now) when is_integer(Pointer), is_integer(Now) ->
        try
        case ((not erlang:get({This, enabled})) orelse erlang:get({This, active})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, active}, true),
        erlang:put({This, pointer}, Pointer),
        erlang:put({This, start}, Now),
        erlang:put({This, x}, (erlang:get({Point, '$class'})):getX(Point)),
        erlang:put({This, y}, (erlang:get({Point, '$class'})):getY(Point)),
        erlang:put({This, lastX}, erlang:get({This, x})),
        erlang:put({This, lastY}, erlang:get({This, y}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

move(This, Pointer, Point, Ended, Now, Frame) when is_integer(Pointer), is_boolean(Ended), is_integer(Now), is_integer(Frame) ->
        try
        case ((not erlang:get({This, active})) orelse (Pointer =/= erlang:get({This, pointer}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, lastX}, (erlang:get({Point, '$class'})):getX(Point)),
        erlang:put({This, lastY}, (erlang:get({Point, '$class'})):getY(Point)),
        case Ended of
            true ->
            erlang:put({This, active}, false),
            erlang:put({This, 'end'}, Now),
            erlang:put({This, endFrame}, Frame);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

measure(This, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        try
        Dx = (((erlang:get({This, lastX}) - erlang:get({This, x})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Dy = (((erlang:get({This, lastY}) - erlang:get({This, y})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Length = erlang:ceil(allbinary_java:math_hypot(Dx, Dy)),
        begin
            Switch_N67666 = (fun(Target_N67669) -> (erlang:get({Target_N67669, '$class'})):replace(Target_N67669, "()", "") end)((fun(Target_N67676) -> (erlang:get({Target_N67676, '$class'})):replace(Target_N67676, "this.gdUtil.", "") end)(string:slice(Expression, (allbinary_java:last_index_of(Expression, $:) + 1)))),
            case lists:member(Switch_N67666, ["StartPointX"]) of true ->
                throw({'$return', float(erlang:get({This, x}))}); false ->
            case lists:member(Switch_N67666, ["StartPointY"]) of true ->
                throw({'$return', float(erlang:get({This, y}))}); false ->
            case lists:member(Switch_N67666, ["EndPointX"]) of true ->
                throw({'$return', float(erlang:get({This, lastX}))}); false ->
            case lists:member(Switch_N67666, ["EndPointY"]) of true ->
                throw({'$return', float(erlang:get({This, lastY}))}); false ->
            case lists:member(Switch_N67666, ["DirectionX"]) of true ->
                throw({'$return', float(Dx)}); false ->
            case lists:member(Switch_N67666, ["DirectionY"]) of true ->
                throw({'$return', float(Dy)}); false ->
            case lists:member(Switch_N67666, ["DirectionNormX"]) of true ->
                throw({'$return', case (Length == 0.0) of true -> 0; false -> (float(Dx) / Length) end}); false ->
            case lists:member(Switch_N67666, ["DirectionNormY"]) of true ->
                throw({'$return', case (Length == 0.0) of true -> 0; false -> (float(Dy) / Length) end}); false ->
            case lists:member(Switch_N67666, ["Length"]) of true ->
                throw({'$return', Length}); false ->
            case lists:member(Switch_N67666, ["Angle"]) of true ->
                throw({'$return', ((math:atan2(Dy, Dx)) * 180 / math:pi())}); false ->
            begin
                erlang:error({'IllegalArgumentException', Expression}) end end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

average(This, Diagonal) when is_boolean(Diagonal) ->
        Index = allbinary_java:math_floorMod(trunc(erlang:floor((((erlang:get({This, '$class'})):measure(This, "Angle") / float((case Diagonal of true -> 45; false -> 90 end))) + 0.5))), case Diagonal of true -> 8; false -> 4 end),
        case Diagonal of true -> array:get(Index, array:from_list(["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"])); false -> array:get(Index, array:from_list(["RIGHT", "DOWN", "LEFT", "UP"])) end.

value(This, Function, Now) when (is_list(Function) orelse Function =:= undefined), is_integer(Now) ->
        try
        Dx = (((erlang:get({This, lastX}) - erlang:get({This, x})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Dy = (((erlang:get({This, lastY}) - erlang:get({This, y})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        begin
            Switch_N68708 = (fun(Target_N68711) -> (erlang:get({Target_N68711, '$class'})):replace(Target_N68711, "this.gdUtil.", "") end)(string:slice(Function, (allbinary_java:last_index_of(Function, $:) + 1))),
            case lists:member(Switch_N68708, ["StartX"]) of true ->
                throw({'$return', float(erlang:get({This, x}))}); false ->
            case lists:member(Switch_N68708, ["StartY"]) of true ->
                throw({'$return', float(erlang:get({This, y}))}); false ->
            case lists:member(Switch_N68708, ["EndX"]) of true ->
                throw({'$return', float(case erlang:get({This, active}) of true -> 0; false -> erlang:get({This, lastX}) end)}); false ->
            case lists:member(Switch_N68708, ["EndY"]) of true ->
                throw({'$return', float(case erlang:get({This, active}) of true -> 0; false -> erlang:get({This, lastY}) end)}); false ->
            case lists:member(Switch_N68708, ["DistanceX"]) of true ->
                throw({'$return', erlang:abs(Dx)}); false ->
            case lists:member(Switch_N68708, ["DistanceY"]) of true ->
                throw({'$return', erlang:abs(Dy)}); false ->
            case lists:member(Switch_N68708, ["Distance"]) of true ->
                throw({'$return', math:sqrt(((float(Dx) * float(Dx)) + (float(Dy) * float(Dy))))}); false ->
            case lists:member(Switch_N68708, ["Angle"]) of true ->
                throw({'$return', ((math:atan2(Dy, Dx)) * 180 / math:pi())}); false ->
            case lists:member(Switch_N68708, ["Duration"]) of true ->
                throw({'$return', (float((((((case erlang:get({This, active}) of true -> Now; false -> erlang:get({This, 'end'}) end) - erlang:get({This, start})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))) * 0.001)}); false ->
            begin
                erlang:error({'IllegalArgumentException', Function}) end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

direction(This, Expected) when (is_list(Expected) orelse Expected =:= undefined) ->
        Dx = (((erlang:get({This, lastX}) - erlang:get({This, x})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Dy = (((erlang:get({This, lastY}) - erlang:get({This, y})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        (Expected =:= case (erlang:abs(Dx) > erlang:abs(Dy)) of true -> (case (Dx < 0) of true -> "Left"; false -> "Right" end); false -> (case (Dy < 0) of true -> "Up"; false -> "Down" end) end).

