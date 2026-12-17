% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.vector.ARectangleFilledAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.communication.log.LogUtil

-module('GDRectOnlyPrimitiveDrawing').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing'}, 'ARectangleFilledAnimation':new()),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Animation':'$init'(This),
    init_fields(This).


nextFrame(This) ->
        ok.

addFillColor(This, BasicColor) ->
        (fun(Target_N65938) -> (erlang:get({Target_N65938, '$class'})):setBasicColorP(Target_N65938, BasicColor) end)(erlang:get({This, 'rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing'})).

addFillRectangle(This, X, Y, X2, Y2) when is_integer(X), is_integer(Y), is_integer(X2), is_integer(Y2) ->
        erlang:put({erlang:get({This, 'rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing'}), x}, X),
        erlang:put({erlang:get({This, 'rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing'}), y}, Y),
        (fun(Target_N66100) -> (erlang:get({Target_N66100, '$class'})):setWidth(Target_N66100, (X2 - X)) end)(erlang:get({This, 'rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing'})),
        (fun(Target_N66147) -> (erlang:get({Target_N66147, '$class'})):setHeight(Target_N66147, (Y2 - Y)) end)(erlang:get({This, 'rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing'}));
addFillRectangle(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':addFillRectangle(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):paintXY(Target_N66302, Graphics, erlang:get({This, x}), erlang:get({This, y})) end)(erlang:get({This, 'rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing'}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        ok;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

