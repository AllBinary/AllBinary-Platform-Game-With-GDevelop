%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Background

-module('GD0BackgroundGDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD0GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) ->
        'GD0Background':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) ->
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


