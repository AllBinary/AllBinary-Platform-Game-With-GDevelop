% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDSettingsDialog
% import java.util.ArrayList
% import java.util.HashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDSettingsDialog
% import org.allbinary.game.canvas.GDSettingsDialog.GDSettingsDialog_Item
% import org.allbinary.game.canvas.GDInstructionState

-module('Values').
-allbinary_package('org.allbinary.game.canvas.GDSettingsDialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'settings_pValues'}, 'HashMap':new()),
    erlang:put({This,'active_pValues'}, ""),
    allbinary_java:init_field(This, 'client_pValues', undefined),
    ok.

'$fields'() -> ['settings_pValues', 'active_pValues', 'client_pValues'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


bind(This, Client) ->
        allbinary_java:rput({This, 'client_pValues'}, Client).

clear(This) ->
        (fun(Target_N66038) -> (erlang:get({Target_N66038, '$class'})):clear(Target_N66038) end)(erlang:get({This, 'settings_pValues'})),
        erlang:put({This, 'active_pValues'}, "").

% throws Exception
register(This, State, Dialog, Item) ->
        try
        allbinary_java:rput({This, 'active_pValues'}, allbinary_java:handout({Dialog, 'storage_pGDSettingsDialog'})),
        Key = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'active_pValues'}), "/"]), erlang:get({Item, id})]),
        case (fun(Target_N66214) -> (erlang:get({Target_N66214, '$class'})):containsKey(Target_N66214, Key) end)(erlang:get({This, 'settings_pValues'})) of
            true ->
            throw({'$return', (fun(Target_N66252) -> (erlang:get({Target_N66252, '$class'})):get(Target_N66252, Key) end)(erlang:get({This, 'settings_pValues'}))});
            false -> ok
        end,
        case (erlang:get({Dialog, 'save_pGDSettingsDialog'}) andalso (not (erlang:get({This, 'active_pValues'}) =:= ""))) of
            true ->
            Record = (erlang:get({State, '$class'})):load(State, erlang:get({This, 'active_pValues'}), erlang:get({This, 'client_pValues'}), true),
            case (erlang:get({Record, '$class'})):has(Record, erlang:get({Item, id})) of
                true ->
                Entry = (erlang:get({Record, '$class'})):get(Record, erlang:get({Item, id})),
                Number = case allbinary_java:instance_of(Entry, 'JSONObject') of true -> (erlang:get({(Entry), '$class'})):get((Entry), "value"); false -> Entry end,
                (erlang:get({Item, '$class'})):assign(Item, 'Double':parseDouble((erlang:get({Number, '$class'})):toString(Number)));
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):put(Target_N66702, Key, Item) end)(erlang:get({This, 'settings_pValues'})),
        Item
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
write(This, State, Dialog, Item) ->
        allbinary_java:rput({This, 'active_pValues'}, allbinary_java:handout({Dialog, 'storage_pGDSettingsDialog'})),
        case (erlang:get({Dialog, 'save_pGDSettingsDialog'}) andalso (not (erlang:get({This, 'active_pValues'}) =:= ""))) of
            true ->
            (erlang:get({State, '$class'})):storeValue(State, erlang:get({This, 'active_pValues'}), (erlang:get({State, '$class'})):load(State, erlang:get({This, 'active_pValues'}), erlang:get({This, 'client_pValues'}), false), erlang:get({Item, id}), allbinary_java:handout({Item, value}), erlang:get({This, 'client_pValues'}));
            false -> ok
        end.

number(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        Key = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'active_pValues'}), "/"]), Id]),
        case (fun(Target_N67270) -> (erlang:get({Target_N67270, '$class'})):containsKey(Target_N67270, Key) end)(erlang:get({This, 'settings_pValues'})) of true -> allbinary_java:handout({(fun(Target_N67311) -> (erlang:get({Target_N67311, '$class'})):get(Target_N67311, Key) end)(erlang:get({This, 'settings_pValues'})), value}); false -> 0 end.

label(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        Key = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'active_pValues'}), "/"]), Id]),
        case (fun(Target_N67470) -> (erlang:get({Target_N67470, '$class'})):containsKey(Target_N67470, Key) end)(erlang:get({This, 'settings_pValues'})) of true -> (fun(Target_N67504) -> (erlang:get({Target_N67504, '$class'})):label(Target_N67504) end)((fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):get(Target_N67511, Key) end)(erlang:get({This, 'settings_pValues'}))); false -> "" end.

