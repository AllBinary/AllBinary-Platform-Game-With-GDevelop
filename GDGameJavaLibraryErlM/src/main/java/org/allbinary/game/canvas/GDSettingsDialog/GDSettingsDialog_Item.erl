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

-module('GDSettingsDialog_Item').
-allbinary_package('org.allbinary.game.canvas.GDSettingsDialog').
-allbinary_java_name('Item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, kind, 0),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, low, 0.0),
    allbinary_java:init_field(This, high, 0.0),
    allbinary_java:init_field(This, step, 0.0),
    allbinary_java:init_field(This, initial, 0.0),
    allbinary_java:init_field(This, choices, undefined),
    allbinary_java:init_field(This, suffix, undefined),
    allbinary_java:init_field(This, value, 0.0),
    ok.

'$fields'() -> [kind, id, low, high, step, initial, choices, suffix, value].


new(Kind, Id, Low, High, Step, Initial, Choices, Suffix) when is_integer(Kind), (is_list(Id) orelse Id =:= undefined), is_number(Low), is_number(High), is_number(Step), is_number(Initial), (is_tuple(Choices) orelse Choices =:= undefined), (is_list(Suffix) orelse Suffix =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Kind, Id, Low, High, Step, Initial, Choices, Suffix),
    This.

'$init'(This, Kind, Id, Low, High, Step, Initial, Choices, Suffix) when is_integer(Kind), (is_list(Id) orelse Id =:= undefined), is_number(Low), is_number(High), is_number(Step), is_number(Initial), (is_tuple(Choices) orelse Choices =:= undefined), (is_list(Suffix) orelse Suffix =:= undefined) ->
    init_fields(This),
        erlang:put({This, kind}, Kind),
        allbinary_java:rput({This, id}, Id),
        erlang:put({This, low}, Low),
        erlang:put({This, high}, erlang:max(Low, High)),
        erlang:put({This, step}, case (Step > 0.0) of true -> Step; false -> 1 end),
        erlang:put({This, initial}, Initial),
        allbinary_java:took({This, choices}, Choices),
        allbinary_java:rput({This, suffix}, Suffix),
        (erlang:get({This, '$class'})):assign(This, Initial).

assign(This, Requested) when is_number(Requested) ->
        Snapped = (erlang:get({This, low}) + (erlang:round((((Requested - erlang:get({This, low}))) / erlang:get({This, step}))) * erlang:get({This, step}))),
        erlang:put({This, value}, erlang:max(erlang:get({This, low}), erlang:min(erlang:get({This, high}), (erlang:round((Snapped * 1000000.0)) / 1000000.0)))).

label(This) ->
        try
        case (erlang:get({This, kind}) =:= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'TOGGLE'))) of
            true ->
            throw({'$return', case (erlang:get({This, value}) >= 0.5) of true -> "On"; false -> "Off" end});
            false -> ok
        end,
        case ((erlang:get({This, kind}) =:= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'CHOICE'))) andalso (array:size(erlang:get({This, choices})) > 0)) of
            true ->
            throw({'$return', (fun(Target_N66976) -> (erlang:get({Target_N66976, '$class'})):trim(Target_N66976) end)(array:get(allbinary_java:d2i(erlang:get({This, value})), erlang:get({This, choices})))});
            false -> ok
        end,
        allbinary_java:string_concat([(case (erlang:get({This, value}) == float(allbinary_java:d2l(erlang:get({This, value})))) of true -> allbinary_java:to_string(allbinary_java:d2l(erlang:get({This, value}))); false -> allbinary_java:to_string(erlang:get({This, value})) end), erlang:get({This, suffix})])
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

