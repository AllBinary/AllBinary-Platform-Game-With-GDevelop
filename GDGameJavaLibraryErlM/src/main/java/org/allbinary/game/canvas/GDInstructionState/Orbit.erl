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
% import org.allbinary.game.canvas.GDExtensionObjectList

-module('Orbit').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, quantity, 0.0),
    allbinary_java:init_field(This, speed, 0.0),
    allbinary_java:init_field(This, radiusX, 0.0),
    allbinary_java:init_field(This, radiusY, 0.0),
    allbinary_java:init_field(This, spin, 0.0),
    allbinary_java:init_field(This, angle, 0.0),
    allbinary_java:init_field(This, depth, 0),
    allbinary_java:init_field(This, fillGap, false),
    allbinary_java:rput({This,offsets}, 'WeakHashMap':new()),
    ok.

'$fields'() -> [quantity, speed, radiusX, radiusY, spin, angle, depth, fillGap, offsets].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
animate(This, State, Center, Factory, Seconds) when is_number(Seconds) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66764'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66764'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66764', child}, {local, ?MODULE, 'N66764', child}, {local, ?MODULE, 'N66764', child}]] end,
        try
        Children = 'ArrayList':new(),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66764', child}, (fun(Target_N66860) -> (erlang:get({Target_N66860, '$class'})):get(Target_N66860, Index) end)(erlang:get({Factory, instances}))),
            case ((not (fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):isDestroyed(Target_N66931) end)(erlang:get({local, ?MODULE, 'N66764', child}))) andalso (fun(Target_N66948) -> (erlang:get({Target_N66948, '$class'})):contains(Target_N66948, erlang:get({local, ?MODULE, 'N66764', child})) end)(erlang:get({Center, linkedGDGameLayerList}))) of
                true ->
                (erlang:get({Children, '$class'})):add(Children, erlang:get({local, ?MODULE, 'N66764', child}));
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N67037) -> (erlang:get({Target_N67037, '$class'})):size(Target_N67037) end)(erlang:get({Factory, instances})) - 1)),
        Count = erlang:max(0, allbinary_java:d2i(erlang:get({This, quantity}))),
        Changed = (Count =/= (erlang:get({Children, '$class'})):size(Children)),
        (fun Loop() -> case ((erlang:get({Children, '$class'})):size(Children) > Count) of true ->
            Removed = (erlang:get({Children, '$class'})):remove(Children, ((((erlang:get({Children, '$class'})):size(Children) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (fun(Target_N67325) -> (erlang:get({Target_N67325, '$class'})):remove(Target_N67325, Removed) end)(erlang:get({Center, linkedGDGameLayerList})),
            (fun(Target_N67364) -> (erlang:get({Target_N67364, '$class'})):remove(Target_N67364, Center) end)(erlang:get({Removed, linkedGDGameLayerList})),
            (fun(Target_N67403) -> (erlang:get({Target_N67403, '$class'})):remove(Target_N67403, Removed) end)(erlang:get({This, offsets})),
            (erlang:get({Removed, '$class'})):setDestroyed(Removed, true),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case ((erlang:get({Children, '$class'})):size(Children) < Count) of true ->
            erlang:put({local, ?MODULE, 'N66764', child}, (erlang:get({Factory, '$class'})):create(Factory, State, (erlang:get({Center, '$class'})):getXP(Center), (erlang:get({Center, '$class'})):getYP(Center), allbinary_java:handout({erlang:get({Center, gdObject}), gdLayerName}))),
            (fun(Target_N67621) -> (erlang:get({Target_N67621, '$class'})):add(Target_N67621, erlang:get({local, ?MODULE, 'N66764', child})) end)(erlang:get({Center, linkedGDGameLayerList})),
            (fun(Target_N67660) -> (erlang:get({Target_N67660, '$class'})):add(Target_N67660, Center) end)(erlang:get({erlang:get({local, ?MODULE, 'N66764', child}), linkedGDGameLayerList})),
            (erlang:get({Children, '$class'})):add(Children, erlang:get({local, ?MODULE, 'N66764', child})),
            Loop();
        false -> ok end end)(),
        erlang:put({This, angle}, (((erlang:get({This, angle}) + (erlang:get({This, speed}) * Seconds))) rem 360.0)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66764', child}, (erlang:get({Children, '$class'})):get(Children, Index)),
            case ((not (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):containsKey(Target_N67912, erlang:get({local, ?MODULE, 'N66764', child})) end)(erlang:get({This, offsets}))) orelse ((Changed andalso erlang:get({This, fillGap})))) of
                true ->
                (fun(Target_N67980) -> (erlang:get({Target_N67980, '$class'})):put(Target_N67980, erlang:get({local, ?MODULE, 'N66764', child}), ((360.0 * float(((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) / float(Count))) end)(erlang:get({This, offsets}));
                false -> ok
            end,
            Radians = (((erlang:get({This, angle}) + (fun(Target_N68107) -> (erlang:get({Target_N68107, '$class'})):get(Target_N68107, erlang:get({local, ?MODULE, 'N66764', child})) end)(erlang:get({This, offsets})))) * math:pi() / 180),
            X = ((erlang:get({Center, '$class'})):getXP(Center) + trunc(erlang:round(((((erlang:get({erlang:get({Center, gdObject}), width}) - erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N66764', child}), gdObject}), width}))) * 0.5) + (erlang:get({This, radiusX}) * math:cos(Radians)))))),
            Y = ((erlang:get({Center, '$class'})):getYP(Center) + trunc(erlang:round(((((erlang:get({erlang:get({Center, gdObject}), height}) - erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N66764', child}), gdObject}), height}))) * 0.5) + (erlang:get({This, radiusY}) * math:sin(Radians)))))),
            Z = ((erlang:get({Center, '$class'})):getZP(Center) + erlang:get({This, depth})),
            Reorder = ((fun(Target_N68620) -> (erlang:get({Target_N68620, '$class'})):getZP(Target_N68620) end)(erlang:get({local, ?MODULE, 'N66764', child})) =/= Z),
            (fun(Target_N68660) -> (erlang:get({Target_N68660, '$class'})):setPosition(Target_N68660, X, Y, Z) end)(erlang:get({local, ?MODULE, 'N66764', child})),
            allbinary_java:rput({erlang:get({erlang:get({local, ?MODULE, 'N66764', child}), gdObject}), zOrder}, Z),
            (fun(Target_N68748) -> (erlang:get({Target_N68748, '$class'})):updateGDObject(Target_N68748, 0) end)(erlang:get({local, ?MODULE, 'N66764', child})),
            case Reorder of
                true ->
                (erlang:get({State, '$class'})):updateDepth(State, erlang:get({local, ?MODULE, 'N66764', child}));
                false -> ok
            end,
            case (erlang:get({This, spin}) /= 0.0) of
                true ->
                (fun(Target_N68853) -> (erlang:get({Target_N68853, '$class'})):rotate(Target_N68853, erlang:get({local, ?MODULE, 'N66764', child}), (erlang:get({This, spin}) * Seconds)) end)(erlang:get({State, eventForces}));
                false -> ok
            end
        end, allbinary_java:seq(0, Count - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66764'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

