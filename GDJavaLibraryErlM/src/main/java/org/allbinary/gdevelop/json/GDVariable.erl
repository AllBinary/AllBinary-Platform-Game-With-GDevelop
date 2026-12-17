% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.ABHashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDVariable').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, string, undefined),
    allbinary_java:init_field(This, value, 0.0),
    allbinary_java:init_field(This, boolValue, false),
    erlang:put({This, childVariableMap}, 'ABHashMap':new()),
    erlang:put({This, childVariableList}, 'BasicArrayListD':new()),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65990'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65990'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65990', string}, {local, ?MODULE, 'N65990', value}, {local, ?MODULE, 'N65990', boolValue}, {local, ?MODULE, 'N65990', childJSONObject}]] end,
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        TypeFactory = 'GDTypeFactory':getInstance(),
        erlang:put({This, type}, (erlang:get({TypeFactory, '$class'})):get(TypeFactory, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'TYPE'})))),
        erlang:put({local, ?MODULE, 'N65990', string}, undefined),
        erlang:put({local, ?MODULE, 'N65990', value}, 0.0),
        erlang:put({local, ?MODULE, 'N65990', boolValue}, false),
        case (erlang:get({TypeFactory, '$class'})):isPrimitive(TypeFactory, erlang:get({This, type})) of
            true ->
            case (erlang:get({This, type}) =:= erlang:get({TypeFactory, 'STRING'})) of
                true ->
                erlang:put({local, ?MODULE, 'N65990', string}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'VALUE'}))),
                erlang:put({local, ?MODULE, 'N65990', value}, 0.0),
                erlang:put({local, ?MODULE, 'N65990', boolValue}, false);
                false ->
                case (erlang:get({This, type}) =:= erlang:get({TypeFactory, 'NUMBER'})) of
                true ->
                erlang:put({local, ?MODULE, 'N65990', string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                erlang:put({local, ?MODULE, 'N65990', value}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'VALUE'}))),
                erlang:put({local, ?MODULE, 'N65990', boolValue}, false);
                false ->
                case (erlang:get({This, type}) =:= erlang:get({TypeFactory, 'BOOLEAN'})) of
                true ->
                erlang:put({local, ?MODULE, 'N65990', string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                erlang:put({local, ?MODULE, 'N65990', value}, 0.0),
                erlang:put({local, ?MODULE, 'N65990', boolValue}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'VALUE'})));
                false ->
                erlang:put({local, ?MODULE, 'N65990', string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                erlang:put({local, ?MODULE, 'N65990', value}, 0.0),
                erlang:put({local, ?MODULE, 'N65990', boolValue}, false)
            end
            end
            end;
            false ->
            erlang:put({local, ?MODULE, 'N65990', string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            erlang:put({local, ?MODULE, 'N65990', value}, 0.0),
            erlang:put({local, ?MODULE, 'N65990', boolValue}, false),
            case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({GdProjectStrings, 'CHILDREN'})) of
                true ->
                VariableJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'CHILDREN'})),
                Size = (erlang:get({VariableJSONArray, '$class'})):length(VariableJSONArray),
                erlang:put({local, ?MODULE, 'N65990', childJSONObject}, undefined),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N65990', childJSONObject}, (erlang:get({VariableJSONArray, '$class'})):getJSONObject(VariableJSONArray, Index)),
                    case (erlang:get({This, type}) =:= erlang:get({TypeFactory, 'STRUCTURE'})) of
                        true ->
                        (fun(Target_N66746) -> (erlang:get({Target_N66746, '$class'})):put(Target_N66746, (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):getString(Target_N66766, erlang:get({GdProjectStrings, 'NAME'})) end)(erlang:get({local, ?MODULE, 'N65990', childJSONObject})), 'GDVariable':new(erlang:get({local, ?MODULE, 'N65990', childJSONObject}))) end)(erlang:get({This, childVariableMap}));
                        false ->
                        case (erlang:get({This, type}) =:= erlang:get({TypeFactory, 'ARRAY'})) of
                        true ->
                        (fun(Target_N66689) -> (erlang:get({Target_N66689, '$class'})):add(Target_N66689, 'GDVariable':new(erlang:get({local, ?MODULE, 'N65990', childJSONObject}))) end)(erlang:get({This, childVariableList}));
                        false -> ok
                    end
                    end
                end, allbinary_java:seq(0, Size - 1));
                false -> ok
            end
        end,
        erlang:put({This, string}, erlang:get({local, ?MODULE, 'N65990', string})),
        erlang:put({This, value}, erlang:get({local, ?MODULE, 'N65990', value})),
        erlang:put({This, boolValue}, erlang:get({local, ?MODULE, 'N65990', boolValue}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65990'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

