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
% package org.allbinary.game.layer.GDPrimitiveDrawing
% import java.util.ArrayList
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.vector.ARectangleFilledAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.CircularIndexUtil
% import org.allbinary.game.layer.GDPrimitiveDrawing

-module('Band').
-allbinary_package('org.allbinary.game.layer.GDPrimitiveDrawing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'x_pBand', undefined),
    allbinary_java:init_field(This, 'upper_pBand', undefined),
    allbinary_java:init_field(This, 'lower_pBand', undefined),
    allbinary_java:init_field(This, 'fill_pBand', 0),
    allbinary_java:init_field(This, 'outline_pBand', 0),
    allbinary_java:init_field(This, 'thickness_pBand', 0),
    ok.

'$fields'() -> ['x_pBand', 'upper_pBand', 'lower_pBand', 'fill_pBand', 'outline_pBand', 'thickness_pBand'].


new(X, Upper, Lower, Painter) when (is_tuple(X) orelse X =:= undefined), (is_tuple(Upper) orelse Upper =:= undefined), (is_tuple(Lower) orelse Lower =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, X, Upper, Lower, Painter),
    This.

'$init'(This, X, Upper, Lower, Painter) when (is_tuple(X) orelse X =:= undefined), (is_tuple(Upper) orelse Upper =:= undefined), (is_tuple(Lower) orelse Lower =:= undefined) ->
    'Animation':'$init'(This),
    init_fields(This),
        allbinary_java:took({This, 'x_pBand'}, X),
        allbinary_java:took({This, 'upper_pBand'}, Upper),
        allbinary_java:took({This, 'lower_pBand'}, Lower),
        erlang:put({This, 'fill_pBand'}, case (erlang:get({Painter, filled}) andalso (erlang:get({Painter, fillOpacity}) > 0)) of true -> erlang:get({Painter, 'fill_pGDPrimitiveDrawing'}); false -> (-1) end),
        erlang:put({This, 'outline_pBand'}, case (erlang:get({Painter, outlineOpacity}) > 0) of true -> erlang:get({Painter, 'outline_pGDPrimitiveDrawing'}); false -> (-1) end),
        erlang:put({This, 'thickness_pBand'}, allbinary_java:handout({Painter, outlineSize})).

paintXY(This, Graphics, Left, Top) when is_integer(Left), is_integer(Top) ->
        try
        case (erlang:get({This, 'fill_pBand'}) >= 0) of
            true ->
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (16#ff000000 bor erlang:get({This, 'fill_pBand'}))),
            Min = ((erlang:get({Graphics, '$class'})):getClipX(Graphics) - Left),
            Max = (Min + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics)),
            lists:foreach(fun(I) ->
                Start = array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pBand'})),
                Width = (((array:get(I, erlang:get({This, 'x_pBand'})) - Start) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                End = erlang:min(Max, array:get(I, erlang:get({This, 'x_pBand'}))),
                lists:foreach(fun(Column) ->
                    Fraction = (float(((((Column - Start) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) / float(Width)),
                    A = (((array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'upper_pBand'})) + trunc(erlang:round((Fraction * float(((((array:get(I, erlang:get({This, 'upper_pBand'})) - array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'upper_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    B = (((array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'lower_pBand'})) + trunc(erlang:round((Fraction * float(((((array:get(I, erlang:get({This, 'lower_pBand'})) - array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'lower_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    (erlang:get({Graphics, '$class'})):drawLine(Graphics, (((Left + Column) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + A) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Left + Column) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + B) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                end, allbinary_java:seq(erlang:max(Min, Start), End - 1))
            end, allbinary_java:seq(1, array:size(erlang:get({This, 'x_pBand'})) - 1));
            false -> ok
        end,
        case (erlang:get({This, 'outline_pBand'}) < 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (16#ff000000 bor erlang:get({This, 'outline_pBand'}))),
        lists:foreach(fun(Offset) ->
            lists:foreach(fun(I) ->
                (erlang:get({Graphics, '$class'})):drawLine(Graphics, (((Left + array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'upper_pBand'}))) - Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Left + array:get(I, erlang:get({This, 'x_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + array:get(I, erlang:get({This, 'upper_pBand'}))) - Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                (erlang:get({Graphics, '$class'})):drawLine(Graphics, (((Left + array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'lower_pBand'}))) + Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Left + array:get(I, erlang:get({This, 'x_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + array:get(I, erlang:get({This, 'lower_pBand'}))) + Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end, allbinary_java:seq(1, array:size(erlang:get({This, 'x_pBand'})) - 1)),
            Last = (((array:size(erlang:get({This, 'x_pBand'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            (erlang:get({Graphics, '$class'})):drawLine(Graphics, ((((Left + array:get(Last, erlang:get({This, 'x_pBand'}))) + Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + array:get(Last, erlang:get({This, 'upper_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Left + array:get(Last, erlang:get({This, 'x_pBand'}))) + Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + array:get(Last, erlang:get({This, 'lower_pBand'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        end, allbinary_java:seq(0, erlang:get({This, 'thickness_pBand'}) - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

