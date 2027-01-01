% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics

-module('GDChatBubble').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'NONE'}, 'GDChatBubble':new("255;255;255", "")),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'background_pGDChatBubble', 0),
    allbinary_java:init_field(This, 'tag_pGDChatBubble', 0),
    erlang:put({This,'message_pGDChatBubble'}, ""),
    erlang:put({This,'title_pGDChatBubble'}, ""),
    erlang:put({This,'lines_pGDChatBubble'}, array:new(0, {default, undefined})),
    allbinary_java:init_field(This, 'x_pGDChatBubble', 0),
    allbinary_java:init_field(This, 'y_pGDChatBubble', 0),
    allbinary_java:init_field(This, 'width_pGDChatBubble', 0),
    allbinary_java:init_field(This, 'height_pGDChatBubble', 0),
    allbinary_java:rput({This,'style_pGDChatBubble'}, 'GDRichText':new()),
    allbinary_java:rput({This,'nameStyle_pGDChatBubble'}, 'GDRichText':new()),
    erlang:put({This,'nameLayers_pGDChatBubble'}, array:new(0, {default, undefined})),
    erlang:put({This,'pixels_pGDChatBubble'}, array:new(0, {default, 0})),
    erlang:put({This,'heading_pGDChatBubble'}, array:new(0, {default, 0})),
    ok.

'$fields'() -> ['background_pGDChatBubble', 'tag_pGDChatBubble', 'message_pGDChatBubble', 'title_pGDChatBubble', 'lines_pGDChatBubble', 'x_pGDChatBubble', 'y_pGDChatBubble', 'width_pGDChatBubble', 'height_pGDChatBubble', 'style_pGDChatBubble', 'nameStyle_pGDChatBubble', 'nameLayers_pGDChatBubble', 'pixels_pGDChatBubble', 'heading_pGDChatBubble'].


new(Background, Tag) when (is_list(Background) orelse Background =:= undefined), (is_list(Tag) orelse Tag =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Background, Tag),
    This.

'$init'(This, Background, Tag) when (is_list(Background) orelse Background =:= undefined), (is_list(Tag) orelse Tag =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'background_pGDChatBubble'}, 'GDRichText':rgb(Background)),
        erlang:put({This, 'tag_pGDChatBubble'}, case (erlang:get({Tag, '$class'})):isEmpty(Tag) of true -> erlang:get({This, 'background_pGDChatBubble'}); false -> 'GDRichText':rgb(Tag) end).

update(This, X, Y, Message, Title) when is_integer(X), is_integer(Y), (is_list(Message) orelse Message =:= undefined), (is_list(Title) orelse Title =:= undefined) ->
        erlang:put({This, 'x_pGDChatBubble'}, X),
        erlang:put({This, 'y_pGDChatBubble'}, Y),
        allbinary_java:rput({This, 'title_pGDChatBubble'}, Title),
        case (not (erlang:get({This, 'message_pGDChatBubble'}) =:= Message)) of
            true ->
            allbinary_java:rput({This, 'message_pGDChatBubble'}, Message),
            allbinary_java:took({This, 'lines_pGDChatBubble'}, (erlang:get({Message, '$class'})):split(Message, "\n", (-1)));
            false -> ok
        end.

nameLayer(This, Layer) ->
        case ((array:size(erlang:get({This, 'nameLayers_pGDChatBubble'})) =:= 0) orelse (array:get(0, erlang:get({This, 'nameLayers_pGDChatBubble'})) =/= Layer)) of
            true ->
            erlang:put({This, 'nameLayers_pGDChatBubble'}, array:from_list([allbinary_java:rc_slot(Layer)]));
            false -> ok
        end.

paint(This, Graphics, Layer) ->
        allbinary_java:rput({erlang:get({This, 'style_pGDChatBubble'}), size}, case (array:size(erlang:get({This, 'lines_pGDChatBubble'})) > 4) of true -> 16; false -> 20 end),
        erlang:put({erlang:get({This, 'style_pGDChatBubble'}), color}, 0),
        W = erlang:max(100, (erlang:get({erlang:get({Layer, gdObject}), width}) + 48)),
        H = erlang:max(60, (erlang:get({erlang:get({Layer, gdObject}), height}) + 36)),
        Px = (((erlang:get({This, 'x_pGDChatBubble'}) - 32) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Py = ((((erlang:get({This, 'y_pGDChatBubble'}) - 24) - H) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((W =/= erlang:get({This, 'width_pGDChatBubble'})) orelse (H =/= erlang:get({This, 'height_pGDChatBubble'}))) of
            true ->
            erlang:put({This, 'width_pGDChatBubble'}, W),
            erlang:put({This, 'height_pGDChatBubble'}, H),
            erlang:put({This, 'pixels_pGDChatBubble'}, array:new((((W * ((H + 24))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            lists:foreach(fun(Row) ->
                Radius = erlang:max(0, (10 - erlang:min(Row, ((((H - 1) - Row) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                Inset = case (Row < H) of true -> (((10 - trunc(math:sqrt((((100 - (Radius * Radius)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> 0 end,
                Start = case (Row < H) of true -> Inset; false -> 32 end,
                End = case (Row < H) of true -> (((W - Inset) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> (((((32 + H) + 24) - Row) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                lists:foreach(fun(Col) ->
                    OutWriterOld_N67964 = erlang:get({This, 'pixels_pGDChatBubble'}),
            erlang:put({This, 'pixels_pGDChatBubble'}, array:set(((((Row * W) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (16#ff000000 bor erlang:get({This, 'background_pGDChatBubble'})), erlang:get({This, 'pixels_pGDChatBubble'}))), allbinary_java:publish_array_update(OutWriterOld_N67964, erlang:get({This, 'pixels_pGDChatBubble'}), {This, 'pixels_pGDChatBubble'})
                end, allbinary_java:seq(Start, End - 1))
            end, allbinary_java:seq(0, (((H + 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1));
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N68190 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDChatBubble'}), 0, W, Px, Py, W, (((H + 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N68207 -> allbinary_java:out_array_back({This, 'pixels_pGDChatBubble'}, OutArray_N68207) end, OutArrayCall_N68190 end,
        case (not (erlang:get({This, 'title_pGDChatBubble'}) =:= "")) of
            true ->
            LabelWidth = (((15 + (string:length(erlang:get({This, 'title_pGDChatBubble'})) * 10)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case (array:size(erlang:get({This, 'heading_pGDChatBubble'})) =/= (((LabelWidth * 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
                true ->
                erlang:put({This, 'heading_pGDChatBubble'}, array:new((((LabelWidth * 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
                lists:foreach(fun(I) ->
                    OutWriterOld_N68489 = erlang:get({This, 'heading_pGDChatBubble'}),
            erlang:put({This, 'heading_pGDChatBubble'}, array:set(I, (16#ff000000 bor erlang:get({This, 'tag_pGDChatBubble'})), erlang:get({This, 'heading_pGDChatBubble'}))), allbinary_java:publish_array_update(OutWriterOld_N68489, erlang:get({This, 'heading_pGDChatBubble'}), {This, 'heading_pGDChatBubble'})
                end, allbinary_java:seq(0, array:size(erlang:get({This, 'heading_pGDChatBubble'})) - 1));
                false -> ok
            end,
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N68621 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'heading_pGDChatBubble'}), 0, LabelWidth, (((Px - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Py - 15) + 16#80000000) band 16#FFFFFFFF - 16#80000000), LabelWidth, 24, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N68638 -> allbinary_java:out_array_back({This, 'heading_pGDChatBubble'}, OutArray_N68638) end, OutArrayCall_N68621 end,
            case (array:size(erlang:get({This, 'nameLayers_pGDChatBubble'})) =/= 0) of
                true ->
                erlang:put({erlang:get({This, 'nameStyle_pGDChatBubble'}), size}, 15),
                erlang:put({erlang:get({This, 'nameStyle_pGDChatBubble'}), color}, 16#ffffff),
                (fun(Target_N68817) -> (erlang:get({Target_N68817, '$class'})):paint(Target_N68817, Graphics, array:get(0, erlang:get({This, 'nameLayers_pGDChatBubble'})), (((Px + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Py - 12) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'nameStyle_pGDChatBubble'}));
                false -> ok
            end;
            false -> ok
        end,
        case (not (fun(Target_N68914) -> (erlang:get({Target_N68914, '$class'})):paint(Target_N68914, Graphics, Layer, (((Px + 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Py + 18) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'style_pGDChatBubble'}))) of
            true ->
            (erlang:get({This, '$class'})):fallback(This, Graphics);
            false -> ok
        end.

fallback(This, Graphics) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69082'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69082'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69082', longest}]] end,
        try
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        Row = (erlang:get({Font, '$class'})):getHeight(Font),
        erlang:put({local, ?MODULE, 'N69082', longest}, (erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'title_pGDChatBubble'}))),
        lists:foreach(fun(Line) ->
            erlang:put({local, ?MODULE, 'N69082', longest}, erlang:max(erlang:get({local, ?MODULE, 'N69082', longest}), (erlang:get({Font, '$class'})):stringWidth(Font, Line)))
        end, allbinary_java:for_each_list(erlang:get({This, 'lines_pGDChatBubble'}))),
        Left = (((erlang:get({This, 'x_pGDChatBubble'}) - 32) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Top = ((((erlang:get({This, 'y_pGDChatBubble'}) - 24) - erlang:get({This, 'height_pGDChatBubble'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Previous = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, 'background_pGDChatBubble'})),
        (erlang:get({Graphics, '$class'})):fillRoundRect(Graphics, Left, Top, (((erlang:get({local, ?MODULE, 'N69082', longest}) + 48) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Row * array:size(erlang:get({This, 'lines_pGDChatBubble'}))) + 36) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 20, 20),
        lists:foreach(fun(Index) ->
            (erlang:get({Graphics, '$class'})):drawLine(Graphics, erlang:get({This, 'x_pGDChatBubble'}), (((erlang:get({This, 'y_pGDChatBubble'}) - Index) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({This, 'x_pGDChatBubble'}) + Index) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({This, 'y_pGDChatBubble'}) - Index) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        end, allbinary_java:seq(0, 25 - 1)),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, 0),
        lists:foreach(fun(Index) ->
            (erlang:get({Graphics, '$class'})):drawString(Graphics, array:get(Index, erlang:get({This, 'lines_pGDChatBubble'})), (((Left + 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + 18) + (Index * Row)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get(allbinary_java:static_key('Graphics', 'LEFT')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))))
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'lines_pGDChatBubble'})) - 1)),
        case (not (erlang:get({This, 'title_pGDChatBubble'}) =:= "")) of
            true ->
            (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, 'tag_pGDChatBubble'})),
            (erlang:get({Graphics, '$class'})):fillRoundRect(Graphics, (((Left - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top - (Row div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'title_pGDChatBubble'})) + 16), (((Row + 6) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 10, 10),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, 16#ffffff),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'title_pGDChatBubble'}), (((Left + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top - (Row div 2)) + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get(allbinary_java:static_key('Graphics', 'LEFT')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))));
            false -> ok
        end,
        (erlang:get({Graphics, '$class'})):setColor(Graphics, Previous)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69082'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

