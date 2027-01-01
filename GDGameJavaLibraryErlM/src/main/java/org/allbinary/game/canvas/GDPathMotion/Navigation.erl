% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPathMotion
% import javax.microedition.lcdui.Graphics
% import java.util.ArrayList
% import java.util.Collections
% import java.util.PriorityQueue
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDPathMotion

-module('Navigation').
-allbinary_package('org.allbinary.game.canvas.GDPathMotion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% Java interface


findPath(This, StartX, StartY, EndX, EndY) when is_number(StartX), is_number(StartY), is_number(EndX), is_number(EndY) ->
    erlang:error({abstract_method, findPath}).

