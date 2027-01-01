% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.HashMap
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage

-module('GDBitmapText').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDBitmapText':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'glyphs_pGDBitmapText'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'lineHeight_pGDBitmapText', 0),
    allbinary_java:init_field(This, 'wrap_pGDBitmapText', 0),
    allbinary_java:init_field(This, 'atlasWidth_pGDBitmapText', 0),
    allbinary_java:init_field(This, 'scale_pGDBitmapText', 0.0),
    erlang:put({This,'atlas_pGDBitmapText'}, array:new(0, {default, 0})),
    erlang:put({This,'pixels_pGDBitmapText'}, array:new(0, {default, 0})),
    erlang:put({This,'mask_pGDBitmapText'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'width_pGDBitmapText', 0),
    allbinary_java:init_field(This, 'height_pGDBitmapText', 0),
    allbinary_java:init_field(This, 'tint_pGDBitmapText', 0),
    erlang:put({This,'text_pGDBitmapText'}, ""),
    erlang:put({This,'recolor_pGDBitmapText'}, true),
    erlang:put({This,'outlined_pGDBitmapText'}, ""),
    allbinary_java:init_field(This, 'buttonThickness_pGDBitmapText', 0),
    allbinary_java:init_field(This, 'buttonColor_pGDBitmapText', 0),
    erlang:put({This,'buttonPixels_pGDBitmapText'}, array:new(0, {default, 0})),
    ok.

'$fields'() -> ['glyphs_pGDBitmapText', 'lineHeight_pGDBitmapText', 'wrap_pGDBitmapText', 'atlasWidth_pGDBitmapText', 'scale_pGDBitmapText', 'atlas_pGDBitmapText', 'pixels_pGDBitmapText', 'mask_pGDBitmapText', 'width_pGDBitmapText', 'height_pGDBitmapText', 'tint_pGDBitmapText', 'text_pGDBitmapText', 'recolor_pGDBitmapText', 'outlined_pGDBitmapText', 'buttonThickness_pGDBitmapText', 'buttonColor_pGDBitmapText', 'buttonPixels_pGDBitmapText'].


buttonOutline(This, Thickness, Color) when is_integer(Thickness), (is_list(Color) orelse Color =:= undefined) ->
        try
        case (This =:= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Edge = case ((Thickness > 0) andalso (not (Color =:= ""))) of true -> 'GDRichText':rgb(Color); false -> 0 end,
        case ((erlang:get({This, 'buttonThickness_pGDBitmapText'}) =:= Thickness) andalso (erlang:get({This, 'buttonColor_pGDBitmapText'}) =:= Edge)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'buttonThickness_pGDBitmapText'}, Thickness),
        erlang:put({This, 'buttonColor_pGDBitmapText'}, Edge),
        erlang:put({This, 'recolor_pGDBitmapText'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Asset, Metrics, Scale, Wrap, Tint, Initial) when (is_list(Asset) orelse Asset =:= undefined), (is_list(Metrics) orelse Metrics =:= undefined), is_number(Scale), is_integer(Wrap), is_integer(Tint), (is_list(Initial) orelse Initial =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Asset, Metrics, Scale, Wrap, Tint, Initial),
    This.

'$init'(This, Asset, Metrics, Scale, Wrap, Tint, Initial) when (is_list(Asset) orelse Asset =:= undefined), (is_list(Metrics) orelse Metrics =:= undefined), is_number(Scale), is_integer(Wrap), is_integer(Tint), (is_list(Initial) orelse Initial =:= undefined) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66687'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66687'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66687', fields}, {local, ?MODULE, 'N66687', glyph}, {local, ?MODULE, 'N66687', i}]] end,
        try
        Image = 'GDWorldImage':load(Asset),
        erlang:put({This, 'atlasWidth_pGDBitmapText'}, (erlang:get({Image, '$class'})):getWidth(Image)),
        erlang:put({This, 'atlas_pGDBitmapText'}, array:new((erlang:get({This, 'atlasWidth_pGDBitmapText'}) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N66863 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({This, 'atlas_pGDBitmapText'}), 0, erlang:get({This, 'atlasWidth_pGDBitmapText'}), 0, 0, erlang:get({This, 'atlasWidth_pGDBitmapText'}), (erlang:get({Image, '$class'})):getHeight(Image)), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N66880 -> allbinary_java:out_array_back({This, 'atlas_pGDBitmapText'}, OutArray_N66880) end, OutArrayCall_N66863 end,
        erlang:put({This, 'scale_pGDBitmapText'}, Scale),
        erlang:put({This, 'wrap_pGDBitmapText'}, Wrap),
        erlang:put({This, 'tint_pGDBitmapText'}, Tint),
        allbinary_java:took({local, ?MODULE, 'N66687', fields}, (erlang:get({Metrics, '$class'})):split(Metrics, ",")),
        erlang:put({This, 'lineHeight_pGDBitmapText'}, 'Integer':parseInt(array:get(0, erlang:get({local, ?MODULE, 'N66687', fields})))),
        erlang:put({local, ?MODULE, 'N66687', i}, 1),
        (fun Loop() -> case ((((erlang:get({local, ?MODULE, 'N66687', i}) + 7) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < array:size(erlang:get({local, ?MODULE, 'N66687', fields}))) of true ->
            erlang:put({local, ?MODULE, 'N66687', glyph}, array:new(7, {default, 0})),
            lists:foreach(fun(K) ->
                OutWriterOld_N67218 = erlang:get({local, ?MODULE, 'N66687', glyph}),
            erlang:put({local, ?MODULE, 'N66687', glyph}, array:set(K, 'Integer':parseInt(array:get(((((erlang:get({local, ?MODULE, 'N66687', i}) + K) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N66687', fields}))), erlang:get({local, ?MODULE, 'N66687', glyph}))), allbinary_java:publish_array_update(OutWriterOld_N67218, erlang:get({local, ?MODULE, 'N66687', glyph}), {local, ?MODULE, 'N66687', glyph})
            end, allbinary_java:seq(0, 7 - 1)),
            begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N67370 = (fun(Target_N67370) -> (erlang:get({Target_N67370, '$class'})):put(Target_N67370, 'Integer':parseInt(array:get(erlang:get({local, ?MODULE, 'N66687', i}), erlang:get({local, ?MODULE, 'N66687', fields}))), allbinary_java:handout({local, ?MODULE, 'N66687', glyph})) end)(erlang:get({This, 'glyphs_pGDBitmapText'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -> ok; OutArray_N67429 -> allbinary_java:out_array_back({local, ?MODULE, 'N66687', glyph}, OutArray_N67429) end, OutArrayCall_N67370 end,
            erlang:put({local, ?MODULE, 'N66687', i}, (((erlang:get({local, ?MODULE, 'N66687', i}) + 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        Value = 'StringBuilder':new(),
        case (not (Initial =:= "")) of
            true ->
            lists:foreach(fun(Code) ->
                (erlang:get({Value, '$class'})):append(Value, [trunc('Integer':parseInt(Code))])
            end, allbinary_java:for_each_list((erlang:get({Initial, '$class'})):split(Initial, ",")));
            false -> ok
        end,
        ReleaseKeep_N67727 = begin
        (erlang:get({This, '$class'})):setText(This, (erlang:get({Value, '$class'})):toString(Value))
        end, allbinary_java:release(Value), ReleaseKeep_N67727
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66687'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

text(This) ->
        erlang:get({This, 'text_pGDBitmapText'}).

tint(This) ->
        erlang:get({This, 'tint_pGDBitmapText'}).

width(This) ->
        erlang:get({This, 'width_pGDBitmapText'}).

height(This) ->
        erlang:get({This, 'height_pGDBitmapText'}).

setTint(This, Color) when is_integer(Color) ->
        case ((This =/= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY'))) andalso (erlang:get({This, 'tint_pGDBitmapText'}) =/= Color)) of
            true ->
            erlang:put({This, 'tint_pGDBitmapText'}, Color),
            erlang:put({This, 'recolor_pGDBitmapText'}, true);
            false -> ok
        end.

wordWidth(This, Start) when is_integer(Start) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68253'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68253'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68253', length}, {local, ?MODULE, 'N68253', glyph}, {local, ?MODULE, 'N68253', i}]] end,
        try
        erlang:put({local, ?MODULE, 'N68253', length}, 0),
        erlang:put({local, ?MODULE, 'N68253', i}, Start),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N68253', i}) < string:length(erlang:get({This, 'text_pGDBitmapText'}))) andalso (not 'Character':isWhitespace(lists:nth((erlang:get({local, ?MODULE, 'N68253', i})) + 1, erlang:get({This, 'text_pGDBitmapText'}))))) of true ->
            allbinary_java:took({local, ?MODULE, 'N68253', glyph}, (fun(Target_N68314) -> (erlang:get({Target_N68314, '$class'})):get(Target_N68314, trunc(lists:nth((erlang:get({local, ?MODULE, 'N68253', i})) + 1, erlang:get({This, 'text_pGDBitmapText'})))) end)(erlang:get({This, 'glyphs_pGDBitmapText'}))),
            case (erlang:get({local, ?MODULE, 'N68253', glyph}) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N68253', length}, (((erlang:get({local, ?MODULE, 'N68253', length}) + array:get(6, erlang:get({local, ?MODULE, 'N68253', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N68253', i}, ((erlang:get({local, ?MODULE, 'N68253', i}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N68253', length})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68253'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

colorGlyphs(This, Symbols, Rgb) when (is_list(Symbols) orelse Symbols =:= undefined), is_integer(Rgb) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68644'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68644'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68644', glyph}]] end,
        try
        allbinary_java:rput({This, 'outlined_pGDBitmapText'}, case (((Rgb band 16#ffffff)) =:= 16#ffffff) of true -> Symbols; false -> "" end),
        lists:foreach(fun(I) ->
            try
            allbinary_java:took({local, ?MODULE, 'N68644', glyph}, (fun(Target_N68748) -> (erlang:get({Target_N68748, '$class'})):get(Target_N68748, trunc(lists:nth((I) + 1, Symbols))) end)(erlang:get({This, 'glyphs_pGDBitmapText'}))),
            case (erlang:get({local, ?MODULE, 'N68644', glyph}) =:= undefined) of
                true ->
                throw('$continue');
                false -> ok
            end,
            lists:foreach(fun(Y) ->
                Start = ((((((array:get(1, erlang:get({local, ?MODULE, 'N68644', glyph})) + Y)) * erlang:get({This, 'atlasWidth_pGDBitmapText'})) + array:get(0, erlang:get({local, ?MODULE, 'N68644', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                lists:foreach(fun(X) ->
                    OutWriterOld_N68971 = erlang:get({This, 'atlas_pGDBitmapText'}),
            erlang:put({This, 'atlas_pGDBitmapText'}, array:set((((Start + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((array:get((((Start + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'atlas_pGDBitmapText'})) band 16#ff000000)) bor ((Rgb band 16#ffffff))), erlang:get({This, 'atlas_pGDBitmapText'}))), allbinary_java:publish_array_update(OutWriterOld_N68971, erlang:get({This, 'atlas_pGDBitmapText'}), {This, 'atlas_pGDBitmapText'})
                end, allbinary_java:seq(0, array:get(2, erlang:get({local, ?MODULE, 'N68644', glyph})) - 1))
            end, allbinary_java:seq(0, array:get(3, erlang:get({local, ?MODULE, 'N68644', glyph})) - 1))
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, string:length(Symbols) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68644'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setText(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69378'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69378'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69378', maxWidth}, {local, ?MODULE, 'N69378', x}, {local, ?MODULE, 'N69378', y}, {local, ?MODULE, 'N69378', glyph}]] end,
        try
        try
        case ((This =:= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY'))) orelse (erlang:get({This, 'text_pGDBitmapText'}) =:= Value)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:rput({This, 'text_pGDBitmapText'}, Value),
        erlang:put({local, ?MODULE, 'N69378', maxWidth}, 0),
        lists:foreach(fun(Pass) ->
            erlang:put({local, ?MODULE, 'N69378', x}, 0),
            erlang:put({local, ?MODULE, 'N69378', y}, 0),
            lists:foreach(fun(I) ->
                try
                Letter = (erlang:get({Value, '$class'})):charAt(Value, I),
                case (Letter =:= $\n) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69378', x}, 0),
                    erlang:put({local, ?MODULE, 'N69378', y}, (((erlang:get({local, ?MODULE, 'N69378', y}) + erlang:get({This, 'lineHeight_pGDBitmapText'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    throw('$continue');
                    false -> ok
                end,
                allbinary_java:took({local, ?MODULE, 'N69378', glyph}, (fun(Target_N69739) -> (erlang:get({Target_N69739, '$class'})):get(Target_N69739, Letter) end)(erlang:get({This, 'glyphs_pGDBitmapText'}))),
                case (erlang:get({local, ?MODULE, 'N69378', glyph}) =:= undefined) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (((((erlang:get({This, 'wrap_pGDBitmapText'}) > 0) andalso (erlang:get({local, ?MODULE, 'N69378', x}) > 0)) andalso (I > 0)) andalso 'Character':isWhitespace((erlang:get({Value, '$class'})):charAt(Value, (((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) andalso ((float(((((erlang:get({local, ?MODULE, 'N69378', x}) + (erlang:get({This, '$class'})):wordWidth(This, I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * erlang:get({This, 'scale_pGDBitmapText'})) > float(erlang:get({This, 'wrap_pGDBitmapText'})))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69378', x}, 0),
                    erlang:put({local, ?MODULE, 'N69378', y}, (((erlang:get({local, ?MODULE, 'N69378', y}) + erlang:get({This, 'lineHeight_pGDBitmapText'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end,
                case (Pass =:= 1) of
                    true ->
                    case (allbinary_java:index_of(erlang:get({This, 'outlined_pGDBitmapText'}), Letter) >= 0) of
                        true ->
                        (erlang:get({This, '$class'})):outline(This, allbinary_java:handout({local, ?MODULE, 'N69378', glyph}), (((erlang:get({local, ?MODULE, 'N69378', x}) + array:get(4, erlang:get({local, ?MODULE, 'N69378', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({local, ?MODULE, 'N69378', y}) + array:get(5, erlang:get({local, ?MODULE, 'N69378', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):drawGlyph(This, allbinary_java:handout({local, ?MODULE, 'N69378', glyph}), (((erlang:get({local, ?MODULE, 'N69378', x}) + array:get(4, erlang:get({local, ?MODULE, 'N69378', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({local, ?MODULE, 'N69378', y}) + array:get(5, erlang:get({local, ?MODULE, 'N69378', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N69378', maxWidth}, erlang:max(erlang:get({local, ?MODULE, 'N69378', maxWidth}), ((((erlang:get({local, ?MODULE, 'N69378', x}) + array:get(4, erlang:get({local, ?MODULE, 'N69378', glyph}))) + array:get(2, erlang:get({local, ?MODULE, 'N69378', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                erlang:put({local, ?MODULE, 'N69378', x}, (((erlang:get({local, ?MODULE, 'N69378', x}) + array:get(6, erlang:get({local, ?MODULE, 'N69378', glyph}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (erlang:get({Value, '$class'})):length(Value) - 1)),
            case (Pass =:= 0) of
                true ->
                erlang:put({This, 'width_pGDBitmapText'}, erlang:max(1, trunc(erlang:ceil((float(erlang:get({local, ?MODULE, 'N69378', maxWidth})) * erlang:get({This, 'scale_pGDBitmapText'})))))),
                erlang:put({This, 'height_pGDBitmapText'}, erlang:max(1, trunc(erlang:ceil((float(((((erlang:get({local, ?MODULE, 'N69378', y}) + erlang:get({This, 'lineHeight_pGDBitmapText'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * erlang:get({This, 'scale_pGDBitmapText'})))))),
                erlang:put({This, 'mask_pGDBitmapText'}, array:new((((erlang:get({This, 'width_pGDBitmapText'}) * erlang:get({This, 'height_pGDBitmapText'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
                erlang:put({This, 'pixels_pGDBitmapText'}, array:new(array:size(erlang:get({This, 'mask_pGDBitmapText'})), {default, 0}));
                false -> ok
            end
        end, allbinary_java:seq(0, 2 - 1)),
        erlang:put({This, 'recolor_pGDBitmapText'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69378'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

drawGlyph(This, Glyph, Dx, Dy) when (is_tuple(Glyph) orelse Glyph =:= undefined), is_integer(Dx), is_integer(Dy) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71013'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71013'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71013', x}, {local, ?MODULE, 'N71013', y}]] end,
        try
        Left = trunc(erlang:round((float(Dx) * erlang:get({This, 'scale_pGDBitmapText'})))),
        Top = trunc(erlang:round((float(Dy) * erlang:get({This, 'scale_pGDBitmapText'})))),
        erlang:put({local, ?MODULE, 'N71013', y}, 0),
        (fun Loop() -> case ((float(erlang:get({local, ?MODULE, 'N71013', y})) < (float(array:get(3, Glyph)) * erlang:get({This, 'scale_pGDBitmapText'}))) andalso ((((Top + erlang:get({local, ?MODULE, 'N71013', y})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < erlang:get({This, 'height_pGDBitmapText'}))) of true ->
            try
            case ((((Top + erlang:get({local, ?MODULE, 'N71013', y})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71013', x}, 0),
            (fun Loop() -> case ((float(erlang:get({local, ?MODULE, 'N71013', x})) < (float(array:get(2, Glyph)) * erlang:get({This, 'scale_pGDBitmapText'}))) andalso ((((Left + erlang:get({local, ?MODULE, 'N71013', x})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < erlang:get({This, 'width_pGDBitmapText'}))) of true ->
                try
                case ((((Left + erlang:get({local, ?MODULE, 'N71013', x})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < 0) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Pixel = array:get((((((((array:get(1, Glyph) + allbinary_java:d2i(((float(erlang:get({local, ?MODULE, 'N71013', y})) / erlang:get({This, 'scale_pGDBitmapText'})))))) * erlang:get({This, 'atlasWidth_pGDBitmapText'})) + array:get(0, Glyph)) + allbinary_java:d2i(((float(erlang:get({local, ?MODULE, 'N71013', x})) / erlang:get({This, 'scale_pGDBitmapText'}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'atlas_pGDBitmapText'})),
                case (((((Pixel) band 16#FFFFFFFF) bsr (24))) =/= 0) of
                    true ->
                    OutWriterOld_N71512 = erlang:get({This, 'mask_pGDBitmapText'}),
            erlang:put({This, 'mask_pGDBitmapText'}, array:set((((((((Top + erlang:get({local, ?MODULE, 'N71013', y}))) * erlang:get({This, 'width_pGDBitmapText'})) + Left) + erlang:get({local, ?MODULE, 'N71013', x})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Pixel, erlang:get({This, 'mask_pGDBitmapText'}))), allbinary_java:publish_array_update(OutWriterOld_N71512, erlang:get({This, 'mask_pGDBitmapText'}), {This, 'mask_pGDBitmapText'});
                    false -> ok
                end
                catch throw:'$continue' -> ok end,
                erlang:put({local, ?MODULE, 'N71013', x}, ((erlang:get({local, ?MODULE, 'N71013', x}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)()
            catch throw:'$continue' -> ok end,
            erlang:put({local, ?MODULE, 'N71013', y}, ((erlang:get({local, ?MODULE, 'N71013', y}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71013'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

outline(This, Glyph, Dx, Dy) when (is_tuple(Glyph) orelse Glyph =:= undefined), is_integer(Dx), is_integer(Dy) ->
        Left = allbinary_java:d2i(((float(Dx) * erlang:get({This, 'scale_pGDBitmapText'})))),
        Top = allbinary_java:d2i(((float(Dy) * erlang:get({This, 'scale_pGDBitmapText'})))),
        lists:foreach(fun(Y) ->
            lists:foreach(fun(X) ->
                try
                Pixel = array:get((((((((array:get(1, Glyph) + allbinary_java:d2i(((float(Y) / erlang:get({This, 'scale_pGDBitmapText'})))))) * erlang:get({This, 'atlasWidth_pGDBitmapText'})) + array:get(0, Glyph)) + allbinary_java:d2i(((float(X) / erlang:get({This, 'scale_pGDBitmapText'}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'atlas_pGDBitmapText'})),
                case (((((Pixel) band 16#FFFFFFFF) bsr (24))) < 128) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                lists:foreach(fun(Row) ->
                    lists:foreach(fun(Col) ->
                        Index = ((((Row * erlang:get({This, 'width_pGDBitmapText'})) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                        case (array:get(Index, erlang:get({This, 'mask_pGDBitmapText'})) =:= 0) of
                            true ->
                            OutWriterOld_N72470 = erlang:get({This, 'mask_pGDBitmapText'}),
            erlang:put({This, 'mask_pGDBitmapText'}, array:set(Index, 16#ff202020, erlang:get({This, 'mask_pGDBitmapText'}))), allbinary_java:publish_array_update(OutWriterOld_N72470, erlang:get({This, 'mask_pGDBitmapText'}), {This, 'mask_pGDBitmapText'});
                            false -> ok
                        end
                    end, allbinary_java:seq(erlang:max(0, ((((Left + X) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, 'width_pGDBitmapText'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Left + X) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))
                end, allbinary_java:seq(erlang:max(0, ((((Top + Y) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, 'height_pGDBitmapText'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + Y) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (float(array:get(2, Glyph)) * erlang:get({This, 'scale_pGDBitmapText'})) - 1))
        end, allbinary_java:seq(0, (float(array:get(3, Glyph)) * erlang:get({This, 'scale_pGDBitmapText'})) - 1)).

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try
        case (array:size(erlang:get({This, 'pixels_pGDBitmapText'})) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case erlang:get({This, 'recolor_pGDBitmapText'}) of
            true ->
            case ((erlang:get({This, 'buttonThickness_pGDBitmapText'}) > 0) andalso (array:size(erlang:get({This, 'buttonPixels_pGDBitmapText'})) =/= array:size(erlang:get({This, 'mask_pGDBitmapText'})))) of
                true ->
                erlang:put({This, 'buttonPixels_pGDBitmapText'}, array:new(array:size(erlang:get({This, 'mask_pGDBitmapText'})), {default, 0}));
                false -> ok
            end,
            lists:foreach(fun(I) ->
                Pixel = array:get(I, erlang:get({This, 'mask_pGDBitmapText'})),
                case (erlang:get({This, 'buttonThickness_pGDBitmapText'}) > 0) of
                    true ->
                    OutWriterOld_N73417 = erlang:get({This, 'buttonPixels_pGDBitmapText'}),
            erlang:put({This, 'buttonPixels_pGDBitmapText'}, array:set(I, (((Pixel band 16#ff000000)) bor ((erlang:get({This, 'buttonColor_pGDBitmapText'}) band 16#ffffff))), erlang:get({This, 'buttonPixels_pGDBitmapText'}))), allbinary_java:publish_array_update(OutWriterOld_N73417, erlang:get({This, 'buttonPixels_pGDBitmapText'}), {This, 'buttonPixels_pGDBitmapText'});
                    false -> ok
                end,
                Red = ((((((((((Pixel) band 16#FFFFFFFF) bsr (16))) band 255)) * ((((((erlang:get({This, 'tint_pGDBitmapText'})) band 16#FFFFFFFF) bsr (16))) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
                Green = ((((((((((Pixel) band 16#FFFFFFFF) bsr (8))) band 255)) * ((((((erlang:get({This, 'tint_pGDBitmapText'})) band 16#FFFFFFFF) bsr (8))) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
                Blue = ((((((Pixel band 255)) * ((erlang:get({This, 'tint_pGDBitmapText'}) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
                OutWriterOld_N73821 = erlang:get({This, 'pixels_pGDBitmapText'}),
            erlang:put({This, 'pixels_pGDBitmapText'}, array:set(I, (((((Pixel band 16#ff000000)) bor ((((Red bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor ((((Green bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor Blue), erlang:get({This, 'pixels_pGDBitmapText'}))), allbinary_java:publish_array_update(OutWriterOld_N73821, erlang:get({This, 'pixels_pGDBitmapText'}), {This, 'pixels_pGDBitmapText'})
            end, allbinary_java:seq(0, array:size(erlang:get({This, 'mask_pGDBitmapText'})) - 1)),
            erlang:put({This, 'recolor_pGDBitmapText'}, false);
            false -> ok
        end,
        case (erlang:get({This, 'buttonThickness_pGDBitmapText'}) > 0) of
            true ->
            lists:foreach(fun(Step) ->
                Dx = trunc(erlang:round((erlang:get({This, 'buttonThickness_pGDBitmapText'}) * math:cos(allbinary_java:divide((Step * erlang:get(allbinary_java:static_key('Math', 'PI'))), 8))))),
                Dy = trunc(erlang:round((erlang:get({This, 'buttonThickness_pGDBitmapText'}) * math:sin(allbinary_java:divide((Step * erlang:get(allbinary_java:static_key('Math', 'PI'))), 8))))),
                begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N74339 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'buttonPixels_pGDBitmapText'}), 0, erlang:get({This, 'width_pGDBitmapText'}), (((X + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'width_pGDBitmapText'}), erlang:get({This, 'height_pGDBitmapText'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N74356 -> allbinary_java:out_array_back({This, 'buttonPixels_pGDBitmapText'}, OutArray_N74356) end, OutArrayCall_N74339 end
            end, allbinary_java:seq(0, 16 - 1));
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N74521 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDBitmapText'}), 0, erlang:get({This, 'width_pGDBitmapText'}), X, Y, erlang:get({This, 'width_pGDBitmapText'}), erlang:get({This, 'height_pGDBitmapText'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N74538 -> allbinary_java:out_array_back({This, 'pixels_pGDBitmapText'}, OutArray_N74538) end, OutArrayCall_N74521 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

