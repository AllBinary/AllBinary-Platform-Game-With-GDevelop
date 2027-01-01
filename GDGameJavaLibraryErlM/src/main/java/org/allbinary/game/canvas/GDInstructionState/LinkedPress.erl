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

-module('LinkedPress').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'slots_pLinkedPress', undefined),
    allbinary_java:init_field(This, 'sourceSlot_pLinkedPress', 0),
    allbinary_java:init_field(This, 'targetSlot_pLinkedPress', 0),
    allbinary_java:init_field(This, 'previousSource_pLinkedPress', undefined),
    allbinary_java:init_field(This, 'previousTarget_pLinkedPress', undefined),
    allbinary_java:init_field(This, 'previousPicks_pLinkedPress', undefined),
    ok.

'$fields'() -> ['slots_pLinkedPress', 'sourceSlot_pLinkedPress', 'targetSlot_pLinkedPress', 'previousSource_pLinkedPress', 'previousTarget_pLinkedPress', 'previousPicks_pLinkedPress'].


new(Slots, SourceSlot, TargetSlot, Picks) when (is_tuple(Slots) orelse Slots =:= undefined), is_integer(SourceSlot), is_integer(TargetSlot) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Slots, SourceSlot, TargetSlot, Picks),
    This.

'$init'(This, Slots, SourceSlot, TargetSlot, Picks) when (is_tuple(Slots) orelse Slots =:= undefined), is_integer(SourceSlot), is_integer(TargetSlot) ->
    init_fields(This),
        allbinary_java:took({This, 'slots_pLinkedPress'}, Slots),
        erlang:put({This, 'sourceSlot_pLinkedPress'}, SourceSlot),
        erlang:put({This, 'targetSlot_pLinkedPress'}, TargetSlot),
        allbinary_java:rput({This, 'previousSource_pLinkedPress'}, array:get(SourceSlot, Slots)),
        allbinary_java:rput({This, 'previousTarget_pLinkedPress'}, array:get(TargetSlot, Slots)),
        allbinary_java:rput({This, 'previousPicks_pLinkedPress'}, 'HashMap':new(Picks)).

