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

-module('Attachment').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, base, undefined),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    allbinary_java:init_field(This, start, 0),
    allbinary_java:init_field(This, offset, 0),
    allbinary_java:init_field(This, baseX, 0.0),
    allbinary_java:init_field(This, baseY, 0.0),
    allbinary_java:init_field(This, lastX, 0.0),
    allbinary_java:init_field(This, lastY, 0.0),
    ok.

'$fields'() -> [base, dx, dy, start, offset, baseX, baseY, lastX, lastY].


new(Child, Base) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Child, Base),
    This.

'$init'(This, Child, Base) ->
    init_fields(This),
        allbinary_java:rput({This, base}, Base),
        erlang:put({This, start}, (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):'Angle'(Target_N66808) end)(erlang:get({Base, gdObject}))),
        erlang:put({This, baseX}, erlang:max(0.0001, erlang:abs(allbinary_java:handout({erlang:get({Base, gdObject}), scaleX})))),
        erlang:put({This, baseY}, erlang:max(0.0001, erlang:abs(allbinary_java:handout({erlang:get({Base, gdObject}), scaleY})))),
        erlang:put({This, lastX}, erlang:get({This, baseX})),
        erlang:put({This, lastY}, erlang:get({This, baseY})),
        erlang:put({This, offset}, ((fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):'Angle'(Target_N67090) end)(erlang:get({Child, gdObject})) - erlang:get({This, start}))),
        erlang:put({This, dx}, ((fun(Target_N67150) -> (erlang:get({Target_N67150, '$class'})):'CenterX'(Target_N67150) end)(erlang:get({Child, gdObject})) - (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):'CenterX'(Target_N67174) end)(erlang:get({Base, gdObject})))),
        erlang:put({This, dy}, ((fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):'CenterY'(Target_N67223) end)(erlang:get({Child, gdObject})) - (fun(Target_N67247) -> (erlang:get({Target_N67247, '$class'})):'CenterY'(Target_N67247) end)(erlang:get({Base, gdObject})))).

% throws Exception
apply(This, Child) ->
        Angle = (fun(Target_N67358) -> (erlang:get({Target_N67358, '$class'})):'Angle'(Target_N67358) end)(erlang:get({erlang:get({This, base}), gdObject})),
        Radians = (((((Angle - erlang:get({This, start})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * math:pi() / 180),
        Cos = math:cos(Radians),
        Sin = math:sin(Radians),
        Sx = erlang:max(0.0001, erlang:abs(allbinary_java:handout({erlang:get({erlang:get({This, base}), gdObject}), scaleX}))),
        Sy = erlang:max(0.0001, erlang:abs(allbinary_java:handout({erlang:get({erlang:get({This, base}), gdObject}), scaleY}))),
        Dx = ((float(erlang:get({This, dx})) * Sx) / erlang:get({This, baseX})),
        Dy = ((float(erlang:get({This, dy})) * Sy) / erlang:get({This, baseY})),
        case ((Sx /= erlang:get({This, lastX})) orelse (Sy /= erlang:get({This, lastY}))) of
            true ->
            allbinary_java:rput({erlang:get({Child, gdObject}), scaleX}, (erlang:get({erlang:get({Child, gdObject}), scaleX}) * (Sx / erlang:get({This, lastX})))),
            allbinary_java:rput({erlang:get({Child, gdObject}), scaleY}, (erlang:get({erlang:get({Child, gdObject}), scaleY}) * (Sy / erlang:get({This, lastY})))),
            (erlang:get({Child, '$class'})):updateSize(Child),
            erlang:put({This, lastX}, Sx),
            erlang:put({This, lastY}, Sy);
            false -> ok
        end,
        (erlang:get({Child, '$class'})):setPosition(Child, (((fun(Target_N68204) -> (erlang:get({Target_N68204, '$class'})):'CenterX'(Target_N68204) end)(erlang:get({erlang:get({This, base}), gdObject})) + trunc(erlang:round(((Dx * Cos) - (Dy * Sin))))) - allbinary_java:divide(erlang:get({erlang:get({Child, gdObject}), width}), 2)), (((fun(Target_N68348) -> (erlang:get({Target_N68348, '$class'})):'CenterY'(Target_N68348) end)(erlang:get({erlang:get({This, base}), gdObject})) + trunc(erlang:round(((Dx * Sin) + (Dy * Cos))))) - allbinary_java:divide(erlang:get({erlang:get({Child, gdObject}), height}), 2)), (erlang:get({Child, '$class'})):getZP(Child)),
        (fun(Target_N68506) -> (erlang:get({Target_N68506, '$class'})):setAngle(Target_N68506, ((((((Angle + erlang:get({This, offset})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 16#8000) band 16#FFFF - 16#8000), Child) end)(erlang:get({Child, gdObject})),
        (erlang:get({Child, '$class'})):updateGDObject(Child, 0).

