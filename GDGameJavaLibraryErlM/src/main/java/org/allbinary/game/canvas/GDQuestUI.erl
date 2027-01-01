% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.LinkedHashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDQuestUI.GDQuestUI_Item
% import org.allbinary.game.canvas.GDQuestUI.Panel
% import org.allbinary.game.canvas.GDInstruction

-module('GDQuestUI').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'items_pGDQuestUI'}, 'LinkedHashMap':new()),
    allbinary_java:init_field(This, enabled, false),
    ok.

'$fields'() -> ['items_pGDQuestUI', enabled].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


panel(This, Type, Title, Inventory, W, H) when (is_list(Type) orelse Type =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Inventory) orelse Inventory =:= undefined), is_integer(W), is_integer(H) ->
        erlang:put({This, enabled}, true),
        'Panel':new(This, Type, Title, Inventory, W, H).

reset(This) ->
        (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):clear(Target_N66097) end)(erlang:get({This, 'items_pGDQuestUI'})),
        erlang:put({This, enabled}, false).

% throws Exception
quantity(This, Data, Inventory, Id, Count) when (is_list(Inventory) orelse Inventory =:= undefined), (is_list(Id) orelse Id =:= undefined), is_integer(Count) ->
        case (not (fun(Target_N66166) -> (erlang:get({Target_N66166, '$class'})):containsKey(Target_N66166, Id) end)(erlang:get({This, 'items_pGDQuestUI'}))) of
            true ->
            (fun(Target_N66205) -> (erlang:get({Target_N66205, '$class'})):put(Target_N66205, Id, 'GDQuestUI_Item':new(Id, false)) end)(erlang:get({This, 'items_pGDQuestUI'}));
            false -> ok
        end,
        Total = erlang:max(0, Count),
        allbinary_java:rput({(fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):get(Target_N66342, Id) end)(erlang:get({This, 'items_pGDQuestUI'})), count}, Total),
        (fun(Target_N66386) -> (erlang:get({Target_N66386, '$class'})):set(Target_N66386, allbinary_java:handout({Data, scene}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Inventories.", Inventory]), "."]), Id]), ".Count"]), Total) end)(erlang:get({Data, variables})).

% throws Exception
process(This, Data, Instruction) when (is_list(Instruction) orelse Instruction =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66609'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66609'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66609', accepted}]] end,
        try
        try
        case ("InventoryUI::DefineItem" =:= Instruction) of
            true ->
            (fun(Target_N66651) -> (erlang:get({Target_N66651, '$class'})):put(Target_N66651, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 1)), 'GDQuestUI_Item':new((erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 2)), ("Consumable" =:= (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 5))))) end)(erlang:get({This, 'items_pGDQuestUI'})),
            throw({'$return', true});
            false -> ok
        end,
        case ("Inventories::SetItemCount" =:= Instruction) of
            true ->
            (erlang:get({This, '$class'})):quantity(This, Data, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 3)), (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 4)), trunc((erlang:get({Data, '$class'})):n(Data, 2))),
            throw({'$return', true});
            false -> ok
        end,
        case (("InventoryUI::AddItems" =:= Instruction) orelse ("Inventories::RemoveItem" =:= Instruction)) of
            true ->
            Id = (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 2)),
            Current = case (fun(Target_N67181) -> (erlang:get({Target_N67181, '$class'})):containsKey(Target_N67181, Id) end)(erlang:get({This, 'items_pGDQuestUI'})) of true -> erlang:get({(fun(Target_N67222) -> (erlang:get({Target_N67222, '$class'})):get(Target_N67222, Id) end)(erlang:get({This, 'items_pGDQuestUI'})), count}); false -> 0 end,
            (erlang:get({This, '$class'})):quantity(This, Data, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 1)), Id, (((Current + (case lists:suffix("RemoveItem", Instruction) of true -> (-1); false -> trunc((erlang:get({Data, '$class'})):n(Data, 3)) end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            throw({'$return', true});
            false -> ok
        end,
        case ("Inventories::SetIsItemEquipped" =:= Instruction) of
            true ->
            Item = (fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):get(Target_N67486, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 2))) end)(erlang:get({This, 'items_pGDQuestUI'})),
            case (Item =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            allbinary_java:took({Item, equipped}, string:equal("yes", (erlang:get({Data, '$class'})):p(Data, 3), true)),
            throw({'$return', true});
            false -> ok
        end,
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 0), allbinary_java:handout({Data, selection})),
        erlang:put({local, ?MODULE, 'N66609', accepted}, false),
        Operation = string:slice(Instruction, (allbinary_java:last_index_of(Instruction, "::") + 2)),
        lists:foreach(fun(Layer) ->
            case (erlang:get({Layer, questPanel}) =/= erlang:get(allbinary_java:static_key('Panel', 'EMPTY'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66609', accepted}, (erlang:get({local, ?MODULE, 'N66609', accepted}) or (fun(Target_N67918) -> (erlang:get({Target_N67918, '$class'})):process(Target_N67918, Data, Layer, Operation) end)(erlang:get({Layer, questPanel}))));
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({Data, selection}))),
        erlang:get({local, ?MODULE, 'N66609', accepted})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66609'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

