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
% import org.allbinary.game.canvas.GDGlobals.Channel
% import org.allbinary.game.canvas.GDGlobals

-module('Fade').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'channels_pFade', undefined),
    allbinary_java:init_field(This, 'index_pFade', 0),
    allbinary_java:init_field(This, 'channel_pFade', undefined),
    allbinary_java:init_field(This, 'initial_pFade', 0),
    allbinary_java:init_field(This, 'target_pFade', 0),
    allbinary_java:rput({This,'start_pFade'}, erlang:system_time(millisecond)),
    allbinary_java:init_field(This, 'duration_pFade', 0),
    ok.

'$fields'() -> ['channels_pFade', 'index_pFade', 'channel_pFade', 'initial_pFade', 'target_pFade', 'start_pFade', 'duration_pFade'].


new(Channels, Index, Target, Duration) when is_integer(Index), is_integer(Target), is_integer(Duration) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Channels, Index, Target, Duration),
    This.

'$init'(This, Channels, Index, Target, Duration) when is_integer(Index), is_integer(Target), is_integer(Duration) ->
    init_fields(This),
        allbinary_java:rput({This, 'channels_pFade'}, Channels),
        erlang:put({This, 'index_pFade'}, Index),
        allbinary_java:rput({This, 'channel_pFade'}, (erlang:get({Channels, '$class'})):get(Channels, Index)),
        erlang:put({This, 'initial_pFade'}, erlang:get({erlang:get({This, 'channel_pFade'}), volume})),
        erlang:put({This, 'target_pFade'}, erlang:max(0, erlang:min(100, Target))),
        erlang:put({This, 'duration_pFade'}, Duration).

step(This, Now) when is_integer(Now) ->
        try
        case ((fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):get(Target_N67228, erlang:get({This, 'index_pFade'})) end)(erlang:get({This, 'channels_pFade'})) =/= erlang:get({This, 'channel_pFade'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        Ratio = case (erlang:get({This, 'duration_pFade'}) =< 0) of true -> 1; false -> erlang:min(1, (erlang:max(0, (((Now - erlang:get({This, 'start_pFade'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) / float(erlang:get({This, 'duration_pFade'})))) end,
        Volume = trunc(erlang:round((float(erlang:get({This, 'initial_pFade'})) + (float(((((erlang:get({This, 'target_pFade'}) - erlang:get({This, 'initial_pFade'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Ratio)))),
        (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):setVolume(Target_N67561, Volume) end)(erlang:get({This, 'channel_pFade'})),
        erlang:put({erlang:get({This, 'channel_pFade'}), volumeFraction}, 0),
        (Ratio >= 1.0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

