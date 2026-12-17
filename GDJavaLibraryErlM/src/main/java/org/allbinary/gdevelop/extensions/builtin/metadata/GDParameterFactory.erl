% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.metadata

-module('GDParameterFactory').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.metadata').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDParameterFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'OBJECT'}, "anyType"),
    erlang:put({This, 'OBJECT_PTR'}, "objectPtr"),
    erlang:put({This, 'OBJECT_LIST'}, "objectList"),
    erlang:put({This, 'OBJECT_LIST_WITHOUT_PICKING'}, "objectListWithoutPicking"),
    erlang:put({This, 'BEHAVIOR'}, "behavior"),
    erlang:put({This, 'NUMBER'}, "number"),
    erlang:put({This, 'EXPRESSION'}, "expression"),
    erlang:put({This, 'CAMERA'}, "camera"),
    erlang:put({This, 'FORCE_MULTIPLIER'}, "forceMultiplier"),
    erlang:put({This, 'STRING'}, "string"),
    erlang:put({This, 'LAYER'}, "layer"),
    erlang:put({This, 'COLOR'}, "color"),
    erlang:put({This, 'FILE'}, "file"),
    erlang:put({This, 'JOY_AXIS'}, "joyaxis"),
    erlang:put({This, 'STRING_WITH_SELECTOR'}, "stringWithSelector"),
    erlang:put({This, 'SCENE_NAME'}, "sceneName"),
    erlang:put({This, 'OBJECT_POINT_NAME'}, "objectPointName"),
    erlang:put({This, 'OBJECT_ANIMATION_NAME'}, "objectAnimationName"),
    erlang:put({This, 'VARIABLE'}, "variable"),
    erlang:put({This, 'OBJECT_VAR'}, "objectvar"),
    erlang:put({This, 'GLOBAL_VAR'}, "globalvar"),
    erlang:put({This, 'SCENE_VAR'}, "scenevar"),
    erlang:put({This, 'RELATIONAL_OPERATOR'}, "relationalOperator"),
    erlang:put({This, 'OPERATOR'}, "operator"),
    erlang:put({This, 'TRUE_OR_FALSE'}, "trueorfale"),
    erlang:put({This, 'YES_OR_NO'}, "yesorno"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDParameterFactory', instance)).

get(This, ParameterType) when (is_list(ParameterType) orelse ParameterType =:= undefined) ->
        try
        case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'OBJECT'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'OBJECT'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'OBJECT_PTR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'OBJECT_PTR'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'OBJECT_LIST'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'OBJECT_LIST'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'OBJECT_LIST_WITHOUT_PICKING'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'OBJECT_LIST_WITHOUT_PICKING'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'BEHAVIOR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'BEHAVIOR'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'NUMBER'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'NUMBER'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'EXPRESSION'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'EXPRESSION'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'CAMERA'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'CAMERA'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'FORCE_MULTIPLIER'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'FORCE_MULTIPLIER'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'STRING'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'STRING'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'LAYER'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'LAYER'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'COLOR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'COLOR'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'FILE'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'FILE'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'JOY_AXIS'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'JOY_AXIS'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'STRING_WITH_SELECTOR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'STRING_WITH_SELECTOR'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'SCENE_NAME'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'SCENE_NAME'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'OBJECT_POINT_NAME'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'OBJECT_POINT_NAME'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'OBJECT_ANIMATION_NAME'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'OBJECT_ANIMATION_NAME'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'VARIABLE'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'VARIABLE'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'OBJECT_VAR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'OBJECT_VAR'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'GLOBAL_VAR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'GLOBAL_VAR'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'SCENE_VAR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'SCENE_VAR'})});
            false ->
            case ((erlang:get({ParameterType, '$class'})):compareTo(ParameterType, erlang:get({This, 'RELATIONAL_OPERATOR'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'RELATIONAL_OPERATOR'})});
            false ->
            erlang:error({'RuntimeException'})
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isObject(This, ParameterType) when (is_list(ParameterType) orelse ParameterType =:= undefined) ->
        ((((ParameterType =:= erlang:get({This, 'OBJECT'})) orelse (ParameterType =:= erlang:get({This, 'OBJECT_PTR'}))) orelse (ParameterType =:= erlang:get({This, 'OBJECT_LIST'}))) orelse (ParameterType =:= erlang:get({This, 'OBJECT_LIST_WITHOUT_PICKING'}))).

isBehavior(This, ParameterType) when (is_list(ParameterType) orelse ParameterType =:= undefined) ->
        (ParameterType =:= erlang:get({This, 'BEHAVIOR'})).

isExpression(This, Type, ParameterType) when (is_list(Type) orelse Type =:= undefined), (is_list(ParameterType) orelse ParameterType =:= undefined) ->
        try
        case (Type =:= erlang:get({This, 'NUMBER'})) of
            true ->
            throw({'$return', (((ParameterType =:= erlang:get({This, 'EXPRESSION'})) orelse (ParameterType =:= erlang:get({This, 'CAMERA'}))) orelse (ParameterType =:= erlang:get({This, 'FORCE_MULTIPLIER'})))});
            false ->
            case (Type =:= "string") of
            true ->
            throw({'$return', (((((((((ParameterType =:= erlang:get({This, 'STRING'})) orelse (ParameterType =:= erlang:get({This, 'LAYER'}))) orelse (ParameterType =:= erlang:get({This, 'COLOR'}))) orelse (ParameterType =:= erlang:get({This, 'FILE'}))) orelse (ParameterType =:= erlang:get({This, 'JOY_AXIS'}))) orelse (ParameterType =:= erlang:get({This, 'STRING_WITH_SELECTOR'}))) orelse (ParameterType =:= erlang:get({This, 'SCENE_NAME'}))) orelse (ParameterType =:= erlang:get({This, 'OBJECT_POINT_NAME'}))) orelse (ParameterType =:= erlang:get({This, 'OBJECT_ANIMATION_NAME'})))});
            false ->
            case (Type =:= erlang:get({This, 'VARIABLE'})) of
            true ->
            throw({'$return', (((ParameterType =:= erlang:get({This, 'OBJECT_VAR'})) orelse (ParameterType =:= erlang:get({This, 'GLOBAL_VAR'}))) orelse (ParameterType =:= erlang:get({This, 'SCENE_VAR'})))});
            false -> ok
        end
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

