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

-module('Response').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, generation, 0),
    allbinary_java:init_field(This, destination, undefined),
    allbinary_java:init_field(This, body, undefined),
    allbinary_java:init_field(This, continuation, undefined),
    ok.

'$fields'() -> [generation, destination, body, continuation].


new(Generation, Destination, Body, Continuation) when is_integer(Generation), (is_list(Destination) orelse Destination =:= undefined), (is_list(Body) orelse Body =:= undefined), (is_tuple(Continuation) orelse Continuation =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Generation, Destination, Body, Continuation),
    This.

'$init'(This, Generation, Destination, Body, Continuation) when is_integer(Generation), (is_list(Destination) orelse Destination =:= undefined), (is_list(Body) orelse Body =:= undefined), (is_tuple(Continuation) orelse Continuation =:= undefined) ->
    init_fields(This),
        allbinary_java:took({This, continuation}, Continuation),
        erlang:put({This, generation}, Generation),
        allbinary_java:rput({This, destination}, Destination),
        allbinary_java:rput({This, body}, Body).

