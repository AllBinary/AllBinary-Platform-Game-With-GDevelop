% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDUpgradePicker.GDUpgradePicker_Card
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDSettingsDialog

-module('GDUpgradePicker').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDUpgradePicker':new("", "", "", 0, 0, false, false, false)),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'cards_pGDUpgradePicker'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'originalTitle_pGDUpgradePicker', undefined),
    allbinary_java:init_field(This, 'originalSubtitle_pGDUpgradePicker', undefined),
    allbinary_java:init_field(This, 'originalRerollText_pGDUpgradePicker', undefined),
    allbinary_java:init_field(This, 'originalCount_pGDUpgradePicker', 0),
    allbinary_java:init_field(This, 'spacing_pGDUpgradePicker', 0),
    allbinary_java:init_field(This, 'pause_pGDUpgradePicker', false),
    allbinary_java:init_field(This, 'darken_pGDUpgradePicker', false),
    allbinary_java:init_field(This, 'escape_pGDUpgradePicker', false),
    allbinary_java:rput({This,'lastFrame_pGDUpgradePicker'}, (-1)),
    allbinary_java:rput({This,'pickedFrame_pGDUpgradePicker'}, (-1)),
    allbinary_java:rput({This,'rerollFrame_pGDUpgradePicker'}, (-1)),
    erlang:put({This,'picked_pGDUpgradePicker'}, ""),
    allbinary_java:init_field(This, 'focused_pGDUpgradePicker', 0),
    erlang:put({This,'bounds_pGDUpgradePicker'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'opened_pGDUpgradePicker', false),
    erlang:put({This,'previousScale_pGDUpgradePicker'}, 1.0),
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, subtitle, undefined),
    allbinary_java:init_field(This, rerollText, undefined),
    allbinary_java:init_field(This, rerolls, 0),
    ok.

'$fields'() -> ['cards_pGDUpgradePicker', 'originalTitle_pGDUpgradePicker', 'originalSubtitle_pGDUpgradePicker', 'originalRerollText_pGDUpgradePicker', 'originalCount_pGDUpgradePicker', 'spacing_pGDUpgradePicker', 'pause_pGDUpgradePicker', 'darken_pGDUpgradePicker', 'escape_pGDUpgradePicker', 'lastFrame_pGDUpgradePicker', 'pickedFrame_pGDUpgradePicker', 'rerollFrame_pGDUpgradePicker', 'picked_pGDUpgradePicker', 'focused_pGDUpgradePicker', 'bounds_pGDUpgradePicker', 'opened_pGDUpgradePicker', 'previousScale_pGDUpgradePicker', title, subtitle, rerollText, rerolls].


new(Title, Subtitle, RerollText, Rerolls, Spacing, Pause, Darken, Escape) when (is_list(Title) orelse Title =:= undefined), (is_list(Subtitle) orelse Subtitle =:= undefined), (is_list(RerollText) orelse RerollText =:= undefined), is_integer(Rerolls), is_integer(Spacing), is_boolean(Pause), is_boolean(Darken), is_boolean(Escape) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Subtitle, RerollText, Rerolls, Spacing, Pause, Darken, Escape),
    This.

'$init'(This, Title, Subtitle, RerollText, Rerolls, Spacing, Pause, Darken, Escape) when (is_list(Title) orelse Title =:= undefined), (is_list(Subtitle) orelse Subtitle =:= undefined), (is_list(RerollText) orelse RerollText =:= undefined), is_integer(Rerolls), is_integer(Spacing), is_boolean(Pause), is_boolean(Darken), is_boolean(Escape) ->
    init_fields(This),
        allbinary_java:rput({This, 'originalTitle_pGDUpgradePicker'}, Title),
        allbinary_java:rput({This, 'originalSubtitle_pGDUpgradePicker'}, Subtitle),
        allbinary_java:rput({This, 'originalRerollText_pGDUpgradePicker'}, RerollText),
        erlang:put({This, 'originalCount_pGDUpgradePicker'}, erlang:max(0, Rerolls)),
        erlang:put({This, 'spacing_pGDUpgradePicker'}, erlang:max(0, Spacing)),
        erlang:put({This, 'pause_pGDUpgradePicker'}, Pause),
        erlang:put({This, 'darken_pGDUpgradePicker'}, Darken),
        erlang:put({This, 'escape_pGDUpgradePicker'}, Escape),
        (erlang:get({This, '$class'})):reset(This).

reset(This) ->
        (erlang:get({This, '$class'})):clear(This),
        allbinary_java:rput({This, title}, erlang:get({This, 'originalTitle_pGDUpgradePicker'})),
        allbinary_java:rput({This, subtitle}, erlang:get({This, 'originalSubtitle_pGDUpgradePicker'})),
        allbinary_java:rput({This, rerollText}, erlang:get({This, 'originalRerollText_pGDUpgradePicker'})),
        erlang:put({This, rerolls}, erlang:get({This, 'originalCount_pGDUpgradePicker'})),
        erlang:put({This, 'opened_pGDUpgradePicker'}, false),
        erlang:put({This, 'lastFrame_pGDUpgradePicker'}, (-1)),
        erlang:put({This, 'pickedFrame_pGDUpgradePicker'}, (-1)),
        erlang:put({This, 'rerollFrame_pGDUpgradePicker'}, (-1)),
        erlang:put({This, 'picked_pGDUpgradePicker'}, "").

clear(This) ->
        (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):clear(Target_N67293) end)(erlang:get({This, 'cards_pGDUpgradePicker'})),
        erlang:put({This, 'focused_pGDUpgradePicker'}, 0),
        erlang:put({This, 'bounds_pGDUpgradePicker'}, array:new(0, {default, 0})).

add(This, Id, Title, Description, Icon, Rarity, Badge, Stat) when (is_list(Id) orelse Id =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Rarity) orelse Rarity =:= undefined), (is_list(Badge) orelse Badge =:= undefined), (is_list(Stat) orelse Stat =:= undefined) ->
        (fun(Target_N67397) -> (erlang:get({Target_N67397, '$class'})):add(Target_N67397, 'GDUpgradePicker_Card':new(Id, Title, Description, Icon, Rarity, Badge, Stat)) end)(erlang:get({This, 'cards_pGDUpgradePicker'})).

count(This) ->
        (fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):size(Target_N67684) end)(erlang:get({This, 'cards_pGDUpgradePicker'})).

isOpen(This) ->
        erlang:get({This, 'opened_pGDUpgradePicker'}).

rerolled(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'rerollFrame_pGDUpgradePicker'}) =:= Frame).

wasPicked(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'pickedFrame_pGDUpgradePicker'}) =:= Frame).

picked(This, Frame, Id) when is_integer(Frame), (is_list(Id) orelse Id =:= undefined) ->
        ((erlang:get({This, '$class'})):wasPicked(This, Frame) andalso (erlang:get({This, 'picked_pGDUpgradePicker'}) =:= Id)).

open(This, State) ->
        case ((not erlang:get({This, 'opened_pGDUpgradePicker'})) andalso erlang:get({This, 'pause_pGDUpgradePicker'})) of
            true ->
            erlang:put({This, 'previousScale_pGDUpgradePicker'}, allbinary_java:handout({State, timeScale})),
            erlang:put({State, timeScale}, 0);
            false -> ok
        end,
        erlang:put({This, 'opened_pGDUpgradePicker'}, true),
        erlang:put({This, 'lastFrame_pGDUpgradePicker'}, (erlang:get({State, '$class'})):frameIndex(State)),
        erlang:put({This, 'focused_pGDUpgradePicker'}, 0).

close(This, State) ->
        case (erlang:get({This, 'opened_pGDUpgradePicker'}) andalso erlang:get({This, 'pause_pGDUpgradePicker'})) of
            true ->
            allbinary_java:rput({State, timeScale}, erlang:get({This, 'previousScale_pGDUpgradePicker'}));
            false -> ok
        end,
        erlang:put({This, 'opened_pGDUpgradePicker'}, false).

layout(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        try
        Count = (fun(Target_N68422) -> (erlang:get({Target_N68422, '$class'})):size(Target_N68422) end)(erlang:get({This, 'cards_pGDUpgradePicker'})),
        Length = (((2 + (4 * ((Count + 1)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (((array:size(erlang:get({This, 'bounds_pGDUpgradePicker'})) =:= Length) andalso (array:get(0, erlang:get({This, 'bounds_pGDUpgradePicker'})) =:= Width)) andalso (array:get(1, erlang:get({This, 'bounds_pGDUpgradePicker'})) =:= Height)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'bounds_pGDUpgradePicker'}, array:new(Length, {default, 0})),
        OutWriterOld_N68688 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set(0, Width, erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N68688, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
        OutWriterOld_N68724 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set(1, Height, erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N68724, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
        Gap = erlang:min(erlang:get({This, 'spacing_pGDUpgradePicker'}), (((Width div ((((3 * ((Count + 1))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        CardWidth = allbinary_java:divide(((((Width - (((Count + 1)) * Gap)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:max(1, Count)),
        lists:foreach(fun(I) ->
            Start = (((2 + (4 * I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            OutWriterOld_N69048 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set(Start, (((Gap + (I * ((CardWidth + Gap)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69048, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
            OutWriterOld_N69131 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set((((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Height div 5), erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69131, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
            OutWriterOld_N69189 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set((((Start + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), CardWidth, erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69189, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
            OutWriterOld_N69238 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set((((Start + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Height * 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 5), erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69238, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'})
        end, allbinary_java:seq(0, Count - 1)),
        OutWriterOld_N69371 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set((((Length - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Width div 3), erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69371, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
        OutWriterOld_N69429 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set((((Length - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Height * 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 6), erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69429, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
        OutWriterOld_N69496 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set((((Length - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Width div 3), erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69496, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'}),
        OutWriterOld_N69554 = erlang:get({This, 'bounds_pGDUpgradePicker'}),
            erlang:put({This, 'bounds_pGDUpgradePicker'}, array:set((((Length - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Height div 8), erlang:get({This, 'bounds_pGDUpgradePicker'}))), allbinary_java:publish_array_update(OutWriterOld_N69554, erlang:get({This, 'bounds_pGDUpgradePicker'}), {This, 'bounds_pGDUpgradePicker'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

input(This, State, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69669'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69669'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69669', selection}]] end,
        try
        try
        Frame = (erlang:get({State, '$class'})):frameIndex(State),
        case ((((not erlang:get({This, 'opened_pGDUpgradePicker'})) orelse (erlang:get({This, 'lastFrame_pGDUpgradePicker'}) =:= Frame)) orelse (fun(Target_N69779) -> (erlang:get({Target_N69779, '$class'})):isEmpty(Target_N69779) end)(erlang:get({This, 'cards_pGDUpgradePicker'}))) orelse (not (erlang:get({Layer, '$class'})):isVisible(Layer))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'lastFrame_pGDUpgradePicker'}, Frame),
        (erlang:get({This, '$class'})):layout(This, erlang:get({erlang:get({Layer, gdObject}), width}), erlang:get({erlang:get({Layer, gdObject}), height})),
        Hit = begin erlang:erase({'$out_array', 'titleHit', 2, 2}), erlang:put({'$out_array_taking', 'titleHit', 2, 2}, true), OutArrayCall_N69944 = (erlang:get({State, '$class'})):titleHit(State, Layer, allbinary_java:handout({This, 'bounds_pGDUpgradePicker'})), erlang:erase({'$out_array_taking', 'titleHit', 2, 2}), case erlang:erase({'$out_array', 'titleHit', 2, 2}) of undefined -> ok; OutArray_N69969 -> allbinary_java:out_array_back({This, 'bounds_pGDUpgradePicker'}, OutArray_N69969) end, OutArrayCall_N69944 end,
        Count = (fun(Target_N70012) -> (erlang:get({Target_N70012, '$class'})):size(Target_N70012) end)(erlang:get({This, 'cards_pGDUpgradePicker'})),
        case (erlang:get({This, 'escape_pGDUpgradePicker'}) andalso (erlang:get({State, '$class'})):justPressed(State, "Escape")) of
            true ->
            (erlang:get({This, '$class'})):close(This, State),
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N69669', selection}, Hit),
        case (erlang:get({local, ?MODULE, 'N69669', selection}) < 0) of
            true ->
            try lists:foreach(fun(I) ->
                case (erlang:get({State, '$class'})):justPressed(State, allbinary_java:string_concat(["Num", ((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))])) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69669', selection}, I),
                    throw('$break');
                    false -> ok
                end
            end, allbinary_java:seq(0, erlang:min(4, Count) - 1)) catch throw:'$break' -> ok end;
            false -> ok
        end,
        case ((erlang:get({This, rerolls}) > 0) andalso (((Hit =:= Count) orelse (((erlang:get({local, ?MODULE, 'N69669', selection}) < 0) andalso (erlang:get({State, '$class'})):justPressed(State, "r")))))) of
            true ->
            erlang:put({This, rerolls}, ((erlang:get({This, rerolls}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({This, 'rerollFrame_pGDUpgradePicker'}, Frame),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N69669', selection}) < 0) of
            true ->
            case ((erlang:get({State, '$class'})):justPressed(State, "Right") orelse (erlang:get({State, '$class'})):justPressed(State, "d")) of
                true ->
                erlang:put({This, 'focused_pGDUpgradePicker'}, (((((erlang:get({This, 'focused_pGDUpgradePicker'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Count));
                false ->
                case ((erlang:get({State, '$class'})):justPressed(State, "Left") orelse (erlang:get({State, '$class'})):justPressed(State, "a")) of
                true ->
                erlang:put({This, 'focused_pGDUpgradePicker'}, ((((((erlang:get({This, 'focused_pGDUpgradePicker'}) + Count) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Count));
                false -> ok
            end
            end,
            case ((erlang:get({State, '$class'})):justPressed(State, "Space") orelse (erlang:get({State, '$class'})):justPressed(State, "Return")) of
                true ->
                erlang:put({local, ?MODULE, 'N69669', selection}, erlang:get({This, 'focused_pGDUpgradePicker'}));
                false -> ok
            end;
            false -> ok
        end,
        case ((erlang:get({local, ?MODULE, 'N69669', selection}) >= 0) andalso (erlang:get({local, ?MODULE, 'N69669', selection}) < Count)) of
            true ->
            allbinary_java:rput({This, 'picked_pGDUpgradePicker'}, erlang:get({(fun(Target_N70977) -> (erlang:get({Target_N70977, '$class'})):get(Target_N70977, erlang:get({local, ?MODULE, 'N69669', selection})) end)(erlang:get({This, 'cards_pGDUpgradePicker'})), id})),
            erlang:put({This, 'pickedFrame_pGDUpgradePicker'}, Frame),
            (erlang:get({This, '$class'})):close(This, State);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69669'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

description(Graphics, Text, Center, Y, Width) when (is_list(Text) orelse Text =:= undefined), is_integer(Center), is_integer(Y), is_integer(Width) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71128'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71128'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71128', start}, {local, ?MODULE, 'N71128', 'end'}, {local, ?MODULE, 'N71128', row}]] end,
        try
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({local, ?MODULE, 'N71128', start}, 0),
        erlang:put({local, ?MODULE, 'N71128', row}, 0),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N71128', row}) < 3) andalso (erlang:get({local, ?MODULE, 'N71128', start}) < string:length(Text))) of true ->
            erlang:put({local, ?MODULE, 'N71128', 'end'}, string:length(Text)),
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N71128', 'end'}) > (((erlang:get({local, ?MODULE, 'N71128', start}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) andalso ((erlang:get({Font, '$class'})):stringWidth(Font, string:slice(Text, erlang:get({local, ?MODULE, 'N71128', start}), (erlang:get({local, ?MODULE, 'N71128', 'end'})) - (erlang:get({local, ?MODULE, 'N71128', start})))) > Width)) of true ->
                erlang:put({local, ?MODULE, 'N71128', 'end'}, ((erlang:get({local, ?MODULE, 'N71128', 'end'}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)(),
            case (erlang:get({local, ?MODULE, 'N71128', 'end'}) < string:length(Text)) of
                true ->
                Space = (erlang:get({Text, '$class'})):lastIndexOf(Text, $\s, erlang:get({local, ?MODULE, 'N71128', 'end'})),
                case (Space > erlang:get({local, ?MODULE, 'N71128', start})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N71128', 'end'}, Space);
                    false -> ok
                end;
                false -> ok
            end,
            'GDSettingsDialog':center(Graphics, string:slice(Text, erlang:get({local, ?MODULE, 'N71128', start}), (erlang:get({local, ?MODULE, 'N71128', 'end'})) - (erlang:get({local, ?MODULE, 'N71128', start}))), Center, (Y + (erlang:get({local, ?MODULE, 'N71128', row}) * (erlang:get({Font, '$class'})):getHeight(Font)))),
            erlang:put({local, ?MODULE, 'N71128', start}, erlang:get({local, ?MODULE, 'N71128', 'end'})),
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N71128', start}) < string:length(Text)) andalso (lists:nth((erlang:get({local, ?MODULE, 'N71128', start})) + 1, Text) =:= $\s)) of true ->
                erlang:put({local, ?MODULE, 'N71128', start}, ((erlang:get({local, ?MODULE, 'N71128', start}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)(),
            erlang:put({local, ?MODULE, 'N71128', row}, ((erlang:get({local, ?MODULE, 'N71128', row}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71128'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

paint(This, Graphics, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        try
        case (((not erlang:get({This, 'opened_pGDUpgradePicker'})) orelse (Width =< 0)) orelse (Height =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({This, '$class'})):layout(This, Width, Height),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        Color = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        try
            case erlang:get({This, 'darken_pGDUpgradePicker'}) of
                true ->
                'GDSettingsDialog':box(Graphics, X, Y, Width, Height, 16#141a30);
                false -> ok
            end,
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), erlang:max(12, (Height div 16)))),
            'GDSettingsDialog':center(Graphics, erlang:get({This, title}), (((X + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (Height div 15)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Regular = 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), erlang:max(10, (Height div 30))),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, Regular),
            'GDSettingsDialog':center(Graphics, erlang:get({This, subtitle}), (((X + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (Height div 7)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            lists:foreach(fun(I) ->
                Card = (fun(Target_N72902) -> (erlang:get({Target_N72902, '$class'})):get(Target_N72902, I) end)(erlang:get({This, 'cards_pGDUpgradePicker'})),
                Offset = (((2 + (4 * I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Left = (((X + array:get(Offset, erlang:get({This, 'bounds_pGDUpgradePicker'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Top = (((Y + array:get((((Offset + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                W = array:get((((Offset + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'})),
                H = array:get((((Offset + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'})),
                Center = (((Left + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                'GDSettingsDialog':box(Graphics, Left, Top, W, H, case (I =:= erlang:get({This, 'focused_pGDUpgradePicker'})) of true -> 16#ffffff; false -> (erlang:get({Card, '$class'})):color(Card) end),
                'GDSettingsDialog':box(Graphics, (((Left + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((H - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case (I =:= erlang:get({This, 'focused_pGDUpgradePicker'})) of true -> 16#394575; false -> 16#283253 end),
                'GDSettingsDialog':text(Graphics, allbinary_java:string_concat([allbinary_java:string_concat([((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), "  "]), erlang:get({Card, rarity})]), (((Left + 14) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (H div 10)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({Card, '$class'})):color(Card)),
                'GDSettingsDialog':center(Graphics, erlang:get({Card, badge}), Center, (((Top + (H div 4)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), erlang:max(11, erlang:min((W div 10), (H div 13))))),
                'GDSettingsDialog':center(Graphics, erlang:get({Card, title}), Center, (((Top + ((((H * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 5)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                (erlang:get({Graphics, '$class'})):setFont(Graphics, Regular),
                'GDUpgradePicker':description(Graphics, erlang:get({Card, description}), Center, (((Top + ((((H * 11) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 20)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 26) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                'GDSettingsDialog':center(Graphics, erlang:get({Card, stat}), Center, (((Top + ((((H * 7) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 8)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end, allbinary_java:seq(0, (fun(Target_N74303) -> (erlang:get({Target_N74303, '$class'})):size(Target_N74303) end)(erlang:get({This, 'cards_pGDUpgradePicker'})) - 1)),
            Button = (((array:size(erlang:get({This, 'bounds_pGDUpgradePicker'})) - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            'GDSettingsDialog':box(Graphics, (((X + array:get(Button, erlang:get({This, 'bounds_pGDUpgradePicker'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + array:get((((Button + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get((((Button + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'})), array:get((((Button + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'})), case (erlang:get({This, rerolls}) > 0) of true -> 16#395d90; false -> 16#3e4353 end),
            'GDSettingsDialog':center(Graphics, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, rerollText}), " ("]), erlang:get({This, rerolls})]), ")"]), (((X + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get((((Button + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'}))) + (array:get((((Button + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDUpgradePicker'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        after
            (erlang:get({Graphics, '$class'})):setFont(Graphics, Font),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, Color)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

