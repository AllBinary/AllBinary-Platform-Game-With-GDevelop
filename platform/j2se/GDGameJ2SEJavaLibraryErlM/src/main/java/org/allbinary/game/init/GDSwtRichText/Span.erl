% Generated Code Do Not Modify
% package org.allbinary.game.init.GDSwtRichText
% import java.awt.BasicStroke
% import java.awt.Color
% import java.awt.Font
% import java.awt.Graphics2D
% import java.awt.RenderingHints
% import java.awt.Shape
% import java.awt.font.FontRenderContext
% import java.awt.font.LineBreakMeasurer
% import java.awt.font.TextAttribute
% import java.awt.font.TextLayout
% import java.awt.geom.AffineTransform
% import java.awt.image.BufferedImage
% import java.awt.image.DataBufferInt
% import java.text.AttributedString
% import java.util.ArrayList
% import java.util.Locale
% import java.util.Objects
% import java.util.WeakHashMap
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.init.GDSwtRichText

-module('Span').
-allbinary_package('org.allbinary.game.init.GDSwtRichText').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'begin', 0),
    allbinary_java:init_field(This, 'end', 0),
    allbinary_java:init_field(This, style, 0),
    allbinary_java:init_field(This, size, 0),
    allbinary_java:init_field(This, color, 0),
    allbinary_java:init_field(This, outline, 0),
    allbinary_java:init_field(This, shadow, 0),
    allbinary_java:init_field(This, spacing, 0.0),
    allbinary_java:init_field(This, family, undefined),
    ok.

'$fields'() -> ['begin', 'end', style, size, color, outline, shadow, spacing, family].


new(Base) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Base),
    This.

'$init'(This, Base) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Base, 'Span')), '$ctor_N66538'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66249} -> apply(?MODULE, AllBinaryCtor_N66249, [This, Base]);
        false ->
    init_fields(This),
        erlang:put({This, size}, erlang:get({Base, size})),
        erlang:put({This, color}, erlang:get({Base, color})),
        erlang:put({This, outline}, case (erlang:get({Base, outlineWidth}) > 0) of true -> erlang:get({Base, outline}); false -> (-1) end),
        erlang:put({This, shadow}, case erlang:get({Base, shadow}) of true -> allbinary_java:handout({Base, shadowColor}); false -> (-1) end),
        allbinary_java:rput({This, family}, erlang:get({Base, family}))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66538'(This, Source) ->
    init_fields(This),
        erlang:put({This, style}, erlang:get({Source, style})),
        erlang:put({This, size}, erlang:get({Source, size})),
        allbinary_java:rput({This, family}, erlang:get({Source, family})),
        erlang:put({This, color}, erlang:get({Source, color})),
        erlang:put({This, spacing}, erlang:get({Source, spacing})),
        erlang:put({This, outline}, erlang:get({Source, outline})),
        erlang:put({This, shadow}, erlang:get({Source, shadow})).


color(Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        begin
            Switch_N66840 = string:lowercase(Value),
            case lists:member(Switch_N66840, ["red"]) of true ->
                throw({'$return', 16#ff0000}); false ->
            case lists:member(Switch_N66840, ["blue"]) of true ->
                throw({'$return', 16#0000ff}); false ->
            case lists:member(Switch_N66840, ["green"]) of true ->
                throw({'$return', 16#008000}); false ->
            case lists:member(Switch_N66840, ["yellow"]) of true ->
                throw({'$return', 16#ffff00}); false ->
            case lists:member(Switch_N66840, ["white"]) of true ->
                throw({'$return', 16#ffffff}); false ->
            case lists:member(Switch_N66840, ["black"]) of true ->
                throw({'$return', 0}); false ->
            begin
                throw({'$return', 'GDRichText':rgb(Value)}) end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

apply(This, Tag) when (is_list(Tag) orelse Tag =:= undefined) ->
        try
        Equal = allbinary_java:index_of(Tag, $=),
        Token = case (Equal < 0) of true -> Tag; false -> string:slice(Tag, 0, (Equal) - (0)) end,
        Value = string:slice(Tag, (((Equal + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        try
            begin
                Switch_N67348 = Token,
                case lists:member(Switch_N67348, ["b"]) of true ->
                    erlang:put({This, style}, (erlang:get({This, style}) bor allbinary_java:handout(allbinary_java:static_key('Font', 'BOLD')))),
                    ok; false ->
                case lists:member(Switch_N67348, ["i"]) of true ->
                    erlang:put({This, style}, (erlang:get({This, style}) bor allbinary_java:handout(allbinary_java:static_key('Font', 'ITALIC')))),
                    ok; false ->
                case lists:member(Switch_N67348, ["color"]) of true ->
                    erlang:put({This, color}, 'Span':color(Value)),
                    ok; false ->
                case lists:member(Switch_N67348, ["outline"]) of true ->
                    erlang:put({This, outline}, 'Span':color(Value)),
                    ok; false ->
                case lists:member(Switch_N67348, ["shadow"]) of true ->
                    erlang:put({This, shadow}, 'Span':color(Value)),
                    ok; false ->
                case lists:member(Switch_N67348, ["font"]) of true ->
                    allbinary_java:rput({This, family}, case string:equal("times", Value, true) of true -> "Serif"; false -> Value end),
                    ok; false ->
                case lists:member(Switch_N67348, ["size"]) of true ->
                    erlang:put({This, size}, erlang:min(512, erlang:max(1, 'Integer':parseInt(Value)))),
                    ok; false ->
                case lists:member(Switch_N67348, ["spacing"]) of true ->
                    erlang:put({This, spacing}, allbinary_java:divide('Double':parseDouble(Value), erlang:max(1, erlang:get({This, size})))),
                    ok; false ->
                begin
                    throw({'$return', false}) end end end end end end end end end
            end,
            throw({'$return', true})
        catch Class_N67340:Exception_N67340:Stack_N67340 when Exception_N67340 =/= '$break', Exception_N67340 =/= '$continue', (not is_tuple(Exception_N67340) orelse (element(1, Exception_N67340) =/= '$return' andalso element(1, Exception_N67340) =/= '$break' andalso element(1, Exception_N67340) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N67340, [['IllegalArgumentException']]) of
            1 -> Invalid = Exception_N67340,
            throw({'$return', false});
            _ -> erlang:raise(Class_N67340, Exception_N67340, Stack_N67340) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

attribute(This, Text) ->
        Font = 'Font':new(erlang:get({This, family}), erlang:get({This, style}), erlang:get({This, size})),
        (erlang:get({Text, '$class'})):addAttribute(Text, allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'FAMILY')), (erlang:get({Font, '$class'})):getFamily(Font), erlang:get({This, 'begin'}), erlang:get({This, 'end'})),
        (erlang:get({Text, '$class'})):addAttribute(Text, allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'SIZE')), float(erlang:get({This, size})), erlang:get({This, 'begin'}), erlang:get({This, 'end'})),
        (erlang:get({Text, '$class'})):addAttribute(Text, allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'FOREGROUND')), 'Color':new(erlang:get({This, color})), erlang:get({This, 'begin'}), erlang:get({This, 'end'})),
        case (erlang:get({Font, '$class'})):isBold(Font) of
            true ->
            (erlang:get({Text, '$class'})):addAttribute(Text, allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'WEIGHT')), allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'WEIGHT_BOLD')), erlang:get({This, 'begin'}), erlang:get({This, 'end'}));
            false -> ok
        end,
        case (erlang:get({Font, '$class'})):isItalic(Font) of
            true ->
            (erlang:get({Text, '$class'})):addAttribute(Text, allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'POSTURE')), allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'POSTURE_OBLIQUE')), erlang:get({This, 'begin'}), erlang:get({This, 'end'}));
            false -> ok
        end,
        case (erlang:get({This, spacing}) /= 0.0) of
            true ->
            (erlang:get({Text, '$class'})):addAttribute(Text, allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'TRACKING')), erlang:get({This, spacing}), erlang:get({This, 'begin'}), erlang:get({This, 'end'}));
            false -> ok
        end.

