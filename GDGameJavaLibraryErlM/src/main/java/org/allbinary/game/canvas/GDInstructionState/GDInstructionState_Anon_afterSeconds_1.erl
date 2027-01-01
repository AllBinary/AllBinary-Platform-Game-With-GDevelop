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

-module('GDInstructionState_Anon_afterSeconds_1').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, action, undefined),
    ok.

'$fields'() -> [action].


new(Action) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Action),
    This.

'$init'(This, Action) ->
    init_fields(This),
        allbinary_java:rput({This, action}, Action).

run(This) ->
        try
            (fun(Target_N66635) -> (erlang:get({Target_N66635, '$class'})):process(Target_N66635) end)(erlang:get({This, action}))
        catch Class_N66624:Exception_N66624:Stack_N66624 when Exception_N66624 =/= '$break', Exception_N66624 =/= '$continue', (not is_tuple(Exception_N66624) orelse (element(1, Exception_N66624) =/= '$return' andalso element(1, Exception_N66624) =/= '$break' andalso element(1, Exception_N66624) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N66624, [['Exception']]) of
            1 -> Failure = Exception_N66624,
            erlang:error({'IllegalStateException', Failure});
            _ -> erlang:raise(Class_N66624, Exception_N66624, Stack_N66624) end
        end.

