% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.canvas.GDCharacterSelector.GDCharacterSelector_Card
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDInstruction
% import org.allbinary.game.canvas.GDSettingsDialog

-module('GDCharacterSelector').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDCharacterSelector':new(array:new(0, {default, undefined}), array:new(0, {default, 0}), array:new(0, {default, undefined}))),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'cards_pGDCharacterSelector'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'labels_pGDCharacterSelector', undefined),
    allbinary_java:init_field(This, 'bounds_pGDCharacterSelector', undefined),
    allbinary_java:init_field(This, 'animations_pGDCharacterSelector', undefined),
    allbinary_java:init_field(This, 'focused_pGDCharacterSelector', 0),
    erlang:put({This,'selected_pGDCharacterSelector'}, ""),
    erlang:put({This,'lockedChoice_pGDCharacterSelector'}, ""),
    allbinary_java:rput({This,'selectedFrame_pGDCharacterSelector'}, (-1)),
    allbinary_java:rput({This,'lockedFrame_pGDCharacterSelector'}, (-1)),
    allbinary_java:rput({This,'inputFrame_pGDCharacterSelector'}, (-1)),
    ok.

'$fields'() -> ['cards_pGDCharacterSelector', 'labels_pGDCharacterSelector', 'bounds_pGDCharacterSelector', 'animations_pGDCharacterSelector', 'focused_pGDCharacterSelector', 'selected_pGDCharacterSelector', 'lockedChoice_pGDCharacterSelector', 'selectedFrame_pGDCharacterSelector', 'lockedFrame_pGDCharacterSelector', 'inputFrame_pGDCharacterSelector'].


new(Labels, Bounds, Animations) when (is_tuple(Labels) orelse Labels =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined), (is_tuple(Animations) orelse Animations =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Labels, Bounds, Animations),
    This.

'$init'(This, Labels, Bounds, Animations) when (is_tuple(Labels) orelse Labels =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined), (is_tuple(Animations) orelse Animations =:= undefined) ->
    init_fields(This),
        allbinary_java:took({This, 'labels_pGDCharacterSelector'}, Labels),
        allbinary_java:took({This, 'bounds_pGDCharacterSelector'}, Bounds),
        allbinary_java:took({This, 'animations_pGDCharacterSelector'}, Animations).

reset(This) ->
        (fun(Target_N66500) -> (erlang:get({Target_N66500, '$class'})):clear(Target_N66500) end)(erlang:get({This, 'cards_pGDCharacterSelector'})),
        erlang:put({This, 'focused_pGDCharacterSelector'}, 0),
        erlang:put({This, 'selected_pGDCharacterSelector'}, ""),
        erlang:put({This, 'lockedChoice_pGDCharacterSelector'}, ""),
        erlang:put({This, 'selectedFrame_pGDCharacterSelector'}, (-1)),
        erlang:put({This, 'lockedFrame_pGDCharacterSelector'}, (-1)),
        erlang:put({This, 'inputFrame_pGDCharacterSelector'}, (-1)).

find(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        try
        lists:foreach(fun(Index) ->
            case (Id =:= erlang:get({(fun(Target_N66739) -> (erlang:get({Target_N66739, '$class'})):get(Target_N66739, Index) end)(erlang:get({This, 'cards_pGDCharacterSelector'})), id})) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):size(Target_N66806) end)(erlang:get({This, 'cards_pGDCharacterSelector'})) - 1)),
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
add(This, State, Card) ->
        try lists:foreach(fun(Frames) ->
            case ((array:size(Frames) > 1) andalso (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):equals(Target_N66975, allbinary_java:handout({Card, animation})) end)(array:get(0, Frames))) of
                true ->
                erlang:put({Card, images}, array:new((((array:size(Frames) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
                lists:foreach(fun(I) ->
                    OutWriterOld_N67104 = erlang:get({Card, images}),
            erlang:put({Card, images}, allbinary_java:rc_set((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(0, (erlang:get({State, '$class'})):worldImage(State, array:get(I, Frames))), erlang:get({Card, images}))), allbinary_java:publish_array_update(OutWriterOld_N67104, erlang:get({Card, images}), {Card, images})
                end, allbinary_java:seq(1, array:size(Frames) - 1)),
                throw('$break');
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'animations_pGDCharacterSelector'}))) catch throw:'$break' -> ok end,
        Index = (erlang:get({This, '$class'})):find(This, erlang:get({Card, id})),
        case (Index < 0) of
            true ->
            (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):add(Target_N67460, Card) end)(erlang:get({This, 'cards_pGDCharacterSelector'}));
            false ->
            (fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):set(Target_N67411, Index, Card) end)(erlang:get({This, 'cards_pGDCharacterSelector'}))
        end.

confirm(This, Card, Frame) when is_integer(Frame) ->
        case erlang:get({Card, locked}) of
            true ->
            allbinary_java:rput({This, 'lockedChoice_pGDCharacterSelector'}, erlang:get({Card, id})),
            erlang:put({This, 'lockedFrame_pGDCharacterSelector'}, Frame);
            false ->
            allbinary_java:rput({This, 'selected_pGDCharacterSelector'}, erlang:get({Card, id})),
            erlang:put({This, 'selectedFrame_pGDCharacterSelector'}, Frame)
        end.

input(This, State, Layer) ->
        try
        Frame = (erlang:get({State, '$class'})):frameIndex(State),
        case (((erlang:get({This, 'inputFrame_pGDCharacterSelector'}) =:= Frame) orelse (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):isEmpty(Target_N67898) end)(erlang:get({This, 'cards_pGDCharacterSelector'}))) orelse (not (erlang:get({Layer, '$class'})):isVisible(Layer))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'inputFrame_pGDCharacterSelector'}, Frame),
        Hit = begin erlang:erase({'$out_array', 'titleHit', 2, 2}), erlang:put({'$out_array_taking', 'titleHit', 2, 2}, true), OutArrayCall_N67997 = (erlang:get({State, '$class'})):titleHit(State, Layer, allbinary_java:handout({This, 'bounds_pGDCharacterSelector'})), erlang:erase({'$out_array_taking', 'titleHit', 2, 2}), case erlang:erase({'$out_array', 'titleHit', 2, 2}) of undefined -> ok; OutArray_N68022 -> allbinary_java:out_array_back({This, 'bounds_pGDCharacterSelector'}, OutArray_N68022) end, OutArrayCall_N67997 end,
        case (((Hit =:= 0) orelse (erlang:get({State, '$class'})):justPressed(State, "Left")) orelse (erlang:get({State, '$class'})):justPressed(State, "a")) of
            true ->
            erlang:put({This, 'focused_pGDCharacterSelector'}, ((((((erlang:get({This, 'focused_pGDCharacterSelector'}) + (fun(Target_N68324) -> (erlang:get({Target_N68324, '$class'})):size(Target_N68324) end)(erlang:get({This, 'cards_pGDCharacterSelector'}))) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem (fun(Target_N68350) -> (erlang:get({Target_N68350, '$class'})):size(Target_N68350) end)(erlang:get({This, 'cards_pGDCharacterSelector'}))));
            false ->
            case (((Hit =:= 1) orelse (erlang:get({State, '$class'})):justPressed(State, "Right")) orelse (erlang:get({State, '$class'})):justPressed(State, "d")) of
            true ->
            erlang:put({This, 'focused_pGDCharacterSelector'}, (((((erlang:get({This, 'focused_pGDCharacterSelector'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem (fun(Target_N68250) -> (erlang:get({Target_N68250, '$class'})):size(Target_N68250) end)(erlang:get({This, 'cards_pGDCharacterSelector'}))));
            false -> ok
        end
        end,
        case ((((Hit =:= 2) orelse (erlang:get({State, '$class'})):justPressed(State, "Return")) orelse (erlang:get({State, '$class'})):justPressed(State, "Space")) orelse (erlang:get({State, '$class'})):justPressed(State, "NumpadReturn")) of
            true ->
            (erlang:get({This, '$class'})):confirm(This, (fun(Target_N68499) -> (erlang:get({Target_N68499, '$class'})):get(Target_N68499, erlang:get({This, 'focused_pGDCharacterSelector'})) end)(erlang:get({This, 'cards_pGDCharacterSelector'})), Frame);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
process(This, Data, Layer, Operation) when (is_list(Operation) orelse Operation =:= undefined) ->
        try
        Frame = (fun(Target_N68640) -> (erlang:get({Target_N68640, '$class'})):frameIndex(Target_N68640) end)(erlang:get({Data, state})),
        case (("WasItemSelected" =:= Operation) orelse ("WasLockedItemChosen" =:= Operation)) of
            true ->
            (erlang:get({This, '$class'})):input(This, erlang:get({Data, state}), Layer),
            throw({'$return', case ("WasItemSelected" =:= Operation) of true -> (erlang:get({This, 'selectedFrame_pGDCharacterSelector'}) =:= Frame); false -> (erlang:get({This, 'lockedFrame_pGDCharacterSelector'}) =:= Frame) end});
            false -> ok
        end,
        Id = (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 1)),
        case ("AddItem" =:= Operation) of
            true ->
            (erlang:get({This, '$class'})):add(This, erlang:get({Data, state}), 'GDCharacterSelector_Card':new(Id, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 2)), (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 3)), (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 4)))),
            throw({'$return', true});
            false -> ok
        end,
        Index = (erlang:get({This, '$class'})):find(This, Id),
        case (Index < 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Card = (fun(Target_N69267) -> (erlang:get({Target_N69267, '$class'})):get(Target_N69267, Index) end)(erlang:get({This, 'cards_pGDCharacterSelector'})),
        begin
            Switch_N69314 = Operation,
            case lists:member(Switch_N69314, ["SetItemStats"]) of true ->
                lists:foreach(fun(I) ->
                    OutWriterOld_N69352 = erlang:get({Card, stats}),
            erlang:put({Card, stats}, allbinary_java:rc_set(I, erlang:max(0, erlang:min(100, trunc(erlang:round((erlang:get({Data, '$class'})):n(Data, (((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))))), erlang:get({Card, stats}))), allbinary_java:publish_array_update(OutWriterOld_N69352, erlang:get({Card, stats}), {Card, stats})
                end, allbinary_java:seq(0, array:size(erlang:get({Card, stats})) - 1)),
                ok; false ->
            case lists:member(Switch_N69314, ["LockItem"]) of true ->
                allbinary_java:rput({Card, locked}, (string:equal("yes", (erlang:get({Data, '$class'})):p(Data, 2), true) orelse string:equal("true", (erlang:get({Data, '$class'})):p(Data, 2), true))),
                allbinary_java:rput({Card, price}, trunc((erlang:get({Data, '$class'})):n(Data, 3))),
                ok; false ->
            case lists:member(Switch_N69314, ["SelectItem"]) of true ->
                allbinary_java:rput({This, 'selected_pGDCharacterSelector'}, Id),
                erlang:put({This, 'focused_pGDCharacterSelector'}, Index),
                ok; false ->
            case lists:member(Switch_N69314, ["FocusItem"]) of true ->
                erlang:put({This, 'focused_pGDCharacterSelector'}, Index),
                ok; false ->
            case lists:member(Switch_N69314, ["ChooseItem"]) of true ->
                (erlang:get({This, '$class'})):confirm(This, Card, Frame),
                ok; false ->
            case lists:member(Switch_N69314, ["IsItemLocked"]) of true ->
                throw({'$return', allbinary_java:handout({Card, locked})}); false ->
            begin
                throw({'$return', false}) end end end end end end end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

selected(This) ->
        erlang:get({This, 'selected_pGDCharacterSelector'}).

lockedChoice(This) ->
        erlang:get({This, 'lockedChoice_pGDCharacterSelector'}).

focused(This) ->
        case (fun(Target_N70188) -> (erlang:get({Target_N70188, '$class'})):isEmpty(Target_N70188) end)(erlang:get({This, 'cards_pGDCharacterSelector'})) of true -> ""; false -> erlang:get({(fun(Target_N70214) -> (erlang:get({Target_N70214, '$class'})):get(Target_N70214, erlang:get({This, 'focused_pGDCharacterSelector'})) end)(erlang:get({This, 'cards_pGDCharacterSelector'})), id}) end.

button(G, Bounds, Index, X, Y, Label) when (is_tuple(Bounds) orelse Bounds =:= undefined), is_integer(Index), is_integer(X), is_integer(Y), (is_list(Label) orelse Label =:= undefined) ->
        Start = (((2 + (Index * 4)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Left = (((X + array:get(Start, Bounds)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Top = (((Y + array:get((((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Width = array:get((((Start + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds),
        Height = array:get((((Start + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds),
        'GDSettingsDialog':box(G, Left, Top, Width, Height, 16#3967a0),
        'GDSettingsDialog':center(G, Label, (((Left + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (Height div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

paint(This, G, X, Y) when is_integer(X), is_integer(Y) ->
        try
        case (fun(Target_N70920) -> (erlang:get({Target_N70920, '$class'})):isEmpty(Target_N70920) end)(erlang:get({This, 'cards_pGDCharacterSelector'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Original = (erlang:get({G, '$class'})):getFont(G),
        Color = (erlang:get({G, '$class'})):getColor(G),
        try
            Center = (((X + (array:get(0, erlang:get({This, 'bounds_pGDCharacterSelector'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            'GDSettingsDialog':box(G, X, Y, array:get(0, erlang:get({This, 'bounds_pGDCharacterSelector'})), array:get(1, erlang:get({This, 'bounds_pGDCharacterSelector'})), 16#14263e),
            (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 32)),
            'GDSettingsDialog':center(G, array:get(0, erlang:get({This, 'labels_pGDCharacterSelector'})), Center, (((Y + 66) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            lists:foreach(fun(Delta) ->
                try
                case (erlang:abs(Delta) >= (fun(Target_N71482) -> (erlang:get({Target_N71482, '$class'})):size(Target_N71482) end)(erlang:get({This, 'cards_pGDCharacterSelector'}))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Card = (fun(Target_N71531) -> (erlang:get({Target_N71531, '$class'})):get(Target_N71531, allbinary_java:math_floorMod((((erlang:get({This, 'focused_pGDCharacterSelector'}) + Delta) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (fun(Target_N71592) -> (erlang:get({Target_N71592, '$class'})):size(Target_N71592) end)(erlang:get({This, 'cards_pGDCharacterSelector'})))) end)(erlang:get({This, 'cards_pGDCharacterSelector'})),
                Mid = (((Center + (Delta * 258)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Top = ((((Y + 128) + 16#80000000) band 16#FFFFFFFF - 16#80000000) + (28 * erlang:abs(Delta))),
                Width = case (Delta =:= 0) of true -> 268; false -> 190 end,
                Height = case (Delta =:= 0) of true -> 362; false -> 304 end,
                'GDSettingsDialog':box(G, ((((Mid - (Width div 2)) - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Width + 6) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Height + 6) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case (Delta =:= 0) of true -> 16#e9c064; false -> 16#344869 end),
                'GDSettingsDialog':box(G, (((Mid - (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Top, Width, Height, 16#223957),
                case (array:size(erlang:get({Card, images})) > 0) of
                    true ->
                    Image = allbinary_java:handout_element({Card, images}, trunc((((allbinary_java:divide(erlang:system_time(millisecond), 120)) rem array:size(erlang:get({Card, images})))))),
                    Size = case (Delta =:= 0) of true -> 128; false -> 92 end,
                    ImageWidth = (fun(Target_N72379) -> (erlang:get({Target_N72379, '$class'})):getWidth(Target_N72379) end)((erlang:get({Image, '$class'})):getSource(Image)),
                    ImageHeight = (fun(Target_N72433) -> (erlang:get({Target_N72433, '$class'})):getHeight(Target_N72433) end)((erlang:get({Image, '$class'})):getSource(Image)),
                    Largest = erlang:max(1, erlang:max(ImageWidth, ImageHeight)),
                    W = ((((((ImageWidth * Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div Largest) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    H = ((((((ImageHeight * Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div Largest) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    (erlang:get({Image, '$class'})):draw(Image, G, (((Mid - (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + 20) + (((((Size - H) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, W, H);
                    false -> ok
                end,
                (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 21)),
                'GDSettingsDialog':center(G, allbinary_java:handout({Card, name}), Mid, ((((Top + Height) - 176) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), 15)),
                'GDSettingsDialog':center(G, allbinary_java:handout({Card, description}), Mid, ((((Top + Height) - 148) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                lists:foreach(fun(I) ->
                    Row = (((((Top + Height) - 112) + (27 * I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    Start = ((((Mid - (Width div 2)) + 82) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    'GDSettingsDialog':center(G, array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'labels_pGDCharacterSelector'})), ((((Mid - (Width div 2)) + 44) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Row),
                    'GDSettingsDialog':box(G, Start, (((Row - 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Width - 100) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 10, 16#14263e),
                    'GDSettingsDialog':box(G, Start, (((Row - 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000), allbinary_java:divide((((((Width - 100) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * array:get(I, erlang:get({Card, stats}))), 100), 10, 16#50d6bc)
                end, allbinary_java:seq(0, array:size(erlang:get({Card, stats})) - 1)),
                case (erlang:get({Card, locked}) orelse (erlang:get({This, 'selected_pGDCharacterSelector'}) =:= erlang:get({Card, id}))) of
                    true ->
                    'GDSettingsDialog':center(G, case erlang:get({Card, locked}) of true -> allbinary_java:string_concat([allbinary_java:string_concat([array:get(6, erlang:get({This, 'labels_pGDCharacterSelector'})), " "]), erlang:get({Card, price})]); false -> array:get(5, erlang:get({This, 'labels_pGDCharacterSelector'})) end, Mid, ((((Top + Height) - 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq((-1), 1)),
            (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 23)),
            begin erlang:erase({'$out_array', 'button', 6, 2}), erlang:put({'$out_array_taking', 'button', 6, 2}, true), OutArrayCall_N74094 = 'GDCharacterSelector':button(G, allbinary_java:handout({This, 'bounds_pGDCharacterSelector'}), 0, X, Y, "<"), erlang:erase({'$out_array_taking', 'button', 6, 2}), case erlang:erase({'$out_array', 'button', 6, 2}) of undefined -> ok; OutArray_N74119 -> allbinary_java:out_array_back({This, 'bounds_pGDCharacterSelector'}, OutArray_N74119) end, OutArrayCall_N74094 end,
            begin erlang:erase({'$out_array', 'button', 6, 2}), erlang:put({'$out_array_taking', 'button', 6, 2}, true), OutArrayCall_N74160 = 'GDCharacterSelector':button(G, allbinary_java:handout({This, 'bounds_pGDCharacterSelector'}), 1, X, Y, ">"), erlang:erase({'$out_array_taking', 'button', 6, 2}), case erlang:erase({'$out_array', 'button', 6, 2}) of undefined -> ok; OutArray_N74185 -> allbinary_java:out_array_back({This, 'bounds_pGDCharacterSelector'}, OutArray_N74185) end, OutArrayCall_N74160 end,
            begin erlang:erase({'$out_array', 'button', 6, 2}), erlang:put({'$out_array_taking', 'button', 6, 2}, true), OutArrayCall_N74226 = 'GDCharacterSelector':button(G, allbinary_java:handout({This, 'bounds_pGDCharacterSelector'}), 2, X, Y, case erlang:get({(fun(Target_N74292) -> (erlang:get({Target_N74292, '$class'})):get(Target_N74292, erlang:get({This, 'focused_pGDCharacterSelector'})) end)(erlang:get({This, 'cards_pGDCharacterSelector'})), locked}) of true -> array:get(6, erlang:get({This, 'labels_pGDCharacterSelector'})); false -> array:get(4, erlang:get({This, 'labels_pGDCharacterSelector'})) end), erlang:erase({'$out_array_taking', 'button', 6, 2}), case erlang:erase({'$out_array', 'button', 6, 2}) of undefined -> ok; OutArray_N74251 -> allbinary_java:out_array_back({This, 'bounds_pGDCharacterSelector'}, OutArray_N74251) end, OutArrayCall_N74226 end
        after
            (erlang:get({G, '$class'})):setFont(G, Original),
            (erlang:get({G, '$class'})):setColor(G, Color)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

