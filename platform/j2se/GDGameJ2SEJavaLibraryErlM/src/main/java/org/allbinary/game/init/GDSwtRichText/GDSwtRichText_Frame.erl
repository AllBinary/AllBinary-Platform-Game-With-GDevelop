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
% import org.allbinary.game.init.GDSwtRichText.Span
% import org.allbinary.game.init.GDSwtRichText.GDSwtRichText_Line

-module('GDSwtRichText_Frame').
-allbinary_package('org.allbinary.game.init.GDSwtRichText').
-allbinary_java_name('Frame').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'source_pGDSwtRichText_Frame', undefined),
    allbinary_java:init_field(This, 'signature_pGDSwtRichText_Frame', 0),
    allbinary_java:init_field(This, 'width_pGDSwtRichText_Frame', 0),
    allbinary_java:init_field(This, 'height_pGDSwtRichText_Frame', 0),
    allbinary_java:init_field(This, 'pixels_pGDSwtRichText_Frame', undefined),
    ok.

'$fields'() -> ['source_pGDSwtRichText_Frame', 'signature_pGDSwtRichText_Frame', 'width_pGDSwtRichText_Frame', 'height_pGDSwtRichText_Frame', 'pixels_pGDSwtRichText_Frame'].


new(Style, Source, Signature) when (is_list(Source) orelse Source =:= undefined), is_integer(Signature) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Style, Source, Signature),
    This.

'$init'(This, Style, Source, Signature) when (is_list(Source) orelse Source =:= undefined), is_integer(Signature) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66279'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66279'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66279', span}, {local, ?MODULE, 'N66279', top}, {local, ?MODULE, 'N66279', widest}, {local, ?MODULE, 'N66279', layout}, {local, ?MODULE, 'N66279', layout}, {local, ?MODULE, 'N66279', span}]] end,
        try
        allbinary_java:rput({This, 'source_pGDSwtRichText_Frame'}, Source),
        erlang:put({This, 'signature_pGDSwtRichText_Frame'}, Signature),
        Spans = 'ArrayList':new(),
        Plain = 'GDSwtRichText':parse(Source, Style, Spans),
        allbinary_java:rput({Style, drawnStyles}, (erlang:get({Spans, '$class'})):size(Spans)),
        Text = 'AttributedString':new(case (Plain =:= "") of true -> " "; false -> Plain end),
        lists:foreach(fun(Item_N66601) -> erlang:put({local, ?MODULE, 'N66279', span}, Item_N66601),
            (fun(Target_N66612) -> (erlang:get({Target_N66612, '$class'})):attribute(Target_N66612, Text) end)(erlang:get({local, ?MODULE, 'N66279', span}))
        end, allbinary_java:for_each_list(Spans)),
        case (Plain =:= "") of
            true ->
            (erlang:get({Text, '$class'})):addAttribute(Text, allbinary_java:handout(allbinary_java:static_key('TextAttribute', 'FONT')), 'Font':new(allbinary_java:handout({Style, family}), allbinary_java:handout(allbinary_java:static_key('Font', 'PLAIN')), allbinary_java:handout({Style, size})));
            false -> ok
        end,
        Lines = 'ArrayList':new(),
        Measure = 'LineBreakMeasurer':new((erlang:get({Text, '$class'})):getIterator(Text), allbinary_java:handout(allbinary_java:static_key('GDSwtRichText', 'CONTEXT'))),
        erlang:put({local, ?MODULE, 'N66279', top}, 2),
        erlang:put({local, ?MODULE, 'N66279', widest}, 1),
        WidthLimit = case (erlang:get({Style, wrap}) > 0) of true -> erlang:min(allbinary_java:handout({Style, wrap}), 4096); false -> 4096 end,
        (fun Loop() -> case (((erlang:get({Measure, '$class'})):getPosition(Measure) < string:length(Plain)) andalso (erlang:get({local, ?MODULE, 'N66279', top}) < 4096)) of true ->
            try
            First = (erlang:get({Measure, '$class'})):getPosition(Measure),
            case (lists:nth((First) + 1, Plain) =:= $\n) of
                true ->
                (erlang:get({Measure, '$class'})):setPosition(Measure, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                erlang:put({local, ?MODULE, 'N66279', top}, (((erlang:get({local, ?MODULE, 'N66279', top}) + allbinary_java:handout({Style, size})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                throw('$continue');
                false -> ok
            end,
            Next = allbinary_java:index_of(Plain, $\n, First),
            erlang:put({local, ?MODULE, 'N66279', layout}, (erlang:get({Measure, '$class'})):nextLayout(Measure, WidthLimit, case (Next < 0) of true -> string:length(Plain); false -> Next end, false)),
            erlang:put({local, ?MODULE, 'N66279', top}, (((erlang:get({local, ?MODULE, 'N66279', top}) + trunc(erlang:ceil((fun(Target_N67490) -> (erlang:get({Target_N67490, '$class'})):getAscent(Target_N67490) end)(erlang:get({local, ?MODULE, 'N66279', layout}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (erlang:get({Lines, '$class'})):add(Lines, 'GDSwtRichText_Line':new(erlang:get({local, ?MODULE, 'N66279', layout}), First, erlang:get({local, ?MODULE, 'N66279', top}))),
            erlang:put({local, ?MODULE, 'N66279', widest}, erlang:max(erlang:get({local, ?MODULE, 'N66279', widest}), trunc(erlang:ceil((fun(Target_N67638) -> (erlang:get({Target_N67638, '$class'})):getAdvance(Target_N67638) end)(erlang:get({local, ?MODULE, 'N66279', layout})))))),
            erlang:put({local, ?MODULE, 'N66279', top}, (((erlang:get({local, ?MODULE, 'N66279', top}) + trunc(erlang:ceil(((fun(Target_N67704) -> (erlang:get({Target_N67704, '$class'})):getDescent(Target_N67704) end)(erlang:get({local, ?MODULE, 'N66279', layout})) + (fun(Target_N67720) -> (erlang:get({Target_N67720, '$class'})):getLeading(Target_N67720) end)(erlang:get({local, ?MODULE, 'N66279', layout})))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (Next =:= (erlang:get({Measure, '$class'})):getPosition(Measure)) of
                true ->
                (erlang:get({Measure, '$class'})):setPosition(Measure, (((Next + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)(),
        allbinary_java:rput({Style, drawnLines}, (erlang:get({Lines, '$class'})):size(Lines)),
        erlang:put({This, 'width_pGDSwtRichText_Frame'}, erlang:min(4104, ((((case (erlang:get({Style, wrap}) > 0) of true -> WidthLimit; false -> erlang:get({local, ?MODULE, 'N66279', widest}) end) + 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        erlang:put({This, 'height_pGDSwtRichText_Frame'}, erlang:min(4104, (((erlang:get({local, ?MODULE, 'N66279', top}) + 6) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        Image = 'BufferedImage':new(erlang:get({This, 'width_pGDSwtRichText_Frame'}), erlang:get({This, 'height_pGDSwtRichText_Frame'}), allbinary_java:handout(allbinary_java:static_key('BufferedImage', 'TYPE_INT_ARGB'))),
        G = (erlang:get({Image, '$class'})):createGraphics(Image),
        try
            (erlang:get({G, '$class'})):setRenderingHint(G, allbinary_java:handout(allbinary_java:static_key('RenderingHints', 'KEY_ANTIALIASING')), allbinary_java:handout(allbinary_java:static_key('RenderingHints', 'VALUE_ANTIALIAS_ON'))),
            (erlang:get({G, '$class'})):setRenderingHint(G, allbinary_java:handout(allbinary_java:static_key('RenderingHints', 'KEY_TEXT_ANTIALIASING')), allbinary_java:handout(allbinary_java:static_key('RenderingHints', 'VALUE_TEXT_ANTIALIAS_ON'))),
            lists:foreach(fun(Line) ->
                erlang:put({local, ?MODULE, 'N66279', layout}, erlang:get({Line, layout})),
                Spare = ((((erlang:get({This, 'width_pGDSwtRichText_Frame'}) - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - (fun(Target_N68472) -> (erlang:get({Target_N68472, '$class'})):getAdvance(Target_N68472) end)(erlang:get({local, ?MODULE, 'N66279', layout}))),
                X = (2 + (case ("center" =:= allbinary_java:handout({Style, align})) of true -> (Spare / 2.0); false -> case ("right" =:= allbinary_java:handout({Style, align})) of true -> Spare; false -> 0 end end)),
                Position = 'AffineTransform':getTranslateInstance(X, allbinary_java:handout({Line, baseline})),
                lists:foreach(fun(Item_N68720) -> erlang:put({local, ?MODULE, 'N66279', span}, Item_N68720),
                    try
                    case ((erlang:get({erlang:get({local, ?MODULE, 'N66279', span}), shadow}) < 0) andalso (erlang:get({erlang:get({local, ?MODULE, 'N66279', span}), outline}) < 0)) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Start = erlang:max(0, (erlang:get({erlang:get({local, ?MODULE, 'N66279', span}), 'begin'}) - erlang:get({Line, start}))),
                    End = erlang:min((fun(Target_N68922) -> (erlang:get({Target_N68922, '$class'})):getCharacterCount(Target_N68922) end)(erlang:get({local, ?MODULE, 'N66279', layout})), (erlang:get({erlang:get({local, ?MODULE, 'N66279', span}), 'end'}) - erlang:get({Line, start}))),
                    case (Start >= End) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Glyphs = (fun(Target_N69042) -> (erlang:get({Target_N69042, '$class'})):getOutline(Target_N69042, Position) end)(erlang:get({local, ?MODULE, 'N66279', layout})),
                    Selection = (erlang:get({Position, '$class'})):createTransformedShape(Position, (fun(Target_N69120) -> (erlang:get({Target_N69120, '$class'})):getLogicalHighlightShape(Target_N69120, Start, End) end)(erlang:get({local, ?MODULE, 'N66279', layout}))),
                    (erlang:get({G, '$class'})):setClip(G, Selection),
                    case (erlang:get({erlang:get({local, ?MODULE, 'N66279', span}), shadow}) >= 0) of
                        true ->
                        Distance = case erlang:get({Style, markup}) of true -> 2; false -> erlang:get({Style, distance}) end,
                        Angle = case erlang:get({Style, markup}) of true -> allbinary_java:divide(erlang:get(allbinary_java:static_key('Math', 'PI')), 4); false -> ((allbinary_java:handout({Style, direction})) * math:pi() / 180) end,
                        Shadow = 'AffineTransform':getTranslateInstance((Distance * math:cos(Angle)), (Distance * math:sin(Angle))),
                        (erlang:get({G, '$class'})):setColor(G, 'Color':new(erlang:get({erlang:get({local, ?MODULE, 'N66279', span}), shadow}))),
                        (erlang:get({G, '$class'})):fill(G, (erlang:get({Shadow, '$class'})):createTransformedShape(Shadow, Glyphs));
                        false -> ok
                    end,
                    case (erlang:get({erlang:get({local, ?MODULE, 'N66279', span}), outline}) >= 0) of
                        true ->
                        (erlang:get({G, '$class'})):setColor(G, 'Color':new(allbinary_java:handout({erlang:get({local, ?MODULE, 'N66279', span}), outline}))),
                        (erlang:get({G, '$class'})):setStroke(G, 'BasicStroke':new((erlang:max(1, allbinary_java:handout({Style, outlineWidth})) * 2.0))),
                        (erlang:get({G, '$class'})):draw(G, Glyphs);
                        false -> ok
                    end,
                    (erlang:get({G, '$class'})):setClip(G, undefined)
                    catch throw:'$continue' -> ok end
                end, allbinary_java:for_each_list(Spans)),
                (fun(Target_N69934) -> (erlang:get({Target_N69934, '$class'})):draw(Target_N69934, G, X, allbinary_java:handout({Line, baseline})) end)(erlang:get({local, ?MODULE, 'N66279', layout}))
            end, allbinary_java:for_each_list(Lines))
        after
            (erlang:get({G, '$class'})):dispose(G)
        end,
        allbinary_java:took({This, 'pixels_pGDSwtRichText_Frame'}, (fun(Target_N70049) -> (erlang:get({Target_N70049, '$class'})):getData(Target_N70049) end)(((fun(Target_N70062) -> (erlang:get({Target_N70062, '$class'})):getDataBuffer(Target_N70062) end)((erlang:get({Image, '$class'})):getRaster(Image)))))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66279'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

