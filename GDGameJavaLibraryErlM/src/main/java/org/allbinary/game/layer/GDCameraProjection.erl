% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.util.BasicArrayList

-module('GDCameraProjection').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDCameraProjection':new()),
    ok.

init_fields(This) ->
    ok.

'$fields'() -> [].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDCameraProjection', instance)).

install(Projection) ->
        allbinary_java:rput(allbinary_java:static_key('GDCameraProjection', instance), Projection).

prepareSprite(This, Animation) ->
        ok.

beginOpacity(This, Graphics, Fraction) when is_number(Fraction) ->
        1.0.

endOpacity(This, Graphics, Previous) when is_number(Previous) ->
        ok.

% throws Exception
textBackdrop(This, Layer, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        ok.

labelButtons(This, Buttons) ->
        ok.

beginLighting(This, Graphics) ->
        Graphics.

finishLighting(This, Screen, Scene) ->
        ok.

publishFrame(This, Scene) ->
        ok.

readFrame(This, Graphics, Pixels, Width, Height) when (is_tuple(Pixels) orelse Pixels =:= undefined), is_integer(Width), is_integer(Height) ->
        false.

clipViewport(This, Graphics, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        (erlang:get({Graphics, '$class'})):clipRect(Graphics, X, Y, Width, Height),
        0.

restoreViewport(This, Graphics, Saved, X, Y, Width, Height) when is_integer(Saved), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        (erlang:get({Graphics, '$class'})):setClip(Graphics, X, Y, Width, Height).

viewport(This, Graphics, X, Y, ScaleX, ScaleY) when is_integer(X), is_integer(Y), is_number(ScaleX), is_number(ScaleY) ->
        false.

supportsSliderRotation(This) ->
        false.

rotateSlider(This, Graphics, Zoom, Angle, CenterX, CenterY) when is_number(Zoom), is_integer(Angle), is_integer(CenterX), is_integer(CenterY) ->
        ok.

supportsWidthScale(This) ->
        false.

scaleWidth(This, Graphics, WidthScale, OriginX) when is_number(WidthScale), is_integer(OriginX) ->
        Graphics.

reflect(This, Graphics, Zoom, Y, Height) when is_number(Zoom), is_integer(Y), is_integer(Height) ->
        (erlang:get({This, '$class'})):transform(This, Graphics, Zoom).

transform(This, Graphics, Zoom) when is_number(Zoom) ->
        ok.

