% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDSceneSave
% import java.util.ArrayList
% import java.util.HashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDSceneSave

-module('Profiles').
-allbinary_package('org.allbinary.game.canvas.GDSceneSave').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'standard_pProfiles', false),
    allbinary_java:init_field(This, 'names_pProfiles', undefined),
    ok.

'$fields'() -> ['standard_pProfiles', 'names_pProfiles'].


new(Standard, Names) when is_boolean(Standard), (is_list(Names) orelse Names =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Standard, Names),
    This.

'$init'(This, Standard, Names) when is_boolean(Standard), (is_list(Names) orelse Names =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'standard_pProfiles'}, Standard),
        allbinary_java:took({This, 'names_pProfiles'}, (erlang:get({Names, '$class'})):split(Names, ",")).

allows(This, Profile) when (is_list(Profile) orelse Profile =:= undefined) ->
        try
        lists:foreach(fun(Candidate) ->
            try
            Value = string:trim(Candidate),
            case ((((Value =:= "") orelse (fun(Target_N66082) -> (erlang:get({Target_N66082, '$class'})):equals(Target_N66082, Value) end)(erlang:get(allbinary_java:static_key('GDSceneSave', 'DEFAULT'))))) andalso erlang:get({This, 'standard_pProfiles'})) of
                true ->
                throw({'$return', true});
                false -> ok
            end,
            case (Value =:= "") of
                true ->
                throw('$continue');
                false -> ok
            end,
            lists:foreach(fun(Name) ->
                case (Value =:= string:trim(Name)) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, 'names_pProfiles'})))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list((erlang:get({Profile, '$class'})):split(Profile, ","))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

