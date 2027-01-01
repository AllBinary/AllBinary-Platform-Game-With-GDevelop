% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDAbilityBar
% import java.util.ArrayList
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDAbilityBar

-module('GDAbilityBar_Slot').
-allbinary_package('org.allbinary.game.layer.GDAbilityBar').
-allbinary_java_name('Slot').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    erlang:put({This,id}, ""),
    erlang:put({This,name}, ""),
    erlang:put({This,key}, ""),
    allbinary_java:init_field(This, icon, 0),
    allbinary_java:init_field(This, interval, 0),
    allbinary_java:init_field(This, deadline, 0),
    allbinary_java:init_field(This, maximum, 0),
    allbinary_java:init_field(This, charges, 0),
    allbinary_java:init_field(This, locked, false),
    allbinary_java:init_field(This, highlighted, false),
    allbinary_java:init_field(This, triggered, false),
    allbinary_java:init_field(This, held, false),
    ok.

'$fields'() -> [id, name, key, icon, interval, deadline, maximum, charges, locked, highlighted, triggered, held].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        erlang:put({This, deadline}, 0),
        erlang:put({This, charges}, erlang:get({This, maximum})).

advance(This, Now) when is_integer(Now) ->
        try
        erlang:put({This, triggered}, false),
        case ((erlang:get({This, deadline}) =:= 0) orelse (erlang:get({This, deadline}) > Now)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((erlang:get({This, maximum}) > 0) andalso (erlang:get({This, charges}) < erlang:get({This, maximum}))) of
            true ->
            erlang:put({This, charges}, ((erlang:get({This, charges}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end,
        erlang:put({This, deadline}, case (erlang:get({This, charges}) < erlang:get({This, maximum})) of true -> (((Now + erlang:get({This, interval})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000); false -> 0 end)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

trigger(This, Now) when is_integer(Now) ->
        try
        case ((erlang:get({This, locked}) orelse erlang:get({This, triggered})) orelse (case (erlang:get({This, maximum}) =:= 0) of true -> (erlang:get({This, deadline}) > Now); false -> (erlang:get({This, charges}) =:= 0) end)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, maximum}) > 0) of
            true ->
            erlang:put({This, charges}, ((erlang:get({This, charges}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end,
        case ((erlang:get({This, interval}) > 0) andalso (erlang:get({This, deadline}) =:= 0)) of
            true ->
            erlang:put({This, deadline}, (((Now + erlang:get({This, interval})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000));
            false -> ok
        end,
        erlang:put({This, triggered}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

