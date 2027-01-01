% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDSettingsDialog.Row
% import org.allbinary.game.canvas.GDSettingsDialog.GDSettingsDialog_Item
% import org.allbinary.game.canvas.GDInstructionState

-module('GDSettingsDialog').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDSettingsDialog':new(false, false, false, false, "", "", "", array:new(0, {default, 0}), array:new(0, {default, undefined}))),
    erlang:put({?MODULE, 'SLIDER'}, 0),
    erlang:put({?MODULE, 'TOGGLE'}, 1),
    erlang:put({?MODULE, 'CHOICE'}, 2),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'pause_pGDSettingsDialog', false),
    allbinary_java:init_field(This, 'freeze_pGDSettingsDialog', false),
    allbinary_java:init_field(This, 'save_pGDSettingsDialog', false),
    allbinary_java:init_field(This, 'closeOnEscape_pGDSettingsDialog', false),
    allbinary_java:init_field(This, 'title_pGDSettingsDialog', undefined),
    allbinary_java:init_field(This, 'storage_pGDSettingsDialog', undefined),
    allbinary_java:init_field(This, 'resetLabel_pGDSettingsDialog', undefined),
    allbinary_java:init_field(This, 'bounds_pGDSettingsDialog', undefined),
    allbinary_java:init_field(This, 'buttons_pGDSettingsDialog', undefined),
    allbinary_java:rput({This,'rows_pGDSettingsDialog'}, 'ArrayList':new()),
    allbinary_java:rput({This,'categories_pGDSettingsDialog'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'page_pGDSettingsDialog', 0),
    allbinary_java:init_field(This, 'selection_pGDSettingsDialog', 0),
    allbinary_java:init_field(This, 'first_pGDSettingsDialog', 0),
    erlang:put({This,'previousScale_pGDSettingsDialog'}, 1.0),
    allbinary_java:rput({This,'lastInput_pGDSettingsDialog'}, (-1)),
    allbinary_java:rput({This,'changed_pGDSettingsDialog'}, (-1)),
    allbinary_java:rput({This,'moved_pGDSettingsDialog'}, (-1)),
    allbinary_java:rput({This,'closed_pGDSettingsDialog'}, (-1)),
    erlang:put({This,'clicked_pGDSettingsDialog'}, ""),
    ok.

'$fields'() -> ['pause_pGDSettingsDialog', 'freeze_pGDSettingsDialog', 'save_pGDSettingsDialog', 'closeOnEscape_pGDSettingsDialog', 'title_pGDSettingsDialog', 'storage_pGDSettingsDialog', 'resetLabel_pGDSettingsDialog', 'bounds_pGDSettingsDialog', 'buttons_pGDSettingsDialog', 'rows_pGDSettingsDialog', 'categories_pGDSettingsDialog', 'page_pGDSettingsDialog', 'selection_pGDSettingsDialog', 'first_pGDSettingsDialog', 'previousScale_pGDSettingsDialog', 'lastInput_pGDSettingsDialog', 'changed_pGDSettingsDialog', 'moved_pGDSettingsDialog', 'closed_pGDSettingsDialog', 'clicked_pGDSettingsDialog'].


new(Pause, Freeze, Save, CloseOnEscape, Title, Storage, ResetLabel, Bounds, Buttons) when is_boolean(Pause), is_boolean(Freeze), is_boolean(Save), is_boolean(CloseOnEscape), (is_list(Title) orelse Title =:= undefined), (is_list(Storage) orelse Storage =:= undefined), (is_list(ResetLabel) orelse ResetLabel =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined), (is_tuple(Buttons) orelse Buttons =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Pause, Freeze, Save, CloseOnEscape, Title, Storage, ResetLabel, Bounds, Buttons),
    This.

'$init'(This, Pause, Freeze, Save, CloseOnEscape, Title, Storage, ResetLabel, Bounds, Buttons) when is_boolean(Pause), is_boolean(Freeze), is_boolean(Save), is_boolean(CloseOnEscape), (is_list(Title) orelse Title =:= undefined), (is_list(Storage) orelse Storage =:= undefined), (is_list(ResetLabel) orelse ResetLabel =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined), (is_tuple(Buttons) orelse Buttons =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'pause_pGDSettingsDialog'}, Pause),
        erlang:put({This, 'freeze_pGDSettingsDialog'}, Freeze),
        erlang:put({This, 'save_pGDSettingsDialog'}, Save),
        erlang:put({This, 'closeOnEscape_pGDSettingsDialog'}, CloseOnEscape),
        allbinary_java:rput({This, 'title_pGDSettingsDialog'}, Title),
        allbinary_java:rput({This, 'storage_pGDSettingsDialog'}, Storage),
        allbinary_java:rput({This, 'resetLabel_pGDSettingsDialog'}, ResetLabel),
        allbinary_java:took({This, 'bounds_pGDSettingsDialog'}, Bounds),
        allbinary_java:took({This, 'buttons_pGDSettingsDialog'}, Buttons).

% throws Exception
add(This, State, Item, Caption, Category) when (is_list(Caption) orelse Caption =:= undefined), (is_list(Category) orelse Category =:= undefined) ->
        try
        lists:foreach(fun(Row) ->
            case (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):equals(Target_N67268, erlang:get({Item, id})) end)(erlang:get({erlang:get({Row, item}), id})) of
                true ->
                throw({'$return', ok});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'rows_pGDSettingsDialog'}))),
        Shared = (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):register(Target_N67392, State, This, Item) end)(erlang:get({State, dialogs})),
        (fun(Target_N67458) -> (erlang:get({Target_N67458, '$class'})):add(Target_N67458, 'Row':new(Shared, Caption, Category)) end)(erlang:get({This, 'rows_pGDSettingsDialog'})),
        case (not (fun(Target_N67527) -> (erlang:get({Target_N67527, '$class'})):contains(Target_N67527, Category) end)(erlang:get({This, 'categories_pGDSettingsDialog'}))) of
            true ->
            (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):add(Target_N67566, Category) end)(erlang:get({This, 'categories_pGDSettingsDialog'}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
slider(This, State, Id, Label, Low, High, Initial, Step, Suffix, Group) when (is_list(Id) orelse Id =:= undefined), (is_list(Label) orelse Label =:= undefined), is_number(Low), is_number(High), is_number(Initial), is_number(Step), (is_list(Suffix) orelse Suffix =:= undefined), (is_list(Group) orelse Group =:= undefined) ->
        (erlang:get({This, '$class'})):add(This, State, 'GDSettingsDialog_Item':new(erlang:get(allbinary_java:static_key('GDSettingsDialog', 'SLIDER')), Id, Low, High, Step, Initial, array:new(0, {default, undefined}), Suffix), Label, Group).

% throws Exception
toggle(This, State, Id, Label, On, Group) when (is_list(Id) orelse Id =:= undefined), (is_list(Label) orelse Label =:= undefined), is_boolean(On), (is_list(Group) orelse Group =:= undefined) ->
        (erlang:get({This, '$class'})):add(This, State, 'GDSettingsDialog_Item':new(erlang:get(allbinary_java:static_key('GDSettingsDialog', 'TOGGLE')), Id, 0, 1, 1, case On of true -> 1; false -> 0 end, array:new(0, {default, undefined}), ""), Label, Group).

% throws Exception
choice(This, State, Id, Label, Values, Initial, Group) when (is_list(Id) orelse Id =:= undefined), (is_list(Label) orelse Label =:= undefined), (is_list(Values) orelse Values =:= undefined), is_integer(Initial), (is_list(Group) orelse Group =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N68394', options}, (erlang:get({Values, '$class'})):split(Values, ",")),
        (erlang:get({This, '$class'})):add(This, State, 'GDSettingsDialog_Item':new(erlang:get(allbinary_java:static_key('GDSettingsDialog', 'CHOICE')), Id, 0, (((array:size(erlang:get({local, ?MODULE, 'N68394', options})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 1, Initial, allbinary_java:handout({local, ?MODULE, 'N68394', options}), ""), Label, Group).

describe(This, Id, Text) when (is_list(Id) orelse Id =:= undefined), (is_list(Text) orelse Text =:= undefined) ->
        lists:foreach(fun(Row) ->
            case (fun(Target_N68782) -> (erlang:get({Target_N68782, '$class'})):equals(Target_N68782, Id) end)(erlang:get({erlang:get({Row, item}), id})) of
                true ->
                allbinary_java:rput({Row, description}, Text);
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'rows_pGDSettingsDialog'}))).

reset(This, Layer) ->
        (fun(Target_N68982) -> (erlang:get({Target_N68982, '$class'})):clear(Target_N68982) end)(erlang:get({This, 'rows_pGDSettingsDialog'})),
        (fun(Target_N69005) -> (erlang:get({Target_N69005, '$class'})):clear(Target_N69005) end)(erlang:get({This, 'categories_pGDSettingsDialog'})),
        erlang:put({This, 'lastInput_pGDSettingsDialog'}, (-1)),
        erlang:put({This, 'closed_pGDSettingsDialog'}, (-1)),
        erlang:put({This, 'moved_pGDSettingsDialog'}, (-1)),
        erlang:put({This, 'changed_pGDSettingsDialog'}, (-1)),
        erlang:put({This, 'clicked_pGDSettingsDialog'}, ""),
        (erlang:get({Layer, '$class'})):setVisible(Layer, false).

open(This, State, Layer) ->
        case ((not (erlang:get({Layer, '$class'})):isVisible(Layer)) andalso erlang:get({This, 'freeze_pGDSettingsDialog'})) of
            true ->
            erlang:put({This, 'previousScale_pGDSettingsDialog'}, allbinary_java:handout({State, timeScale})),
            erlang:put({State, timeScale}, 0);
            false -> ok
        end,
        case (not erlang:get({This, 'pause_pGDSettingsDialog'})) of
            true ->
            allbinary_java:rput({erlang:get({State, dialogs}), active}, erlang:get({This, 'storage_pGDSettingsDialog'}));
            false -> ok
        end,
        erlang:put({This, 'page_pGDSettingsDialog'}, 0),
        erlang:put({This, 'selection_pGDSettingsDialog'}, 0),
        erlang:put({This, 'first_pGDSettingsDialog'}, 0),
        erlang:put({This, 'lastInput_pGDSettingsDialog'}, (erlang:get({State, '$class'})):frameIndex(State)),
        erlang:put({This, 'closed_pGDSettingsDialog'}, (-1)),
        erlang:put({This, 'clicked_pGDSettingsDialog'}, ""),
        (erlang:get({Layer, '$class'})):setVisible(Layer, true).

close(This, State, Layer) ->
        case erlang:get({This, 'freeze_pGDSettingsDialog'}) of
            true ->
            allbinary_java:rput({State, timeScale}, erlang:get({This, 'previousScale_pGDSettingsDialog'}));
            false -> ok
        end,
        erlang:put({This, 'closed_pGDSettingsDialog'}, (erlang:get({State, '$class'})):frameIndex(State)),
        (erlang:get({Layer, '$class'})):setVisible(Layer, false).

page(This) ->
        erlang:get({This, 'page_pGDSettingsDialog'}).

rowCount(This) ->
        (fun(Target_N69926) -> (erlang:get({Target_N69926, '$class'})):size(Target_N69926) end)(erlang:get({This, 'rows_pGDSettingsDialog'})).

wasClosed(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'closed_pGDSettingsDialog'}) =:= Frame).

moved(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'moved_pGDSettingsDialog'}) =:= Frame).

changed(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'changed_pGDSettingsDialog'}) =:= Frame).

clicked(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        ((not (Name =:= "")) andalso string:equal(erlang:get({This, 'clicked_pGDSettingsDialog'}), Name, true)).

count(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70308'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70308'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70308', count}]] end,
        try
        try
        case erlang:get({This, 'pause_pGDSettingsDialog'}) of
            true ->
            throw({'$return', array:size(erlang:get({This, 'buttons_pGDSettingsDialog'}))});
            false -> ok
        end,
        case (fun(Target_N70364) -> (erlang:get({Target_N70364, '$class'})):isEmpty(Target_N70364) end)(erlang:get({This, 'categories_pGDSettingsDialog'})) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N70308', count}, 0),
        Category = (fun(Target_N70444) -> (erlang:get({Target_N70444, '$class'})):get(Target_N70444, erlang:get({This, 'page_pGDSettingsDialog'})) end)(erlang:get({This, 'categories_pGDSettingsDialog'})),
        lists:foreach(fun(Row) ->
            case (fun(Target_N70504) -> (erlang:get({Target_N70504, '$class'})):equals(Target_N70504, Category) end)(erlang:get({Row, category})) of
                true ->
                erlang:put({local, ?MODULE, 'N70308', count}, ((erlang:get({local, ?MODULE, 'N70308', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'rows_pGDSettingsDialog'}))),
        erlang:get({local, ?MODULE, 'N70308', count})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70308'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

row(This, Index) when is_integer(Index) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70638'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70638'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70638', current}]] end,
        try
        try
        Category = (fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):get(Target_N70664, erlang:get({This, 'page_pGDSettingsDialog'})) end)(erlang:get({This, 'categories_pGDSettingsDialog'})),
        erlang:put({local, ?MODULE, 'N70638', current}, 0),
        lists:foreach(fun(Row) ->
            case ((fun(Target_N70755) -> (erlang:get({Target_N70755, '$class'})):equals(Target_N70755, Category) end)(erlang:get({Row, category})) andalso (allbinary_java:first(erlang:get({local, ?MODULE, 'N70638', current}), erlang:put({local, ?MODULE, 'N70638', current}, ((erlang:get({local, ?MODULE, 'N70638', current}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))) =:= Index)) of
                true ->
                throw({'$return', Row});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'rows_pGDSettingsDialog'}))),
        erlang:error({'IndexOutOfBoundsException', allbinary_java:string_concat(["Settings row ", Index])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70638'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

capacity(This) ->
        try
        case erlang:get({This, 'pause_pGDSettingsDialog'}) of
            true ->
            throw({'$return', array:size(erlang:get({This, 'buttons_pGDSettingsDialog'}))});
            false -> ok
        end,
        erlang:max(1, (((((((array:get(22, erlang:get({This, 'bounds_pGDSettingsDialog'})) + array:get(2, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div ((((array:get(6, erlang:get({This, 'bounds_pGDSettingsDialog'})) + array:get(2, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

top(This, Index) when is_integer(Index) ->
        (((array:get(4, erlang:get({This, 'bounds_pGDSettingsDialog'})) + (((Index - erlang:get({This, 'first_pGDSettingsDialog'}))) * ((array:get(6, erlang:get({This, 'bounds_pGDSettingsDialog'})) + array:get(2, erlang:get({This, 'bounds_pGDSettingsDialog'})))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

contains(Bounds, Offset, X, Y) when (is_tuple(Bounds) orelse Bounds =:= undefined), is_integer(Offset), is_integer(X), is_integer(Y) ->
        ((((X >= array:get(Offset, Bounds)) andalso (Y >= array:get((((Offset + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds))) andalso (X < (((array:get(Offset, Bounds) + array:get((((Offset + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Y < (((array:get((((Offset + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds) + array:get((((Offset + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))).

% throws Exception
adjust(This, State, Item, Desired) when is_number(Desired) ->
        Previous = allbinary_java:handout({Item, value}),
        (erlang:get({Item, '$class'})):assign(Item, Desired),
        case (Previous /= erlang:get({Item, value})) of
            true ->
            erlang:put({This, 'changed_pGDSettingsDialog'}, (erlang:get({State, '$class'})):frameIndex(State)),
            (fun(Target_N71832) -> (erlang:get({Target_N71832, '$class'})):write(Target_N71832, State, This, Item) end)(erlang:get({State, dialogs}));
            false -> ok
        end.

select(This, State, Index) when is_integer(Index) ->
        case (erlang:get({This, 'selection_pGDSettingsDialog'}) =/= Index) of
            true ->
            erlang:put({This, 'moved_pGDSettingsDialog'}, (erlang:get({State, '$class'})):frameIndex(State));
            false -> ok
        end,
        erlang:put({This, 'selection_pGDSettingsDialog'}, Index),
        erlang:put({This, 'first_pGDSettingsDialog'}, erlang:max(0, erlang:min(erlang:get({This, 'first_pGDSettingsDialog'}), Index))),
        case (Index >= (((erlang:get({This, 'first_pGDSettingsDialog'}) + (erlang:get({This, '$class'})):capacity(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'first_pGDSettingsDialog'}, ((((Index - (erlang:get({This, '$class'})):capacity(This)) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end.

% throws Exception
input(This, State, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N72338'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N72338'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N72338', hit}]] end,
        try
        try
        Frame = (erlang:get({State, '$class'})):frameIndex(State),
        case (erlang:get({This, 'lastInput_pGDSettingsDialog'}) =:= Frame) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'lastInput_pGDSettingsDialog'}, Frame),
        erlang:put({This, 'clicked_pGDSettingsDialog'}, ""),
        case (not (erlang:get({Layer, '$class'})):isVisible(Layer)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Px = (erlang:get({State, '$class'})):dialogCoordinate(State, Layer, true),
        Py = (erlang:get({State, '$class'})):dialogCoordinate(State, Layer, false),
        case (((erlang:get({This, 'closeOnEscape_pGDSettingsDialog'}) andalso (erlang:get({State, '$class'})):justPressed(State, "Escape"))) orelse (((not erlang:get({This, 'pause_pGDSettingsDialog'})) andalso begin erlang:erase({'$out_array', 'contains', 4, 1}), erlang:put({'$out_array_taking', 'contains', 4, 1}, true), OutArrayCall_N72712 = 'GDSettingsDialog':contains(allbinary_java:handout({This, 'bounds_pGDSettingsDialog'}), 11, Px, Py), erlang:erase({'$out_array_taking', 'contains', 4, 1}), case erlang:erase({'$out_array', 'contains', 4, 1}) of undefined -> ok; OutArray_N72729 -> allbinary_java:out_array_back({This, 'bounds_pGDSettingsDialog'}, OutArray_N72729) end, OutArrayCall_N72712 end))) of
            true ->
            (erlang:get({This, '$class'})):close(This, State, Layer),
            throw({'$return', ok});
            false -> ok
        end,
        case (not erlang:get({This, 'pause_pGDSettingsDialog'})) of
            true ->
            case begin erlang:erase({'$out_array', 'contains', 4, 1}), erlang:put({'$out_array_taking', 'contains', 4, 1}, true), OutArrayCall_N72837 = 'GDSettingsDialog':contains(allbinary_java:handout({This, 'bounds_pGDSettingsDialog'}), 15, Px, Py), erlang:erase({'$out_array_taking', 'contains', 4, 1}), case erlang:erase({'$out_array', 'contains', 4, 1}) of undefined -> ok; OutArray_N72854 -> allbinary_java:out_array_back({This, 'bounds_pGDSettingsDialog'}, OutArray_N72854) end, OutArrayCall_N72837 end of
                true ->
                lists:foreach(fun(Row) ->
                    (erlang:get({This, '$class'})):adjust(This, State, erlang:get({Row, item}), erlang:get({erlang:get({Row, item}), initial}))
                end, allbinary_java:for_each_list(erlang:get({This, 'rows_pGDSettingsDialog'}))),
                throw({'$return', ok});
                false -> ok
            end,
            case (((((fun(Target_N73035) -> (erlang:get({Target_N73035, '$class'})):size(Target_N73035) end)(erlang:get({This, 'categories_pGDSettingsDialog'})) > 1) andalso (Py >= array:get(8, erlang:get({This, 'bounds_pGDSettingsDialog'})))) andalso (Py < (((array:get(8, erlang:get({This, 'bounds_pGDSettingsDialog'})) + array:get(10, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Px >= array:get(7, erlang:get({This, 'bounds_pGDSettingsDialog'})))) of
                true ->
                Requested = (((((((Px - array:get(7, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div ((((array:get(9, erlang:get({This, 'bounds_pGDSettingsDialog'})) + array:get(2, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                case ((Requested < (fun(Target_N73324) -> (erlang:get({Target_N73324, '$class'})):size(Target_N73324) end)(erlang:get({This, 'categories_pGDSettingsDialog'}))) andalso (Requested =/= erlang:get({This, 'page_pGDSettingsDialog'}))) of
                    true ->
                    erlang:put({This, 'page_pGDSettingsDialog'}, Requested),
                    erlang:put({This, 'first_pGDSettingsDialog'}, 0),
                    erlang:put({This, 'selection_pGDSettingsDialog'}, 0),
                    erlang:put({This, 'moved_pGDSettingsDialog'}, Frame);
                    false -> ok
                end,
                throw({'$return', ok});
                false -> ok
            end;
            false -> ok
        end,
        Count = (erlang:get({This, '$class'})):count(This),
        case (Count =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((erlang:get({State, '$class'})):justPressed(State, "Up") orelse (erlang:get({State, '$class'})):justPressed(State, "w")) of
            true ->
            (erlang:get({This, '$class'})):select(This, State, ((((((erlang:get({This, 'selection_pGDSettingsDialog'}) + Count) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Count));
            false -> ok
        end,
        case ((erlang:get({State, '$class'})):justPressed(State, "Down") orelse (erlang:get({State, '$class'})):justPressed(State, "s")) of
            true ->
            (erlang:get({This, '$class'})):select(This, State, (((((erlang:get({This, 'selection_pGDSettingsDialog'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Count));
            false -> ok
        end,
        Left = array:get(3, erlang:get({This, 'bounds_pGDSettingsDialog'})),
        Width = array:get(5, erlang:get({This, 'bounds_pGDSettingsDialog'})),
        erlang:put({local, ?MODULE, 'N72338', hit}, false),
        case ((Px >= Left) andalso (Px < (((Left + Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
            true ->
            try lists:foreach(fun(I) ->
                case ((Py >= (erlang:get({This, '$class'})):top(This, I)) andalso (Py < ((((erlang:get({This, '$class'})):top(This, I) + array:get(6, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                    true ->
                    (erlang:get({This, '$class'})):select(This, State, I),
                    erlang:put({local, ?MODULE, 'N72338', hit}, true),
                    throw('$break');
                    false -> ok
                end
            end, allbinary_java:seq(erlang:get({This, 'first_pGDSettingsDialog'}), erlang:min(Count, (((erlang:get({This, 'first_pGDSettingsDialog'}) + (erlang:get({This, '$class'})):capacity(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1)) catch throw:'$break' -> ok end;
            false -> ok
        end,
        Confirm = ((erlang:get({State, '$class'})):justPressed(State, "Return") orelse (erlang:get({State, '$class'})):justPressed(State, "Space")),
        case erlang:get({This, 'pause_pGDSettingsDialog'}) of
            true ->
            case (erlang:get({local, ?MODULE, 'N72338', hit}) orelse Confirm) of
                true ->
                allbinary_java:rput({This, 'clicked_pGDSettingsDialog'}, array:get(erlang:get({This, 'selection_pGDSettingsDialog'}), erlang:get({This, 'buttons_pGDSettingsDialog'}))),
                (erlang:get({This, '$class'})):close(This, State, Layer);
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Previous = ((erlang:get({State, '$class'})):justPressed(State, "Left") orelse (erlang:get({State, '$class'})):justPressed(State, "a")),
        Next = ((erlang:get({State, '$class'})):justPressed(State, "Right") orelse (erlang:get({State, '$class'})):justPressed(State, "d")),
        case ((((not erlang:get({local, ?MODULE, 'N72338', hit})) andalso (not Previous)) andalso (not Next)) andalso (not Confirm)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Item = erlang:get({(erlang:get({This, '$class'})):row(This, erlang:get({This, 'selection_pGDSettingsDialog'})), item}),
        case (erlang:get({Item, kind}) =:= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'TOGGLE'))) of
            true ->
            (erlang:get({This, '$class'})):adjust(This, State, Item, case (erlang:get({Item, value}) >= 0.5) of true -> 0; false -> 1 end);
            false ->
            case (erlang:get({Item, kind}) =:= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'CHOICE'))) of
            true ->
            Step = case (Previous orelse (erlang:get({local, ?MODULE, 'N72338', hit}) andalso (Px < (((Left + ((((Width * 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 5)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) of true -> (-1); false -> 1 end,
            Size = array:size(erlang:get({Item, choices})),
            case (Size > 0) of
                true ->
                (erlang:get({This, '$class'})):adjust(This, State, Item, ((((((trunc(allbinary_java:handout({Item, value})) + Size) + Step) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Size));
                false -> ok
            end;
            false ->
            case erlang:get({local, ?MODULE, 'N72338', hit}) of
            true ->
            SliderLeft = (((Left + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Fraction = (float(((((Px - SliderLeft) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) / float(erlang:max(1, ((((Width div 2) - 100) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
            (erlang:get({This, '$class'})):adjust(This, State, Item, (erlang:get({Item, low}) + (((erlang:get({Item, high}) - erlang:get({Item, low}))) * erlang:max(0, erlang:min(1, Fraction)))));
            false ->
            case (not Confirm) of
            true ->
            (erlang:get({This, '$class'})):adjust(This, State, Item, (erlang:get({Item, value}) + (case Previous of true -> (-erlang:get({Item, step})); false -> erlang:get({Item, step}) end)));
            false -> ok
        end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N72338'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

box(G, Left, Top, W, H, Color) when is_integer(Left), is_integer(Top), is_integer(W), is_integer(H), is_integer(Color) ->
        try
        case ((W =< 0) orelse (H =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({G, '$class'})):setColor(G, (16#ff000000 bor Color)),
        case ((W < 12) orelse (H < 12)) of
            true ->
            (erlang:get({G, '$class'})):fillRect(G, Left, Top, W, H),
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({G, '$class'})):fillRect(G, Left, (((Top + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), W, (((H - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        (erlang:get({G, '$class'})):fillRect(G, (((Left + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 2),
        (erlang:get({G, '$class'})):fillRect(G, (((Left + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + H) - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 2),
        (erlang:get({G, '$class'})):fillRect(G, (((Left + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 1),
        (erlang:get({G, '$class'})):fillRect(G, (((Left + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + H) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 1),
        (erlang:get({G, '$class'})):fillRect(G, (((Left + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Top, (((W - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 1),
        (erlang:get({G, '$class'})):fillRect(G, (((Left + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + H) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

text(G, Label, Left, Middle, Color) when (is_list(Label) orelse Label =:= undefined), is_integer(Left), is_integer(Middle), is_integer(Color) ->
        (erlang:get({G, '$class'})):setColor(G, (16#ff000000 bor Color)),
        (erlang:get({G, '$class'})):drawString(G, Label, Left, (Middle - allbinary_java:divide((fun(Target_N76910) -> (erlang:get({Target_N76910, '$class'})):getHeight(Target_N76910) end)((erlang:get({G, '$class'})):getFont(G)), 2)), (erlang:get(allbinary_java:static_key('Graphics', 'TOP')) bor erlang:get(allbinary_java:static_key('Graphics', 'LEFT')))).

center(G, Label, X, Middle) when (is_list(Label) orelse Label =:= undefined), is_integer(X), is_integer(Middle) ->
        'GDSettingsDialog':text(G, Label, (X - allbinary_java:divide((fun(Target_N77168) -> (erlang:get({Target_N77168, '$class'})):stringWidth(Target_N77168, Label) end)((erlang:get({G, '$class'})):getFont(G)), 2)), Middle, 16#ffffff).

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N77332'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N77332'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N77332', left}, {local, ?MODULE, 'N77332', left}]] end,
        try
        Original = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        Color = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        Width = array:get(0, erlang:get({This, 'bounds_pGDSettingsDialog'})),
        Height = array:get(1, erlang:get({This, 'bounds_pGDSettingsDialog'})),
        Accent = case erlang:get({This, 'pause_pGDSettingsDialog'}) of true -> 16#9959ba; false -> 16#316eaf end,
        try
            'GDSettingsDialog':box(Graphics, (((X + 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Width - 32) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Height - 32) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#172640),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 30)),
            'GDSettingsDialog':center(Graphics, erlang:get({This, 'title_pGDSettingsDialog'}), (((X + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 58) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 22)),
            case (not erlang:get({This, 'pause_pGDSettingsDialog'})) of
                true ->
                'GDSettingsDialog':box(Graphics, (((X + array:get(11, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + array:get(12, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(13, erlang:get({This, 'bounds_pGDSettingsDialog'})), array:get(14, erlang:get({This, 'bounds_pGDSettingsDialog'})), 16#953a64),
                'GDSettingsDialog':center(Graphics, "X", ((((X + array:get(11, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + (array:get(13, erlang:get({This, 'bounds_pGDSettingsDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get(12, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + (array:get(14, erlang:get({This, 'bounds_pGDSettingsDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case ((fun(Target_N78352) -> (erlang:get({Target_N78352, '$class'})):size(Target_N78352) end)(erlang:get({This, 'categories_pGDSettingsDialog'})) > 1) of
                    true ->
                    lists:foreach(fun(I) ->
                        erlang:put({local, ?MODULE, 'N77332', left}, ((((X + array:get(7, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + (I * ((array:get(9, erlang:get({This, 'bounds_pGDSettingsDialog'})) + array:get(2, erlang:get({This, 'bounds_pGDSettingsDialog'})))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        'GDSettingsDialog':box(Graphics, erlang:get({local, ?MODULE, 'N77332', left}), (((Y + array:get(8, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(9, erlang:get({This, 'bounds_pGDSettingsDialog'})), array:get(10, erlang:get({This, 'bounds_pGDSettingsDialog'})), case (I =:= erlang:get({This, 'page_pGDSettingsDialog'})) of true -> Accent; false -> 16#324763 end),
                        'GDSettingsDialog':center(Graphics, (fun(Target_N78693) -> (erlang:get({Target_N78693, '$class'})):get(Target_N78693, I) end)(erlang:get({This, 'categories_pGDSettingsDialog'})), (((erlang:get({local, ?MODULE, 'N77332', left}) + (array:get(9, erlang:get({This, 'bounds_pGDSettingsDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get(8, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + (array:get(10, erlang:get({This, 'bounds_pGDSettingsDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                    end, allbinary_java:seq(0, (fun(Target_N78846) -> (erlang:get({Target_N78846, '$class'})):size(Target_N78846) end)(erlang:get({This, 'categories_pGDSettingsDialog'})) - 1));
                    false -> ok
                end,
                'GDSettingsDialog':box(Graphics, (((X + array:get(15, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + array:get(16, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(17, erlang:get({This, 'bounds_pGDSettingsDialog'})), array:get(18, erlang:get({This, 'bounds_pGDSettingsDialog'})), 16#804666),
                'GDSettingsDialog':center(Graphics, erlang:get({This, 'resetLabel_pGDSettingsDialog'}), ((((X + array:get(15, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + (array:get(17, erlang:get({This, 'bounds_pGDSettingsDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get(16, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + (array:get(18, erlang:get({This, 'bounds_pGDSettingsDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case ((((erlang:get({This, '$class'})):count(This) > 0) andalso (not (fun(Target_N79256) -> (erlang:get({Target_N79256, '$class'})):isEmpty(Target_N79256) end)(erlang:get({(erlang:get({This, '$class'})):row(This, erlang:get({This, 'selection_pGDSettingsDialog'})), description})))) andalso (Width > 700)) of
                    true ->
                    (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), 18)),
                    'GDSettingsDialog':text(Graphics, allbinary_java:handout({(erlang:get({This, '$class'})):row(This, erlang:get({This, 'selection_pGDSettingsDialog'})), description}), (((((X + array:get(15, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + array:get(17, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 14) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get(16, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + (array:get(18, erlang:get({This, 'bounds_pGDSettingsDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#bbcde4),
                    (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 22));
                    false -> ok
                end;
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N77332', left}, (((X + array:get(3, erlang:get({This, 'bounds_pGDSettingsDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            W = array:get(5, erlang:get({This, 'bounds_pGDSettingsDialog'})),
            H = array:get(6, erlang:get({This, 'bounds_pGDSettingsDialog'})),
            lists:foreach(fun(I) ->
                Top = (((Y + (erlang:get({This, '$class'})):top(This, I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Middle = (((Top + (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                'GDSettingsDialog':box(Graphics, erlang:get({local, ?MODULE, 'N77332', left}), Top, W, H, case (I =:= erlang:get({This, 'selection_pGDSettingsDialog'})) of true -> Accent; false -> 16#2a415e end),
                case erlang:get({This, 'pause_pGDSettingsDialog'}) of
                    true ->
                    'GDSettingsDialog':center(Graphics, array:get(I, erlang:get({This, 'buttons_pGDSettingsDialog'})), (((erlang:get({local, ?MODULE, 'N77332', left}) + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Middle);
                    false ->
                    Row = (erlang:get({This, '$class'})):row(This, I),
                    Item = erlang:get({Row, item}),
                    'GDSettingsDialog':text(Graphics, erlang:get({Row, caption}), (((erlang:get({local, ?MODULE, 'N77332', left}) + 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Middle, 16#ffffff),
                    case (erlang:get({Item, kind}) =:= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'SLIDER'))) of
                        true ->
                        Track = (((erlang:get({local, ?MODULE, 'N77332', left}) + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                        Range = ((((W div 2) - 100) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                        Fill = trunc(erlang:round(allbinary_java:divide((Range * ((erlang:get({Item, value}) - erlang:get({Item, low})))), erlang:max(0.000001, (erlang:get({Item, high}) - erlang:get({Item, low})))))),
                        'GDSettingsDialog':box(Graphics, Track, (((Middle - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Range, 8, 16#101c2b),
                        case (Fill > 0) of
                            true ->
                            'GDSettingsDialog':box(Graphics, Track, (((Middle - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Fill, 8, 16#88d9ed);
                            false -> ok
                        end,
                        (erlang:get({Graphics, '$class'})):setColor(Graphics, 16#ffffffff),
                        (erlang:get({Graphics, '$class'})):fillArc(Graphics, ((((Track + Fill) - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Middle - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16, 16, 0, 360),
                        'GDSettingsDialog':center(Graphics, (erlang:get({Item, '$class'})):label(Item), ((((erlang:get({local, ?MODULE, 'N77332', left}) + W) - 51) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Middle);
                        false ->
                        case (erlang:get({Item, kind}) =:= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'TOGGLE'))) of
                        true ->
                        'GDSettingsDialog':box(Graphics, ((((erlang:get({local, ?MODULE, 'N77332', left}) + W) - 108) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 14) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 90, (((H - 28) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case (erlang:get({Item, value}) >= 0.5) of true -> 16#267958; false -> 16#536079 end),
                        'GDSettingsDialog':center(Graphics, (erlang:get({Item, '$class'})):label(Item), ((((erlang:get({local, ?MODULE, 'N77332', left}) + W) - 63) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Middle);
                        false ->
                        'GDSettingsDialog':center(Graphics, allbinary_java:string_concat([allbinary_java:string_concat(["<  ", (erlang:get({Item, '$class'})):label(Item)]), "  >"]), (((erlang:get({local, ?MODULE, 'N77332', left}) + ((((3 * W) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 4)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Middle)
                    end
                    end
                end
            end, allbinary_java:seq(erlang:get({This, 'first_pGDSettingsDialog'}), erlang:min((erlang:get({This, '$class'})):count(This), (((erlang:get({This, 'first_pGDSettingsDialog'}) + (erlang:get({This, '$class'})):capacity(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1))
        after
            (erlang:get({Graphics, '$class'})):setFont(Graphics, Original),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, Color)
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N77332'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

