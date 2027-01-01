% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage

-module('GDButtonEffect').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDButtonEffect':new()),
    ok.

init_fields(This) ->
    erlang:put({This,'mode_pGDButtonEffect'}, ""),
    erlang:put({This,'state_pGDButtonEffect'}, ""),
    erlang:put({This,'target_pGDButtonEffect'}, ""),
    erlang:put({This,'easing_pGDButtonEffect'}, ""),
    allbinary_java:init_field(This, 'start_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'duration_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'from_pGDButtonEffect', 0.0),
    allbinary_java:init_field(This, 'to_pGDButtonEffect', 0.0),
    allbinary_java:init_field(This, 'value_pGDButtonEffect', 0.0),
    erlang:put({This,'color_pGDButtonEffect'}, 16#ffffff),
    allbinary_java:init_field(This, 'fromColor_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'toColor_pGDButtonEffect', 0),
    erlang:put({This,'source_pGDButtonEffect'}, array:new(0, {default, 0})),
    erlang:put({This,'output_pGDButtonEffect'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'width_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'height_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'drawWidth_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'drawHeight_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'thickness_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'edge_pGDButtonEffect', 0),
    allbinary_java:init_field(This, 'outlined_pGDButtonEffect', false),
    erlang:put({This,'outline_pGDButtonEffect'}, array:new(0, {default, 0})),
    ok.

'$fields'() -> ['mode_pGDButtonEffect', 'state_pGDButtonEffect', 'target_pGDButtonEffect', 'easing_pGDButtonEffect', 'start_pGDButtonEffect', 'duration_pGDButtonEffect', 'from_pGDButtonEffect', 'to_pGDButtonEffect', 'value_pGDButtonEffect', 'color_pGDButtonEffect', 'fromColor_pGDButtonEffect', 'toColor_pGDButtonEffect', 'source_pGDButtonEffect', 'output_pGDButtonEffect', 'width_pGDButtonEffect', 'height_pGDButtonEffect', 'drawWidth_pGDButtonEffect', 'drawHeight_pGDButtonEffect', 'thickness_pGDButtonEffect', 'edge_pGDButtonEffect', 'outlined_pGDButtonEffect', 'outline_pGDButtonEffect'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Mode, Asset, Thickness, Outline) when (is_list(Mode) orelse Mode =:= undefined), (is_list(Asset) orelse Asset =:= undefined), is_integer(Thickness), (is_list(Outline) orelse Outline =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Mode, Asset, Thickness, Outline),
    This.

'$init'(This, Mode, Asset, Thickness, Outline) when (is_list(Mode) orelse Mode =:= undefined), (is_list(Asset) orelse Asset =:= undefined), is_integer(Thickness), (is_list(Outline) orelse Outline =:= undefined) ->
    init_fields(This),
        try
        allbinary_java:rput({This, 'mode_pGDButtonEffect'}, Mode),
        erlang:put({This, 'thickness_pGDButtonEffect'}, Thickness),
        case (not (erlang:get({Outline, '$class'})):isEmpty(Outline)) of
            true ->
            erlang:put({This, 'edge_pGDButtonEffect'}, 'GDRichText':rgb(Outline));
            false -> ok
        end,
        case (lists:suffix("ButtonAnimationName", Mode) orelse lists:suffix("ButtonAngleTween", Mode)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Image = 'GDWorldImage':load(Asset),
        erlang:put({This, 'width_pGDButtonEffect'}, (erlang:get({Image, '$class'})):getWidth(Image)),
        erlang:put({This, 'height_pGDButtonEffect'}, (erlang:get({Image, '$class'})):getHeight(Image)),
        erlang:put({This, 'source_pGDButtonEffect'}, array:new((((erlang:get({This, 'width_pGDButtonEffect'}) * erlang:get({This, 'height_pGDButtonEffect'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N66789 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({This, 'source_pGDButtonEffect'}), 0, erlang:get({This, 'width_pGDButtonEffect'}), 0, 0, erlang:get({This, 'width_pGDButtonEffect'}), erlang:get({This, 'height_pGDButtonEffect'})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N66806 -> allbinary_java:out_array_back({This, 'source_pGDButtonEffect'}, OutArray_N66806) end, OutArrayCall_N66789 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

target(This) ->
        erlang:get({This, 'target_pGDButtonEffect'}).

value(This) ->
        erlang:get({This, 'value_pGDButtonEffect'}).

color(This) ->
        erlang:get({This, 'color_pGDButtonEffect'}).

ease(This, T) when is_number(T) ->
        try
        case ("easeOutQuad" =:= erlang:get({This, 'easing_pGDButtonEffect'})) of
            true ->
            throw({'$return', (T * ((2.0 - T)))});
            false -> ok
        end,
        case ("easeInOutQuad" =:= erlang:get({This, 'easing_pGDButtonEffect'})) of
            true ->
            throw({'$return', case (T < 0.5) of true -> ((2.0 * T) * T); false -> (1.0 - ((2.0 * ((1.0 - T))) * ((1.0 - T)))) end});
            false -> ok
        end,
        case ("easeOutBounce" =:= erlang:get({This, 'easing_pGDButtonEffect'})) of
            true ->
            case (T < (1.0 / 2.75)) of
                true ->
                throw({'$return', ((7.5625 * T) * T)});
                false -> ok
            end,
            Shift = case (T < (2.0 / 2.75)) of true -> 1.5; false -> case (T < (2.5 / 2.75)) of true -> 2.25; false -> 2.625 end end,
            Bump = (T - (Shift / 2.75)),
            throw({'$return', (((7.5625 * Bump) * Bump) + (case (Shift == 1.5) of true -> 0.75; false -> case (Shift == 2.25) of true -> 0.9375; false -> 0.984375 end end))});
            false -> ok
        end,
        T
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
update(This, Layer, Next, Requested, Now, Easing, Millis) when (is_list(Next) orelse Next =:= undefined), (is_list(Requested) orelse Requested =:= undefined), is_integer(Now), (is_list(Easing) orelse Easing =:= undefined), is_integer(Millis) ->
        try
        Changed = (not (Next =:= erlang:get({This, 'state_pGDButtonEffect'}))),
        case Changed of
            true ->
            erlang:put({This, 'duration_pGDButtonEffect'}, case (erlang:get({This, 'state_pGDButtonEffect'}) =:= "") of true -> 0; false -> Millis end),
            allbinary_java:rput({This, 'state_pGDButtonEffect'}, Next),
            erlang:put({This, 'start_pGDButtonEffect'}, Now),
            allbinary_java:rput({This, 'easing_pGDButtonEffect'}, Easing),
            allbinary_java:rput({This, 'target_pGDButtonEffect'}, Requested),
            case lists:suffix("ButtonAnimationName", erlang:get({This, 'mode_pGDButtonEffect'})) of
                true ->
                case ((not (Requested =:= "")) andalso (fun(Target_N68124) -> (erlang:get({Target_N68124, '$class'})):setAnimation(Target_N68124, (fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):getAnimation(Target_N68149, Requested) end)(erlang:get({Layer, gdObject}))) end)(erlang:get({Layer, gdObject}))) of
                    true ->
                    (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                    false -> ok
                end,
                throw({'$return', ok});
                false -> ok
            end,
            case lists:suffix("ButtonColorTintTween", erlang:get({This, 'mode_pGDButtonEffect'})) of
                true ->
                erlang:put({This, 'fromColor_pGDButtonEffect'}, erlang:get({This, 'color_pGDButtonEffect'})),
                erlang:put({This, 'toColor_pGDButtonEffect'}, 'GDRichText':rgb(Requested));
                false ->
                case (not lists:suffix("ButtonObjectEffects", erlang:get({This, 'mode_pGDButtonEffect'}))) of
                true ->
                erlang:put({This, 'from_pGDButtonEffect'}, erlang:get({This, 'value_pGDButtonEffect'})),
                erlang:put({This, 'to_pGDButtonEffect'}, 'Double':parseDouble(Requested));
                false -> ok
            end
            end;
            false ->
            case (erlang:get({This, 'duration_pGDButtonEffect'}) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end
        end,
        Elapsed = erlang:max(0, (((Now - erlang:get({This, 'start_pGDButtonEffect'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        case (Elapsed >= erlang:get({This, 'duration_pGDButtonEffect'})) of
            true ->
            erlang:put({This, 'duration_pGDButtonEffect'}, 0);
            false -> ok
        end,
        Progress = case (erlang:get({This, 'duration_pGDButtonEffect'}) =:= 0) of true -> 1; false -> (erlang:get({This, '$class'})):ease(This, (float(Elapsed) / float(erlang:get({This, 'duration_pGDButtonEffect'})))) end,
        erlang:put({This, 'value_pGDButtonEffect'}, (erlang:get({This, 'from_pGDButtonEffect'}) + (((erlang:get({This, 'to_pGDButtonEffect'}) - erlang:get({This, 'from_pGDButtonEffect'}))) * Progress))),
        case lists:suffix("ButtonAngleTween", erlang:get({This, 'mode_pGDButtonEffect'})) of
            true ->
            (fun(Target_N68816) -> (erlang:get({Target_N68816, '$class'})):setAngle(Target_N68816, trunc(erlang:round(erlang:get({This, 'value_pGDButtonEffect'}))), Layer) end)(erlang:get({Layer, gdObject})),
            throw({'$return', ok});
            false -> ok
        end,
        case lists:suffix("ButtonScaleTween", erlang:get({This, 'mode_pGDButtonEffect'})) of
            true ->
            allbinary_java:rput({erlang:get({Layer, gdObject}), scaleX}, erlang:get({This, 'value_pGDButtonEffect'})),
            allbinary_java:rput({erlang:get({Layer, gdObject}), scaleY}, erlang:get({This, 'value_pGDButtonEffect'}));
            false -> ok
        end,
        case lists:suffix("ButtonColorTintTween", erlang:get({This, 'mode_pGDButtonEffect'})) of
            true ->
            erlang:put({This, 'color_pGDButtonEffect'}, 0),
            lists:foreach(fun(Shift) ->
                A = (((((erlang:get({This, 'fromColor_pGDButtonEffect'})) band 16#FFFFFFFF) bsr (Shift))) band 255),
                B = (((((erlang:get({This, 'toColor_pGDButtonEffect'})) band 16#FFFFFFFF) bsr (Shift))) band 255),
                erlang:put({This, 'color_pGDButtonEffect'}, (erlang:get({This, 'color_pGDButtonEffect'}) bor (((trunc(erlang:round((float(A) + (float(((((B - A) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Progress)))) bsl Shift) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
            end, allbinary_java:seq(0, 16, 8));
            false -> ok
        end,
        (erlang:get({This, '$class'})):rasterize(This, Layer)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

rasterize(This, Layer) ->
        try
        case (array:size(erlang:get({This, 'source_pGDButtonEffect'})) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Scale = lists:suffix("ButtonScaleTween", erlang:get({This, 'mode_pGDButtonEffect'})),
        erlang:put({This, 'drawWidth_pGDButtonEffect'}, erlang:max(1, case Scale of true -> trunc(erlang:round((float(erlang:get({This, 'width_pGDButtonEffect'})) * erlang:get({This, 'value_pGDButtonEffect'})))); false -> erlang:get({erlang:get({Layer, gdObject}), width}) end)),
        erlang:put({This, 'drawHeight_pGDButtonEffect'}, erlang:max(1, case Scale of true -> trunc(erlang:round((float(erlang:get({This, 'height_pGDButtonEffect'})) * erlang:get({This, 'value_pGDButtonEffect'})))); false -> erlang:get({erlang:get({Layer, gdObject}), height}) end)),
        Count = (((erlang:get({This, 'drawWidth_pGDButtonEffect'}) * erlang:get({This, 'drawHeight_pGDButtonEffect'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (array:size(erlang:get({This, 'output_pGDButtonEffect'})) < Count) of
            true ->
            erlang:put({This, 'output_pGDButtonEffect'}, array:new(Count, {default, 0}));
            false -> ok
        end,
        Grey = ("BlackAndWhite" =:= erlang:get({This, 'target_pGDButtonEffect'})),
        Brightness = case lists:suffix("ButtonObjectEffectTween", erlang:get({This, 'mode_pGDButtonEffect'})) of true -> erlang:get({This, 'value_pGDButtonEffect'}); false -> 1 end,
        Red = ((float((((erlang:get({This, 'color_pGDButtonEffect'}) bsr 16) band 255))) * Brightness) / 255.0),
        Green = ((float((((erlang:get({This, 'color_pGDButtonEffect'}) bsr 8) band 255))) * Brightness) / 255.0),
        Blue = ((float(((erlang:get({This, 'color_pGDButtonEffect'}) band 255))) * Brightness) / 255.0),
        lists:foreach(fun(Y) ->
            Row = ((((((((Y * erlang:get({This, 'height_pGDButtonEffect'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div erlang:get({This, 'drawHeight_pGDButtonEffect'}))) * erlang:get({This, 'width_pGDButtonEffect'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            lists:foreach(fun(X) ->
                Px = array:get((((Row + ((((X * erlang:get({This, 'width_pGDButtonEffect'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div erlang:get({This, 'drawWidth_pGDButtonEffect'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'source_pGDButtonEffect'})),
                R = erlang:min(255, allbinary_java:d2i(((float((((Px bsr 16) band 255))) * Red)))),
                G = erlang:min(255, allbinary_java:d2i(((float((((Px bsr 8) band 255))) * Green)))),
                B = erlang:min(255, allbinary_java:d2i(((float(((Px band 255))) * Blue)))),
                Rgb = case Grey of true -> (((((((((((R * 299) + (G * 587)) + (B * 114)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 1000)) * 16#010101) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> (((((R bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000) bor (((G bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor B) end,
                OutWriterOld_N71205 = erlang:get({This, 'output_pGDButtonEffect'}),
            erlang:put({This, 'output_pGDButtonEffect'}, array:set(((((Y * erlang:get({This, 'drawWidth_pGDButtonEffect'})) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Px band 16#ff000000)) bor Rgb), erlang:get({This, 'output_pGDButtonEffect'}))), allbinary_java:publish_array_update(OutWriterOld_N71205, erlang:get({This, 'output_pGDButtonEffect'}), {This, 'output_pGDButtonEffect'})
            end, allbinary_java:seq(0, erlang:get({This, 'drawWidth_pGDButtonEffect'}) - 1))
        end, allbinary_java:seq(0, erlang:get({This, 'drawHeight_pGDButtonEffect'}) - 1)),
        erlang:put({This, 'outlined_pGDButtonEffect'}, ("Outline" =:= erlang:get({This, 'target_pGDButtonEffect'}))),
        case erlang:get({This, 'outlined_pGDButtonEffect'}) of
            true ->
            case (array:size(erlang:get({This, 'outline_pGDButtonEffect'})) =/= Count) of
                true ->
                erlang:put({This, 'outline_pGDButtonEffect'}, array:new(Count, {default, 0}));
                false -> ok
            end,
            lists:foreach(fun(I) ->
                OutWriterOld_N71597 = erlang:get({This, 'outline_pGDButtonEffect'}),
            erlang:put({This, 'outline_pGDButtonEffect'}, array:set(I, (((array:get(I, erlang:get({This, 'output_pGDButtonEffect'})) band 16#ff000000)) bor erlang:get({This, 'edge_pGDButtonEffect'})), erlang:get({This, 'outline_pGDButtonEffect'}))), allbinary_java:publish_array_update(OutWriterOld_N71597, erlang:get({This, 'outline_pGDButtonEffect'}), {This, 'outline_pGDButtonEffect'})
            end, allbinary_java:seq(0, Count - 1));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try
        case (array:size(erlang:get({This, 'output_pGDButtonEffect'})) =:= 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case erlang:get({This, 'outlined_pGDButtonEffect'}) of
            true ->
            lists:foreach(fun(Step) ->
                Dx = trunc(erlang:round((erlang:get({This, 'thickness_pGDButtonEffect'}) * math:cos(allbinary_java:divide((Step * erlang:get(allbinary_java:static_key('Math', 'PI'))), 8))))),
                Dy = trunc(erlang:round((erlang:get({This, 'thickness_pGDButtonEffect'}) * math:sin(allbinary_java:divide((Step * erlang:get(allbinary_java:static_key('Math', 'PI'))), 8))))),
                begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N72136 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'outline_pGDButtonEffect'}), 0, erlang:get({This, 'drawWidth_pGDButtonEffect'}), (((X + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'drawWidth_pGDButtonEffect'}), erlang:get({This, 'drawHeight_pGDButtonEffect'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N72153 -> allbinary_java:out_array_back({This, 'outline_pGDButtonEffect'}, OutArray_N72153) end, OutArrayCall_N72136 end
            end, allbinary_java:seq(0, 16 - 1));
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N72318 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'output_pGDButtonEffect'}), 0, erlang:get({This, 'drawWidth_pGDButtonEffect'}), X, Y, erlang:get({This, 'drawWidth_pGDButtonEffect'}), erlang:get({This, 'drawHeight_pGDButtonEffect'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N72335 -> allbinary_java:out_array_back({This, 'output_pGDButtonEffect'}, OutArray_N72335) end, OutArrayCall_N72318 end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

