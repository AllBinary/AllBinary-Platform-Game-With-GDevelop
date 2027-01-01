% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDSceneSave.Profiles
% import org.allbinary.game.canvas.GDInstructionVariables
% import org.allbinary.game.canvas.GDExtensionObjectList
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDGlobals
% import org.allbinary.game.canvas.GDSceneSave.Definition

-module('GDSceneSave').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'DEFAULT'}, "default"),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'settings_pGDSceneSave'}, 'HashMap':new()),
    allbinary_java:rput({This,'saveFrame_pGDSceneSave'}, (-1)),
    allbinary_java:rput({This,'loadFrame_pGDSceneSave'}, (-1)),
    allbinary_java:rput({This,'lastSave_pGDSceneSave'}, (-1)),
    allbinary_java:rput({This,'lastLoad_pGDSceneSave'}, (-1)),
    allbinary_java:init_field(This, 'saved_pGDSceneSave', false),
    allbinary_java:init_field(This, 'loaded_pGDSceneSave', false),
    ok.

'$fields'() -> ['settings_pGDSceneSave', 'saveFrame_pGDSceneSave', 'loadFrame_pGDSceneSave', 'lastSave_pGDSceneSave', 'lastLoad_pGDSceneSave', 'saved_pGDSceneSave', 'loaded_pGDSceneSave'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


clear(This) ->
        erlang:put({This, 'saveFrame_pGDSceneSave'}, (-1)),
        erlang:put({This, 'loadFrame_pGDSceneSave'}, (-1)),
        erlang:put({This, 'lastSave_pGDSceneSave'}, (-1)),
        erlang:put({This, 'lastLoad_pGDSceneSave'}, (-1)),
        (fun(Target_N66340) -> (erlang:get({Target_N66340, '$class'})):clear(Target_N66340) end)(erlang:get({This, 'settings_pGDSceneSave'})).

configure(This, Name, Standard, Profiles) when (is_list(Name) orelse Name =:= undefined), is_boolean(Standard), (is_list(Profiles) orelse Profiles =:= undefined) ->
        (fun(Target_N66388) -> (erlang:get({Target_N66388, '$class'})):put(Target_N66388, Name, 'Profiles':new(Standard, Profiles)) end)(erlang:get({This, 'settings_pGDSceneSave'})).

completed(This, Save, Success, Frame) when is_boolean(Save), is_boolean(Success), is_integer(Frame) ->
        case Save of true -> ((erlang:get({This, 'saveFrame_pGDSceneSave'}) =:= Frame) andalso (erlang:get({This, 'saved_pGDSceneSave'}) =:= Success)); false -> ((erlang:get({This, 'loadFrame_pGDSceneSave'}) =:= Frame) andalso (erlang:get({This, 'loaded_pGDSceneSave'}) =:= Success)) end.

elapsed(This, Save, Now) when is_boolean(Save), is_integer(Now) ->
        Then = case Save of true -> erlang:get({This, 'lastSave_pGDSceneSave'}); false -> erlang:get({This, 'lastLoad_pGDSceneSave'}) end,
        case (Then < 0) of true -> (-1); false -> (float(((((Now - Then) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))) * 0.001) end.

allowed(This, Variable, Profile) when (is_list(Variable) orelse Variable =:= undefined), (is_list(Profile) orelse Profile =:= undefined) ->
        try
        case (fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):containsKey(Target_N66940, Variable) end)(erlang:get({This, 'settings_pGDSceneSave'})) of
            true ->
            throw({'$return', (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):allows(Target_N66978, Profile) end)((fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):get(Target_N66985, Variable) end)(erlang:get({This, 'settings_pGDSceneSave'})))});
            false -> ok
        end,
        ((Profile =:= "") orelse (fun(Target_N67054) -> (erlang:get({Target_N67054, '$class'})):equals(Target_N67054, Profile) end)(erlang:get(allbinary_java:static_key('GDSceneSave', 'DEFAULT'))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
variables(This, Vars, Scope, Names, Profile, Data, Save) when (is_list(Profile) orelse Profile =:= undefined), is_boolean(Save) ->
        lists:foreach(fun(Name) ->
            try
            case (not (erlang:get({This, '$class'})):allowed(This, Name, Profile)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case Save of
                true ->
                Value = (erlang:get({Vars, '$class'})):get(Vars, Scope, Name),
                case ((allbinary_java:instance_of(Value, 'Number') orelse allbinary_java:instance_of(Value, 'String')) orelse allbinary_java:instance_of(Value, 'Boolean')) of
                    true ->
                    (erlang:get({Data, '$class'})):put(Data, Name, Value);
                    false -> ok
                end;
                false ->
                case (erlang:get({Data, '$class'})):has(Data, Name) of
                true ->
                (erlang:get({Vars, '$class'})):set(Vars, Scope, Name, (erlang:get({Data, '$class'})):get(Data, Name));
                false -> ok
            end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Names)).

% throws Exception
capture(Factory) ->
        Records = 'JSONArray':new(),
        lists:foreach(fun(I) ->
            try
            Layer = (fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):get(Target_N67843, I) end)(erlang:get({Factory, instances})),
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            AnyType = allbinary_java:handout({Layer, gdObject}),
            Row = 'JSONObject':new(),
            (erlang:get({Row, '$class'})):put(Row, "x", (erlang:get({AnyType, '$class'})):'X'(AnyType)),
            (erlang:get({Row, '$class'})):put(Row, "y", (erlang:get({AnyType, '$class'})):'Y'(AnyType)),
            (erlang:get({Row, '$class'})):put(Row, "angle", trunc((erlang:get({AnyType, '$class'})):'Angle'(AnyType))),
            (erlang:get({Row, '$class'})):put(Row, "animation", allbinary_java:handout({AnyType, animation})),
            (erlang:get({Row, '$class'})):put(Row, "z", allbinary_java:handout({AnyType, zOrder})),
            (erlang:get({Row, '$class'})):put(Row, "layer", allbinary_java:handout({AnyType, gdLayerName})),
            (erlang:get({Row, '$class'})):put(Row, "visible", (erlang:get({Layer, '$class'})):isVisible(Layer)),
            (erlang:get({Records, '$class'})):put(Records, Row)
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (fun(Target_N68383) -> (erlang:get({Target_N68383, '$class'})):size(Target_N68383) end)(erlang:get({Factory, instances})) - 1)),
        Records.

% throws Exception
restore(State, Factory, Records) ->
        lists:foreach(fun(I) ->
            (fun(Target_N68546) -> (erlang:get({Target_N68546, '$class'})):setDestroyed(Target_N68546, true) end)(((fun(Target_N68559) -> (erlang:get({Target_N68559, '$class'})):get(Target_N68559, I) end)(erlang:get({Factory, instances}))))
        end, allbinary_java:seq(((((fun(Target_N68658) -> (erlang:get({Target_N68658, '$class'})):size(Target_N68658) end)(erlang:get({Factory, instances})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({Records, '$class'})):length(Records), -1)),
        lists:foreach(fun(I) ->
            Row = (erlang:get({Records, '$class'})):getJSONObject(Records, I),
            X = (erlang:get({Row, '$class'})):getInt(Row, "x"),
            Y = (erlang:get({Row, '$class'})):getInt(Row, "y"),
            LayerName = (erlang:get({Row, '$class'})):getString(Row, "layer"),
            Layer = case (I < (fun(Target_N68981) -> (erlang:get({Target_N68981, '$class'})):size(Target_N68981) end)(erlang:get({Factory, instances}))) of true -> (fun(Target_N69060) -> (erlang:get({Target_N69060, '$class'})):get(Target_N69060, I) end)(erlang:get({Factory, instances})); false -> (erlang:get({Factory, '$class'})):create(Factory, State, X, Y, LayerName) end,
            AnyType = allbinary_java:handout({Layer, gdObject}),
            allbinary_java:rput({AnyType, gdLayerName}, LayerName),
            allbinary_java:took({AnyType, zOrder}, (erlang:get({Row, '$class'})):getInt(Row, "z")),
            (erlang:get({Layer, '$class'})):setPosition(Layer, X, Y, allbinary_java:handout({AnyType, zOrder})),
            (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
            case (erlang:get({AnyType, '$class'})):setAnimationByIndex(AnyType, (erlang:get({Row, '$class'})):getInt(Row, "animation")) of
                true ->
                (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                false -> ok
            end,
            (erlang:get({AnyType, '$class'})):setAngle(AnyType, trunc((erlang:get({Row, '$class'})):getInt(Row, "angle")), Layer),
            case (erlang:get({State, '$class'})):hasPhysics(State) of
                true ->
                (fun(Target_N69496) -> (erlang:get({Target_N69496, '$class'})):restorePlacement(Target_N69496, Layer) end)((erlang:get({State, '$class'})):physics(State));
                false -> ok
            end,
            (erlang:get({Layer, '$class'})):setVisible(Layer, (erlang:get({Row, '$class'})):getBoolean(Row, "visible"))
        end, allbinary_java:seq(0, (erlang:get({Records, '$class'})):length(Records) - 1)).

run(This, State, Scene, Globals, Definition, Slot, Profile, Save, Client) when (is_list(Slot) orelse Slot =:= undefined), (is_list(Profile) orelse Profile =:= undefined), is_boolean(Save) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69762'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69762'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69762', data}]] end,
        try
        Name = allbinary_java:string_concat(["GDState_", (fun(Target_N69796) -> (erlang:get({Target_N69796, '$class'})):replace(Target_N69796, $\\, $_) end)((erlang:get({Slot, '$class'})):replace(Slot, $/, $_))]),
        try
            erlang:put({local, ?MODULE, 'N69762', data}, undefined),
            case Save of
                true ->
                erlang:put({local, ?MODULE, 'N69762', data}, 'JSONObject':new()),
                (fun(Target_N70042) -> (erlang:get({Target_N70042, '$class'})):put(Target_N70042, "globals", 'JSONObject':new()) end)(erlang:get({local, ?MODULE, 'N69762', data})),
                (fun(Target_N70081) -> (erlang:get({Target_N70081, '$class'})):put(Target_N70081, "scene", 'JSONObject':new()) end)(erlang:get({local, ?MODULE, 'N69762', data})),
                (fun(Target_N70120) -> (erlang:get({Target_N70120, '$class'})):put(Target_N70120, "sprites", 'JSONObject':new()) end)(erlang:get({local, ?MODULE, 'N69762', data}));
                false ->
                erlang:put({local, ?MODULE, 'N69762', data}, (fun(Target_N69932) -> (erlang:get({Target_N69932, '$class'})):getJSONObject(Target_N69932, "value") end)((fun(Target_N69939) -> (erlang:get({Target_N69939, '$class'})):getJSONObject(Target_N69939, "snapshot") end)((erlang:get({State, '$class'})):load(State, Name, Client, false))))
            end,
            (erlang:get({This, '$class'})):variables(This, allbinary_java:handout({State, variables}), Globals, erlang:get({Definition, 'globals_pDefinition'}), Profile, (fun(Target_N70222) -> (erlang:get({Target_N70222, '$class'})):getJSONObject(Target_N70222, "globals") end)(erlang:get({local, ?MODULE, 'N69762', data})), Save),
            (erlang:get({This, '$class'})):variables(This, allbinary_java:handout({State, variables}), Scene, allbinary_java:handout({Definition, 'locals_pDefinition'}), Profile, (fun(Target_N70319) -> (erlang:get({Target_N70319, '$class'})):getJSONObject(Target_N70319, "scene") end)(erlang:get({local, ?MODULE, 'N69762', data})), Save),
            Sprites = (fun(Target_N70371) -> (erlang:get({Target_N70371, '$class'})):getJSONObject(Target_N70371, "sprites") end)(erlang:get({local, ?MODULE, 'N69762', data})),
            lists:foreach(fun(Type) ->
                try
                case (not (fun(Target_N70425) -> (erlang:get({Target_N70425, '$class'})):allows(Target_N70425, Profile) end)((fun(Target_N70432) -> (erlang:get({Target_N70432, '$class'})):get(Target_N70432, Type) end)(erlang:get({Definition, 'profiles_pDefinition'})))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Factory = (fun(Target_N70509) -> (erlang:get({Target_N70509, '$class'})):get(Target_N70509, Type) end)(erlang:get({Definition, 'types_pDefinition'})),
                case Save of
                    true ->
                    (erlang:get({Sprites, '$class'})):put(Sprites, Type, 'GDSceneSave':capture(Factory));
                    false ->
                    case (erlang:get({Sprites, '$class'})):has(Sprites, Type) of
                    true ->
                    'GDSceneSave':restore(State, Factory, (erlang:get({Sprites, '$class'})):getJSONArray(Sprites, Type));
                    false -> ok
                end
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list((fun(Target_N70743) -> (erlang:get({Target_N70743, '$class'})):keySet(Target_N70743) end)(erlang:get({Definition, 'types_pDefinition'})))),
            case Save of
                true ->
                (erlang:get({State, '$class'})):storeValue(State, Name, 'JSONObject':new(), "snapshot", erlang:get({local, ?MODULE, 'N69762', data}), Client),
                erlang:put({This, 'lastSave_pGDSceneSave'}, (erlang:get({State, '$class'})):sceneTime(State)),
                erlang:put({This, 'saved_pGDSceneSave'}, true);
                false ->
                erlang:put({This, 'lastLoad_pGDSceneSave'}, (erlang:get({State, '$class'})):sceneTime(State)),
                erlang:put({This, 'loaded_pGDSceneSave'}, true)
            end
        catch Class_N69859:Exception_N69859:Stack_N69859 when Exception_N69859 =/= '$break', Exception_N69859 =/= '$continue', (not is_tuple(Exception_N69859) orelse (element(1, Exception_N69859) =/= '$return' andalso element(1, Exception_N69859) =/= '$break' andalso element(1, Exception_N69859) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N69859, [['Exception']]) of
            1 -> Failure = Exception_N69859,
            case Save of
                true ->
                erlang:put({This, 'saved_pGDSceneSave'}, false);
                false ->
                erlang:put({This, 'loaded_pGDSceneSave'}, false)
            end;
            _ -> erlang:raise(Class_N69859, Exception_N69859, Stack_N69859) end
        end,
        case Save of
            true ->
            erlang:put({This, 'saveFrame_pGDSceneSave'}, (erlang:get({State, '$class'})):frameIndex(State));
            false ->
            erlang:put({This, 'loadFrame_pGDSceneSave'}, (erlang:get({State, '$class'})):frameIndex(State))
        end,
        case Save of true -> erlang:get({This, 'saved_pGDSceneSave'}); false -> erlang:get({This, 'loaded_pGDSceneSave'}) end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69762'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

