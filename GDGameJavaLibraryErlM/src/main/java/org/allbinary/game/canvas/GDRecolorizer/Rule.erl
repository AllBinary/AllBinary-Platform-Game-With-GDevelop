% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDRecolorizer
% import java.util.HashMap
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.canvas.GDRecolorizer
% import org.allbinary.game.canvas.GDRecolorizer.Hsl
% import org.allbinary.game.canvas.GDInstructionOperands

-module('Rule').
-allbinary_package('org.allbinary.game.canvas.GDRecolorizer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'from_pRule', undefined),
    allbinary_java:init_field(This, 'to_pRule', undefined),
    allbinary_java:init_field(This, 'hueScope_pRule', 0.0),
    allbinary_java:init_field(This, 'saturationScope_pRule', 0.0),
    allbinary_java:init_field(This, 'lightnessScope_pRule', 0.0),
    ok.

'$fields'() -> ['from_pRule', 'to_pRule', 'hueScope_pRule', 'saturationScope_pRule', 'lightnessScope_pRule'].


new(From, To, Hue, Saturation, Lightness) when is_integer(From), is_integer(To), is_number(Hue), is_number(Saturation), is_number(Lightness) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, From, To, Hue, Saturation, Lightness),
    This.

'$init'(This, From, To, Hue, Saturation, Lightness) when is_integer(From), is_integer(To), is_number(Hue), is_number(Saturation), is_number(Lightness) ->
    init_fields(This),
        allbinary_java:rput({This, 'from_pRule'}, 'Hsl':new(From)),
        allbinary_java:rput({This, 'to_pRule'}, 'Hsl':new(To)),
        erlang:put({This, 'hueScope_pRule'}, erlang:max(0, (Hue / 360.0))),
        erlang:put({This, 'saturationScope_pRule'}, erlang:max(0, (Saturation / 100.0))),
        erlang:put({This, 'lightnessScope_pRule'}, erlang:max(0, (Lightness / 100.0))).

clamp(Value) when is_number(Value) ->
        erlang:max(0, erlang:min(1, Value)).

wrap(Value) when is_number(Value) ->
        (Value - erlang:floor(Value)).

matches(This, Pixel) ->
        Difference = ('Rule':wrap(((erlang:get({Pixel, hue}) - erlang:get({erlang:get({This, 'from_pRule'}), hue})) + 0.5)) - 0.5),
        (((((erlang:get({This, 'hueScope_pRule'}) >= 0.5) orelse (erlang:abs(Difference) =< erlang:get({This, 'hueScope_pRule'})))) andalso (erlang:abs((erlang:get({Pixel, saturation}) - erlang:get({erlang:get({This, 'from_pRule'}), saturation}))) =< erlang:get({This, 'saturationScope_pRule'}))) andalso (erlang:abs((erlang:get({Pixel, lightness}) - erlang:get({erlang:get({This, 'from_pRule'}), lightness}))) =< erlang:get({This, 'lightnessScope_pRule'}))).

rgb(This, Pixel) ->
        Hue = (360 * (case (erlang:get({Pixel, saturation}) =:= 0) of true -> erlang:get({erlang:get({This, 'to_pRule'}), hue}); false -> 'Rule':wrap(((erlang:get({Pixel, hue}) - erlang:get({erlang:get({This, 'from_pRule'}), hue})) + erlang:get({erlang:get({This, 'to_pRule'}), hue}))) end)),
        Saturation = case (erlang:get({Pixel, lightness}) > 0.999) of true -> erlang:get({erlang:get({This, 'to_pRule'}), saturation}); false -> 'Rule':clamp(((erlang:get({Pixel, saturation}) + erlang:get({erlang:get({This, 'to_pRule'}), saturation})) - erlang:get({erlang:get({This, 'from_pRule'}), saturation}))) end,
        Lightness = 'Rule':clamp(((erlang:get({Pixel, lightness}) + erlang:get({erlang:get({This, 'to_pRule'}), lightness})) - erlang:get({erlang:get({This, 'from_pRule'}), lightness}))),
        ((('GDInstructionOperands':channel(Hue, Saturation, Lightness, 0) bsl 16) bor ('GDInstructionOperands':channel(Hue, Saturation, Lightness, 8) bsl 8)) bor 'GDInstructionOperands':channel(Hue, Saturation, Lightness, 4)).

