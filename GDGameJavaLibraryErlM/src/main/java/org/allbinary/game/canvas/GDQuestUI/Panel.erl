% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDQuestUI
% import java.util.ArrayList
% import java.util.LinkedHashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDQuestUI
% import org.allbinary.game.canvas.GDQuestUI.Task
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDQuestUI.GDQuestUI_Item
% import org.allbinary.game.canvas.GDInstruction
% import org.allbinary.game.canvas.GDSettingsDialog

-module('Panel').
-allbinary_package('org.allbinary.game.canvas.GDQuestUI').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'Panel':new('GDQuestUI':new(), "", "", "", 0, 0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'ui_pPanel', undefined),
    allbinary_java:init_field(This, 'type_pPanel', undefined),
    allbinary_java:init_field(This, 'title_pPanel', undefined),
    allbinary_java:init_field(This, 'inventory_pPanel', undefined),
    allbinary_java:init_field(This, 'width_pPanel', 0),
    allbinary_java:init_field(This, 'height_pPanel', 0),
    allbinary_java:rput({This,'tasks_pPanel'}, 'LinkedHashMap':new()),
    allbinary_java:init_field(This, 'opened_pPanel', false),
    erlang:put({This,'interactive_pPanel'}, true),
    allbinary_java:rput({This,'closed_pPanel'}, (-1)),
    allbinary_java:rput({This,'used_pPanel'}, (-1)),
    allbinary_java:rput({This,'claimed_pPanel'}, (-1)),
    allbinary_java:rput({This,'sampled_pPanel'}, (-1)),
    erlang:put({This,'banner_pPanel'}, ""),
    allbinary_java:init_field(This, 'until_pPanel', 0),
    erlang:put({This,'previousScale_pPanel'}, 1.0),
    allbinary_java:init_field(This, 'markerX_pPanel', 0),
    allbinary_java:init_field(This, 'markerY_pPanel', 0),
    allbinary_java:init_field(This, 'pointing_pPanel', false),
    ok.

'$fields'() -> ['ui_pPanel', 'type_pPanel', 'title_pPanel', 'inventory_pPanel', 'width_pPanel', 'height_pPanel', 'tasks_pPanel', 'opened_pPanel', 'interactive_pPanel', 'closed_pPanel', 'used_pPanel', 'claimed_pPanel', 'sampled_pPanel', 'banner_pPanel', 'until_pPanel', 'previousScale_pPanel', 'markerX_pPanel', 'markerY_pPanel', 'pointing_pPanel'].


new(Ui, Type, Title, Inventory, Width, Height) when (is_list(Type) orelse Type =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Inventory) orelse Inventory =:= undefined), is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Ui, Type, Title, Inventory, Width, Height),
    This.

'$init'(This, Ui, Type, Title, Inventory, Width, Height) when (is_list(Type) orelse Type =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Inventory) orelse Inventory =:= undefined), is_integer(Width), is_integer(Height) ->
    init_fields(This),
        allbinary_java:rput({This, 'ui_pPanel'}, Ui),
        allbinary_java:rput({This, 'type_pPanel'}, Type),
        allbinary_java:rput({This, 'title_pPanel'}, Title),
        allbinary_java:rput({This, 'inventory_pPanel'}, Inventory),
        erlang:put({This, 'width_pPanel'}, Width),
        erlang:put({This, 'height_pPanel'}, Height).

show(This, State, Open) when is_boolean(Open) ->
        try
        case (erlang:get({This, 'opened_pPanel'}) =:= Open) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ("PauseDialog" =:= erlang:get({This, 'type_pPanel'})) of
            true ->
            case Open of
                true ->
                erlang:put({This, 'previousScale_pPanel'}, allbinary_java:handout({State, timeScale}));
                false -> ok
            end,
            allbinary_java:took({State, timeScale}, case Open of true -> 0; false -> erlang:get({This, 'previousScale_pPanel'}) end);
            false -> ok
        end,
        erlang:put({This, 'opened_pPanel'}, Open),
        case (not Open) of
            true ->
            erlang:put({This, 'closed_pPanel'}, (erlang:get({State, '$class'})):frameIndex(State));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
input(This, Data, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67193'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67193'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67193', slot}, {local, ?MODULE, 'N67193', row}]] end,
        try
        try
        State = erlang:get({Data, state}),
        Frame = (erlang:get({State, '$class'})):frameIndex(State),
        case (Frame =:= erlang:get({This, 'sampled_pPanel'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'sampled_pPanel'}, Frame),
        case ((erlang:get({This, 'opened_pPanel'}) andalso (erlang:get({State, '$class'})):justPressed(State, "Escape")) andalso (not ("PauseDialog" =:= erlang:get({This, 'type_pPanel'})))) of
            true ->
            (erlang:get({This, '$class'})):show(This, State, false);
            false -> ok
        end,
        case ((not erlang:get({This, 'opened_pPanel'})) andalso (not ("InventoryBar" =:= erlang:get({This, 'type_pPanel'})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ("MissionsDialog" =:= erlang:get({This, 'type_pPanel'})) of
            true ->
            erlang:put({local, ?MODULE, 'N67193', row}, 0),
            lists:foreach(fun(Task) ->
                case (((not erlang:get({Task, claimed})) andalso (erlang:get({Task, progress}) >= erlang:get({Task, target}))) andalso ((erlang:get({State, '$class'})):titleHit(State, Layer, array:from_list([erlang:get({This, 'width_pPanel'}), erlang:get({This, 'height_pPanel'}), 12, (((54 + (erlang:get({local, ?MODULE, 'N67193', row}) * 44)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({This, 'width_pPanel'}) - 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 40])) =:= 0)) of
                    true ->
                    erlang:put({This, 'claimed_pPanel'}, Frame),
                    erlang:put({Task, claimed}, true),
                    (fun(Target_N68904) -> (erlang:get({Target_N68904, '$class'})):set(Target_N68904, allbinary_java:handout({Layer, gdObject}), "ClaimedAmount", allbinary_java:handout({Task, reward})) end)(erlang:get({Data, variables}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67193', row}, ((erlang:get({local, ?MODULE, 'N67193', row}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end, allbinary_java:for_each_list((fun(Target_N68990) -> (erlang:get({Target_N68990, '$class'})):values(Target_N68990) end)(erlang:get({This, 'tasks_pPanel'}))));
            false ->
            case ("PauseDialog" =:= erlang:get({This, 'type_pPanel'})) of
            true ->
            case ((erlang:get({State, '$class'})):titleHit(State, Layer, array:from_list([erlang:get({This, 'width_pPanel'}), erlang:get({This, 'height_pPanel'}), 0, 50, erlang:get({This, 'width_pPanel'}), (((erlang:get({This, 'height_pPanel'}) - 50) + 16#80000000) band 16#FFFFFFFF - 16#80000000)])) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):show(This, State, false);
                false -> ok
            end;
            false ->
            case erlang:get({This, 'interactive_pPanel'}) of
            true ->
            erlang:put({local, ?MODULE, 'N67193', slot}, 0),
            try lists:foreach(fun(Key) ->
                try
                Item = (fun(Target_N67675) -> (erlang:get({Target_N67675, '$class'})):get(Target_N67675, Key) end)(erlang:get({erlang:get({This, 'ui_pPanel'}), 'items_pGDQuestUI'})),
                case (erlang:get({Item, count}) < 1) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Bar = ("InventoryBar" =:= erlang:get({This, 'type_pPanel'})),
                X = case Bar of true -> (((erlang:get({local, ?MODULE, 'N67193', slot}) * 84) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> 12 end,
                Y = case Bar of true -> 8; false -> (((54 + (erlang:get({local, ?MODULE, 'N67193', slot}) * 44)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                W = case Bar of true -> 80; false -> (((erlang:get({This, 'width_pPanel'}) - 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                case (erlang:get({Item, consumable}) andalso (((erlang:get({State, '$class'})):justPressed(State, allbinary_java:string_concat(["Num", ((((erlang:get({local, ?MODULE, 'N67193', slot}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))])) orelse ((erlang:get({State, '$class'})):titleHit(State, Layer, array:from_list([erlang:get({This, 'width_pPanel'}), erlang:get({This, 'height_pPanel'}), X, Y, W, case Bar of true -> 88; false -> 40 end])) =:= 0)))) of
                    true ->
                    (fun(Target_N68239) -> (erlang:get({Target_N68239, '$class'})):quantity(Target_N68239, Data, erlang:get({This, 'inventory_pPanel'}), Key, (erlang:get({Item, count}) - 1)) end)(erlang:get({This, 'ui_pPanel'})),
                    erlang:put({This, 'used_pPanel'}, Frame),
                    throw('$break');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67193', slot}, ((erlang:get({local, ?MODULE, 'N67193', slot}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list((fun(Target_N68367) -> (erlang:get({Target_N68367, '$class'})):keySet(Target_N68367) end)(erlang:get({erlang:get({This, 'ui_pPanel'}), 'items_pGDQuestUI'})))) catch throw:'$break' -> ok end;
            false -> ok
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67193'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
process(This, Data, Layer, Op) when (is_list(Op) orelse Op =:= undefined) ->
        try
        State = erlang:get({Data, state}),
        (erlang:get({This, '$class'})):input(This, Data, Layer),
        begin
            Switch_N69214 = Op,
            case lists:member(Switch_N69214, ["IsOpen"]) of true ->
                throw({'$return', erlang:get({This, 'opened_pPanel'})}); false ->
            case lists:member(Switch_N69214, ["WasClosed"]) of true ->
                throw({'$return', (erlang:get({This, 'closed_pPanel'}) =:= (erlang:get({State, '$class'})):frameIndex(State))}); false ->
            case lists:member(Switch_N69214, ["WasItemUsed"]) of true ->
                throw({'$return', (erlang:get({This, 'used_pPanel'}) =:= (erlang:get({State, '$class'})):frameIndex(State))}); false ->
            case lists:member(Switch_N69214, ["WasRewardClaimed"]) of true ->
                throw({'$return', (erlang:get({This, 'claimed_pPanel'}) =:= (erlang:get({State, '$class'})):frameIndex(State))}); false ->
            case lists:member(Switch_N69214, ["Toggle"]) of true ->
                (erlang:get({This, '$class'})):show(This, State, (not erlang:get({This, 'opened_pPanel'}))),
                ok; false ->
            case lists:member(Switch_N69214, ["Open"]) of true ->
                (erlang:get({This, '$class'})):show(This, State, true),
                ok; false ->
            case lists:member(Switch_N69214, ["Close"]) of true ->
                (erlang:get({This, '$class'})):show(This, State, false),
                ok; false ->
            case lists:member(Switch_N69214, ["SetInteractive"]) of true ->
                erlang:put({This, 'interactive_pPanel'}, string:equal("yes", (erlang:get({Data, '$class'})):p(Data, 1), true)),
                ok; false ->
            case lists:member(Switch_N69214, ["StartMission"]) of true ->
                allbinary_java:rput({This, 'banner_pPanel'}, allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 1)), "  -  "]), (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 2))])),
                erlang:put({This, 'until_pPanel'}, (erlang:system_time(millisecond) + 4000)),
                ok; false ->
            case lists:member(Switch_N69214, ["CompleteMission"]) of true ->
                erlang:put({This, 'banner_pPanel'}, "Mission complete!"),
                erlang:put({This, 'until_pPanel'}, (erlang:system_time(millisecond) + 4000)),
                ok; false ->
            case lists:member(Switch_N69214, ["AddMission", "AddObjective"]) of true ->
                Mission = (Op =:= "AddMission"),
                (fun(Target_N70003) -> (erlang:get({Target_N70003, '$class'})):put(Target_N70003, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 1)), 'Task':new((erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 2)), trunc((erlang:get({Data, '$class'})):n(Data, case Mission of true -> 4; false -> 3 end)), case Mission of true -> trunc((erlang:get({Data, '$class'})):n(Data, 5)); false -> 0 end)) end)(erlang:get({This, 'tasks_pPanel'})),
                ok; false ->
            case lists:member(Switch_N69214, ["AddObjectiveProgress", "CompleteObjective", "SetMissionProgress", "AddMissionProgress"]) of true ->
                Task = (fun(Target_N70295) -> (erlang:get({Target_N70295, '$class'})):get(Target_N70295, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 1))) end)(erlang:get({This, 'tasks_pPanel'})),
                case (Task =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                case (Op =:= "CompleteObjective") of
                    true ->
                    allbinary_java:rput({Task, progress}, allbinary_java:handout({Task, target}));
                    false ->
                    case (Op =:= "SetMissionProgress") of
                    true ->
                    allbinary_java:rput({Task, progress}, trunc((erlang:get({Data, '$class'})):n(Data, 2)));
                    false ->
                    allbinary_java:rput({Task, progress}, (erlang:get({Task, progress}) + trunc((erlang:get({Data, '$class'})):n(Data, 2))))
                end
                end,
                ok; false ->
            case lists:member(Switch_N69214, ["PointToObject"]) of true ->
                Targets = 'ArrayList':new(),
                (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 2), Targets),
                erlang:put({This, 'pointing_pPanel'}, (not (erlang:get({Targets, '$class'})):isEmpty(Targets))),
                case erlang:get({This, 'pointing_pPanel'}) of
                    true ->
                    erlang:put({This, 'markerX_pPanel'}, (fun(Target_N70848) -> (erlang:get({Target_N70848, '$class'})):'CenterX'(Target_N70848) end)(erlang:get({(erlang:get({Targets, '$class'})):get(Targets, 0), gdObject}))),
                    erlang:put({This, 'markerY_pPanel'}, ((fun(Target_N70911) -> (erlang:get({Target_N70911, '$class'})):'Y'(Target_N70911) end)(erlang:get({(erlang:get({Targets, '$class'})):get(Targets, 0), gdObject})) - 16));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N69214, ["ClearTarget"]) of true ->
                erlang:put({This, 'pointing_pPanel'}, false),
                ok; false ->
            begin
                throw({'$return', false}) end end end end end end end end end end end end end end end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71139'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71139'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71139', row}, {local, ?MODULE, 'N71139', slot}]] end,
        try
        try
        case (lists:suffix("Dialog", erlang:get({This, 'type_pPanel'})) andalso (not erlang:get({This, 'opened_pPanel'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        OldFont = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        OldColor = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        try
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 16)),
            case (erlang:get({This, 'type_pPanel'}) =:= "ObjectiveMarker") of
                true ->
                case erlang:get({This, 'pointing_pPanel'}) of
                    true ->
                    'GDSettingsDialog':center(Graphics, "V", erlang:get({This, 'markerX_pPanel'}), erlang:get({This, 'markerY_pPanel'}));
                    false -> ok
                end,
                throw({'$return', ok});
                false -> ok
            end,
            case (erlang:get({This, 'type_pPanel'}) =:= "MissionBanner") of
                true ->
                case (erlang:system_time(millisecond) < erlang:get({This, 'until_pPanel'})) of
                    true ->
                    'GDSettingsDialog':box(Graphics, X, Y, erlang:get({This, 'width_pPanel'}), 46, 16#263e5b),
                    'GDSettingsDialog':center(Graphics, erlang:get({This, 'banner_pPanel'}), (((X + (erlang:get({This, 'width_pPanel'}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 23) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end,
                throw({'$return', ok});
                false -> ok
            end,
            'GDSettingsDialog':box(Graphics, X, Y, erlang:get({This, 'width_pPanel'}), erlang:get({This, 'height_pPanel'}), 16#162840),
            'GDSettingsDialog':center(Graphics, erlang:get({This, 'title_pPanel'}), (((X + (erlang:get({This, 'width_pPanel'}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 18) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (erlang:get({This, 'type_pPanel'}) =:= "PauseDialog") of
                true ->
                'GDSettingsDialog':center(Graphics, "Resume", (((X + (erlang:get({This, 'width_pPanel'}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (erlang:get({This, 'height_pPanel'}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false ->
                case lists:prefix("Inventory", erlang:get({This, 'type_pPanel'})) of
                true ->
                erlang:put({local, ?MODULE, 'N71139', slot}, 0),
                lists:foreach(fun(Item) ->
                    try
                    case (erlang:get({Item, count}) < 1) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Bar = (erlang:get({This, 'type_pPanel'}) =:= "InventoryBar"),
                    Left = case Bar of true -> ((((X + (erlang:get({local, ?MODULE, 'N71139', slot}) * 84)) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> (((X + 12) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                    Top = case Bar of true -> (((Y + 10) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> ((((Y + 54) + (erlang:get({local, ?MODULE, 'N71139', slot}) * 44)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                    W = case Bar of true -> 80; false -> (((erlang:get({This, 'width_pPanel'}) - 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                    'GDSettingsDialog':box(Graphics, Left, Top, W, case Bar of true -> 86; false -> 40 end, case erlang:get({Item, equipped}) of true -> 16#236e72; false -> 16#34516c end),
                    'GDSettingsDialog':center(Graphics, allbinary_java:handout({Item, name}), (((Left + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (case Bar of true -> 26; false -> 20 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    case Bar of
                        true ->
                        'GDSettingsDialog':center(Graphics, allbinary_java:string_concat(["x", erlang:get({Item, count})]), (((Left + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 60) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N71139', slot}, ((erlang:get({local, ?MODULE, 'N71139', slot}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                    catch throw:'$continue' -> ok end
                end, allbinary_java:for_each_list((fun(Target_N73419) -> (erlang:get({Target_N73419, '$class'})):values(Target_N73419) end)(erlang:get({erlang:get({This, 'ui_pPanel'}), 'items_pGDQuestUI'}))));
                false ->
                erlang:put({local, ?MODULE, 'N71139', row}, 0),
                lists:foreach(fun(Task) ->
                    Progress = allbinary_java:string_concat([allbinary_java:string_concat([erlang:min(erlang:get({Task, progress}), allbinary_java:handout({Task, target})), " / "]), erlang:get({Task, target})]),
                    Done = (erlang:get({Task, progress}) >= erlang:get({Task, target})),
                    Claim = (((not erlang:get({Task, claimed})) andalso Done) andalso (erlang:get({Task, reward}) > 0)),
                    'GDSettingsDialog':text(Graphics, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({Task, title}), "   "]), (case Claim of true -> allbinary_java:string_concat(["Claim ", erlang:get({Task, reward})]); false -> Progress end)]), (((X + 15) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (case erlang:get({This, 'opened_pPanel'}) of true -> (((74 + (44 * erlang:get({local, ?MODULE, 'N71139', row}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> (((45 + (25 * erlang:get({local, ?MODULE, 'N71139', row}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case Done of true -> 16#8ce6aa; false -> 16#e4edf4 end),
                    erlang:put({local, ?MODULE, 'N71139', row}, ((erlang:get({local, ?MODULE, 'N71139', row}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                end, allbinary_java:for_each_list((fun(Target_N72612) -> (erlang:get({Target_N72612, '$class'})):values(Target_N72612) end)(erlang:get({This, 'tasks_pPanel'}))))
            end
            end
        after
            (erlang:get({Graphics, '$class'})):setFont(Graphics, OldFont),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, OldColor)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71139'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

