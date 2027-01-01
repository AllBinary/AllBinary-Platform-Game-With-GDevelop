% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDUpgradePicker
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDUpgradePicker

-module('GDUpgradePicker_Card').
-allbinary_package('org.allbinary.game.canvas.GDUpgradePicker').
-allbinary_java_name('Card').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, icon, undefined),
    allbinary_java:init_field(This, rarity, undefined),
    allbinary_java:init_field(This, badge, undefined),
    allbinary_java:init_field(This, stat, undefined),
    ok.

'$fields'() -> [id, title, description, icon, rarity, badge, stat].


new(Id, Title, Description, Icon, Rarity, Badge, Stat) when (is_list(Id) orelse Id =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Rarity) orelse Rarity =:= undefined), (is_list(Badge) orelse Badge =:= undefined), (is_list(Stat) orelse Stat =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Title, Description, Icon, Rarity, Badge, Stat),
    This.

'$init'(This, Id, Title, Description, Icon, Rarity, Badge, Stat) when (is_list(Id) orelse Id =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Rarity) orelse Rarity =:= undefined), (is_list(Badge) orelse Badge =:= undefined), (is_list(Stat) orelse Stat =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, id}, Id),
        allbinary_java:rput({This, title}, Title),
        allbinary_java:rput({This, description}, Description),
        allbinary_java:rput({This, icon}, Icon),
        allbinary_java:rput({This, rarity}, Rarity),
        allbinary_java:rput({This, badge}, Badge),
        allbinary_java:rput({This, stat}, Stat).

color(This) ->
        try
        case string:equal("Legendary", erlang:get({This, rarity}), true) of
            true ->
            throw({'$return', 16#ffbd42});
            false -> ok
        end,
        case string:equal("Epic", erlang:get({This, rarity}), true) of
            true ->
            throw({'$return', 16#c48aff});
            false -> ok
        end,
        case string:equal("Rare", erlang:get({This, rarity}), true) of
            true ->
            throw({'$return', 16#61c9ff});
            false -> ok
        end,
        16#7be3b2
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

