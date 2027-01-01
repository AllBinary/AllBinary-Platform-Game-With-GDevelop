% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDInstruction
% import java.lang.reflect.Array
% import java.lang.reflect.Field
% import java.lang.reflect.Modifier
% import org.allbinary.game.configuration.persistance.GDStructure
% import java.util.HashMap
% import java.util.IdentityHashMap
% import java.util.Map
% import java.util.ArrayList
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDMarchingField
% import org.allbinary.game.layer.GDRectanglePath
% import org.allbinary.game.layer.GDStrokeSurface
% import org.allbinary.game.layer.GDWorldImage
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDRenderView
% import org.allbinary.game.layer.GDChatBubble
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDScreenshot
% import org.allbinary.game.layout.GDPointer
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDObject
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.input.motion.button.TouchScreenTypesFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.util.BasicArrayList
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDInstruction

-module('RayMask').
-allbinary_package('org.allbinary.game.canvas.GDInstruction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, animation, 0),
    allbinary_java:init_field(This, polygons, undefined),
    ok.

'$fields'() -> [name, animation, polygons].


new(Name, Animation, Polygons) when (is_list(Name) orelse Name =:= undefined), is_integer(Animation), (is_tuple(Polygons) orelse Polygons =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Animation, Polygons),
    This.

'$init'(This, Name, Animation, Polygons) when (is_list(Name) orelse Name =:= undefined), is_integer(Animation), (is_tuple(Polygons) orelse Polygons =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, name}, Name),
        erlang:put({This, animation}, Animation),
        allbinary_java:took({This, polygons}, Polygons).

