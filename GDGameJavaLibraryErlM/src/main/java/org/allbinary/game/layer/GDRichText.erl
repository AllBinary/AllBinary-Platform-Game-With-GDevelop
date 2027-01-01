% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDRichText.GDRichText_Renderer
% import org.allbinary.game.layer.GDGameLayer

-module('GDRichText').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'NONE'}, 'GDRichText':new()),
    allbinary_java:rput({?MODULE, renderer}, 'GDRichText_Renderer':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, markup, false),
    erlang:put({This,family}, "Arial"),
    erlang:put({This,align}, "left"),
    erlang:put({This,size}, 24),
    erlang:put({This,fontScale}, 1.0),
    erlang:put({This,fontPixels}, 24.0),
    allbinary_java:init_field(This, naturalWrap, 0.0),
    allbinary_java:init_field(This, wrap, 0),
    erlang:put({This,color}, 16#ffffff),
    allbinary_java:init_field(This, outline, 0),
    allbinary_java:init_field(This, outlineWidth, 0),
    allbinary_java:init_field(This, shadow, false),
    allbinary_java:init_field(This, shadowColor, 0),
    allbinary_java:init_field(This, distance, 0),
    allbinary_java:init_field(This, direction, 0.0),
    allbinary_java:init_field(This, drawnLines, 0),
    allbinary_java:init_field(This, drawnStyles, 0),
    ok.

'$fields'() -> [markup, family, align, size, fontScale, fontPixels, naturalWrap, wrap, color, outline, outlineWidth, shadow, shadowColor, distance, direction, drawnLines, drawnStyles].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


install(Renderer) ->
        allbinary_java:rput(allbinary_java:static_key('GDRichText', renderer), Renderer).

refreshDimensions(This) ->
        erlang:put({This, size}, erlang:max(1, trunc(erlang:round((erlang:get({This, fontPixels}) * erlang:get({This, fontScale})))))),
        erlang:put({This, wrap}, erlang:max(0, trunc(erlang:round((erlang:get({This, naturalWrap}) * erlang:get({This, fontScale})))))).

configure(This, Font, Alignment, FontSize, Color, Width) when (is_list(Font) orelse Font =:= undefined), (is_list(Alignment) orelse Alignment =:= undefined), is_integer(FontSize), is_integer(Color), is_integer(Width) ->
        erlang:put({This, markup}, true),
        allbinary_java:rput({This, family}, Font),
        allbinary_java:rput({This, align}, Alignment),
        erlang:put({This, size}, FontSize),
        erlang:put({This, fontPixels}, float(FontSize)),
        erlang:put({This, naturalWrap}, float(Width)),
        erlang:put({This, color}, Color),
        erlang:put({This, wrap}, Width).

configureOutlined(This, Alignment, FontSize, Color, Width, StrokeColor, StrokeWidth) when (is_list(Alignment) orelse Alignment =:= undefined), is_integer(FontSize), is_integer(Color), is_integer(Width), (is_list(StrokeColor) orelse StrokeColor =:= undefined), is_integer(StrokeWidth) ->
        (erlang:get({This, '$class'})):configure(This, erlang:get({This, family}), Alignment, FontSize, Color, Width),
        erlang:put({This, markup}, false),
        erlang:put({This, outline}, 'GDRichText':rgb(StrokeColor)),
        erlang:put({This, outlineWidth}, StrokeWidth).

rgb(Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        case lists:prefix("#", Value) of
            true ->
            throw({'$return', 'Integer':parseInt(string:slice(Value, 1), 16)});
            false -> ok
        end,
        First = allbinary_java:index_of(Value, $;),
        Last = allbinary_java:last_index_of(Value, $;),
        case ((First =< 0) orelse (First =:= Last)) of
            true ->
            erlang:error({'IllegalArgumentException', Value});
            false -> ok
        end,
        (((('Integer':parseInt(string:slice(Value, 0, (First) - (0))) bsl 16)) bor (('Integer':parseInt(string:slice(Value, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Last) - ((((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) bsl 8))) bor 'Integer':parseInt(string:slice(Value, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67750) -> (erlang:get({Target_N67750, '$class'})):paint(Target_N67750, This, Graphics, Layer, X, Y) end)(erlang:get(allbinary_java:static_key('GDRichText', renderer))).

