% Generated Code Do Not Modify
% package org.allbinary.game.init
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
% import org.allbinary.game.init.GDSwtRichText.GDSwtRichText_Frame
% import org.allbinary.game.init.GDSwtRichText.Span

-module('GDSwtRichText').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDRichText_Renderer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDRichText_Renderer', Function, Arguments).

static_init() ->
    allbinary_java:rput({?MODULE, 'CONTEXT'}, 'FontRenderContext':new('AffineTransform':new(), true, true)),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'cache_pGDSwtRichText'}, 'WeakHashMap':new()),
    ok.

'$fields'() -> ['cache_pGDSwtRichText'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDRichText_Renderer':'$init'(This),
    init_fields(This).


parse(Source, Base, Spans) when (is_list(Source) orelse Source =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66269'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66269'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66269', current}, {local, ?MODULE, 'N66269', i}]] end,
        try
        Stack = 'ArrayList':new(),
        Plain = 'StringBuilder':new(),
        erlang:put({local, ?MODULE, 'N66269', current}, 'Span':new(Base)),
        erlang:put({local, ?MODULE, 'N66269', i}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66269', i}) < string:length(Source)) of true ->
            try
            Ch = lists:nth((erlang:get({local, ?MODULE, 'N66269', i})) + 1, Source),
            case (erlang:get({Base, markup}) andalso (Ch =:= $[)) of
                true ->
                End = allbinary_java:index_of(Source, $], (((erlang:get({local, ?MODULE, 'N66269', i}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case (End > erlang:get({local, ?MODULE, 'N66269', i})) of
                    true ->
                    Tag = string:slice(Source, (((erlang:get({local, ?MODULE, 'N66269', i}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (End) - ((((erlang:get({local, ?MODULE, 'N66269', i}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    Close = (lists:prefix("/", Tag) andalso (not (erlang:get({Stack, '$class'})):isEmpty(Stack))),
                    Next = case Close of true -> 'Span':new((erlang:get({Stack, '$class'})):get(Stack, ((((erlang:get({Stack, '$class'})):size(Stack) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))); false -> 'Span':new(erlang:get({local, ?MODULE, 'N66269', current})) end,
                    case (Close orelse (erlang:get({Next, '$class'})):apply(Next, Tag)) of
                        true ->
                        allbinary_java:rput({erlang:get({local, ?MODULE, 'N66269', current}), 'end'}, (erlang:get({Plain, '$class'})):length(Plain)),
                        case (erlang:get({erlang:get({local, ?MODULE, 'N66269', current}), 'end'}) > erlang:get({erlang:get({local, ?MODULE, 'N66269', current}), 'begin'})) of
                            true ->
                            (erlang:get({Spans, '$class'})):add(Spans, erlang:get({local, ?MODULE, 'N66269', current}));
                            false -> ok
                        end,
                        case Close of
                            true ->
                            (erlang:get({Stack, '$class'})):remove(Stack, ((((erlang:get({Stack, '$class'})):size(Stack) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                            false ->
                            (erlang:get({Stack, '$class'})):add(Stack, erlang:get({local, ?MODULE, 'N66269', current}))
                        end,
                        erlang:put({local, ?MODULE, 'N66269', current}, Next),
                        allbinary_java:rput({erlang:get({local, ?MODULE, 'N66269', current}), 'begin'}, (erlang:get({Plain, '$class'})):length(Plain)),
                        erlang:put({local, ?MODULE, 'N66269', i}, End),
                        throw('$continue');
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            case (Ch =/= $\r) of
                true ->
                (erlang:get({Plain, '$class'})):append(Plain, [Ch]);
                false -> ok
            end
            catch throw:'$continue' -> ok end,
            erlang:put({local, ?MODULE, 'N66269', i}, ((erlang:get({local, ?MODULE, 'N66269', i}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        allbinary_java:rput({erlang:get({local, ?MODULE, 'N66269', current}), 'end'}, (erlang:get({Plain, '$class'})):length(Plain)),
        case (erlang:get({erlang:get({local, ?MODULE, 'N66269', current}), 'end'}) > erlang:get({erlang:get({local, ?MODULE, 'N66269', current}), 'begin'})) of
            true ->
            (erlang:get({Spans, '$class'})):add(Spans, erlang:get({local, ?MODULE, 'N66269', current}));
            false -> ok
        end,
        begin ReleaseValue_N67556 = (erlang:get({Plain, '$class'})):toString(Plain), allbinary_java:release(Plain), ReleaseValue_N67556 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66269'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
parse(Argument1, Argument2, Argument3) ->
    'GDRichText_Renderer':parse(Argument1, Argument2, Argument3).

paint(This, Style, Graphics, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67688'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67688'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67688', frame}, {local, ?MODULE, 'N67688', pixels}]] end,
        try
        Content = (erlang:get({Layer, '$class'})):'Text'(Layer),
        Signature = 'Objects':hash(allbinary_java:handout({Style, family}), allbinary_java:handout({Style, align}), allbinary_java:handout({Style, size}), allbinary_java:handout({Style, color}), allbinary_java:handout({Style, wrap}), allbinary_java:handout({Style, shadow}), allbinary_java:handout({Style, shadowColor}), allbinary_java:handout({Style, outline}), allbinary_java:handout({Style, outlineWidth}), allbinary_java:handout({Style, distance}), allbinary_java:handout({Style, direction})),
        erlang:put({local, ?MODULE, 'N67688', frame}, (fun(Target_N67982) -> (erlang:get({Target_N67982, '$class'})):get(Target_N67982, Style) end)(erlang:get({This, 'cache_pGDSwtRichText'}))),
        case (((erlang:get({local, ?MODULE, 'N67688', frame}) =:= undefined) orelse (erlang:get({erlang:get({local, ?MODULE, 'N67688', frame}), signature}) =/= Signature)) orelse (not (fun(Target_N68090) -> (erlang:get({Target_N68090, '$class'})):equals(Target_N68090, Content) end)(erlang:get({erlang:get({local, ?MODULE, 'N67688', frame}), source})))) of
            true ->
            erlang:put({local, ?MODULE, 'N67688', frame}, 'GDSwtRichText_Frame':new(Style, Content, Signature)),
            (fun(Target_N68192) -> (erlang:get({Target_N68192, '$class'})):put(Target_N68192, Style, erlang:get({local, ?MODULE, 'N67688', frame})) end)(erlang:get({This, 'cache_pGDSwtRichText'})),
            (erlang:get({Layer, '$class'})):setTextGeometry(Layer, allbinary_java:handout({erlang:get({local, ?MODULE, 'N67688', frame}), width}), allbinary_java:handout({erlang:get({local, ?MODULE, 'N67688', frame}), height}));
            false -> ok
        end,
        Alpha = erlang:min(255, erlang:max(0, trunc(allbinary_java:handout({erlang:get({Layer, gdObject}), opacity})))),
        case (Alpha > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67688', pixels}, undefined),
            case (Alpha =:= 255) of
                true ->
                allbinary_java:took({local, ?MODULE, 'N67688', pixels}, allbinary_java:handout({erlang:get({local, ?MODULE, 'N67688', frame}), pixels}));
                false ->
                erlang:put({local, ?MODULE, 'N67688', pixels}, array:new(array:size(erlang:get({erlang:get({local, ?MODULE, 'N67688', frame}), pixels})), {default, 0})),
                lists:foreach(fun(I) ->
                    Rgba = array:get(I, erlang:get({erlang:get({local, ?MODULE, 'N67688', frame}), pixels})),
                    OutWriterOld_N68607 = erlang:get({local, ?MODULE, 'N67688', pixels}),
            erlang:put({local, ?MODULE, 'N67688', pixels}, array:set(I, (((((((((((((((Rgba) band 16#FFFFFFFF) bsr (24))) * Alpha) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 255)) bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((Rgba band 16#ffffff))), erlang:get({local, ?MODULE, 'N67688', pixels}))), allbinary_java:publish_array_update(OutWriterOld_N68607, erlang:get({local, ?MODULE, 'N67688', pixels}), {local, ?MODULE, 'N67688', pixels})
                end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N67688', pixels})) - 1))
            end,
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N68843 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({local, ?MODULE, 'N67688', pixels}), 0, allbinary_java:handout({erlang:get({local, ?MODULE, 'N67688', frame}), width}), X, Y, allbinary_java:handout({erlang:get({local, ?MODULE, 'N67688', frame}), width}), allbinary_java:handout({erlang:get({local, ?MODULE, 'N67688', frame}), height}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N68860 -> allbinary_java:out_array_back({local, ?MODULE, 'N67688', pixels}, OutArray_N68860) end, OutArrayCall_N68843 end;
            false -> ok
        end,
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67688'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
paint(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDRichText_Renderer':paint(This, Argument1, Argument2, Argument3, Argument4, Argument5).

