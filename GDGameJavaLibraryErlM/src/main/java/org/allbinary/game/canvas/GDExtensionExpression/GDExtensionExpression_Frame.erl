% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDExtensionExpression
% import java.lang.reflect.Array
% import java.util.ArrayList
% import java.util.Arrays
% import java.util.HashMap
% import java.util.Map
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDExtensionExpression
% import org.allbinary.game.canvas.GDInstructionOperands
% import org.allbinary.game.canvas.GDExtensionObjectList
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDGlobals
% import org.allbinary.game.canvas.GDShadowClones
% import org.allbinary.game.canvas.GDInstruction

-module('GDExtensionExpression_Frame').
-allbinary_package('org.allbinary.game.canvas.GDExtensionExpression').
-allbinary_java_name('Frame').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDInstructionOperands']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDInstructionOperands', Function, Arguments).

init_fields(This) ->
    allbinary_java:rput({This,'groups_pGDExtensionExpression_Frame'}, 'HashMap':new()),
    allbinary_java:rput({This,'factories_pGDExtensionExpression_Frame'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'iterationCount_pGDExtensionExpression_Frame', 0),
    allbinary_java:init_field(This, 'result_pGDExtensionExpression_Frame', 0.0),
    erlang:put({This,'returned_pGDExtensionExpression_Frame'}, 0),
    allbinary_java:init_field(This, 'hasReturn_pGDExtensionExpression_Frame', false),
    allbinary_java:init_field(This, 'receiverDeleted_pGDExtensionExpression_Frame', false),
    allbinary_java:init_field(This, 'registry_pGDExtensionExpression_Frame', undefined),
    erlang:put({This,extension}, ""),
    erlang:put({This,behaviorType}, ""),
    erlang:put({This,'opacity_pGDExtensionExpression_Frame'}, 255),
    erlang:put({This,'outlineOpacity_pGDExtensionExpression_Frame'}, 255),
    allbinary_java:init_field(This, 'outlineWidth_pGDExtensionExpression_Frame', 0),
    erlang:put({This,'fillColor_pGDExtensionExpression_Frame'}, "255;255;255"),
    erlang:put({This,'outlineColor_pGDExtensionExpression_Frame'}, "0;0;0"),
    ok.

'$fields'() -> ['groups_pGDExtensionExpression_Frame', 'factories_pGDExtensionExpression_Frame', 'iterationCount_pGDExtensionExpression_Frame', 'result_pGDExtensionExpression_Frame', 'returned_pGDExtensionExpression_Frame', 'hasReturn_pGDExtensionExpression_Frame', 'receiverDeleted_pGDExtensionExpression_Frame', 'registry_pGDExtensionExpression_Frame', extension, behaviorType, 'opacity_pGDExtensionExpression_Frame', 'outlineOpacity_pGDExtensionExpression_Frame', 'outlineWidth_pGDExtensionExpression_Frame', 'fillColor_pGDExtensionExpression_Frame', 'outlineColor_pGDExtensionExpression_Frame'].


canContinue(This) ->
        case (begin erlang:put({This, 'iterationCount_pGDExtensionExpression_Frame'}, ((erlang:get({This, 'iterationCount_pGDExtensionExpression_Frame'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:get({This, 'iterationCount_pGDExtensionExpression_Frame'}) end > 1000000) of
            true ->
            erlang:error({'IllegalStateException', "Extension loop did not finish"});
            false -> ok
        end,
        true.

% throws Exception
repetitions(This, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Expression)));
repetitions(This, Argument1) ->
    'GDInstructionOperands':repetitions(This, Argument1).

% throws Exception
indexedPath(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66385'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66385'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66385', start}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N66385', start}, allbinary_java:index_of(Path, $[)),
        case (erlang:get({local, ?MODULE, 'N66385', start}) < 0) of
            true ->
            throw({'$return', Path});
            false -> ok
        end,
        Result = 'StringBuilder':new(string:slice(Path, 0, (erlang:get({local, ?MODULE, 'N66385', start})) - (0))),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66385', start}) >= 0) of true ->
            End = allbinary_java:index_of(Path, $], (((erlang:get({local, ?MODULE, 'N66385', start}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (End < 0) of
                true ->
                erlang:error({'IllegalArgumentException', Path});
                false -> ok
            end,
            Key = string:slice(Path, (((erlang:get({local, ?MODULE, 'N66385', start}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (End) - ((((erlang:get({local, ?MODULE, 'N66385', start}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            case (string:find(Key, "GetArgumentAsString(") =/= nomatch) of
                true ->
                (fun(Target_N67000) -> (erlang:get({Target_N67000, '$class'})):append(Target_N67000, (erlang:get({This, '$class'})):text(This, Key)) end)((erlang:get({Result, '$class'})):append(Result, [$.]));
                false ->
                case allbinary_java:instance_of((fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):get(Target_N66802, Key) end)(erlang:get({This, arguments})), 'String') of
                true ->
                (fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):append(Target_N66924, (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):get(Target_N66956, Key) end)(erlang:get({This, arguments}))) end)((erlang:get({Result, '$class'})):append(Result, [$.]));
                false ->
                (fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):append(Target_N66849, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Key))) end)((erlang:get({Result, '$class'})):append(Result, [$.]))
            end
            end,
            erlang:put({local, ?MODULE, 'N66385', start}, allbinary_java:index_of(Path, $[, (((End + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            (erlang:get({Result, '$class'})):append(Result, Path, (((End + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case (erlang:get({local, ?MODULE, 'N66385', start}) < 0) of true -> string:length(Path); false -> erlang:get({local, ?MODULE, 'N66385', start}) end),
            Loop();
        false -> ok end end)(),
        begin ReleaseValue_N67230 = (erlang:get({Result, '$class'})):toString(Result), allbinary_java:release(Result), ReleaseValue_N67230 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66385'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
indexedPath(This, Argument1) ->
    'GDInstructionOperands':indexedPath(This, Argument1).

new(Scene, Game, Registry) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Scene, Game, Registry),
    This.

'$init'(This, Scene, Game, Registry) ->
        'GDInstructionOperands':'$init'(This, Scene, Game),
        init_fields(This),
        allbinary_java:took({This, 'registry_pGDExtensionExpression_Frame'}, Registry).

bind(This, Name, Value) when (is_list(Name) orelse Name =:= undefined) ->
        try
        Layers = 'ArrayList':new(),
        case allbinary_java:instance_of(Value, 'GDExtensionObjectList') of
            true ->
            Factory = Value,
            (fun(Target_N67750) -> (erlang:get({Target_N67750, '$class'})):put(Target_N67750, Name, Factory) end)(erlang:get({This, 'factories_pGDExtensionExpression_Frame'})),
            (erlang:get({This, '$class'})):bind(This, Name, allbinary_java:handout({Factory, instances})),
            throw({'$return', ok});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'BasicArrayList') of
            true ->
            Group = Value,
            lists:foreach(fun(I) ->
                (erlang:get({Layers, '$class'})):add(Layers, (erlang:get({Group, '$class'})):get(Group, I))
            end, allbinary_java:seq(0, (erlang:get({Group, '$class'})):size(Group) - 1));
            false ->
            case allbinary_java:instance_of(Value, '') of
            true ->
            lists:foreach(fun(Layer) ->
                case (Layer =/= undefined) of
                    true ->
                    (erlang:get({Layers, '$class'})):add(Layers, Layer);
                    false -> ok
                end
            end, allbinary_java:for_each_list(Value));
            false ->
            case allbinary_java:instance_of(Value, 'GDGameLayer') of
            true ->
            (erlang:get({Layers, '$class'})):add(Layers, Value);
            false ->
            (fun(Target_N67919) -> (erlang:get({Target_N67919, '$class'})):put(Target_N67919, Name, Value) end)(erlang:get({This, arguments})),
            throw({'$return', ok})
        end
        end
        end,
        (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):put(Target_N68355, Name, Layers) end)(erlang:get({This, 'groups_pGDExtensionExpression_Frame'})),
        case (not (erlang:get({Layers, '$class'})):isEmpty(Layers)) of
            true ->
            (erlang:get({This, '$class'})):select(This, Name, (erlang:get({Layers, '$class'})):get(Layers, 0));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
bind(This, Argument1, Argument2) ->
    'GDInstructionOperands':bind(This, Argument1, Argument2).

layers(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        case (not (fun(Target_N68551) -> (erlang:get({Target_N68551, '$class'})):containsKey(Target_N68551, Name) end)(erlang:get({This, 'groups_pGDExtensionExpression_Frame'}))) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["No object argument ", Name])});
            false -> ok
        end,
        (fun(Target_N68629) -> (erlang:get({Target_N68629, '$class'})):get(Target_N68629, Name) end)(erlang:get({This, 'groups_pGDExtensionExpression_Frame'}));
layers(This, Argument1) ->
    'GDInstructionOperands':layers(This, Argument1).

snapshot(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        'ArrayList':new((erlang:get({This, '$class'})):layers(This, Name));
snapshot(This, Argument1) ->
    'GDInstructionOperands':snapshot(This, Argument1).

select(This, Name, Layer) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N68846) -> (erlang:get({Target_N68846, '$class'})):put(Target_N68846, Name, Layer) end)(erlang:get({This, arguments}));
select(This, Argument1, Argument2) ->
    'GDInstructionOperands':select(This, Argument1, Argument2).

% throws Exception
collect(This, Name, List) when (is_list(Name) orelse Name =:= undefined) ->
        case (fun(Target_N68964) -> (erlang:get({Target_N68964, '$class'})):containsKey(Target_N68964, Name) end)(erlang:get({This, 'groups_pGDExtensionExpression_Frame'})) of
            true ->
            (erlang:get({List, '$class'})):clear(List),
            case allbinary_java:instance_of((fun(Target_N69066) -> (erlang:get({Target_N69066, '$class'})):get(Target_N69066, Name) end)(erlang:get({This, arguments})), 'GDGameLayer') of
                true ->
                (erlang:get({List, '$class'})):add(List, (fun(Target_N69133) -> (erlang:get({Target_N69133, '$class'})):get(Target_N69133, Name) end)(erlang:get({This, arguments})));
                false -> ok
            end;
            false ->
            'GDInstructionOperands':collect(This, Name, List)
        end;
collect(This, Argument1, Argument2) ->
    'GDInstructionOperands':collect(This, Argument1, Argument2).

% throws Exception
countInstances(This, Name, Picked) when (is_list(Name) orelse Name =:= undefined), is_boolean(Picked) ->
        try
        case (fun(Target_N69286) -> (erlang:get({Target_N69286, '$class'})):containsKey(Target_N69286, Name) end)(erlang:get({This, 'groups_pGDExtensionExpression_Frame'})) of
            true ->
            throw({'$return', (fun(Target_N69324) -> (erlang:get({Target_N69324, '$class'})):size(Target_N69324) end)((fun(Target_N69331) -> (erlang:get({Target_N69331, '$class'})):get(Target_N69331, Name) end)(erlang:get({This, 'groups_pGDExtensionExpression_Frame'})))});
            false -> ok
        end,
        'GDInstructionOperands':countInstances(This, Name, Picked)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
countInstances(This, Argument1, Argument2) ->
    'GDInstructionOperands':countInstances(This, Argument1, Argument2).

% throws Exception
childKeys(This, Source) when (is_list(Source) orelse Source =:= undefined) ->
        Keys = 'ArrayList':new(),
        Container = (fun(Target_N69565) -> (erlang:get({Target_N69565, '$class'})):get(Target_N69565, erlang:get({This, scene}), Source) end)(erlang:get({This, variables})),
        case allbinary_java:instance_of(Container, 'Map') of
            true ->
            lists:foreach(fun(Key) ->
                (erlang:get({Keys, '$class'})):add(Keys, allbinary_java:to_string(Key))
            end, allbinary_java:for_each_list((erlang:get({(Container), '$class'})):keySet((Container))));
            false ->
            case (fun(Target_N69648) -> (erlang:get({Target_N69648, '$class'})):isArray(Target_N69648) end)(erlang:get({Container, '$class'})) of
            true ->
            lists:foreach(fun(I) ->
                (erlang:get({Keys, '$class'})):add(Keys, allbinary_java:to_string(I))
            end, allbinary_java:seq(0, 'JavaArray':getLength(Container) - 1));
            false -> ok
        end
        end,
        Keys;
childKeys(This, Argument1) ->
    'GDInstructionOperands':childKeys(This, Argument1).

% throws Exception
bindChild(This, Source, Key, KeyName, ValueName) when (is_list(Source) orelse Source =:= undefined), (is_list(Key) orelse Key =:= undefined), (is_list(KeyName) orelse KeyName =:= undefined), (is_list(ValueName) orelse ValueName =:= undefined) ->
        Container = (fun(Target_N70072) -> (erlang:get({Target_N70072, '$class'})):get(Target_N70072, erlang:get({This, scene}), Source) end)(erlang:get({This, variables})),
        Child = case allbinary_java:instance_of(Container, 'Map') of true -> (erlang:get({(Container), '$class'})):get((Container), Key); false -> 'JavaArray':get(Container, 'Integer':parseInt(Key)) end,
        case (not (KeyName =:= "")) of
            true ->
            (fun(Target_N70325) -> (erlang:get({Target_N70325, '$class'})):put(Target_N70325, KeyName, Key) end)(erlang:get({This, arguments}));
            false -> ok
        end,
        case (not (ValueName =:= "")) of
            true ->
            (fun(Target_N70399) -> (erlang:get({Target_N70399, '$class'})):put(Target_N70399, ValueName, Child) end)(erlang:get({This, arguments}));
            false -> ok
        end;
bindChild(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDInstructionOperands':bindChild(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
animateClones(This) ->
        try
        Source = (erlang:get({This, '$class'})):target(This, "Object"),
        case (erlang:get({Source, '$class'})):isDestroyed(Source) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N70568', shadows}, (fun(Target_N70669) -> (erlang:get({Target_N70669, '$class'})):get(Target_N70669, Source) end)(erlang:get({erlang:get({This, state}), shadows}))),
        case (erlang:get({local, ?MODULE, 'N70568', shadows}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N70568', shadows}, 'GDShadowClones':new(Source)),
            (fun(Target_N70790) -> (erlang:get({Target_N70790, '$class'})):put(Target_N70790, Source, erlang:get({local, ?MODULE, 'N70568', shadows})) end)(erlang:get({erlang:get({This, state}), shadows}));
            false -> ok
        end,
        (fun(Target_N70843) -> (erlang:get({Target_N70843, '$class'})):animate(Target_N70843, allbinary_java:handout({This, state}), (fun(Target_N70871) -> (erlang:get({Target_N70871, '$class'})):get(Target_N70871, "Clone") end)(erlang:get({This, 'factories_pGDExtensionExpression_Frame'})), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, "ClonesCount")), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, "FramesGap")), (erlang:get({This, '$class'})):number(This, "OpacityStart"), (erlang:get({This, '$class'})):number(This, "OpacityEnd"), (erlang:get({This, '$class'})):number(This, "ScaleEnd"), (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, "MatchScaleX")), (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, "MatchScaleY")), (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, "MatchAngle")), (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, "MatchAnimation")), (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, "MatchAnimationFrame")), (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, "MatchHorizontalFlip")), (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, "MatchVerticalFlip"))) end)(erlang:get({local, ?MODULE, 'N70568', shadows}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
snapPointyGrid(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71349'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71349'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71349', column}, {local, ?MODULE, 'N71349', row}]] end,
        try
        try
        Width = (erlang:get({This, '$class'})):number(This, "CellWidth"),
        Height = (erlang:get({This, '$class'})):number(This, "CellHeight"),
        case ((Width =< 0.0) orelse (Height =< 0.0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        OffsetX = (erlang:get({This, '$class'})):number(This, "OffsetX"),
        OffsetY = (erlang:get({This, '$class'})):number(This, "OffsetY"),
        lists:foreach(fun(Layer) ->
            Z = (((((fun(Target_N71643) -> (erlang:get({Target_N71643, '$class'})):'Y'(Target_N71643) end)(erlang:get({Layer, gdObject})) - OffsetY)) * 4) / ((3.0 * Height))),
            X = (((((fun(Target_N71753) -> (erlang:get({Target_N71753, '$class'})):'X'(Target_N71753) end)(erlang:get({Layer, gdObject})) - OffsetX)) / Width) - (0.5 * Z)),
            Y = ((-X) - Z),
            erlang:put({local, ?MODULE, 'N71349', column}, erlang:floor((X + 0.5))),
            erlang:put({local, ?MODULE, 'N71349', row}, erlang:floor((Z + 0.5))),
            Diagonal = erlang:floor((Y + 0.5)),
            Dx = erlang:abs((erlang:get({local, ?MODULE, 'N71349', column}) - X)),
            Dy = erlang:abs((Diagonal - Y)),
            Dz = erlang:abs((erlang:get({local, ?MODULE, 'N71349', row}) - Z)),
            case ((Dx > Dy) andalso (Dx > Dz)) of
                true ->
                erlang:put({local, ?MODULE, 'N71349', column}, ((-Diagonal) - erlang:get({local, ?MODULE, 'N71349', row})));
                false ->
                case (Dy =< Dz) of
                true ->
                erlang:put({local, ?MODULE, 'N71349', row}, ((-erlang:get({local, ?MODULE, 'N71349', column})) - Diagonal));
                false -> ok
            end
            end,
            Px = trunc(erlang:round(((((erlang:get({local, ?MODULE, 'N71349', column}) + (erlang:get({local, ?MODULE, 'N71349', row}) * 0.5))) * Width) + OffsetX))),
            Py = trunc(erlang:round((((erlang:get({local, ?MODULE, 'N71349', row}) * 0.75) * Height) + OffsetY))),
            (erlang:get({Layer, '$class'})):setPosition(Layer, Px, Py, (erlang:get({Layer, '$class'})):getZP(Layer)),
            (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0)
        end, allbinary_java:for_each_list((erlang:get({This, '$class'})):layers(This, "Object")))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71349'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setNoiseFrequency(This) ->
        Name = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, extension}), "/"]), (fun(Target_N72880) -> (erlang:get({Target_N72880, '$class'})):get(Target_N72880, "Name") end)(erlang:get({This, arguments}))]),
        (fun(Target_N72926) -> (erlang:get({Target_N72926, '$class'})):put(Target_N72926, Name, 'Double':parseDouble(allbinary_java:to_string((fun(Target_N72996) -> (erlang:get({Target_N72996, '$class'})):get(Target_N72996, "Frequency") end)(erlang:get({This, arguments}))))) end)(erlang:get({erlang:get({This, state}), noiseFrequencies})).

readNoiseFrequency(This) ->
        Name = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, extension}), "/"]), (fun(Target_N73096) -> (erlang:get({Target_N73096, '$class'})):get(Target_N73096, "Name") end)(erlang:get({This, arguments}))]),
        erlang:put({This, 'result_pGDExtensionExpression_Frame'}, (fun(Target_N73157) -> (erlang:get({Target_N73157, '$class'})):getOrDefault(Target_N73157, Name, 0.0) end)(erlang:get({erlang:get({This, state}), noiseFrequencies}))).

% throws Exception
assign(This, Path, Op, Source) when (is_list(Path) orelse Path =:= undefined), (is_list(Op) orelse Op =:= undefined), (is_list(Source) orelse Source =:= undefined) ->
        (erlang:get({This, '$class'})):assign(This, erlang:get({This, scene}), (erlang:get({This, '$class'})):indexedPath(This, Path), Op, Source);
assign(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':assign(This, Argument1, Argument2, Argument3).

% throws Exception
assign(This, Owner, Path, Op, Source) when (is_list(Path) orelse Path =:= undefined), (is_list(Op) orelse Op =:= undefined), (is_list(Source) orelse Source =:= undefined) ->
        try
        Right = (erlang:get({This, '$class'})):number(This, Source),
        case ("=" =:= Op) of
            true ->
            (fun(Target_N73490) -> (erlang:get({Target_N73490, '$class'})):set(Target_N73490, Owner, Path, Right) end)(erlang:get({This, variables})),
            throw({'$return', ok});
            false -> ok
        end,
        Left = case (fun(Target_N73564) -> (erlang:get({Target_N73564, '$class'})):has(Target_N73564, Owner, Path) end)(erlang:get({This, variables})) of true -> (fun(Target_N73606) -> (erlang:get({Target_N73606, '$class'})):doubleValue(Target_N73606) end)(((fun(Target_N73619) -> (erlang:get({Target_N73619, '$class'})):get(Target_N73619, Owner, Path) end)(erlang:get({This, variables})))); false -> 0 end,
        begin
            Switch_N73681 = Op,
            case lists:member(Switch_N73681, ["+"]) of true ->
                (fun(Target_N73711) -> (erlang:get({Target_N73711, '$class'})):set(Target_N73711, Owner, Path, (Left + Right)) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N73681, ["-"]) of true ->
                (fun(Target_N73793) -> (erlang:get({Target_N73793, '$class'})):set(Target_N73793, Owner, Path, (Left - Right)) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N73681, ["*"]) of true ->
                (fun(Target_N73875) -> (erlang:get({Target_N73875, '$class'})):set(Target_N73875, Owner, Path, (Left * Right)) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N73681, ["/"]) of true ->
                (fun(Target_N73957) -> (erlang:get({Target_N73957, '$class'})):set(Target_N73957, Owner, Path, (Left / Right)) end)(erlang:get({This, variables})),
                ok; false ->
            begin
                erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Assignment ", Op])}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
assign(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDInstructionOperands':assign(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
firstStep(This, Event) when (is_list(Event) orelse Event =:= undefined) ->
        try
        Layer = (erlang:get({This, '$class'})):target(This, "Object"),
        Key = (erlang:get({This, '$class'})):propertyPath(This, allbinary_java:to_string((fun(Target_N74303) -> (erlang:get({Target_N74303, '$class'})):get(Target_N74303, "Behavior") end)(erlang:get({This, arguments}))), allbinary_java:string_concat(["firstStep", Event])),
        case (fun(Target_N74369) -> (erlang:get({Target_N74369, '$class'})):has(Target_N74369, allbinary_java:handout({Layer, gdObject}), Key) end)(erlang:get({This, variables})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N74434) -> (erlang:get({Target_N74434, '$class'})):set(Target_N74434, allbinary_java:handout({Layer, gdObject}), Key, true) end)(erlang:get({This, variables})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
firstStep(This, Argument1) ->
    'GDInstructionOperands':firstStep(This, Argument1).

% throws Exception
timerSeconds(This, Params) when (is_tuple(Params) orelse Params =:= undefined) ->
        (fun(Target_N74572) -> (erlang:get({Target_N74572, '$class'})):objectSeconds(Target_N74572, (erlang:get({This, '$class'})):target(This, array:get(0, Params)), (erlang:get({This, '$class'})):text(This, array:get(1, Params))) end)(erlang:get({This, state}));
timerSeconds(This, Argument1) ->
    'GDInstructionOperands':timerSeconds(This, Argument1).

% throws Exception
dispatch(This, Type, Parameters) when (is_list(Type) orelse Type =:= undefined), (is_tuple(Parameters) orelse Parameters =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N74716'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N74716'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N74716', args}, {local, ?MODULE, 'N74716', value}]] end,
        try
        Function = (fun(Target_N74742) -> (erlang:get({Target_N74742, '$class'})):extensionNode(Target_N74742, allbinary_java:string_concat([(erlang:get({Type, '$class'})):replace(Type, "::", "__"), "GDNode"]), allbinary_java:handout({This, 'registry_pGDExtensionExpression_Frame'})) end)(erlang:get({This, game})),
        CallerSlot = (((allbinary_java:instance_of(Function, 'GDExtensionExpression') andalso (allbinary_java:index_of(Type, "::") =:= allbinary_java:last_index_of(Type, "::"))) andalso (array:size(Parameters) > array:size(erlang:get({(Function), 'names_pGDExtensionExpression'})))) andalso allbinary_java:instance_of((fun(Target_N74994) -> (erlang:get({Target_N74994, '$class'})):get(Target_N74994, array:get(0, Parameters)) end)(erlang:get({This, arguments})), 'GDGameLayer')),
        Start = case ((array:size(Parameters) > 0) andalso (((fun(Target_N75115) -> (erlang:get({Target_N75115, '$class'})):isEmpty(Target_N75115) end)(array:get(0, Parameters)) orelse CallerSlot))) of true -> 1; false -> 0 end,
        erlang:put({local, ?MODULE, 'N74716', args}, array:new((((array:size(Parameters) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        lists:foreach(fun(I) ->
            Token = array:get(I, Parameters),
            Dot = allbinary_java:index_of(Token, $.),
            case (fun(Target_N75372) -> (erlang:get({Target_N75372, '$class'})):containsKey(Target_N75372, Token) end)(erlang:get({This, 'factories_pGDExtensionExpression_Frame'})) of
                true ->
                OutWriterOld_N76198 = erlang:get({local, ?MODULE, 'N74716', args}),
            erlang:put({local, ?MODULE, 'N74716', args}, allbinary_java:rc_set(((((I - Start) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (fun(Target_N76244) -> (erlang:get({Target_N76244, '$class'})):get(Target_N76244, Token) end)(erlang:get({This, 'factories_pGDExtensionExpression_Frame'})), erlang:get({local, ?MODULE, 'N74716', args}))), allbinary_java:publish_array_update(OutWriterOld_N76198, erlang:get({local, ?MODULE, 'N74716', args}), {local, ?MODULE, 'N74716', args});
                false ->
                case ((Dot > 0) andalso allbinary_java:instance_of((fun(Target_N75429) -> (erlang:get({Target_N75429, '$class'})):get(Target_N75429, string:slice(Token, 0, (Dot) - (0))) end)(erlang:get({This, arguments})), 'Map')) of
                true ->
                OutWriterOld_N76028 = erlang:get({local, ?MODULE, 'N74716', args}),
            erlang:put({local, ?MODULE, 'N74716', args}, allbinary_java:rc_set(((((I - Start) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (fun(Target_N76074) -> (erlang:get({Target_N76074, '$class'})):get(Target_N76074, (fun(Target_N76094) -> (erlang:get({Target_N76094, '$class'})):get(Target_N76094, string:slice(Token, 0, (Dot) - (0))) end)(erlang:get({This, arguments})), string:slice(Token, (((Dot + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) end)(erlang:get({This, variables})), erlang:get({local, ?MODULE, 'N74716', args}))), allbinary_java:publish_array_update(OutWriterOld_N76028, erlang:get({local, ?MODULE, 'N74716', args}), {local, ?MODULE, 'N74716', args});
                false ->
                case (fun(Target_N75495) -> (erlang:get({Target_N75495, '$class'})):containsKey(Target_N75495, Token) end)(erlang:get({This, arguments})) of
                true ->
                OutWriterOld_N75939 = erlang:get({local, ?MODULE, 'N74716', args}),
            erlang:put({local, ?MODULE, 'N74716', args}, allbinary_java:rc_set(((((I - Start) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (fun(Target_N75985) -> (erlang:get({Target_N75985, '$class'})):get(Target_N75985, Token) end)(erlang:get({This, arguments})), erlang:get({local, ?MODULE, 'N74716', args}))), allbinary_java:publish_array_update(OutWriterOld_N75939, erlang:get({local, ?MODULE, 'N74716', args}), {local, ?MODULE, 'N74716', args});
                false ->
                case ((allbinary_java:instance_of(Function, 'GDExtensionExpression') andalso (erlang:get({(Function), '$class'})):numericParameter((Function), ((((I - Start) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (not (Token =:= ""))) of
                true ->
                OutWriterOld_N75858 = erlang:get({local, ?MODULE, 'N74716', args}),
            erlang:put({local, ?MODULE, 'N74716', args}, allbinary_java:rc_set(((((I - Start) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({This, '$class'})):number(This, Token), erlang:get({local, ?MODULE, 'N74716', args}))), allbinary_java:publish_array_update(OutWriterOld_N75858, erlang:get({local, ?MODULE, 'N74716', args}), {local, ?MODULE, 'N74716', args});
                false ->
                case (string:find(Token, "::") =/= nomatch) of
                true ->
                OutWriterOld_N75758 = erlang:get({local, ?MODULE, 'N74716', args}),
            erlang:put({local, ?MODULE, 'N74716', args}, allbinary_java:rc_set(((((I - Start) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({This, '$class'})):property(This, (erlang:get({Token, '$class'})):replace(Token, "::this.gdUtil.", "::")), erlang:get({local, ?MODULE, 'N74716', args}))), allbinary_java:publish_array_update(OutWriterOld_N75758, erlang:get({local, ?MODULE, 'N74716', args}), {local, ?MODULE, 'N74716', args});
                false ->
                OutWriterOld_N75678 = erlang:get({local, ?MODULE, 'N74716', args}),
            erlang:put({local, ?MODULE, 'N74716', args}, allbinary_java:rc_set(((((I - Start) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({This, '$class'})):text(This, Token), erlang:get({local, ?MODULE, 'N74716', args}))), allbinary_java:publish_array_update(OutWriterOld_N75678, erlang:get({local, ?MODULE, 'N74716', args}), {local, ?MODULE, 'N74716', args})
            end
            end
            end
            end
            end
        end, allbinary_java:seq(Start, array:size(Parameters) - 1)),
        case allbinary_java:instance_of(Function, 'GDExtensionExpression') of
            true ->
            Action = Function,
            GetterName = (erlang:get({Action, '$class'})):operatorGetter(Action),
            case (((not (GetterName =:= "")) andalso (array:size(erlang:get({local, ?MODULE, 'N74716', args})) > 2)) andalso (array:size(Parameters) >= (((Start + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                true ->
                Operator = array:get(Start, Parameters),
                Operand = (erlang:get({This, '$class'})):number(This, array:get((((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Parameters)),
                Target = (((array:size(erlang:get({Action, 'names_pGDExtensionExpression'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                allbinary_java:array_copy_into({local, ?MODULE, 'N74716', args}, erlang:get({local, ?MODULE, 'N74716', args}), 3, erlang:get({local, ?MODULE, 'N74716', args}), 1, (((Target - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                erlang:put({local, ?MODULE, 'N74716', value}, Operand),
                case (not ("=" =:= Operator)) of
                    true ->
                    Getter = (fun(Target_N76930) -> (erlang:get({Target_N76930, '$class'})):extensionNode(Target_N76930, GetterName, allbinary_java:handout({This, 'registry_pGDExtensionExpression_Frame'})) end)(erlang:get({This, game})),
                    begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N76990 = (erlang:get({Getter, '$class'})):processExtensionParams(Getter, allbinary_java:handout({local, ?MODULE, 'N74716', args}), array:new(array:size(erlang:get({local, ?MODULE, 'N74716', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N74716', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N74716', args})), {default, 0.0})), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N77007 -> allbinary_java:out_array_back({local, ?MODULE, 'N74716', args}, OutArray_N77007) end, OutArrayCall_N76990 end,
                    Previous = (fun(Target_N77129) -> (erlang:get({Target_N77129, '$class'})):doubleValue(Target_N77129) end)(((erlang:get({Getter, '$class'})):getReturnValue(Getter))),
                    begin
                        Switch_N77181 = Operator,
                        case lists:member(Switch_N77181, ["+"]) of true ->
                            erlang:put({local, ?MODULE, 'N74716', value}, (Previous + Operand)),
                            ok; false ->
                        case lists:member(Switch_N77181, ["-"]) of true ->
                            erlang:put({local, ?MODULE, 'N74716', value}, (Previous - Operand)),
                            ok; false ->
                        case lists:member(Switch_N77181, ["*"]) of true ->
                            erlang:put({local, ?MODULE, 'N74716', value}, (Previous * Operand)),
                            ok; false ->
                        case lists:member(Switch_N77181, ["/"]) of true ->
                            erlang:put({local, ?MODULE, 'N74716', value}, (Previous / Operand)),
                            ok; false ->
                        begin
                            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unsupported operator ", Operator])}) end end end end end
                    end;
                    false -> ok
                end,
                OutWriterOld_N77475 = erlang:get({local, ?MODULE, 'N74716', args}),
            erlang:put({local, ?MODULE, 'N74716', args}, allbinary_java:rc_set(Target, erlang:get({local, ?MODULE, 'N74716', value}), erlang:get({local, ?MODULE, 'N74716', args}))), allbinary_java:publish_array_update(OutWriterOld_N77475, erlang:get({local, ?MODULE, 'N74716', args}), {local, ?MODULE, 'N74716', args});
                false -> ok
            end;
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N77518 = (erlang:get({Function, '$class'})):processExtensionParams(Function, allbinary_java:handout({local, ?MODULE, 'N74716', args}), array:new(array:size(erlang:get({local, ?MODULE, 'N74716', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N74716', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N74716', args})), {default, 0.0})), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N77535 -> allbinary_java:out_array_back({local, ?MODULE, 'N74716', args}, OutArray_N77535) end, OutArrayCall_N77518 end,
        (erlang:get({Function, '$class'})):getReturnValue(Function)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N74716'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
dispatch(This, Argument1, Argument2) ->
    'GDInstructionOperands':dispatch(This, Argument1, Argument2).

% throws Exception
condition(This, Type, Inverted, Parameters) when (is_list(Type) orelse Type =:= undefined), is_boolean(Inverted), (is_tuple(Parameters) orelse Parameters =:= undefined) ->
        try
        case erlang:get({This, 'receiverDeleted_pGDExtensionExpression_Frame'}) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case lists:prefix("PlayingCard::PlayingCard::Check", Type) of
            true ->
            throw({'$return', (Inverted =/= (erlang:get({This, '$class'})):checkCard(This, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), Type, allbinary_java:to_string((fun(Target_N77899) -> (erlang:get({Target_N77899, '$class'})):getOrDefault(Target_N77899, array:get(1, Parameters), array:get(1, Parameters)) end)(erlang:get({This, arguments}))), array:get(2, Parameters)))});
            false -> ok
        end,
        case ("GlobalVolume" =:= Type) of
            true ->
            throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((fun(Target_N78041) -> (erlang:get({Target_N78041, '$class'})):masterVolume(Target_N78041) end)(erlang:get({This, game})), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))});
            false -> ok
        end,
        case (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" =:= Type) orelse ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" =:= Type)) of
            true ->
            throw({'$return', (Inverted =/= (fun(Target_N78187) -> (erlang:get({Target_N78187, '$class'})):justSwitched(Target_N78187, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), lists:suffix("BeenChecked", Type)) end)(erlang:get({This, state})))});
            false -> ok
        end,
        case ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" =:= Type) of
            true ->
            Button = (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)),
            throw({'$return', (Inverted =/= (((erlang:get({Button, '$class'})):isVisible(Button) andalso (fun(Target_N78400) -> (erlang:get({Target_N78400, '$class'})):hovered(Target_N78400, Button, (fun(Target_N78428) -> (erlang:get({Target_N78428, '$class'})):'MouseX'(Target_N78428) end)(erlang:get({This, util})), (fun(Target_N78447) -> (erlang:get({Target_N78447, '$class'})):'MouseY'(Target_N78447) end)(erlang:get({This, util}))) end)(erlang:get({This, state})))))});
            false -> ok
        end,
        case ("ObjectTimer" =:= Type) of
            true ->
            throw({'$return', (Inverted =/= (((erlang:get({This, '$class'})):timerSeconds(This, Parameters) > (erlang:get({This, '$class'})):number(This, array:get(2, Parameters)))))});
            false -> ok
        end,
        case ("CompareObjectTimer" =:= Type) of
            true ->
            throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({This, '$class'})):timerSeconds(This, Parameters), array:get(2, Parameters), (erlang:get({This, '$class'})):number(This, array:get(3, Parameters))))});
            false -> ok
        end,
        begin
            Switch_N78725 = Type,
            case lists:member(Switch_N78725, ["VarGlobal"]) of true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({This, '$class'})):numericVariable(This, erlang:get({This, game}), (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters))), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["NumberVariable", "BuiltinCommonInstructions::CompareNumbers"]) of true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({This, '$class'})):number(This, array:get(0, Parameters)), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["BehaviorActivated"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N79061) -> (erlang:get({Target_N79061, '$class'})):enabled(Target_N79061, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), allbinary_java:to_string((fun(Target_N79128) -> (erlang:get({Target_N79128, '$class'})):getOrDefault(Target_N79128, array:get(1, Parameters), array:get(1, Parameters)) end)(erlang:get({This, arguments})))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N78725, ["Speed", "Vitesse"]) of true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((fun(Target_N79249) -> (erlang:get({Target_N79249, '$class'})):speed(Target_N79249, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters))) end)(erlang:get({erlang:get({This, state}), eventForces})), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["MouseButtonPressed"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N79390) -> (erlang:get({Target_N79390, '$class'})):pointerDown(Target_N79390) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N78725, ["IsCursorOnObject"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N79442) -> (erlang:get({Target_N79442, '$class'})):hovered(Target_N79442, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), (fun(Target_N79492) -> (erlang:get({Target_N79492, '$class'})):'MouseX'(Target_N79492) end)(erlang:get({This, util})), (fun(Target_N79511) -> (erlang:get({Target_N79511, '$class'})):'MouseY'(Target_N79511) end)(erlang:get({This, util}))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N78725, ["CompareObjectText", "TextObject::String"]) of true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((fun(Target_N79595) -> (erlang:get({Target_N79595, '$class'})):compareTo(Target_N79595, (erlang:get({This, '$class'})):text(This, array:get(2, Parameters))) end)((fun(Target_N79602) -> (erlang:get({Target_N79602, '$class'})):'Text'(Target_N79602) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters)))), array:get(1, Parameters), 0))}); false ->
            case lists:member(Switch_N78725, ["VarObjet"]) of true ->
                erlang:put({local, ?MODULE, 'N77748', layer}, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters))),
                erlang:put({local, ?MODULE, 'N77748', path}, (erlang:get({This, '$class'})):indexedPath(This, array:get(1, Parameters))),
                Current = case (fun(Target_N79863) -> (erlang:get({Target_N79863, '$class'})):has(Target_N79863, allbinary_java:handout({erlang:get({local, ?MODULE, 'N77748', layer}), gdObject}), erlang:get({local, ?MODULE, 'N77748', path})) end)(erlang:get({This, variables})) of true -> (fun(Target_N79913) -> (erlang:get({Target_N79913, '$class'})):get(Target_N79913, allbinary_java:handout({erlang:get({local, ?MODULE, 'N77748', layer}), gdObject}), erlang:get({local, ?MODULE, 'N77748', path})) end)(erlang:get({This, variables})); false -> 0 end,
                NumericText = (fun(Target_N79994) -> (erlang:get({Target_N79994, '$class'})):trim(Target_N79994) end)(allbinary_java:to_string(Current)),
                Number = case (NumericText =:= "") of true -> 0; false -> 'Double':parseDouble(NumericText) end,
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare(Number, array:get(2, Parameters), (erlang:get({This, '$class'})):number(This, array:get(3, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["VariableChildExists2"]) of true ->
                case (fun(Target_N80235) -> (erlang:get({Target_N80235, '$class'})):containsKey(Target_N80235, array:get(0, Parameters)) end)(erlang:get({This, arguments})) of
                    true ->
                    throw({'$return', (Inverted =/= (fun(Target_N80293) -> (erlang:get({Target_N80293, '$class'})):has(Target_N80293, (fun(Target_N80313) -> (erlang:get({Target_N80313, '$class'})):get(Target_N80313, array:get(0, Parameters)) end)(erlang:get({This, arguments})), (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({This, variables})))});
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N78725, ["BooleanVariable"]) of true ->
                case (fun(Target_N80410) -> (erlang:get({Target_N80410, '$class'})):contains(Target_N80410, "[") end)(array:get(0, Parameters)) of
                    true ->
                    throw({'$return', (Inverted =/= (((erlang:get({true, '$class'})):equals(true, (fun(Target_N80493) -> (erlang:get({Target_N80493, '$class'})):get(Target_N80493, erlang:get({This, scene}), (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters))) end)(erlang:get({This, variables}))) =:= (erlang:get({This, '$class'})):truth(This, array:get(1, Parameters)))))});
                    false -> ok
                end,
                case (fun(Target_N80598) -> (erlang:get({Target_N80598, '$class'})):containsKey(Target_N80598, array:get(0, Parameters)) end)(erlang:get({This, arguments})) of
                    true ->
                    throw({'$return', (Inverted =/= (((erlang:get({This, '$class'})):truth(This, allbinary_java:to_string((fun(Target_N80692) -> (erlang:get({Target_N80692, '$class'})):get(Target_N80692, array:get(0, Parameters)) end)(erlang:get({This, arguments})))) =:= (erlang:get({This, '$class'})):truth(This, array:get(1, Parameters)))))});
                    false -> ok
                end,
                case (erlang:get({This, '$class'})):hasBehaviorField(This, array:get(0, Parameters)) of
                    true ->
                    throw({'$return', (Inverted =/= (((erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):behaviorField(This, array:get(0, Parameters))) =:= (erlang:get({This, '$class'})):truth(This, array:get(1, Parameters)))))});
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N78725, ["StringVariable"]) of true ->
                case ((fun(Target_N80951) -> (erlang:get({Target_N80951, '$class'})):containsKey(Target_N80951, array:get(0, Parameters)) end)(erlang:get({This, arguments})) orelse (erlang:get({This, '$class'})):hasBehaviorField(This, array:get(0, Parameters))) of
                    true ->
                    Source = case (fun(Target_N81046) -> (erlang:get({Target_N81046, '$class'})):containsKey(Target_N81046, array:get(0, Parameters)) end)(erlang:get({This, arguments})) of true -> (fun(Target_N81114) -> (erlang:get({Target_N81114, '$class'})):get(Target_N81114, array:get(0, Parameters)) end)(erlang:get({This, arguments})); false -> (erlang:get({This, '$class'})):behaviorField(This, array:get(0, Parameters)) end,
                    throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((fun(Target_N81201) -> (erlang:get({Target_N81201, '$class'})):compareTo(Target_N81201, (erlang:get({This, '$class'})):text(This, array:get(2, Parameters))) end)(allbinary_java:to_string(Source)), array:get(1, Parameters), 0))});
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N78725, ["CompareArgumentAsString"]) of true ->
                Argument = allbinary_java:to_string((fun(Target_N81350) -> (erlang:get({Target_N81350, '$class'})):getOrDefault(Target_N81350, (erlang:get({This, '$class'})):text(This, array:get(0, Parameters)), "") end)(erlang:get({This, arguments}))),
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({Argument, '$class'})):compareTo(Argument, (erlang:get({This, '$class'})):text(This, array:get(2, Parameters))), array:get(1, Parameters), 0))}); false ->
            case lists:member(Switch_N78725, ["TiledSpriteObject::Opacity"]) of true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare(erlang:get({erlang:get({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), opacity}), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["SceneVariableAsBoolean"]) of true ->
                throw({'$return', (Inverted =/= (((erlang:get({true, '$class'})):equals(true, (fun(Target_N81736) -> (erlang:get({Target_N81736, '$class'})):get(Target_N81736, erlang:get({This, scene}), array:get(0, Parameters)) end)(erlang:get({This, variables}))) =:= (erlang:get({This, '$class'})):truth(This, array:get(1, Parameters)))))}); false ->
            case lists:member(Switch_N78725, ["DepartScene"]) of true ->
                throw({'$return', (Inverted =/= erlang:get({erlang:get({This, state}), sceneStarted}))}); false ->
            case lists:member(Switch_N78725, ["KeyFromTextPressed"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N81904) -> (erlang:get({Target_N81904, '$class'})):held(Target_N81904, (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N78725, ["KeyFromTextReleased"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N81989) -> (erlang:get({Target_N81989, '$class'})):justReleased(Target_N81989, (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N78725, ["CollisionNP"]) of true ->
                throw({'$return', (Inverted =/= (erlang:get({This, '$class'})):collides(This, array:get(0, Parameters), array:get(1, Parameters)))}); false ->
            case lists:member(Switch_N78725, ["FlippableCapability::FlippableBehavior::FlippedY", "FlippedY"]) of true ->
                throw({'$return', (Inverted =/= ((erlang:get({erlang:get({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), scaleY}) < 0)))}); false ->
            case lists:member(Switch_N78725, ["FlippableCapability::FlippableBehavior::FlippedX", "FlippedX"]) of true ->
                throw({'$return', (Inverted =/= ((erlang:get({erlang:get({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), scaleX}) < 0)))}); false ->
            case lists:member(Switch_N78725, ["Distance"]) of true ->
                Dx = ((erlang:get({This, '$class'})):number(This, allbinary_java:string_concat([array:get(0, Parameters), ".CenterX()"])) - (erlang:get({This, '$class'})):number(This, allbinary_java:string_concat([array:get(1, Parameters), ".CenterX()"]))),
                Dy = ((erlang:get({This, '$class'})):number(This, allbinary_java:string_concat([array:get(0, Parameters), ".CenterY()"])) - (erlang:get({This, '$class'})):number(This, allbinary_java:string_concat([array:get(1, Parameters), ".CenterY()"]))),
                throw({'$return', (Inverted =/= ((allbinary_java:math_hypot(Dx, Dy) =< (erlang:get({This, '$class'})):number(This, array:get(2, Parameters)))))}); false ->
            case lists:member(Switch_N78725, ["ObjectVariableAsBoolean"]) of true ->
                Flag = (fun(Target_N82699) -> (erlang:get({Target_N82699, '$class'})):get(Target_N82699, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), array:get(1, Parameters)) end)(erlang:get({This, variables})),
                throw({'$return', (Inverted =/= (((erlang:get({true, '$class'})):equals(true, Flag) =:= (erlang:get({This, '$class'})):truth(This, array:get(2, Parameters)))))}); false ->
            case lists:member(Switch_N78725, ["PosX", "PosY"]) of true ->
                Position = (erlang:get({This, '$class'})):number(This, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([array:get(0, Parameters), "."]), string:slice(Type, 3)]), "()"])),
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare(Position, array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["BoundingBoxCenterX", "BoundingBoxLeft", "BoundingBoxRight", "BoundingBoxCenterY", "BoundingBoxTop", "BoundingBoxBottom"]) of true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare('GDInstructionOperands':property(allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), Type), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["PickedInstancesCount"]) of true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((fun(Target_N83383) -> (erlang:get({Target_N83383, '$class'})):size(Target_N83383) end)((erlang:get({This, '$class'})):layers(This, array:get(0, Parameters))), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))}); false ->
            case lists:member(Switch_N78725, ["PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N83502) -> (erlang:get({Target_N83502, '$class'})):moving(Target_N83502, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters))) end)(erlang:get({erlang:get({erlang:get({This, scene}), instructions}), platforms})))}); false ->
            case lists:member(Switch_N78725, ["PlatformBehavior::CanJump"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N83603) -> (erlang:get({Target_N83603, '$class'})):canJump(Target_N83603, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters))) end)(erlang:get({erlang:get({This, state}), platforms})))}); false ->
            case lists:member(Switch_N78725, ["PlatformBehavior::IsJumping"]) of true ->
                throw({'$return', (Inverted =/= (fun(Target_N83696) -> (erlang:get({Target_N83696, '$class'})):jumping(Target_N83696, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters))) end)(erlang:get({erlang:get({This, state}), platforms})))}); false ->
            case lists:member(Switch_N78725, ["GetArgumentAsBoolean"]) of true ->
                throw({'$return', (Inverted =/= (erlang:get({This, '$class'})):truth(This, allbinary_java:to_string((fun(Target_N83818) -> (erlang:get({Target_N83818, '$class'})):get(Target_N83818, 'GDInstructionOperands':unquote(array:get(0, Parameters))) end)(erlang:get({This, arguments})))))}); false ->
            begin
                ok end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end
        end,
        case (Type =:= "LayerVisible") of
            true ->
            erlang:put({local, ?MODULE, 'N77748', layer}, (erlang:get({This, '$class'})):target(This, "Object")),
            throw({'$return', (Inverted =/= (((fun(Target_N84002) -> (erlang:get({Target_N84002, '$class'})):isVisible(Target_N84002) end)(erlang:get({local, ?MODULE, 'N77748', layer})) andalso (fun(Target_N84018) -> (erlang:get({Target_N84018, '$class'})):equals(Target_N84018, (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N77748', layer}), gdObject}), gdLayerName})))))});
            false -> ok
        end,
        case (Type =:= "Visible") of
            true ->
            throw({'$return', (Inverted =/= (fun(Target_N84136) -> (erlang:get({Target_N84136, '$class'})):isVisible(Target_N84136) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))))});
            false -> ok
        end,
        case ((Type =:= "SourisX") orelse (Type =:= "SourisY")) of
            true ->
            erlang:put({local, ?MODULE, 'N77748', layer}, (erlang:get({This, '$class'})):text(This, array:get(3, Parameters))),
            Coordinate = case (Type =:= "SourisX") of true -> ((fun(Target_N84404) -> (erlang:get({Target_N84404, '$class'})):'MouseX'(Target_N84404) end)(erlang:get({This, util})) + (fun(Target_N84423) -> (erlang:get({Target_N84423, '$class'})):cameraLeft(Target_N84423, erlang:get({local, ?MODULE, 'N77748', layer})) end)(erlang:get({This, state}))); false -> ((fun(Target_N84350) -> (erlang:get({Target_N84350, '$class'})):'MouseY'(Target_N84350) end)(erlang:get({This, util})) + (fun(Target_N84369) -> (erlang:get({Target_N84369, '$class'})):cameraTop(Target_N84369, erlang:get({local, ?MODULE, 'N77748', layer})) end)(erlang:get({This, state}))) end,
            throw({'$return', (Inverted =/= 'GDInstructionOperands':compare(Coordinate, array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))});
            false -> ok
        end,
        case (Type =:= "SourisBouton") of
            true ->
            throw({'$return', (Inverted =/= erlang:get({erlang:get({This, state}), touchStarted}))});
            false -> ok
        end,
        case (Type =:= "Egal") of
            true ->
            throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({This, '$class'})):number(This, array:get(0, Parameters)), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))});
            false -> ok
        end,
        Property = allbinary_java:last_index_of(Type, "::Property"),
        case (Property > 0) of
            true ->
            Name = (erlang:get({This, '$class'})):propertyPath(This, allbinary_java:to_string((fun(Target_N84901) -> (erlang:get({Target_N84901, '$class'})):get(Target_N84901, array:get(1, Parameters)) end)(erlang:get({This, arguments}))), string:slice(Type, (((Property + 10) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            Value = (fun(Target_N85013) -> (erlang:get({Target_N85013, '$class'})):get(Target_N85013, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), Name) end)(erlang:get({This, variables})),
            case (array:size(Parameters) =:= 2) of
                true ->
                throw({'$return', (Inverted =/= (erlang:get({true, '$class'})):equals(true, Value))});
                false -> ok
            end,
            case allbinary_java:instance_of(Value, 'String') of
                true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({(Value), '$class'})):compareTo((Value), (erlang:get({This, '$class'})):text(This, array:get(3, Parameters))), array:get(2, Parameters), 0))});
                false -> ok
            end,
            throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({(Value), '$class'})):doubleValue((Value)), array:get(2, Parameters), (erlang:get({This, '$class'})):number(This, array:get(3, Parameters))))});
            false -> ok
        end,
        case lists:prefix(allbinary_java:string_concat([erlang:get({This, extension}), "::"]), Type) of
            true ->
            throw({'$return', (Inverted =/= (erlang:get({true, '$class'})):equals(true, (erlang:get({This, '$class'})):dispatch(This, Type, Parameters)))});
            false -> ok
        end,
        case ("VarScene" =:= Type) of
            true ->
            case (fun(Target_N85612) -> (erlang:get({Target_N85612, '$class'})):endsWith(Target_N85612, "]") end)(array:get(0, Parameters)) of
                true ->
                throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({This, '$class'})):number(This, array:get(0, Parameters)), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N77748', path}, (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters))),
            Left = case (fun(Target_N85848) -> (erlang:get({Target_N85848, '$class'})):has(Target_N85848, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N77748', path})) end)(erlang:get({This, variables})) of true -> (fun(Target_N85893) -> (erlang:get({Target_N85893, '$class'})):get(Target_N85893, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N77748', path})) end)(erlang:get({This, variables})); false -> 0 end,
            throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((erlang:get({(Left), '$class'})):doubleValue((Left)), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))});
            false -> ok
        end,
        case ("Angle" =:= Type) of
            true ->
            erlang:put({local, ?MODULE, 'N77748', layer}, (fun(Target_N86120) -> (erlang:get({Target_N86120, '$class'})):get(Target_N86120, array:get(0, Parameters)) end)(erlang:get({This, arguments}))),
            throw({'$return', (Inverted =/= 'GDInstructionOperands':compare((fun(Target_N86215) -> (erlang:get({Target_N86215, '$class'})):'Angle'(Target_N86215) end)(erlang:get({erlang:get({local, ?MODULE, 'N77748', layer}), gdObject})), array:get(1, Parameters), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))});
            false -> ok
        end,
        Instruction = 'GDInstruction':new(erlang:get({This, scene}), erlang:get({This, game}), array:new(0, {default, undefined}), Type, Inverted, Parameters),
        (fun(Target_N86413) -> (erlang:get({Target_N86413, '$class'})):putAll(Target_N86413, allbinary_java:handout({This, arguments})) end)(erlang:get({Instruction, arguments})),
        (erlang:get({Instruction, '$class'})):execute(Instruction)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
condition(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':condition(This, Argument1, Argument2, Argument3).

truth(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ((string:equal("true", Value, true) orelse string:equal("yes", Value, true)) orelse ("1" =:= Value));
truth(This, Argument1) ->
    'GDInstructionOperands':truth(This, Argument1).

overlap(This, A, B) ->
        (((((A =/= B) andalso ((fun(Target_N86765) -> (erlang:get({Target_N86765, '$class'})):'X'(Target_N86765) end)(erlang:get({A, gdObject})) < (fun(Target_N86789) -> (erlang:get({Target_N86789, '$class'})):'X2'(Target_N86789) end)(erlang:get({B, gdObject})))) andalso ((fun(Target_N86819) -> (erlang:get({Target_N86819, '$class'})):'X2'(Target_N86819) end)(erlang:get({A, gdObject})) > (fun(Target_N86843) -> (erlang:get({Target_N86843, '$class'})):'X'(Target_N86843) end)(erlang:get({B, gdObject})))) andalso ((fun(Target_N86873) -> (erlang:get({Target_N86873, '$class'})):'Y'(Target_N86873) end)(erlang:get({A, gdObject})) < (fun(Target_N86897) -> (erlang:get({Target_N86897, '$class'})):'Y2'(Target_N86897) end)(erlang:get({B, gdObject})))) andalso ((fun(Target_N86927) -> (erlang:get({Target_N86927, '$class'})):'Y2'(Target_N86927) end)(erlang:get({A, gdObject})) > (fun(Target_N86951) -> (erlang:get({Target_N86951, '$class'})):'Y'(Target_N86951) end)(erlang:get({B, gdObject})))).

collides(This, First, Second) when (is_list(First) orelse First =:= undefined), (is_list(Second) orelse Second =:= undefined) ->
        try
        case (not (fun(Target_N87062) -> (erlang:get({Target_N87062, '$class'})):containsKey(Target_N87062, First) end)(erlang:get({This, arguments}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        A = (erlang:get({This, '$class'})):target(This, First),
        lists:foreach(fun(B) ->
            case (erlang:get({This, '$class'})):overlap(This, A, B) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list((erlang:get({This, '$class'})):layers(This, Second))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
collides(This, Argument1, Argument2) ->
    'GDInstructionOperands':collides(This, Argument1, Argument2).

separate(This, A, B) ->
        try
        case (not (erlang:get({This, '$class'})):overlap(This, A, B)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Left = ((fun(Target_N87433) -> (erlang:get({Target_N87433, '$class'})):'X'(Target_N87433) end)(erlang:get({B, gdObject})) - (fun(Target_N87457) -> (erlang:get({Target_N87457, '$class'})):'X2'(Target_N87457) end)(erlang:get({A, gdObject}))),
        Right = ((fun(Target_N87516) -> (erlang:get({Target_N87516, '$class'})):'X2'(Target_N87516) end)(erlang:get({B, gdObject})) - (fun(Target_N87540) -> (erlang:get({Target_N87540, '$class'})):'X'(Target_N87540) end)(erlang:get({A, gdObject}))),
        Top = ((fun(Target_N87599) -> (erlang:get({Target_N87599, '$class'})):'Y'(Target_N87599) end)(erlang:get({B, gdObject})) - (fun(Target_N87623) -> (erlang:get({Target_N87623, '$class'})):'Y2'(Target_N87623) end)(erlang:get({A, gdObject}))),
        Bottom = ((fun(Target_N87682) -> (erlang:get({Target_N87682, '$class'})):'Y2'(Target_N87682) end)(erlang:get({B, gdObject})) - (fun(Target_N87706) -> (erlang:get({Target_N87706, '$class'})):'Y'(Target_N87706) end)(erlang:get({A, gdObject}))),
        Dx = case (erlang:abs(Left) < erlang:abs(Right)) of true -> Left; false -> Right end,
        Dy = case (erlang:abs(Top) < erlang:abs(Bottom)) of true -> Top; false -> Bottom end,
        Horizontal = (erlang:abs(Dx) < erlang:abs(Dy)),
        (erlang:get({A, '$class'})):setPosition(A, ((fun(Target_N88074) -> (erlang:get({Target_N88074, '$class'})):'X'(Target_N88074) end)(erlang:get({A, gdObject})) + (case Horizontal of true -> Dx; false -> 0 end)), ((fun(Target_N88131) -> (erlang:get({Target_N88131, '$class'})):'Y'(Target_N88131) end)(erlang:get({A, gdObject})) + (case Horizontal of true -> 0; false -> Dy end)), (erlang:get({A, '$class'})):getZP(A)),
        (erlang:get({A, '$class'})):updateGDObject(A, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

target(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        Value = (fun(Target_N88324) -> (erlang:get({Target_N88324, '$class'})):get(Target_N88324, Name) end)(erlang:get({This, arguments})),
        case (not allbinary_java:instance_of(Value, 'GDGameLayer')) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Missing object ", Name])});
            false -> ok
        end,
        Value;
target(This, Argument1) ->
    'GDInstructionOperands':target(This, Argument1).

propertyPath(This, Behavior, Property) when (is_list(Behavior) orelse Behavior =:= undefined), (is_list(Property) orelse Property =:= undefined) ->
        allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", Behavior]), "."]), Property]);
propertyPath(This, Argument1, Argument2) ->
    'GDInstructionOperands':propertyPath(This, Argument1, Argument2).

% throws Exception
defaultValue(This, Key, Type, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Type) orelse Type =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        Path = (erlang:get({This, '$class'})):propertyPath(This, allbinary_java:to_string((fun(Target_N88920) -> (erlang:get({Target_N88920, '$class'})):get(Target_N88920, "Behavior") end)(erlang:get({This, arguments}))), Key),
        Owner = (erlang:get({This, '$class'})):target(This, "Object"),
        case (not (fun(Target_N89033) -> (erlang:get({Target_N89033, '$class'})):has(Target_N89033, allbinary_java:handout({Owner, gdObject}), Path) end)(erlang:get({This, variables}))) of
            true ->
            erlang:put({local, ?MODULE, 'N88865', initial}, undefined),
            case (Type =:= "Number") of
                true ->
                allbinary_java:took({local, ?MODULE, 'N88865', initial}, case (erlang:get({Value, '$class'})):isEmpty(Value) of true -> 0.0; false -> 'Double':parseDouble((erlang:get({Value, '$class'})):replace(Value, $,, $.)) end);
                false ->
                case (Type =:= "Boolean") of
                true ->
                allbinary_java:took({local, ?MODULE, 'N88865', initial}, 'Boolean':valueOf(Value));
                false ->
                allbinary_java:took({local, ?MODULE, 'N88865', initial}, Value)
            end
            end,
            (fun(Target_N89357) -> (erlang:get({Target_N89357, '$class'})):set(Target_N89357, allbinary_java:handout({Owner, gdObject}), Path, allbinary_java:handout({local, ?MODULE, 'N88865', initial})) end)(erlang:get({This, variables}));
            false -> ok
        end;
defaultValue(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':defaultValue(This, Argument1, Argument2, Argument3).

fieldPath(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        (erlang:get({This, '$class'})):propertyPath(This, allbinary_java:to_string((fun(Target_N89558) -> (erlang:get({Target_N89558, '$class'})):get(Target_N89558, "Behavior") end)(erlang:get({This, arguments}))), Key);
fieldPath(This, Argument1) ->
    'GDInstructionOperands':fieldPath(This, Argument1).

% throws Exception
hasBehaviorField(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        (((fun(Target_N89665) -> (erlang:get({Target_N89665, '$class'})):containsKey(Target_N89665, "Behavior") end)(erlang:get({This, arguments})) andalso allbinary_java:instance_of((fun(Target_N89694) -> (erlang:get({Target_N89694, '$class'})):get(Target_N89694, "Object") end)(erlang:get({This, arguments})), 'GDGameLayer')) andalso (fun(Target_N89730) -> (erlang:get({Target_N89730, '$class'})):has(Target_N89730, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, "Object"), gdObject}), (erlang:get({This, '$class'})):fieldPath(This, Key)) end)(erlang:get({This, variables})));
hasBehaviorField(This, Argument1) ->
    'GDInstructionOperands':hasBehaviorField(This, Argument1).

% throws Exception
behaviorField(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        (fun(Target_N89869) -> (erlang:get({Target_N89869, '$class'})):get(Target_N89869, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, "Object"), gdObject}), (erlang:get({This, '$class'})):fieldPath(This, Key)) end)(erlang:get({This, variables}));
behaviorField(This, Argument1) ->
    'GDInstructionOperands':behaviorField(This, Argument1).

% throws Exception
text(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        Expression = (erlang:get({Value, '$class'})):trim(Value),
        case ((not (fun(Target_N90069) -> (erlang:get({Target_N90069, '$class'})):containsKey(Target_N90069, Expression) end)(erlang:get({This, arguments}))) andalso (erlang:get({This, '$class'})):hasBehaviorField(This, Expression)) of
            true ->
            Field = (erlang:get({This, '$class'})):behaviorField(This, Expression),
            case allbinary_java:instance_of(Field, 'String') of
                true ->
                throw({'$return', Field});
                false -> ok
            end;
            false -> ok
        end,
        Dot = allbinary_java:index_of(Expression, $.),
        Separator = allbinary_java:index_of(Expression, "::"),
        case (((((((Dot > 0) andalso (Separator > Dot)) andalso lists:suffix("()", Expression)) andalso (allbinary_java:index_of(Expression, $() =:= (((string:length(Expression) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso allbinary_java:instance_of((fun(Target_N90495) -> (erlang:get({Target_N90495, '$class'})):get(Target_N90495, string:slice(Expression, 0, (Dot) - (0))) end)(erlang:get({This, arguments})), 'GDGameLayer')) andalso (allbinary_java:index_of(Expression, $\s) < 0)) andalso (allbinary_java:index_of(Expression, $+) < 0)) of
            true ->
            throw({'$return', allbinary_java:to_string((erlang:get({This, '$class'})):property(This, (erlang:get({Expression, '$class'})):replace(Expression, "::this.gdUtil.", "::")))});
            false -> ok
        end,
        'GDInstructionOperands':text(This, Value)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
text(This, Argument1) ->
    'GDInstructionOperands':text(This, Argument1).

% throws Exception
property(This, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        try
        Dot = allbinary_java:index_of(Expression, $.),
        Marker = allbinary_java:index_of(Expression, "::"),
        Name = string:slice(Expression, (((Dot + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Marker) - ((((Dot + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        Behavior = allbinary_java:to_string((fun(Target_N91013) -> (erlang:get({Target_N91013, '$class'})):getOrDefault(Target_N91013, Name, Name) end)(erlang:get({This, arguments}))),
        Owner = (erlang:get({This, '$class'})):target(This, string:slice(Expression, 0, (Dot) - (0))),
        Member = string:slice(Expression, (((Marker + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Expression) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((Marker + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        case (("PlayingCard" =:= Behavior) orelse ((("Behavior" =:= Name) andalso ("PlayingCard" =:= erlang:get({This, behaviorType}))))) of
            true ->
            case ((("Value" =:= Member) orelse ("SuiteId" =:= Member)) orelse ("Id" =:= Member)) of
                true ->
                throw({'$return', 'GDInstructionOperands':cardNumber((erlang:get({This, '$class'})):cardId(This, Owner, Behavior), Member)});
                false -> ok
            end;
            false -> ok
        end,
        case (Member =:= "MaxSpeed") of
            true ->
            throw({'$return', (fun(Target_N91525) -> (erlang:get({Target_N91525, '$class'})):maximumSpeed(Target_N91525, Owner) end)(erlang:get({erlang:get({This, state}), platforms}))});
            false -> ok
        end,
        case lists:prefix("Property", Member) of
            true ->
            throw({'$return', (fun(Target_N91601) -> (erlang:get({Target_N91601, '$class'})):get(Target_N91601, allbinary_java:handout({Owner, gdObject}), (erlang:get({This, '$class'})):propertyPath(This, Behavior, string:slice(Member, 8))) end)(erlang:get({This, variables}))});
            false -> ok
        end,
        Type = case (("Behavior" =:= Name) andalso (not (erlang:get({This, behaviorType}) =:= ""))) of true -> erlang:get({This, behaviorType}); false -> Behavior end,
        Node = (fun(Target_N91815) -> (erlang:get({Target_N91815, '$class'})):extensionNode(Target_N91815, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, extension}), "__"]), Type]), "__"]), Member]), "GDNode"]), allbinary_java:handout({This, 'registry_pGDExtensionExpression_Frame'})) end)(erlang:get({This, game})),
        (erlang:get({Node, '$class'})):processExtensionParams(Node, array:from_list([allbinary_java:rc_slot(This), allbinary_java:rc_slot(Owner), allbinary_java:rc_slot(Behavior)]), array:new(3, {default, 0}), array:new(3, {default, 0}), array:new(3, {default, 0.0})),
        (erlang:get({Node, '$class'})):getReturnValue(Node)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
property(This, Argument1) ->
    'GDInstructionOperands':property(This, Argument1).

% throws Exception
number(This, Source) when (is_list(Source) orelse Source =:= undefined) ->
        try
        Expression = (fun(Target_N92158) -> (erlang:get({Target_N92158, '$class'})):replace(Target_N92158, "this.gdUtil.", "") end)((fun(Target_N92165) -> (erlang:get({Target_N92165, '$class'})):replace(Target_N92165, "::this.gdUtil.", "::") end)(string:trim(Source))),
        case lists:prefix("PlayingCard::", Expression) of
            true ->
            throw({'$return', 'GDInstructionOperands':number(This, Expression)});
            false -> ok
        end,
        case ((erlang:get({This, '$class'})):hasBehaviorField(This, Expression) andalso allbinary_java:instance_of((erlang:get({This, '$class'})):behaviorField(This, Expression), 'Number')) of
            true ->
            throw({'$return', (fun(Target_N92360) -> (erlang:get({Target_N92360, '$class'})):doubleValue(Target_N92360) end)(((erlang:get({This, '$class'})):behaviorField(This, Expression)))});
            false -> ok
        end,
        case lists:prefix("Inventories[", Expression) of
            true ->
            throw({'$return', 'GDInstructionOperands':number(This, (erlang:get({This, '$class'})):structurePath(This, Expression))});
            false -> ok
        end,
        case (lists:prefix("round(", Expression) andalso lists:suffix(")", Expression)) of
            true ->
            throw({'$return', erlang:round((erlang:get({This, '$class'})):number(This, string:slice(Expression, 6, ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (6))))});
            false -> ok
        end,
        case (lists:prefix("RandomFloatInRange(", Expression) andalso lists:suffix(")", Expression)) of
            true ->
            erlang:put({local, ?MODULE, 'N92132', args}, string:slice(Expression, 19, ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (19))),
            erlang:put({local, ?MODULE, 'N92132', split}, 'GDInstructionOperands':operator(allbinary_java:handout({local, ?MODULE, 'N92132', args}), ",")),
            throw({'$return', (fun(Target_N92836) -> (erlang:get({Target_N92836, '$class'})):'RandomFloatInRange'(Target_N92836, (erlang:get({This, '$class'})):number(This, (fun(Target_N92868) -> (erlang:get({Target_N92868, '$class'})):substring(Target_N92868, 0, erlang:get({local, ?MODULE, 'N92132', split})) end)(erlang:get({local, ?MODULE, 'N92132', args}))), (erlang:get({This, '$class'})):number(This, (fun(Target_N92913) -> (erlang:get({Target_N92913, '$class'})):substring(Target_N92913, (((erlang:get({local, ?MODULE, 'N92132', split}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({local, ?MODULE, 'N92132', args})))) end)(erlang:get({This, util}))});
            false -> ok
        end,
        case (lists:prefix("max(", Expression) andalso lists:suffix(")", Expression)) of
            true ->
            erlang:put({local, ?MODULE, 'N92132', args}, string:slice(Expression, 4, ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (4))),
            erlang:put({local, ?MODULE, 'N92132', split}, 'GDInstructionOperands':operator(allbinary_java:handout({local, ?MODULE, 'N92132', args}), ",")),
            throw({'$return', erlang:max((erlang:get({This, '$class'})):number(This, (fun(Target_N93191) -> (erlang:get({Target_N93191, '$class'})):substring(Target_N93191, 0, erlang:get({local, ?MODULE, 'N92132', split})) end)(erlang:get({local, ?MODULE, 'N92132', args}))), (erlang:get({This, '$class'})):number(This, (fun(Target_N93236) -> (erlang:get({Target_N93236, '$class'})):substring(Target_N93236, (((erlang:get({local, ?MODULE, 'N92132', split}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({local, ?MODULE, 'N92132', args}))))});
            false -> ok
        end,
        Dot = allbinary_java:index_of(Expression, $.),
        case (((((((((Dot > 0) andalso (allbinary_java:index_of(Expression, "::") > Dot)) andalso allbinary_java:instance_of((fun(Target_N93429) -> (erlang:get({Target_N93429, '$class'})):get(Target_N93429, string:slice(Expression, 0, (Dot) - (0))) end)(erlang:get({This, arguments})), 'GDGameLayer')) andalso lists:suffix("()", Expression)) andalso (allbinary_java:index_of(Expression, $() =:= (((string:length(Expression) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (allbinary_java:index_of(Expression, $*) < 0)) andalso (allbinary_java:index_of(Expression, $/) < 0)) andalso (allbinary_java:index_of(Expression, $+) < 0)) andalso (allbinary_java:index_of(Expression, $-) < 0)) of
            true ->
            throw({'$return', (fun(Target_N93710) -> (erlang:get({Target_N93710, '$class'})):doubleValue(Target_N93710) end)(((erlang:get({This, '$class'})):property(This, Expression)))});
            false -> ok
        end,
        'GDInstructionOperands':number(This, Expression)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
number(This, Argument1) ->
    'GDInstructionOperands':number(This, Argument1).

paintColor(This, Drawing, Color, Alpha) when (is_list(Color) orelse Color =:= undefined), is_integer(Alpha) ->
        First = allbinary_java:index_of(Color, $;),
        Last = allbinary_java:last_index_of(Color, $;),
        Rgb = ((('Integer':parseInt(string:slice(Color, 0, (First) - (0))) * 65536) + ('Integer':parseInt(string:slice(Color, ((allbinary_java:string_concat([First, 1]) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Last) - (((allbinary_java:string_concat([First, 1]) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) * 256)) + 'Integer':parseInt(string:slice(Color, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        (erlang:get({Drawing, '$class'})):addFillColor(Drawing, (fun(Target_N94206) -> (erlang:get({Target_N94206, '$class'})):createInstanceA(Target_N94206, (((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Rgb) end)('BasicColorFactory':getInstance()));
paintColor(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':paintColor(This, Argument1, Argument2, Argument3).

% throws Exception
draw(This, Kind, Args) when (is_list(Kind) orelse Kind =:= undefined), (is_tuple(Args) orelse Args =:= undefined) ->
        try
        Drawing = allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Args)), primitiveDrawing}),
        begin
            Switch_N94441 = Kind,
            case lists:member(Switch_N94441, ["FillOpacity"]) of true ->
                erlang:put({This, 'opacity_pGDExtensionExpression_Frame'}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Args)))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N94441, ["OutlineOpacity"]) of true ->
                erlang:put({This, 'outlineOpacity_pGDExtensionExpression_Frame'}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Args)))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N94441, ["OutlineSize"]) of true ->
                erlang:put({This, 'outlineWidth_pGDExtensionExpression_Frame'}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Args)))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N94441, ["FillColor"]) of true ->
                allbinary_java:rput({This, 'fillColor_pGDExtensionExpression_Frame'}, (erlang:get({This, '$class'})):color(This, array:get(1, Args))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N94441, ["OutlineColor"]) of true ->
                allbinary_java:rput({This, 'outlineColor_pGDExtensionExpression_Frame'}, (erlang:get({This, '$class'})):color(This, array:get(1, Args))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N94441, ["Rectangle"]) of true ->
                X = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(1, Args))),
                Y = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Args))),
                Right = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(3, Args))),
                Bottom = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(4, Args))),
                Border = erlang:get({This, 'outlineWidth_pGDExtensionExpression_Frame'}),
                case (Border > 0) of
                    true ->
                    (erlang:get({This, '$class'})):paintColor(This, Drawing, erlang:get({This, 'outlineColor_pGDExtensionExpression_Frame'}), erlang:get({This, 'outlineOpacity_pGDExtensionExpression_Frame'})),
                    (erlang:get({Drawing, '$class'})):addFillRectangle(Drawing, X, Y, Right, Bottom);
                    false -> ok
                end,
                (erlang:get({This, '$class'})):paintColor(This, Drawing, erlang:get({This, 'fillColor_pGDExtensionExpression_Frame'}), erlang:get({This, 'opacity_pGDExtensionExpression_Frame'})),
                (erlang:get({Drawing, '$class'})):addFillRectangle(Drawing, (((X + Border) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + Border) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Right - Border) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Bottom - Border) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N94441, ["Circle"]) of true ->
                Cx = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(1, Args))),
                Cy = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Args))),
                Radius = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(3, Args))),
                (erlang:get({This, '$class'})):paintColor(This, Drawing, erlang:get({This, 'fillColor_pGDExtensionExpression_Frame'}), erlang:get({This, 'opacity_pGDExtensionExpression_Frame'})),
                lists:foreach(fun(Row) ->
                    Chord = trunc(math:sqrt(((float(Radius) * float(Radius)) - (float(Row) * float(Row))))),
                    (erlang:get({Drawing, '$class'})):addFillRectangle(Drawing, (((Cx - Chord) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Cy + Row) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Cx + Chord) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Cy + Row) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                end, allbinary_java:seq((((-Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Radius)),
                throw({'$return', ok}); false ->
            begin
                erlang:error({'UnsupportedOperationException', allbinary_java:string_concat(["Primitive drawing ", Kind])}) end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
draw(This, Argument1, Argument2) ->
    'GDInstructionOperands':draw(This, Argument1, Argument2).

% throws Exception
color(This, Arg) when (is_list(Arg) orelse Arg =:= undefined) ->
        case (string:find(Arg, "::") =/= nomatch) of true -> allbinary_java:to_string((erlang:get({This, '$class'})):property(This, (erlang:get({Arg, '$class'})):replace(Arg, "::this.gdUtil.", "::"))); false -> (erlang:get({This, '$class'})):text(This, Arg) end;
color(This, Argument1) ->
    'GDInstructionOperands':color(This, Argument1).

% throws Exception
action(This, Type, Inverted, Parameters) when (is_list(Type) orelse Type =:= undefined), is_boolean(Inverted), (is_tuple(Parameters) orelse Parameters =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N96352'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N96352'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N96352', actionArgs}, {local, ?MODULE, 'N96352', prefix}, {local, ?MODULE, 'N96352', operands}, {local, ?MODULE, 'N96352', path}, {local, ?MODULE, 'N96352', prefix}, {local, ?MODULE, 'N96352', behavior}, {local, ?MODULE, 'N96352', path}, {local, ?MODULE, 'N96352', behavior}, {local, ?MODULE, 'N96352', path}, {local, ?MODULE, 'N96352', objects}]] end,
        try
        try
        case erlang:get({This, 'receiverDeleted_pGDExtensionExpression_Frame'}) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        begin
            Switch_N96385 = Type,
            case lists:member(Switch_N96385, ["PlayingCard::PlayingCard::SetCardId"]) of true ->
                (erlang:get({This, '$class'})):setCardId(This, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), allbinary_java:to_string((fun(Target_N96474) -> (erlang:get({Target_N96474, '$class'})):getOrDefault(Target_N96474, array:get(1, Parameters), array:get(1, Parameters)) end)(erlang:get({This, arguments}))), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["Tween::TweenBehavior::AddObjectWidthTween2", "Tween::TweenBehavior::AddObjectHeightTween2"]) of true ->
                (fun(Target_N96598) -> (erlang:get({Target_N96598, '$class'})):startSize(Target_N96598, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):text(This, array:get(2, Parameters)), lists:suffix("WidthTween2", Type), (erlang:get({This, '$class'})):number(This, array:get(3, Parameters)), (erlang:get({This, '$class'})):text(This, array:get(4, Parameters)), (fun(Target_N96769) -> (erlang:get({Target_N96769, '$class'})):sceneTime(Target_N96769) end)(erlang:get({This, state})), allbinary_java:d2l(((1000.0 * (erlang:get({This, '$class'})):number(This, array:get(5, Parameters))))), (erlang:get({This, '$class'})):truth(This, array:get(6, Parameters))) end)(erlang:get({erlang:get({This, state}), tweens})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TextObject::ChangeColor"]) of true ->
                allbinary_java:rput({(fun(Target_N96905) -> (erlang:get({Target_N96905, '$class'})):textStyle(Target_N96905) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))), color}, 'GDRichText':rgb((erlang:get({This, '$class'})):text(This, array:get(1, Parameters)))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TextObject::ShowShadow"]) of true ->
                erlang:put({(fun(Target_N97028) -> (erlang:get({Target_N97028, '$class'})):textStyle(Target_N97028) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))), shadow}, (("yes" =:= array:get(1, Parameters)) orelse (string:lowercase(array:get(1, Parameters)) =:= "true"))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TextObject::SetOutline"]) of true ->
                Outline = (fun(Target_N97177) -> (erlang:get({Target_N97177, '$class'})):textStyle(Target_N97177) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))),
                allbinary_java:rput({Outline, outline}, 'GDRichText':rgb((erlang:get({This, '$class'})):text(This, array:get(1, Parameters)))),
                allbinary_java:rput({Outline, outlineWidth}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Parameters)))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TextObject::SetShadow"]) of true ->
                Shadow = (fun(Target_N97405) -> (erlang:get({Target_N97405, '$class'})):textStyle(Target_N97405) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))),
                allbinary_java:took({Shadow, shadowColor}, 'GDRichText':rgb((erlang:get({This, '$class'})):text(This, array:get(1, Parameters)))),
                allbinary_java:rput({Shadow, distance}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(3, Parameters)))),
                allbinary_java:rput({Shadow, direction}, (erlang:get({This, '$class'})):number(This, array:get(4, Parameters))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TextObject::Text::SetFontSize"]) of true ->
                allbinary_java:rput({(fun(Target_N97684) -> (erlang:get({Target_N97684, '$class'})):textStyle(Target_N97684) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))), size}, erlang:max(1, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Parameters))))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TextObject::String"]) of true ->
                Label = (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)),
                Content = (erlang:get({This, '$class'})):text(This, array:get(2, Parameters)),
                (erlang:get({Label, '$class'})):setText(Label, case ("+" =:= array:get(1, Parameters)) of true -> allbinary_java:string_concat([(erlang:get({Label, '$class'})):'Text'(Label), Content]); false -> Content end),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TiledSpriteObject::Opacity", "SetX", "SetY"]) of true ->
                EventAction = case (Type =:= "SetX") of true -> "MettreX"; false -> case (Type =:= "SetY") of true -> "MettreY"; false -> case (Type =:= "TiledSpriteObject::Opacity") of true -> "Opacity"; false -> Type end end end,
                allbinary_java:took({local, ?MODULE, 'N96352', actionArgs}, 'Arrays':copyOf(Parameters, array:size(Parameters))),
                case ((Type =:= "SetX") orelse (Type =:= "SetY")) of
                    true ->
                    OutWriterOld_N98352 = erlang:get({local, ?MODULE, 'N96352', actionArgs}),
            erlang:put({local, ?MODULE, 'N96352', actionArgs}, allbinary_java:rc_set(2, allbinary_java:to_string((erlang:get({This, '$class'})):number(This, array:get(2, Parameters))), erlang:get({local, ?MODULE, 'N96352', actionArgs}))), allbinary_java:publish_array_update(OutWriterOld_N98352, erlang:get({local, ?MODULE, 'N96352', actionArgs}), {local, ?MODULE, 'N96352', actionArgs});
                    false -> ok
                end,
                Action = 'GDInstruction':new(erlang:get({This, scene}), erlang:get({This, game}), array:new(0, {default, undefined}), EventAction, false, allbinary_java:handout({local, ?MODULE, 'N96352', actionArgs})),
                (fun(Target_N98543) -> (erlang:get({Target_N98543, '$class'})):putAll(Target_N98543, allbinary_java:handout({This, arguments})) end)(erlang:get({Action, arguments})),
                (erlang:get({Action, '$class'})):execute(Action),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["RotateTowardAngle"]) of true ->
                Turning = (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)),
                Difference = allbinary_java:math_IEEEremainder(((erlang:get({This, '$class'})):number(This, array:get(1, Parameters)) - (fun(Target_N98754) -> (erlang:get({Target_N98754, '$class'})):'Angle'(Target_N98754) end)(erlang:get({Turning, gdObject}))), 360.0),
                SpeedLimit = erlang:abs((erlang:get({This, '$class'})):number(This, array:get(2, Parameters))),
                MaxTurn = case (SpeedLimit == 0.0) of true -> 180; false -> (SpeedLimit * (fun(Target_N98926) -> (erlang:get({Target_N98926, '$class'})):'TimeDelta'(Target_N98926) end)(erlang:get({This, util}))) end,
                (fun(Target_N98966) -> (erlang:get({Target_N98966, '$class'})):rotate(Target_N98966, Turning, erlang:max((-MaxTurn), erlang:min(MaxTurn, Difference))) end)(erlang:get({erlang:get({This, state}), eventForces})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetAngle"]) of true ->
                Rotated = (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)),
                (fun(Target_N99158) -> (erlang:get({Target_N99158, '$class'})):setAngle(Target_N99158, trunc(erlang:round((erlang:get({This, '$class'})):number(This, array:get(2, Parameters)))), Rotated) end)(erlang:get({Rotated, gdObject})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["AddForceTowardPosition", "RotateTowardPosition"]) of true ->
                Aimed = (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)),
                Dx = ((erlang:get({This, '$class'})):number(This, array:get(1, Parameters)) - (fun(Target_N99399) -> (erlang:get({Target_N99399, '$class'})):'CenterX'(Target_N99399) end)(erlang:get({Aimed, gdObject}))),
                Dy = ((erlang:get({This, '$class'})):number(This, array:get(2, Parameters)) - (fun(Target_N99488) -> (erlang:get({Target_N99488, '$class'})):'CenterY'(Target_N99488) end)(erlang:get({Aimed, gdObject}))),
                case ((Dx == 0.0) andalso (Dy == 0.0)) of
                    true ->
                    throw({'$return', ok});
                    false -> ok
                end,
                Direction = ((math:atan2(Dy, Dx)) * 180 / math:pi()),
                case ("AddForceTowardPosition" =:= Type) of
                    true ->
                    (fun(Target_N100143) -> (erlang:get({Target_N100143, '$class'})):add(Target_N100143, Aimed, Direction, (erlang:get({This, '$class'})):number(This, array:get(3, Parameters))) end)(erlang:get({erlang:get({This, state}), eventForces}));
                    false ->
                    Current = (fun(Target_N99711) -> (erlang:get({Target_N99711, '$class'})):'Angle'(Target_N99711) end)(erlang:get({Aimed, gdObject})),
                    Speed = erlang:abs((erlang:get({This, '$class'})):number(This, array:get(3, Parameters))),
                    Limit = case (Speed == 0.0) of true -> 180; false -> (Speed * (fun(Target_N99876) -> (erlang:get({Target_N99876, '$class'})):'TimeDelta'(Target_N99876) end)(erlang:get({This, util}))) end,
                    Turn = allbinary_java:math_IEEEremainder((Direction - Current), 360),
                    (fun(Target_N99990) -> (erlang:get({Target_N99990, '$class'})):setAngle(Target_N99990, trunc(erlang:round((Current + erlang:max((-Limit), erlang:min(Limit, Turn))))), Aimed) end)(erlang:get({Aimed, gdObject}))
                end,
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["AddForceAL"]) of true ->
                (fun(Target_N100245) -> (erlang:get({Target_N100245, '$class'})):add(Target_N100245, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):number(This, array:get(1, Parameters)), (erlang:get({This, '$class'})):number(This, array:get(2, Parameters))) end)(erlang:get({erlang:get({This, state}), eventForces})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["ClearForces", "Arreter"]) of true ->
                (fun(Target_N100401) -> (erlang:get({Target_N100401, '$class'})):stop(Target_N100401, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters))) end)(erlang:get({erlang:get({This, state}), eventForces})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetNumberVariable"]) of true ->
                case (erlang:get({This, '$class'})):hasBehaviorField(This, array:get(0, Parameters)) of
                    true ->
                    (erlang:get({This, '$class'})):assign(This, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, "Object"), gdObject}), (erlang:get({This, '$class'})):fieldPath(This, array:get(0, Parameters)), array:get(1, Parameters), array:get(2, Parameters)),
                    throw({'$return', ok});
                    false -> ok
                end,
                (erlang:get({This, '$class'})):assign(This, array:get(0, Parameters), array:get(1, Parameters), array:get(2, Parameters)),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetBooleanVariable"]) of true ->
                case (erlang:get({This, '$class'})):hasBehaviorField(This, array:get(0, Parameters)) of
                    true ->
                    (fun(Target_N100757) -> (erlang:get({Target_N100757, '$class'})):set(Target_N100757, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, "Object"), gdObject}), (erlang:get({This, '$class'})):fieldPath(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):truth(This, array:get(1, Parameters))) end)(erlang:get({This, variables})),
                    throw({'$return', ok});
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N96385, ["SetStringVariable"]) of true ->
                case ((not (erlang:get({This, '$class'})):hasBehaviorField(This, array:get(0, Parameters))) andalso ("=" =:= array:get(1, Parameters))) of
                    true ->
                    (fun(Target_N100973) -> (erlang:get({Target_N100973, '$class'})):set(Target_N100973, erlang:get({This, scene}), (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):text(This, array:get(2, Parameters))) end)(erlang:get({This, variables})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, '$class'})):hasBehaviorField(This, array:get(0, Parameters)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N96352', prefix}, case ("+" =:= array:get(1, Parameters)) of true -> allbinary_java:to_string((erlang:get({This, '$class'})):behaviorField(This, array:get(0, Parameters))); false -> "" end),
                    (fun(Target_N101236) -> (erlang:get({Target_N101236, '$class'})):set(Target_N101236, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, "Object"), gdObject}), (erlang:get({This, '$class'})):fieldPath(This, array:get(0, Parameters)), allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N96352', prefix}), (erlang:get({This, '$class'})):text(This, array:get(2, Parameters))])) end)(erlang:get({This, variables})),
                    throw({'$return', ok});
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N96385, ["PlaySound"]) of true ->
                (fun(Target_N101386) -> (erlang:get({Target_N101386, '$class'})):playExtensionSound(Target_N101386, array:get(1, Parameters)) end)(erlang:get({This, game})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SceneVariablePushNumber", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "GlobalVariablePushString", "PushStringToObjectVariable", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable", "CopyArgumentToVariable2", "SetZOrder", "VariableRemoveChild"]) of true ->
                Operation = case ("CopyArgumentToVariable" =:= Type) of true -> "CopyArgumentToVariable2"; false -> Type end,
                CopyOut = ((Type =:= "CopyVariableToArgument") orelse (Type =:= "CopyVariableToArgument2")),
                allbinary_java:took({local, ?MODULE, 'N96352', operands}, case CopyOut of true -> array:from_list([allbinary_java:rc_slot(array:get(0, Parameters)), allbinary_java:rc_slot((erlang:get({This, '$class'})):indexedPath(This, array:get(1, Parameters)))]); false -> Parameters end),
                Instruction = 'GDInstruction':new(erlang:get({This, scene}), erlang:get({This, game}), array:new(0, {default, undefined}), Operation, false, allbinary_java:handout({local, ?MODULE, 'N96352', operands})),
                (fun(Target_N101975) -> (erlang:get({Target_N101975, '$class'})):putAll(Target_N101975, allbinary_java:handout({This, arguments})) end)(erlang:get({Instruction, arguments})),
                (erlang:get({Instruction, '$class'})):execute(Instruction),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["ResetTimer"]) of true ->
                (fun(Target_N102056) -> (erlang:get({Target_N102056, '$class'})):resetTimer(Target_N102056, (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({This, state})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["RemoveTimer"]) of true ->
                (fun(Target_N102131) -> (erlang:get({Target_N102131, '$class'})):removeTimer(Target_N102131, (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({This, state})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["ModVarGlobal"]) of true ->
                (erlang:get({This, '$class'})):assign(This, erlang:get({This, game}), (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters)), array:get(1, Parameters), array:get(2, Parameters)),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["ModVarGlobalTxt"]) of true ->
                begin
                    erlang:put({local, ?MODULE, 'N96352', path}, (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters))),
                    Before = case (("+" =:= array:get(1, Parameters)) andalso (fun(Target_N102438) -> (erlang:get({Target_N102438, '$class'})):has(Target_N102438, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N96352', path})) end)(erlang:get({This, variables}))) of true -> (fun(Target_N102484) -> (erlang:get({Target_N102484, '$class'})):toString(Target_N102484) end)((fun(Target_N102491) -> (erlang:get({Target_N102491, '$class'})):get(Target_N102491, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N96352', path})) end)(erlang:get({This, variables}))); false -> "" end,
                    (fun(Target_N102553) -> (erlang:get({Target_N102553, '$class'})):set(Target_N102553, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N96352', path}), allbinary_java:string_concat([Before, (erlang:get({This, '$class'})):text(This, array:get(2, Parameters))])) end)(erlang:get({This, variables})),
                    throw({'$return', ok})
                end; false ->
            case lists:member(Switch_N96385, ["SetGlobalVariableAsBoolean"]) of true ->
                (fun(Target_N102662) -> (erlang:get({Target_N102662, '$class'})):set(Target_N102662, erlang:get({This, game}), (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):truth(This, array:get(1, Parameters))) end)(erlang:get({This, variables})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["ResetObjectTimer"]) of true ->
                (fun(Target_N102778) -> (erlang:get({Target_N102778, '$class'})):resetObjectTimer(Target_N102778, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({This, state})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["RemoveObjectTimer"]) of true ->
                (fun(Target_N102883) -> (erlang:get({Target_N102883, '$class'})):removeObjectTimer(Target_N102883, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):text(This, array:get(1, Parameters))) end)(erlang:get({This, state})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetReturnBoolean"]) of true ->
                allbinary_java:rput({This, 'returned_pGDExtensionExpression_Frame'}, (erlang:get({This, '$class'})):truth(This, array:get(0, Parameters))),
                erlang:put({This, 'hasReturn_pGDExtensionExpression_Frame'}, true),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetReturnString"]) of true ->
                allbinary_java:took({This, 'returned_pGDExtensionExpression_Frame'}, (erlang:get({This, '$class'})):text(This, array:get(0, Parameters))),
                erlang:put({This, 'hasReturn_pGDExtensionExpression_Frame'}, true),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["EnableEffect", "SetEffectStringParameter"]) of true ->
                Effect = 'GDInstruction':new(erlang:get({This, scene}), erlang:get({This, game}), array:new(0, {default, undefined}), Type, false, Parameters),
                (fun(Target_N103301) -> (erlang:get({Target_N103301, '$class'})):putAll(Target_N103301, allbinary_java:handout({This, arguments})) end)(erlang:get({Effect, arguments})),
                (erlang:get({Effect, '$class'})):execute(Effect),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetSceneVariableAsBoolean"]) of true ->
                (fun(Target_N103382) -> (erlang:get({Target_N103382, '$class'})):set(Target_N103382, erlang:get({This, scene}), (erlang:get({This, '$class'})):indexedPath(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):truth(This, array:get(1, Parameters))) end)(erlang:get({This, variables})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["Create"]) of true ->
                Name = array:get(1, Parameters),
                case (not (fun(Target_N103552) -> (erlang:get({Target_N103552, '$class'})):containsKey(Target_N103552, Name) end)(erlang:get({This, 'factories_pGDExtensionExpression_Frame'}))) of
                    true ->
                    erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["No creation binding for ", Name])});
                    false -> ok
                end,
                Created = (fun(Target_N103645) -> (erlang:get({Target_N103645, '$class'})):create(Target_N103645, allbinary_java:handout({This, state}), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Parameters))), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(3, Parameters))), (erlang:get({This, '$class'})):text(This, array:get(4, Parameters))) end)((fun(Target_N103652) -> (erlang:get({Target_N103652, '$class'})):get(Target_N103652, Name) end)(erlang:get({This, 'factories_pGDExtensionExpression_Frame'}))),
                (fun(Target_N103822) -> (erlang:get({Target_N103822, '$class'})):add(Target_N103822, Created) end)((erlang:get({This, '$class'})):layers(This, Name)),
                (erlang:get({This, '$class'})):select(This, Name, Created),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["ChangeWidth", "ChangeHeight"]) of true ->
                Target = (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)),
                Size = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, array:get(2, Parameters))),
                case (not ("=" =:= array:get(1, Parameters))) of
                    true ->
                    erlang:error({'UnsupportedOperationException', allbinary_java:string_concat([allbinary_java:string_concat([Type, " "]), array:get(1, Parameters)])});
                    false -> ok
                end,
                (fun(Target_N104169) -> (erlang:get({Target_N104169, '$class'})):updateSize(Target_N104169, case (Type =:= "ChangeWidth") of true -> Size; false -> erlang:get({erlang:get({Target, gdObject}), width}) end, case (Type =:= "ChangeHeight") of true -> Size; false -> erlang:get({erlang:get({Target, gdObject}), height}) end) end)(erlang:get({Target, gdObject})),
                (erlang:get({Target, '$class'})):updateSize(Target),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["Delete"]) of true ->
                lists:foreach(fun(AnyType) ->
                    case (not (erlang:get({AnyType, '$class'})):isDestroyed(AnyType)) of
                        true ->
                        (erlang:get({AnyType, '$class'})):setDestroyed(AnyType, true);
                        false -> ok
                    end
                end, allbinary_java:for_each_list((erlang:get({This, '$class'})):layers(This, array:get(0, Parameters)))),
                (fun(Target_N104487) -> (erlang:get({Target_N104487, '$class'})):clear(Target_N104487) end)((erlang:get({This, '$class'})):layers(This, array:get(0, Parameters))),
                case (("Object" =:= array:get(0, Parameters)) andalso (fun(Target_N104564) -> (erlang:get({Target_N104564, '$class'})):containsKey(Target_N104564, "Behavior") end)(erlang:get({This, arguments}))) of
                    true ->
                    erlang:put({This, 'receiverDeleted_pGDExtensionExpression_Frame'}, true);
                    false -> ok
                end,
                (fun(Target_N104626) -> (erlang:get({Target_N104626, '$class'})):remove(Target_N104626, array:get(0, Parameters)) end)(erlang:get({This, arguments})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey"]) of true ->
                (fun(Target_N104726) -> (erlang:get({Target_N104726, '$class'})):control(Target_N104726, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), string:slice(Type, (allbinary_java:index_of(Type, "::Simulate") + 10), ((((string:length(Type) - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((allbinary_java:index_of(Type, "::Simulate") + 10)))) end)(erlang:get({erlang:get({This, state}), topDown})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateLeftKey"]) of true ->
                (fun(Target_N104898) -> (erlang:get({Target_N104898, '$class'})):control(Target_N104898, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), case lists:suffix("RightKey", Type) of true -> "Right"; false -> "Left" end) end)(erlang:get({erlang:get({This, state}), platforms})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["PlatformBehavior::MaxSpeed"]) of true ->
                (fun(Target_N105016) -> (erlang:get({Target_N105016, '$class'})):setMaximumSpeed(Target_N105016, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):number(This, array:get(3, Parameters))) end)(erlang:get({erlang:get({This, state}), platforms})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["PlatformBehavior::IgnoreDefaultControls"]) of true ->
                (fun(Target_N105129) -> (erlang:get({Target_N105129, '$class'})):ignoreControls(Target_N105129, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), (erlang:get({This, '$class'})):truth(This, array:get(2, Parameters))) end)(erlang:get({erlang:get({This, state}), platforms})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["PlatformBehavior::ChangePlatformType"]) of true ->
                (fun(Target_N105242) -> (erlang:get({Target_N105242, '$class'})):jumpThrough(Target_N105242, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), ("Jumpthru" =:= (erlang:get({This, '$class'})):text(This, array:get(2, Parameters)))) end)(erlang:get({erlang:get({This, state}), platforms})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetBooleanObjectVariable", "SetObjectVariableAsBoolean"]) of true ->
                (fun(Target_N105383) -> (erlang:get({Target_N105383, '$class'})):set(Target_N105383, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), array:get(1, Parameters), (erlang:get({This, '$class'})):truth(This, array:get(2, Parameters))) end)(erlang:get({This, variables})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SeparateFromObjects"]) of true ->
                lists:foreach(fun(Other) ->
                    (erlang:get({This, '$class'})):separate(This, (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), Other)
                end, allbinary_java:for_each_list((erlang:get({This, '$class'})):layers(This, array:get(1, Parameters)))),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetStringObjectVariable"]) of true ->
                OwnerLayer = (erlang:get({This, '$class'})):target(This, array:get(0, Parameters)),
                FieldName = (erlang:get({This, '$class'})):indexedPath(This, array:get(1, Parameters)),
                erlang:put({local, ?MODULE, 'N96352', prefix}, case (("+" =:= array:get(2, Parameters)) andalso (fun(Target_N105839) -> (erlang:get({Target_N105839, '$class'})):has(Target_N105839, allbinary_java:handout({OwnerLayer, gdObject}), FieldName) end)(erlang:get({This, variables}))) of true -> allbinary_java:to_string((fun(Target_N105907) -> (erlang:get({Target_N105907, '$class'})):get(Target_N105907, allbinary_java:handout({OwnerLayer, gdObject}), FieldName) end)(erlang:get({This, variables}))); false -> "" end),
                (fun(Target_N105975) -> (erlang:get({Target_N105975, '$class'})):set(Target_N105975, allbinary_java:handout({OwnerLayer, gdObject}), FieldName, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N96352', prefix}), (erlang:get({This, '$class'})):text(This, array:get(3, Parameters))])) end)(erlang:get({This, variables})),
                throw({'$return', ok}); false ->
            case lists:member(Switch_N96385, ["SetNumberObjectVariable", "ModVarObjet"]) of true ->
                (erlang:get({This, '$class'})):assign(This, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), array:get(1, Parameters), array:get(2, Parameters), array:get(3, Parameters)),
                throw({'$return', ok}); false ->
            begin
                ok end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end
        end,
        case lists:prefix("PrimitiveDrawing::", Type) of
            true ->
            (erlang:get({This, '$class'})):draw(This, string:slice(Type, string:length("PrimitiveDrawing::")), Parameters),
            throw({'$return', ok});
            false -> ok
        end,
        case ((((Type =:= "Montre") orelse (Type =:= "Cache")) orelse (Type =:= "Show")) orelse (Type =:= "Hide")) of
            true ->
            (fun(Target_N106432) -> (erlang:get({Target_N106432, '$class'})):setVisible(Target_N106432, ((Type =:= "Montre") orelse (Type =:= "Show"))) end)((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))),
            throw({'$return', ok});
            false -> ok
        end,
        Separator = allbinary_java:last_index_of(Type, "::"),
        case (Separator > 0) of
            true ->
            Member = string:slice(Type, (((Separator + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (lists:prefix("SetProperty", Member) andalso (array:size(Parameters) =:= 3)) of
                true ->
                erlang:put({local, ?MODULE, 'N96352', behavior}, allbinary_java:to_string((fun(Target_N106775) -> (erlang:get({Target_N106775, '$class'})):getOrDefault(Target_N106775, array:get(1, Parameters), array:get(1, Parameters)) end)(erlang:get({This, arguments})))),
                erlang:put({local, ?MODULE, 'N96352', path}, (erlang:get({This, '$class'})):propertyPath(This, erlang:get({local, ?MODULE, 'N96352', behavior}), string:slice(Member, string:length("SetProperty")))),
                (fun(Target_N106937) -> (erlang:get({Target_N106937, '$class'})):set(Target_N106937, allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}), erlang:get({local, ?MODULE, 'N96352', path}), (erlang:get({This, '$class'})):truth(This, array:get(2, Parameters))) end)(erlang:get({This, variables})),
                throw({'$return', ok});
                false -> ok
            end,
            case (lists:prefix("SetProperty", Member) andalso (array:size(Parameters) =:= 4)) of
                true ->
                erlang:put({local, ?MODULE, 'N96352', behavior}, allbinary_java:to_string((fun(Target_N107138) -> (erlang:get({Target_N107138, '$class'})):getOrDefault(Target_N107138, array:get(1, Parameters), array:get(1, Parameters)) end)(erlang:get({This, arguments})))),
                erlang:put({local, ?MODULE, 'N96352', path}, (erlang:get({This, '$class'})):propertyPath(This, erlang:get({local, ?MODULE, 'N96352', behavior}), string:slice(Member, string:length("SetProperty")))),
                Owner = allbinary_java:handout({(erlang:get({This, '$class'})):target(This, array:get(0, Parameters)), gdObject}),
                case allbinary_java:instance_of((fun(Target_N107375) -> (erlang:get({Target_N107375, '$class'})):get(Target_N107375, Owner, erlang:get({local, ?MODULE, 'N96352', path})) end)(erlang:get({This, variables})), 'String') of
                    true ->
                    (fun(Target_N107503) -> (erlang:get({Target_N107503, '$class'})):set(Target_N107503, Owner, erlang:get({local, ?MODULE, 'N96352', path}), (erlang:get({This, '$class'})):text(This, array:get(3, Parameters))) end)(erlang:get({This, variables}));
                    false ->
                    (erlang:get({This, '$class'})):assign(This, Owner, erlang:get({local, ?MODULE, 'N96352', path}), array:get(2, Parameters), array:get(3, Parameters))
                end,
                throw({'$return', ok});
                false -> ok
            end,
            case ((array:size(Parameters) >= 4) andalso (fun(Target_N107613) -> (erlang:get({Target_N107613, '$class'})):equals(Target_N107613, "=") end)(array:get(2, Parameters))) of
                true ->
                Node = (fun(Target_N107668) -> (erlang:get({Target_N107668, '$class'})):extensionNode(Target_N107668, allbinary_java:string_concat([(erlang:get({Type, '$class'})):replace(Type, "::", "__"), "GDNode"]), allbinary_java:handout({This, 'registry_pGDExtensionExpression_Frame'})) end)(erlang:get({This, game})),
                erlang:put({local, ?MODULE, 'N96352', objects}, array:from_list([allbinary_java:rc_slot(This), allbinary_java:rc_slot((erlang:get({This, '$class'})):target(This, array:get(0, Parameters))), allbinary_java:rc_slot(array:get(1, Parameters)), allbinary_java:rc_slot('Double':valueOf((erlang:get({This, '$class'})):number(This, array:get(3, Parameters))))])),
                begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N107900 = (erlang:get({Node, '$class'})):processExtensionParams(Node, allbinary_java:handout({local, ?MODULE, 'N96352', objects}), array:new(4, {default, 0}), array:new(4, {default, 0}), array:new(4, {default, 0.0})), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N107917 -> allbinary_java:out_array_back({local, ?MODULE, 'N96352', objects}, OutArray_N107917) end, OutArrayCall_N107900 end,
                throw({'$return', ok});
                false -> ok
            end;
            false -> ok
        end,
        case lists:prefix(allbinary_java:string_concat([erlang:get({This, extension}), "::"]), Type) of
            true ->
            (erlang:get({This, '$class'})):dispatch(This, Type, Parameters),
            throw({'$return', ok});
            false -> ok
        end,
        erlang:error({'UnsupportedOperationException', allbinary_java:string_concat(["Extension action ", Type])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N96352'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
action(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':action(This, Argument1, Argument2, Argument3).

% throws Exception
setResult(This, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        erlang:put({This, 'result_pGDExtensionExpression_Frame'}, (erlang:get({This, '$class'})):number(This, Expression));
setResult(This, Argument1) ->
    'GDInstructionOperands':setResult(This, Argument1).

