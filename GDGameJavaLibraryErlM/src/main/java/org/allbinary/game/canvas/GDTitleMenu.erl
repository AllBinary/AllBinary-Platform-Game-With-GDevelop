% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer

-module('GDTitleMenu').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDTitleMenu':new(false, false, array:new(0, {default, undefined}), array:new(0, {default, 0}))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'horizontal_pGDTitleMenu', false),
    allbinary_java:init_field(This, 'keyboard_pGDTitleMenu', false),
    allbinary_java:init_field(This, 'names_pGDTitleMenu', undefined),
    allbinary_java:init_field(This, 'disabled_pGDTitleMenu', undefined),
    allbinary_java:init_field(This, 'bounds_pGDTitleMenu', undefined),
    allbinary_java:init_field(This, 'selected_pGDTitleMenu', 0),
    erlang:put({This,'clicked_pGDTitleMenu'}, ""),
    allbinary_java:rput({This,'lastFrame_pGDTitleMenu'}, (-1)),
    allbinary_java:init_field(This, 'focused_pGDTitleMenu', false),
    allbinary_java:init_field(This, 'initialized_pGDTitleMenu', false),
    allbinary_java:init_field(This, 'initialVisibility_pGDTitleMenu', false),
    ok.

'$fields'() -> ['horizontal_pGDTitleMenu', 'keyboard_pGDTitleMenu', 'names_pGDTitleMenu', 'disabled_pGDTitleMenu', 'bounds_pGDTitleMenu', 'selected_pGDTitleMenu', 'clicked_pGDTitleMenu', 'lastFrame_pGDTitleMenu', 'focused_pGDTitleMenu', 'initialized_pGDTitleMenu', 'initialVisibility_pGDTitleMenu'].


new(Horizontal, Keyboard, Names, Bounds) when is_boolean(Horizontal), is_boolean(Keyboard), (is_tuple(Names) orelse Names =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Horizontal, Keyboard, Names, Bounds),
    This.

'$init'(This, Horizontal, Keyboard, Names, Bounds) when is_boolean(Horizontal), is_boolean(Keyboard), (is_tuple(Names) orelse Names =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'horizontal_pGDTitleMenu'}, Horizontal),
        erlang:put({This, 'keyboard_pGDTitleMenu'}, Keyboard),
        allbinary_java:took({This, 'names_pGDTitleMenu'}, Names),
        erlang:put({This, 'disabled_pGDTitleMenu'}, array:new(array:size(Names), {default, false})),
        allbinary_java:took({This, 'bounds_pGDTitleMenu'}, Bounds).

clicked(This) ->
        erlang:get({This, 'clicked_pGDTitleMenu'}).

move(This, Step) when is_integer(Step) ->
        try lists:foreach(fun(I) ->
            erlang:put({This, 'selected_pGDTitleMenu'}, ((((((erlang:get({This, 'selected_pGDTitleMenu'}) + Step) + array:size(erlang:get({This, 'names_pGDTitleMenu'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem array:size(erlang:get({This, 'names_pGDTitleMenu'})))),
            case (not array:get(erlang:get({This, 'selected_pGDTitleMenu'}), erlang:get({This, 'disabled_pGDTitleMenu'}))) of
                true ->
                throw('$break');
                false -> ok
            end
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'names_pGDTitleMenu'})) - 1)) catch throw:'$break' -> ok end.

enable(This, Name, Enabled) when (is_list(Name) orelse Name =:= undefined), is_boolean(Enabled) ->
        lists:foreach(fun(I) ->
            case (fun(Target_N66703) -> (erlang:get({Target_N66703, '$class'})):equals(Target_N66703, Name) end)(array:get(I, erlang:get({This, 'names_pGDTitleMenu'}))) of
                true ->
                OutWriterOld_N66753 = erlang:get({This, 'disabled_pGDTitleMenu'}),
            erlang:put({This, 'disabled_pGDTitleMenu'}, array:set(I, (not Enabled), erlang:get({This, 'disabled_pGDTitleMenu'}))), allbinary_java:publish_array_update(OutWriterOld_N66753, erlang:get({This, 'disabled_pGDTitleMenu'}), {This, 'disabled_pGDTitleMenu'}),
                case ((not Enabled) andalso (erlang:get({This, 'selected_pGDTitleMenu'}) =:= I)) of
                    true ->
                    (erlang:get({This, '$class'})):move(This, 1);
                    false -> ok
                end;
                false -> ok
            end
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'names_pGDTitleMenu'})) - 1)).

show(This, Layer, Visible) when is_boolean(Visible) ->
        case (not erlang:get({This, 'initialized_pGDTitleMenu'})) of
            true ->
            erlang:put({This, 'initialVisibility_pGDTitleMenu'}, Visible),
            erlang:put({This, 'initialized_pGDTitleMenu'}, true);
            false -> ok
        end,
        (erlang:get({Layer, '$class'})):setVisible(Layer, Visible),
        erlang:put({This, 'clicked_pGDTitleMenu'}, ""),
        erlang:put({This, 'focused_pGDTitleMenu'}, false),
        erlang:put({This, 'selected_pGDTitleMenu'}, 0),
        case ((array:size(erlang:get({This, 'disabled_pGDTitleMenu'})) > 0) andalso array:get(0, erlang:get({This, 'disabled_pGDTitleMenu'}))) of
            true ->
            (erlang:get({This, '$class'})):move(This, 1);
            false -> ok
        end.

reset(This, Layer) ->
        erlang:put({This, 'lastFrame_pGDTitleMenu'}, (-1)),
        lists:foreach(fun(I) ->
            OutWriterOld_N67387 = erlang:get({This, 'disabled_pGDTitleMenu'}),
            erlang:put({This, 'disabled_pGDTitleMenu'}, array:set(I, false, erlang:get({This, 'disabled_pGDTitleMenu'}))), allbinary_java:publish_array_update(OutWriterOld_N67387, erlang:get({This, 'disabled_pGDTitleMenu'}), {This, 'disabled_pGDTitleMenu'})
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'disabled_pGDTitleMenu'})) - 1)),
        (erlang:get({This, '$class'})):show(This, Layer, erlang:get({This, 'initialVisibility_pGDTitleMenu'})).

input(This, State, Layer) ->
        try
        case ((not (erlang:get({Layer, '$class'})):isVisible(Layer)) orelse (array:size(erlang:get({This, 'names_pGDTitleMenu'})) =:= 0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (erlang:get({This, 'lastFrame_pGDTitleMenu'}) =:= (erlang:get({State, '$class'})):frameIndex(State)) of
            true ->
            throw({'$return', (not (erlang:get({This, 'clicked_pGDTitleMenu'}) =:= ""))});
            false -> ok
        end,
        erlang:put({This, 'lastFrame_pGDTitleMenu'}, (erlang:get({State, '$class'})):frameIndex(State)),
        erlang:put({This, 'clicked_pGDTitleMenu'}, ""),
        Hit = begin erlang:erase({'$out_array', 'titleHit', 2, 2}), erlang:put({'$out_array_taking', 'titleHit', 2, 2}, true), OutArrayCall_N67808 = (erlang:get({State, '$class'})):titleHit(State, Layer, allbinary_java:handout({This, 'bounds_pGDTitleMenu'})), erlang:erase({'$out_array_taking', 'titleHit', 2, 2}), case erlang:erase({'$out_array', 'titleHit', 2, 2}) of undefined -> ok; OutArray_N67833 -> allbinary_java:out_array_back({This, 'bounds_pGDTitleMenu'}, OutArray_N67833) end, OutArrayCall_N67808 end,
        case ((Hit >= 0) andalso (not array:get(Hit, erlang:get({This, 'disabled_pGDTitleMenu'})))) of
            true ->
            erlang:put({This, 'selected_pGDTitleMenu'}, Hit),
            erlang:put({This, 'focused_pGDTitleMenu'}, true),
            allbinary_java:rput({This, 'clicked_pGDTitleMenu'}, array:get(Hit, erlang:get({This, 'names_pGDTitleMenu'})));
            false ->
            case erlang:get({This, 'keyboard_pGDTitleMenu'}) of
            true ->
            Next = ((erlang:get({State, '$class'})):justPressed(State, case erlang:get({This, 'horizontal_pGDTitleMenu'}) of true -> "Right"; false -> "Down" end) orelse (erlang:get({State, '$class'})):justPressed(State, case erlang:get({This, 'horizontal_pGDTitleMenu'}) of true -> "d"; false -> "s" end)),
            Previous = ((erlang:get({State, '$class'})):justPressed(State, case erlang:get({This, 'horizontal_pGDTitleMenu'}) of true -> "Left"; false -> "Up" end) orelse (erlang:get({State, '$class'})):justPressed(State, case erlang:get({This, 'horizontal_pGDTitleMenu'}) of true -> "a"; false -> "w" end)),
            case (Next orelse Previous) of
                true ->
                (erlang:get({This, '$class'})):move(This, case Next of true -> 1; false -> (-1) end),
                erlang:put({This, 'focused_pGDTitleMenu'}, true);
                false -> ok
            end,
            case ((not array:get(erlang:get({This, 'selected_pGDTitleMenu'}), erlang:get({This, 'disabled_pGDTitleMenu'}))) andalso (((erlang:get({State, '$class'})):justPressed(State, "Return") orelse (erlang:get({State, '$class'})):justPressed(State, "Space")))) of
                true ->
                allbinary_java:rput({This, 'clicked_pGDTitleMenu'}, array:get(erlang:get({This, 'selected_pGDTitleMenu'}), erlang:get({This, 'names_pGDTitleMenu'})));
                false -> ok
            end;
            false -> ok
        end
        end,
        (not (erlang:get({This, 'clicked_pGDTitleMenu'}) =:= ""))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        lists:foreach(fun(I) ->
            Index = (((2 + (4 * I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Left = (((X + array:get(Index, erlang:get({This, 'bounds_pGDTitleMenu'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Top = (((Y + array:get((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDTitleMenu'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Width = array:get((((Index + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDTitleMenu'})),
            Height = array:get((((Index + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDTitleMenu'})),
            case array:get(I, erlang:get({This, 'disabled_pGDTitleMenu'})) of
                true ->
                (erlang:get({Graphics, '$class'})):setColor(Graphics, 16#393939),
                lists:foreach(fun(Row) ->
                    (erlang:get({Graphics, '$class'})):fillRect(Graphics, Left, (((Top + Row) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Width, 1)
                end, allbinary_java:seq(0, Height - 1, 3));
                false ->
                case (erlang:get({This, 'focused_pGDTitleMenu'}) andalso (I =:= erlang:get({This, 'selected_pGDTitleMenu'}))) of
                true ->
                (erlang:get({Graphics, '$class'})):setColor(Graphics, 16#ffffff),
                (erlang:get({Graphics, '$class'})):drawRect(Graphics, (((Left - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Width + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Height + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
            end
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'names_pGDTitleMenu'})) - 1)).

