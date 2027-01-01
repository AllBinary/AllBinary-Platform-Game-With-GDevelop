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

-module('GDInstruction_Anon_change_1').
-allbinary_package('org.allbinary.game.canvas.GDInstruction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.

'$fields'() -> [jouter].


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    init_fields(This),
        allbinary_java:rput({This, jouter}, Jouter).

run(This) ->
        try
            (fun(Target_N66636) -> (erlang:get({Target_N66636, '$class'})):execute(Target_N66636) end)(erlang:get({This, jouter}))
        catch Class_N66625:Exception_N66625:Stack_N66625 when Exception_N66625 =/= '$break', Exception_N66625 =/= '$continue', (not is_tuple(Exception_N66625) orelse (element(1, Exception_N66625) =/= '$return' andalso element(1, Exception_N66625) =/= '$break' andalso element(1, Exception_N66625) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N66625, [['Exception']]) of
            1 -> Error = Exception_N66625,
            erlang:error({'IllegalStateException', Error});
            _ -> erlang:raise(Class_N66625, Exception_N66625, Stack_N66625) end
        end.

