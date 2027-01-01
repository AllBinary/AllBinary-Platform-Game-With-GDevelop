% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDRecolorizer
% import java.util.HashMap
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.canvas.GDRecolorizer

-module('Hsl').
-allbinary_package('org.allbinary.game.canvas.GDRecolorizer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, hue, 0.0),
    allbinary_java:init_field(This, saturation, 0.0),
    allbinary_java:init_field(This, lightness, 0.0),
    ok.

'$fields'() -> [hue, saturation, lightness].


new(Color) when is_integer(Color) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Color),
    This.

'$init'(This, Color) when is_integer(Color) ->
    init_fields(This),
        (erlang:get({This, '$class'})):set(This, Color).

set(This, Color) when is_integer(Color) ->
        R = (float((((Color bsr 16) band 255))) / 255.0),
        G = (float((((Color bsr 8) band 255))) / 255.0),
        B = (float(((Color band 255))) / 255.0),
        High = erlang:max(R, erlang:max(G, B)),
        Low = erlang:min(R, erlang:min(G, B)),
        Range = (High - Low),
        erlang:put({This, lightness}, (((High + Low)) / 2.0)),
        case (Range == 0.0) of
            true ->
            erlang:put({This, hue}, 0.0),
            erlang:put({This, saturation}, 0.0);
            false ->
            erlang:put({This, saturation}, (Range / (case (erlang:get({This, lightness}) > 0.5) of true -> ((2.0 - High) - Low); false -> (High + Low) end))),
            case (High == R) of
                true ->
                erlang:put({This, hue}, ((((G - B)) / Range) + float((case (G < B) of true -> 6; false -> 0 end))));
                false ->
                case (High == G) of
                true ->
                erlang:put({This, hue}, ((((B - R)) / Range) + 2.0));
                false ->
                erlang:put({This, hue}, ((((R - G)) / Range) + 4.0))
            end
            end,
            erlang:put({This, hue}, (erlang:get({This, hue}) / 6.0))
        end.

