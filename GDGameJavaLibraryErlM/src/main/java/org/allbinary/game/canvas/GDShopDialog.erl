% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDWorldImage
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDShopDialog.GDShopDialog_Item
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDSettingsDialog

-module('GDShopDialog').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDShopDialog':new("", false, false, array:new(0, {default, 0}))),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'items_pGDShopDialog'}, 'ArrayList':new()),
    allbinary_java:rput({This,'groups_pGDShopDialog'}, 'ArrayList':new()),
    allbinary_java:rput({This,'byId_pGDShopDialog'}, 'HashMap':new()),
    allbinary_java:rput({This,'equipped_pGDShopDialog'}, 'HashMap':new()),
    allbinary_java:rput({This,'balances_pGDShopDialog'}, 'HashMap':new()),
    allbinary_java:rput({This,'icons_pGDShopDialog'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'bounds_pGDShopDialog', undefined),
    allbinary_java:init_field(This, 'title_pGDShopDialog', undefined),
    allbinary_java:init_field(This, 'counter_pGDShopDialog', false),
    allbinary_java:init_field(This, 'autoEquip_pGDShopDialog', false),
    allbinary_java:init_field(This, 'page_pGDShopDialog', 0),
    allbinary_java:init_field(This, 'offset_pGDShopDialog', 0),
    allbinary_java:init_field(This, 'amount_pGDShopDialog', 0),
    allbinary_java:rput({This,'last_pGDShopDialog'}, (-1)),
    allbinary_java:rput({This,'closed_pGDShopDialog'}, (-1)),
    erlang:put({This,'bought_pGDShopDialog'}, ""),
    erlang:put({This,'failure_pGDShopDialog'}, ""),
    ok.

'$fields'() -> ['items_pGDShopDialog', 'groups_pGDShopDialog', 'byId_pGDShopDialog', 'equipped_pGDShopDialog', 'balances_pGDShopDialog', 'icons_pGDShopDialog', 'bounds_pGDShopDialog', 'title_pGDShopDialog', 'counter_pGDShopDialog', 'autoEquip_pGDShopDialog', 'page_pGDShopDialog', 'offset_pGDShopDialog', 'amount_pGDShopDialog', 'last_pGDShopDialog', 'closed_pGDShopDialog', 'bought_pGDShopDialog', 'failure_pGDShopDialog'].


new(Title, Counter, AutoEquip, Bounds) when (is_list(Title) orelse Title =:= undefined), is_boolean(Counter), is_boolean(AutoEquip), (is_tuple(Bounds) orelse Bounds =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Counter, AutoEquip, Bounds),
    This.

'$init'(This, Title, Counter, AutoEquip, Bounds) when (is_list(Title) orelse Title =:= undefined), is_boolean(Counter), is_boolean(AutoEquip), (is_tuple(Bounds) orelse Bounds =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, 'title_pGDShopDialog'}, Title),
        erlang:put({This, 'counter_pGDShopDialog'}, Counter),
        erlang:put({This, 'autoEquip_pGDShopDialog'}, AutoEquip),
        allbinary_java:took({This, 'bounds_pGDShopDialog'}, Bounds).

icon(This, Key, Texture) when (is_list(Key) orelse Key =:= undefined), (is_tuple(Texture) orelse Texture =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N66868', texture}, Texture),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N66879 = (fun(Target_N66879) -> (erlang:get({Target_N66879, '$class'})):put(Target_N66879, Key, allbinary_java:handout({local, ?MODULE, 'N66868', texture})) end)(erlang:get({This, 'icons_pGDShopDialog'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -> ok; OutArray_N66907 -> allbinary_java:out_array_back({local, ?MODULE, 'N66868', texture}, OutArray_N66907), erlang:put({'$out_array', 'icon', 2, 2}, OutArray_N66907) end, OutArrayCall_N66879 end.

money(This, Currency) when (is_list(Currency) orelse Currency =:= undefined) ->
        (fun(Target_N67002) -> (erlang:get({Target_N67002, '$class'})):getOrDefault(Target_N67002, Currency, 0) end)(erlang:get({This, 'balances_pGDShopDialog'})).

amount(This) ->
        erlang:get({This, 'amount_pGDShopDialog'}).

count(This) ->
        (fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):size(Target_N67134) end)(erlang:get({This, 'items_pGDShopDialog'})).

level(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        case (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):containsKey(Target_N67186, Id) end)(erlang:get({This, 'byId_pGDShopDialog'})) of true -> allbinary_java:handout({(fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):get(Target_N67227, Id) end)(erlang:get({This, 'byId_pGDShopDialog'})), level}); false -> 0 end.

image(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        case (fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):containsKey(Target_N67319, Id) end)(erlang:get({This, 'byId_pGDShopDialog'})) of true -> erlang:get({(fun(Target_N67360) -> (erlang:get({Target_N67360, '$class'})):get(Target_N67360, Id) end)(erlang:get({This, 'byId_pGDShopDialog'})), icon}); false -> "" end.

equipped(This, Group) when (is_list(Group) orelse Group =:= undefined) ->
        (fun(Target_N67453) -> (erlang:get({Target_N67453, '$class'})):getOrDefault(Target_N67453, Group, "") end)(erlang:get({This, 'equipped_pGDShopDialog'})).

failure(This) ->
        erlang:get({This, 'failure_pGDShopDialog'}).

bought(This) ->
        erlang:get({This, 'bought_pGDShopDialog'}).

closed(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'closed_pGDShopDialog'}) =:= Frame).

known(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        (fun(Target_N67701) -> (erlang:get({Target_N67701, '$class'})):containsKey(Target_N67701, Id) end)(erlang:get({This, 'byId_pGDShopDialog'})).

item(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        (fun(Target_N67781) -> (erlang:get({Target_N67781, '$class'})):get(Target_N67781, Id) end)(erlang:get({This, 'byId_pGDShopDialog'})).

money(This, Currency, Total) when (is_list(Currency) orelse Currency =:= undefined), is_integer(Total) ->
        (fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):put(Target_N67866, Currency, erlang:max(0, Total)) end)(erlang:get({This, 'balances_pGDShopDialog'})).

amount(This, Total) when is_integer(Total) ->
        erlang:put({This, 'amount_pGDShopDialog'}, erlang:max(0, Total)).

reset(This, Layer) ->
        (fun(Target_N68088) -> (erlang:get({Target_N68088, '$class'})):clear(Target_N68088) end)(erlang:get({This, 'items_pGDShopDialog'})),
        (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):clear(Target_N68111) end)(erlang:get({This, 'groups_pGDShopDialog'})),
        (fun(Target_N68134) -> (erlang:get({Target_N68134, '$class'})):clear(Target_N68134) end)(erlang:get({This, 'byId_pGDShopDialog'})),
        (fun(Target_N68157) -> (erlang:get({Target_N68157, '$class'})):clear(Target_N68157) end)(erlang:get({This, 'equipped_pGDShopDialog'})),
        (fun(Target_N68180) -> (erlang:get({Target_N68180, '$class'})):clear(Target_N68180) end)(erlang:get({This, 'balances_pGDShopDialog'})),
        erlang:put({This, 'amount_pGDShopDialog'}, 0),
        erlang:put({This, 'closed_pGDShopDialog'}, (-1)),
        erlang:put({This, 'last_pGDShopDialog'}, (-1)),
        erlang:put({This, 'bought_pGDShopDialog'}, ""),
        erlang:put({This, 'failure_pGDShopDialog'}, ""),
        (erlang:get({Layer, '$class'})):setVisible(Layer, erlang:get({This, 'counter_pGDShopDialog'})).

add(This, Id, Title, Description, Price, Icon, Category) when (is_list(Id) orelse Id =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Description) orelse Description =:= undefined), is_integer(Price), (is_list(Icon) orelse Icon =:= undefined), (is_list(Category) orelse Category =:= undefined) ->
        try
        case ((Id =:= "") orelse (fun(Target_N68439) -> (erlang:get({Target_N68439, '$class'})):containsKey(Target_N68439, Id) end)(erlang:get({This, 'byId_pGDShopDialog'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Item = 'GDShopDialog_Item':new(Id, Title, Description, Price, Icon, Category),
        (fun(Target_N68583) -> (erlang:get({Target_N68583, '$class'})):add(Target_N68583, Item) end)(erlang:get({This, 'items_pGDShopDialog'})),
        (fun(Target_N68617) -> (erlang:get({Target_N68617, '$class'})):put(Target_N68617, Id, Item) end)(erlang:get({This, 'byId_pGDShopDialog'})),
        case (not (fun(Target_N68663) -> (erlang:get({Target_N68663, '$class'})):contains(Target_N68663, Category) end)(erlang:get({This, 'groups_pGDShopDialog'}))) of
            true ->
            (fun(Target_N68702) -> (erlang:get({Target_N68702, '$class'})):add(Target_N68702, Category) end)(erlang:get({This, 'groups_pGDShopDialog'}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

equip(This, Item) ->
        case (erlang:get({Item, equip}) andalso (erlang:get({Item, level}) > 0)) of
            true ->
            (fun(Target_N68954) -> (erlang:get({Target_N68954, '$class'})):put(Target_N68954, erlang:get({Item, category}), erlang:get({Item, id})) end)(erlang:get({This, 'equipped_pGDShopDialog'}));
            false -> ok
        end.

% throws Exception
save(This) ->
        Data = 'JSONObject':new(),
        lists:foreach(fun(Item) ->
            try
            case (erlang:get({Item, level}) =< 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            State = 'JSONObject':new(),
            (erlang:get({State, '$class'})):put(State, "level", allbinary_java:handout({Item, level})),
            (erlang:get({State, '$class'})):put(State, "equipped", (fun(Target_N69264) -> (erlang:get({Target_N69264, '$class'})):equals(Target_N69264, (erlang:get({This, '$class'})):equipped(This, erlang:get({Item, category}))) end)(erlang:get({Item, id}))),
            (erlang:get({Data, '$class'})):put(Data, erlang:get({Item, id}), State)
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, 'items_pGDShopDialog'}))),
        (erlang:get({Data, '$class'})):toString(Data).

% throws Exception
load(This, Saved) when (is_list(Saved) orelse Saved =:= undefined) ->
        try
        case (Saved =:= "") of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Data = 'JSONObject':new(Saved),
        lists:foreach(fun(Item) ->
            try
            case (not (erlang:get({Data, '$class'})):has(Data, erlang:get({Item, id}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Fields = (erlang:get({Data, '$class'})):getJSONObject(Data, erlang:get({Item, id})),
            allbinary_java:took({Item, level}, erlang:max(0, (erlang:get({Fields, '$class'})):getInt(Fields, "level"))),
            case (erlang:get({Fields, '$class'})):getBoolean(Fields, "equipped") of
                true ->
                (erlang:get({This, '$class'})):equip(This, Item);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, 'items_pGDShopDialog'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

open(This, Layer, Frame) when is_integer(Frame) ->
        erlang:put({This, 'page_pGDShopDialog'}, 0),
        erlang:put({This, 'offset_pGDShopDialog'}, 0),
        erlang:put({This, 'bought_pGDShopDialog'}, ""),
        erlang:put({This, 'failure_pGDShopDialog'}, ""),
        erlang:put({This, 'last_pGDShopDialog'}, Frame),
        erlang:put({This, 'closed_pGDShopDialog'}, (-1)),
        (erlang:get({Layer, '$class'})):setVisible(Layer, true).

spendTokens(This, Item) ->
        try
        case erlang:get({Item, locked}) of
            true ->
            erlang:put({This, 'failure_pGDShopDialog'}, "Locked"),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({Item, '$class'})):maxed(Item) of
            true ->
            case erlang:get({Item, equip}) of
                true ->
                (erlang:get({This, '$class'})):equip(This, Item);
                false ->
                erlang:put({This, 'failure_pGDShopDialog'}, "MaxLevel")
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Funds = (erlang:get({This, '$class'})):money(This, erlang:get({Item, currency})),
        Price = (erlang:get({Item, '$class'})):price(Item),
        case (Funds < Price) of
            true ->
            erlang:put({This, 'failure_pGDShopDialog'}, "NotEnoughMoney"),
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({This, '$class'})):money(This, erlang:get({Item, currency}), (((Funds - Price) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        allbinary_java:rput({Item, level}, erlang:get({Item, level}) + 1),
        case erlang:get({This, 'autoEquip_pGDShopDialog'}) of
            true ->
            (erlang:get({This, '$class'})):equip(This, Item);
            false -> ok
        end,
        allbinary_java:rput({This, 'bought_pGDShopDialog'}, erlang:get({Item, id}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

current(This, Item) ->
        ((fun(Target_N70722) -> (erlang:get({Target_N70722, '$class'})):isEmpty(Target_N70722) end)(erlang:get({This, 'groups_pGDShopDialog'})) orelse (fun(Target_N70741) -> (erlang:get({Target_N70741, '$class'})):equals(Target_N70741, erlang:get({Item, category})) end)((fun(Target_N70748) -> (erlang:get({Target_N70748, '$class'})):get(Target_N70748, erlang:get({This, 'page_pGDShopDialog'})) end)(erlang:get({This, 'groups_pGDShopDialog'})))).

columns(This) ->
        erlang:max(1, array:get(2, erlang:get({This, 'bounds_pGDShopDialog'}))).

rowHeight(This) ->
        case ((erlang:get({This, '$class'})):columns(This) > 1) of true -> erlang:min(array:get(8, erlang:get({This, 'bounds_pGDShopDialog'})), (((((array:get(20, erlang:get({This, 'bounds_pGDShopDialog'})) - array:get(3, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)); false -> array:get(8, erlang:get({This, 'bounds_pGDShopDialog'})) end.

capacity(This) ->
        ((erlang:get({This, '$class'})):columns(This) * erlang:max(1, (((((((array:get(20, erlang:get({This, 'bounds_pGDShopDialog'})) + array:get(3, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div (((((erlang:get({This, '$class'})):rowHeight(This) + array:get(3, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))).

left(This, Index) when is_integer(Index) ->
        (((array:get(5, erlang:get({This, 'bounds_pGDShopDialog'})) + ((Index rem (erlang:get({This, '$class'})):columns(This)) * ((array:get(7, erlang:get({This, 'bounds_pGDShopDialog'})) + array:get(4, erlang:get({This, 'bounds_pGDShopDialog'})))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

top(This, Index) when is_integer(Index) ->
        (((array:get(6, erlang:get({This, 'bounds_pGDShopDialog'})) + ((Index div (erlang:get({This, '$class'})):columns(This)) * (((erlang:get({This, '$class'})):rowHeight(This) + array:get(3, erlang:get({This, 'bounds_pGDShopDialog'})))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

visibleCount(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71546'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71546'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71546', size}]] end,
        try
        erlang:put({local, ?MODULE, 'N71546', size}, 0),
        lists:foreach(fun(Item) ->
            case (erlang:get({This, '$class'})):current(This, Item) of
                true ->
                erlang:put({local, ?MODULE, 'N71546', size}, ((erlang:get({local, ?MODULE, 'N71546', size}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'items_pGDShopDialog'}))),
        erlang:get({local, ?MODULE, 'N71546', size})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71546'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

input(This, State, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71714'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71714'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71714', available}]] end,
        try
        try
        case (erlang:get({This, 'counter_pGDShopDialog'}) orelse (erlang:get({This, 'last_pGDShopDialog'}) =:= (erlang:get({State, '$class'})):frameIndex(State))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'last_pGDShopDialog'}, (erlang:get({State, '$class'})):frameIndex(State)),
        erlang:put({This, 'bought_pGDShopDialog'}, ""),
        erlang:put({This, 'failure_pGDShopDialog'}, ""),
        case (not (erlang:get({Layer, '$class'})):isVisible(Layer)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        X = (erlang:get({State, '$class'})):dialogCoordinate(State, Layer, true),
        Y = (erlang:get({State, '$class'})):dialogCoordinate(State, Layer, false),
        case ((erlang:get({State, '$class'})):justPressed(State, "Escape") orelse (((((X >= array:get(13, erlang:get({This, 'bounds_pGDShopDialog'}))) andalso (X < (((array:get(13, erlang:get({This, 'bounds_pGDShopDialog'})) + array:get(15, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Y >= array:get(14, erlang:get({This, 'bounds_pGDShopDialog'})))) andalso (Y < (((array:get(14, erlang:get({This, 'bounds_pGDShopDialog'})) + array:get(16, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))) of
            true ->
            erlang:put({This, 'closed_pGDShopDialog'}, erlang:get({This, 'last_pGDShopDialog'})),
            (erlang:get({Layer, '$class'})):setVisible(Layer, false),
            throw({'$return', ok});
            false -> ok
        end,
        case (((((fun(Target_N72339) -> (erlang:get({Target_N72339, '$class'})):size(Target_N72339) end)(erlang:get({This, 'groups_pGDShopDialog'})) > 1) andalso (X >= array:get(9, erlang:get({This, 'bounds_pGDShopDialog'})))) andalso (Y >= array:get(10, erlang:get({This, 'bounds_pGDShopDialog'})))) andalso (Y < (((array:get(10, erlang:get({This, 'bounds_pGDShopDialog'})) + array:get(12, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
            true ->
            Tab = (((((((X - array:get(9, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div ((((array:get(11, erlang:get({This, 'bounds_pGDShopDialog'})) + array:get(4, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case (Tab < (fun(Target_N72624) -> (erlang:get({Target_N72624, '$class'})):size(Target_N72624) end)(erlang:get({This, 'groups_pGDShopDialog'}))) of
                true ->
                erlang:put({This, 'page_pGDShopDialog'}, Tab),
                erlang:put({This, 'offset_pGDShopDialog'}, 0);
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Size = (erlang:get({This, '$class'})):visibleCount(This),
        case (Size > (erlang:get({This, '$class'})):capacity(This)) of
            true ->
            Edge = (((X >= (((array:get(0, erlang:get({This, 'bounds_pGDShopDialog'})) - 66) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) andalso (X < array:get(0, erlang:get({This, 'bounds_pGDShopDialog'})))) andalso (Y >= array:get(6, erlang:get({This, 'bounds_pGDShopDialog'})))),
            case ((erlang:get({State, '$class'})):justPressed(State, "Up") orelse ((Edge andalso (Y < (array:get(1, erlang:get({This, 'bounds_pGDShopDialog'})) div 2))))) of
                true ->
                erlang:put({This, 'offset_pGDShopDialog'}, erlang:max(0, (((erlang:get({This, 'offset_pGDShopDialog'}) - (erlang:get({This, '$class'})):columns(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                throw({'$return', ok});
                false -> ok
            end,
            case ((erlang:get({State, '$class'})):justPressed(State, "Down") orelse Edge) of
                true ->
                case ((((erlang:get({This, 'offset_pGDShopDialog'}) + (erlang:get({This, '$class'})):capacity(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < Size) of
                    true ->
                    erlang:put({This, 'offset_pGDShopDialog'}, (((erlang:get({This, 'offset_pGDShopDialog'}) + (erlang:get({This, '$class'})):columns(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end,
                throw({'$return', ok});
                false -> ok
            end;
            false -> ok
        end,
        case ((X < 0) orelse (Y < 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N71714', available}, 0),
        try lists:foreach(fun(Item) ->
            try
            case (not (erlang:get({This, '$class'})):current(This, Item)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Index = (((allbinary_java:first(erlang:get({local, ?MODULE, 'N71714', available}), erlang:put({local, ?MODULE, 'N71714', available}, ((erlang:get({local, ?MODULE, 'N71714', available}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))) - erlang:get({This, 'offset_pGDShopDialog'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case (Index < 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (Index >= (erlang:get({This, '$class'})):capacity(This)) of
                true ->
                throw('$break');
                false -> ok
            end,
            Left = (erlang:get({This, '$class'})):left(This, Index),
            Top = (erlang:get({This, '$class'})):top(This, Index),
            case ((((X >= Left) andalso (X < (((Left + array:get(7, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Y >= Top)) andalso (Y < (((Top + (erlang:get({This, '$class'})):rowHeight(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                true ->
                (erlang:get({This, '$class'})):spendTokens(This, Item),
                throw({'$return', ok});
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, 'items_pGDShopDialog'}))) catch throw:'$break' -> ok end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71714'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

glyph(This, G, Key, X, Y, Size) when (is_list(Key) orelse Key =:= undefined), is_integer(X), is_integer(Y), is_integer(Size) ->
        case (fun(Target_N73890) -> (erlang:get({Target_N73890, '$class'})):containsKey(Target_N73890, Key) end)(erlang:get({This, 'icons_pGDShopDialog'})) of
            true ->
            (fun(Target_N73928) -> (erlang:get({Target_N73928, '$class'})):draw(Target_N73928, G, X, Y, 0, Size, Size) end)(array:get(0, (fun(Target_N73942) -> (erlang:get({Target_N73942, '$class'})):get(Target_N73942, Key) end)(erlang:get({This, 'icons_pGDShopDialog'}))));
            false -> ok
        end.

paintRow(This, G, Item, Left, Top) when is_integer(Left), is_integer(Top) ->
        W = array:get(7, erlang:get({This, 'bounds_pGDShopDialog'})),
        H = (erlang:get({This, '$class'})):rowHeight(This),
        'GDSettingsDialog':box(G, Left, Top, W, H, case erlang:get({Item, locked}) of true -> 16#503b54; false -> 16#283f5e end),
        State = case erlang:get({Item, locked}) of true -> allbinary_java:handout({Item, lockReason}); false -> case (erlang:get({Item, '$class'})):maxed(Item) of true -> (case (fun(Target_N74450) -> (erlang:get({Target_N74450, '$class'})):equals(Target_N74450, (erlang:get({This, '$class'})):equipped(This, erlang:get({Item, category}))) end)(erlang:get({Item, id})) of true -> "Equipped"; false -> case erlang:get({Item, equip}) of true -> "Equip"; false -> "Owned" end end); false -> allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({Item, '$class'})):price(Item), " "]), erlang:get({Item, currency})]) end end,
        case ((erlang:get({This, '$class'})):columns(This) =:= 1) of
            true ->
            (erlang:get({This, '$class'})):glyph(This, G, erlang:get({Item, icon}), (((Left + 14) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (((((H - 54) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 54),
            'GDSettingsDialog':text(G, allbinary_java:string_concat([erlang:get({Item, title}), (case (erlang:get({Item, max}) > 1) of true -> allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["   ", erlang:get({Item, level})]), "/"]), erlang:get({Item, max})]); false -> "" end)]), (((Left + 86) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (H div 3)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#ffffff),
            'GDSettingsDialog':text(G, erlang:get({Item, description}), (((Left + 86) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + ((((2 * H) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 3)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#99c4ef),
            'GDSettingsDialog':box(G, ((((Left + W) - 177) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 158, (((H - 32) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case erlang:get({Item, locked}) of true -> 16#7e4863; false -> 16#1b7260 end),
            'GDSettingsDialog':center(G, State, ((((Left + W) - 98) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false ->
            Center = (((Left + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            (erlang:get({This, '$class'})):glyph(This, G, erlang:get({Item, icon}), (((Center - 40) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 22) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 80),
            'GDSettingsDialog':center(G, erlang:get({Item, title}), Center, (((Top + 122) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            'GDSettingsDialog':box(G, (((Left + 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + H) - 63) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 50, 16#1b7260),
            'GDSettingsDialog':center(G, State, Center, ((((Top + H) - 38) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        end.

paintNotice(G, X, Y, Message) when is_integer(X), is_integer(Y), (is_list(Message) orelse Message =:= undefined) ->
        Font = (erlang:get({G, '$class'})):getFont(G),
        Color = (erlang:get({G, '$class'})):getColor(G),
        try
            (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 26)),
            W = ((fun(Target_N76033) -> (erlang:get({Target_N76033, '$class'})):stringWidth(Target_N76033, Message) end)((erlang:get({G, '$class'})):getFont(G)) + 22),
            'GDSettingsDialog':box(G, (((X - (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y - 20) + 16#80000000) band 16#FFFFFFFF - 16#80000000), W, 40, 16#18354e),
            'GDSettingsDialog':center(G, Message, X, Y)
        after
            (erlang:get({G, '$class'})):setFont(G, Font),
            (erlang:get({G, '$class'})):setColor(G, Color)
        end.

paint(This, G, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76349'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76349'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N76349', available}]] end,
        try
        try
        Original = (erlang:get({G, '$class'})):getFont(G),
        Color = (erlang:get({G, '$class'})):getColor(G),
        Width = array:get(0, erlang:get({This, 'bounds_pGDShopDialog'})),
        Height = array:get(1, erlang:get({This, 'bounds_pGDShopDialog'})),
        try
            (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 22)),
            case erlang:get({This, 'counter_pGDShopDialog'}) of
                true ->
                'GDSettingsDialog':box(G, (((X + 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Width - 10) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Height - 10) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#162944),
                (erlang:get({This, '$class'})):glyph(This, G, erlang:get({This, 'title_pGDShopDialog'}), (((X + 13) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 7) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 32),
                'GDSettingsDialog':text(G, allbinary_java:to_string(erlang:get({This, 'amount_pGDShopDialog'})), (((X + 51) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (Height div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#ffffff),
                throw({'$return', ok});
                false -> ok
            end,
            'GDSettingsDialog':box(G, (((X + 15) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 15) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Width - 30) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Height - 30) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#18263a),
            (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 30)),
            'GDSettingsDialog':text(G, erlang:get({This, 'title_pGDShopDialog'}), (((X + array:get(5, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 64) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#ffffff),
            (erlang:get({G, '$class'})):setFont(G, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), 22)),
            'GDSettingsDialog':text(G, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Coins ", (erlang:get({This, '$class'})):money(This, "Coins")]), "     Gems "]), (erlang:get({This, '$class'})):money(This, "Gems")]), (((X + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 64) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#fadb77),
            'GDSettingsDialog':box(G, (((X + array:get(13, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + array:get(14, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(15, erlang:get({This, 'bounds_pGDShopDialog'})), array:get(16, erlang:get({This, 'bounds_pGDShopDialog'})), 16#9b4564),
            'GDSettingsDialog':center(G, "X", ((((X + array:get(13, erlang:get({This, 'bounds_pGDShopDialog'}))) + (array:get(15, erlang:get({This, 'bounds_pGDShopDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get(14, erlang:get({This, 'bounds_pGDShopDialog'}))) + (array:get(16, erlang:get({This, 'bounds_pGDShopDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case ((fun(Target_N77835) -> (erlang:get({Target_N77835, '$class'})):size(Target_N77835) end)(erlang:get({This, 'groups_pGDShopDialog'})) > 1) of
                true ->
                lists:foreach(fun(I) ->
                    Tab = ((((X + array:get(9, erlang:get({This, 'bounds_pGDShopDialog'}))) + (I * ((array:get(11, erlang:get({This, 'bounds_pGDShopDialog'})) + array:get(4, erlang:get({This, 'bounds_pGDShopDialog'})))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    'GDSettingsDialog':box(G, Tab, (((Y + array:get(10, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(11, erlang:get({This, 'bounds_pGDShopDialog'})), array:get(12, erlang:get({This, 'bounds_pGDShopDialog'})), case (erlang:get({This, 'page_pGDShopDialog'}) =:= I) of true -> 16#3574aa; false -> 16#324763 end),
                    'GDSettingsDialog':center(G, (fun(Target_N78172) -> (erlang:get({Target_N78172, '$class'})):get(Target_N78172, I) end)(erlang:get({This, 'groups_pGDShopDialog'})), (((Tab + (array:get(11, erlang:get({This, 'bounds_pGDShopDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get(10, erlang:get({This, 'bounds_pGDShopDialog'}))) + (array:get(12, erlang:get({This, 'bounds_pGDShopDialog'})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                end, allbinary_java:seq(0, (fun(Target_N78325) -> (erlang:get({Target_N78325, '$class'})):size(Target_N78325) end)(erlang:get({This, 'groups_pGDShopDialog'})) - 1));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N76349', available}, 0),
            try lists:foreach(fun(Item) ->
                try
                case (not (erlang:get({This, '$class'})):current(This, Item)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Index = (((allbinary_java:first(erlang:get({local, ?MODULE, 'N76349', available}), erlang:put({local, ?MODULE, 'N76349', available}, ((erlang:get({local, ?MODULE, 'N76349', available}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))) - erlang:get({This, 'offset_pGDShopDialog'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                case (Index < 0) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (Index >= (erlang:get({This, '$class'})):capacity(This)) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                (erlang:get({This, '$class'})):paintRow(This, G, Item, (((X + (erlang:get({This, '$class'})):left(This, Index)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (erlang:get({This, '$class'})):top(This, Index)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(erlang:get({This, 'items_pGDShopDialog'}))) catch throw:'$break' -> ok end,
            Count = (erlang:get({This, '$class'})):visibleCount(This),
            case (Count > (erlang:get({This, '$class'})):capacity(This)) of
                true ->
                Edge = ((((X + Width) - 61) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                'GDSettingsDialog':box(G, Edge, (((Y + array:get(6, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 39, 50, 16#316eaf),
                'GDSettingsDialog':center(G, "^", (((Edge + 20) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + array:get(6, erlang:get({This, 'bounds_pGDShopDialog'}))) + 25) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                'GDSettingsDialog':box(G, Edge, ((((Y + Height) - 89) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 39, 50, 16#316eaf),
                'GDSettingsDialog':center(G, "v", (((Edge + 20) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + Height) - 64) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                'GDSettingsDialog':text(G, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([((((erlang:get({This, 'offset_pGDShopDialog'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), " - "]), erlang:min(Count, (((erlang:get({This, 'offset_pGDShopDialog'}) + (erlang:get({This, '$class'})):capacity(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))]), " / "]), Count]), (((X + array:get(5, erlang:get({This, 'bounds_pGDShopDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + 139) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#b5deff);
                false -> ok
            end
        after
            (erlang:get({G, '$class'})):setFont(G, Original),
            (erlang:get({G, '$class'})):setColor(G, Color)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76349'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

