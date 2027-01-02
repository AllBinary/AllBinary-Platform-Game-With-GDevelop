% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.logic.io.file.FileSystem
% import java.lang.reflect.Array
% import java.text.NumberFormat
% import java.util.ArrayList
% import java.util.HashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDGlobals
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDInstructionVariables
% import org.allbinary.game.canvas.GDInstructionOperands.PositionFilter
% import org.allbinary.game.canvas.GDDialogueBox
% import org.allbinary.game.canvas.GDShopDialog
% import org.allbinary.game.canvas.GDFieldPath
% import org.allbinary.game.canvas.GDRecolorizer.Hsl
% import org.allbinary.game.canvas.GDRecolorizer
% import org.allbinary.game.canvas.GDGlobals.Channel
% import org.allbinary.game.canvas.GDCharacterSelector
% import org.allbinary.game.canvas.GDDirectories
% import org.allbinary.game.canvas.GDInstruction
% import org.allbinary.game.canvas.GDLinkedGrid
% import org.allbinary.game.canvas.GDWeaponHud
% import org.allbinary.game.canvas.GDUpgradePicker

-module('GDInstructionOperands').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'RANKS_PER_SUIT'}, 13),
    erlang:put({?MODULE, 'SUITS'}, 4),
    erlang:put({?MODULE, 'GRID_NEIGHBORS'}, "__Minesweeper.Neighbors"),
    erlang:put({?MODULE, 'NO_FILTERS'}, array:new(0, {default, 0})),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, scene, undefined),
    allbinary_java:init_field(This, game, undefined),
    allbinary_java:init_field(This, state, undefined),
    allbinary_java:init_field(This, variables, undefined),
    allbinary_java:rput({This,util}, 'GDUtil':getInstance()),
    allbinary_java:rput({This,arguments}, 'HashMap':new()),
    allbinary_java:rput({This,selection}, 'ArrayList':new()),
    allbinary_java:rput({This,'other_pGDInstructionOperands'}, 'ArrayList':new()),
    erlang:put({This,context}, array:new(0, {default, undefined})),
    allbinary_java:init_field(This, selected, 0),
    allbinary_java:rput({This,nearestNode}, (-1)),
    allbinary_java:took({This,instanceFilters}, allbinary_java:handout(allbinary_java:static_key('GDInstructionOperands', 'NO_FILTERS'))),
    allbinary_java:init_field(This, pointerSource, false),
    erlang:put({This,pointerSelection}, ""),
    allbinary_java:rput({This,'countLayers_pGDInstructionOperands'}, 'ArrayList':new()),
    allbinary_java:rput({This,'positionFilters_pGDInstructionOperands'}, 'ArrayList':new()),
    allbinary_java:init_field(This, pointOffsetX, 0),
    allbinary_java:init_field(This, pointOffsetY, 0),
    ok.

'$fields'() -> [scene, game, state, variables, util, arguments, selection, 'other_pGDInstructionOperands', context, selected, nearestNode, instanceFilters, pointerSource, pointerSelection, 'countLayers_pGDInstructionOperands', 'positionFilters_pGDInstructionOperands', pointOffsetX, pointOffsetY].


cardColor(Id) when is_number(Id) ->
        case (Id =< ((2 * erlang:get(allbinary_java:static_key('GDInstructionOperands', 'RANKS_PER_SUIT'))) - 1)) of true -> "Red"; false -> "Black" end.

% throws Exception
cardId(This, Layer, Behavior) when (is_list(Behavior) orelse Behavior =:= undefined) ->
        try
        Path = allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", Behavior]), ".CardId"]),
        case (not (fun(Target_N66452) -> (erlang:get({Target_N66452, '$class'})):has(Target_N66452, allbinary_java:handout({Layer, gdObject}), Path) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Layer, gdObject}), Path)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
setCardId(This, Layer, Behavior, Id) when (is_list(Behavior) orelse Behavior =:= undefined), is_number(Id) ->
        (fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):set(Target_N66641, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", Behavior]), ".CardId"]), Id) end)(erlang:get({This, variables})).

cardNumber(Id, Member) when is_number(Id), (is_list(Member) orelse Member =:= undefined) ->
        try
        case ("Value" =:= Member) of
            true ->
            throw({'$return', (Id rem erlang:get(allbinary_java:static_key('GDInstructionOperands', 'RANKS_PER_SUIT')))});
            false -> ok
        end,
        case ("SuiteId" =:= Member) of
            true ->
            throw({'$return', erlang:floor((Id / erlang:get(allbinary_java:static_key('GDInstructionOperands', 'RANKS_PER_SUIT'))))});
            false -> ok
        end,
        case ("Id" =:= Member) of
            true ->
            throw({'$return', Id});
            false -> ok
        end,
        erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unknown card property ", Member])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
checkCard(This, Layer, Type, Behavior, Expression) when (is_list(Type) orelse Type =:= undefined), (is_list(Behavior) orelse Behavior =:= undefined), (is_list(Expression) orelse Expression =:= undefined) ->
        try
        Id = (erlang:get({This, '$class'})):cardId(This, Layer, Behavior),
        case lists:suffix("::CheckColor", Type) of
            true ->
            throw({'$return', (fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):equals(Target_N67216, (erlang:get({This, '$class'})):text(This, Expression)) end)('GDInstructionOperands':cardColor(Id))});
            false -> ok
        end,
        ('GDInstructionOperands':cardNumber(Id, string:slice(Type, (allbinary_java:last_index_of(Type, "::Check") + 7))) == (erlang:get({This, '$class'})):number(This, Expression))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

sourceLayer(This, Candidates) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68133'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68133'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68133', candidate}, {local, ?MODULE, 'N68133', candidate}]] end,
        try
        try
        case erlang:get({This, pointerSource}) of
            true ->
            lists:foreach(fun(Item_N68160) -> erlang:put({local, ?MODULE, 'N68133', candidate}, Item_N68160),
                case (fun(Target_N68171) -> (erlang:get({Target_N68171, '$class'})):overPointer(Target_N68171, erlang:get({local, ?MODULE, 'N68133', candidate}), (fun(Target_N68199) -> (erlang:get({Target_N68199, '$class'})):'MouseX'(Target_N68199) end)(erlang:get({This, util})), (fun(Target_N68218) -> (erlang:get({Target_N68218, '$class'})):'MouseY'(Target_N68218) end)(erlang:get({This, util}))) end)(erlang:get({This, state})) of
                    true ->
                    throw({'$return', erlang:get({local, ?MODULE, 'N68133', candidate})});
                    false -> ok
                end
            end, allbinary_java:for_each_list(Candidates));
            false -> ok
        end,
        case ((erlang:get({This, nearestNode}) >= 0) andalso (fun(Target_N68330) -> (erlang:get({Target_N68330, '$class'})):containsKey(Target_N68330, erlang:get({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode}))) of
            true ->
            Nearest = (fun(Target_N68395) -> (erlang:get({Target_N68395, '$class'})):get(Target_N68395, erlang:get({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode})),
            case (erlang:get({Candidates, '$class'})):contains(Candidates, Nearest) of
                true ->
                throw({'$return', Nearest});
                false -> ok
            end;
            false -> ok
        end,
        case ((erlang:get({This, selected}) < (fun(Target_N68527) -> (erlang:get({Target_N68527, '$class'})):size(Target_N68527) end)(erlang:get({This, selection}))) andalso (erlang:get({Candidates, '$class'})):contains(Candidates, (fun(Target_N68564) -> (erlang:get({Target_N68564, '$class'})):get(Target_N68564, erlang:get({This, selected})) end)(erlang:get({This, selection})))) of
            true ->
            throw({'$return', (fun(Target_N68608) -> (erlang:get({Target_N68608, '$class'})):get(Target_N68608, erlang:get({This, selected})) end)(erlang:get({This, selection}))});
            false -> ok
        end,
        lists:foreach(fun(Item_N68645) -> erlang:put({local, ?MODULE, 'N68133', candidate}, Item_N68645),
            case ((erlang:get({local, ?MODULE, 'N68133', candidate}) =/= undefined) andalso (erlang:get({Candidates, '$class'})):contains(Candidates, erlang:get({local, ?MODULE, 'N68133', candidate}))) of
                true ->
                throw({'$return', erlang:get({local, ?MODULE, 'N68133', candidate})});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, context}))),
        (erlang:get({Candidates, '$class'})):get(Candidates, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68133'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

addPositionFilter(This, Target, Horizontal, Op, Threshold, Inverted) when (is_list(Target) orelse Target =:= undefined), is_boolean(Horizontal), (is_list(Op) orelse Op =:= undefined), (is_list(Threshold) orelse Threshold =:= undefined), is_boolean(Inverted) ->
        (fun(Target_N68977) -> (erlang:get({Target_N68977, '$class'})):add(Target_N68977, 'PositionFilter':new(Target, Horizontal, Op, Threshold, Inverted)) end)(erlang:get({This, 'positionFilters_pGDInstructionOperands'})).

% throws Exception
pickedCount(This, Target, Candidates) when (is_list(Target) orelse Target =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69180'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69180'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69180', count}, {local, ?MODULE, 'N69180', picked}]] end,
        try
        try
        case (fun(Target_N69191) -> (erlang:get({Target_N69191, '$class'})):isEmpty(Target_N69191) end)(erlang:get({This, 'positionFilters_pGDInstructionOperands'})) of
            true ->
            throw({'$return', (erlang:get({Candidates, '$class'})):size(Candidates)});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N69180', count}, 0),
        lists:foreach(fun(Candidate) ->
            erlang:put({local, ?MODULE, 'N69180', picked}, true),
            try lists:foreach(fun(Filter) ->
                case (fun(Target_N69311) -> (erlang:get({Target_N69311, '$class'})):equals(Target_N69311, Target) end)(erlang:get({Filter, target})) of
                    true ->
                    Position = case erlang:get({Filter, horizontal}) of true -> (fun(Target_N69412) -> (erlang:get({Target_N69412, '$class'})):'X'(Target_N69412) end)(erlang:get({Candidate, gdObject})); false -> (fun(Target_N69388) -> (erlang:get({Target_N69388, '$class'})):'Y'(Target_N69388) end)(erlang:get({Candidate, gdObject})) end,
                    case (erlang:get({Filter, inverted}) =:= 'GDInstructionOperands':compare(Position, erlang:get({Filter, op}), (erlang:get({This, '$class'})):number(This, erlang:get({Filter, threshold})))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N69180', picked}, false),
                        throw('$break');
                        false -> ok
                    end;
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, 'positionFilters_pGDInstructionOperands'}))) catch throw:'$break' -> ok end,
            case erlang:get({local, ?MODULE, 'N69180', picked}) of
                true ->
                erlang:put({local, ?MODULE, 'N69180', count}, ((erlang:get({local, ?MODULE, 'N69180', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
        end, allbinary_java:for_each_list(Candidates)),
        erlang:get({local, ?MODULE, 'N69180', count})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69180'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
countInstances(This, Target, Picked) when (is_list(Target) orelse Target =:= undefined), is_boolean(Picked) ->
        case Picked of
            true ->
            (erlang:get({This, '$class'})):collect(This, Target, erlang:get({This, 'countLayers_pGDInstructionOperands'}));
            false ->
            (erlang:get({This, '$class'})):collectScene(This, Target, erlang:get({This, 'countLayers_pGDInstructionOperands'}))
        end,
        case Picked of true -> (erlang:get({This, '$class'})):pickedCount(This, Target, erlang:get({This, 'countLayers_pGDInstructionOperands'})); false -> (fun(Target_N69920) -> (erlang:get({Target_N69920, '$class'})):size(Target_N69920) end)(erlang:get({This, 'countLayers_pGDInstructionOperands'})) end.

new(Scene, Game) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Scene, Game),
    This.

'$init'(This, Scene, Game) ->
    init_fields(This),
        allbinary_java:rput({This, scene}, Scene),
        allbinary_java:rput({This, game}, Game),
        allbinary_java:rput({This, state}, allbinary_java:handout({Scene, instructions})),
        allbinary_java:rput({This, variables}, erlang:get({erlang:get({This, state}), variables})).

% throws Exception
collect(This, Name, List) when (is_list(Name) orelse Name =:= undefined) ->
        (erlang:get({This, '$class'})):collectScene(This, Name, List),
        case ((not (erlang:get({This, pointerSelection}) =:= "")) andalso (erlang:get({This, pointerSelection}) =:= Name)) of
            true ->
            lists:foreach(fun(N) ->
                case (not (fun(Target_N70364) -> (erlang:get({Target_N70364, '$class'})):overPointer(Target_N70364, (erlang:get({List, '$class'})):get(List, N), (fun(Target_N70411) -> (erlang:get({Target_N70411, '$class'})):'MouseX'(Target_N70411) end)(erlang:get({This, util})), (fun(Target_N70430) -> (erlang:get({Target_N70430, '$class'})):'MouseY'(Target_N70430) end)(erlang:get({This, util}))) end)(erlang:get({This, state}))) of
                    true ->
                    (erlang:get({List, '$class'})):remove(List, N);
                    false -> ok
                end
            end, allbinary_java:seq(((((erlang:get({List, '$class'})):size(List) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1));
            false -> ok
        end,
        lists:foreach(fun(Node) ->
            (fun(Target_N70588) -> (erlang:get({Target_N70588, '$class'})):restrict(Target_N70588, List) end)((fun(Target_N70595) -> (erlang:get({Target_N70595, '$class'})):picks(Target_N70595, Node) end)(erlang:get({This, state})))
        end, allbinary_java:for_each_list(erlang:get({This, instanceFilters}))).

% throws Exception
copyGridFields(This, Source, Target, Fields) when (is_tuple(Fields) orelse Fields =:= undefined) ->
        try
        case ((((Source =:= undefined) orelse (Target =:= undefined)) orelse (erlang:get({Source, '$class'})):isDestroyed(Source)) orelse (erlang:get({Target, '$class'})):isDestroyed(Target)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        lists:foreach(fun(Field) ->
            try
            case (not (fun(Target_N70882) -> (erlang:get({Target_N70882, '$class'})):equals(Target_N70882, array:get(0, Field)) end)(erlang:get({erlang:get({Source, gdObject}), name}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Path = array:get(1, Field),
            Value = case (fun(Target_N71016) -> (erlang:get({Target_N71016, '$class'})):has(Target_N71016, allbinary_java:handout({Source, gdObject}), Path) end)(erlang:get({This, variables})) of true -> (fun(Target_N71078) -> (erlang:get({Target_N71078, '$class'})):get(Target_N71078, allbinary_java:handout({Source, gdObject}), Path) end)(erlang:get({This, variables})); false -> array:get(2, Field) end,
            (fun(Target_N71144) -> (erlang:get({Target_N71144, '$class'})):set(Target_N71144, allbinary_java:handout({Target, gdObject}), Path, Value) end)(erlang:get({This, variables}))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Fields)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
collectScene(This, Name, List) when (is_list(Name) orelse Name =:= undefined) ->
        try
        (erlang:get({List, '$class'})):clear(List),
        case (fun(Target_N71402) -> (erlang:get({Target_N71402, '$class'})):containsKey(Target_N71402, Name) end)(erlang:get({erlang:get({This, state}), releasedGroups})) of
            true ->
            Picked = (fun(Target_N71463) -> (erlang:get({Target_N71463, '$class'})):get(Target_N71463, Name) end)(erlang:get({erlang:get({This, state}), releasedGroups})),
            case (not (erlang:get({Picked, '$class'})):isDestroyed(Picked)) of
                true ->
                (erlang:get({List, '$class'})):add(List, Picked);
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N71589) -> (erlang:get({Target_N71589, '$class'})):collect(Target_N71589, erlang:get({This, scene}), Name, List) end)(erlang:get({This, variables})),
        case (erlang:get({List, '$class'})):isEmpty(List) of
            true ->
            (fun(Target_N71666) -> (erlang:get({Target_N71666, '$class'})):collect(Target_N71666, erlang:get({This, game}), Name, List) end)(erlang:get({This, variables}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
owner(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        Dot = allbinary_java:index_of(Path, $.),
        Bracket = allbinary_java:index_of(Path, $[),
        End = case (Bracket < 0) of true -> Dot; false -> case (Dot < 0) of true -> Bracket; false -> erlang:min(Dot, Bracket) end end,
        Root = case (End < 0) of true -> Path; false -> string:slice(Path, 0, (End) - (0)) end,
        case ((not (fun(Target_N72144) -> (erlang:get({Target_N72144, '$class'})):has(Target_N72144, erlang:get({This, scene}), Root) end)(erlang:get({This, variables}))) andalso (fun(Target_N72186) -> (erlang:get({Target_N72186, '$class'})):has(Target_N72186, erlang:get({This, game}), Root) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', erlang:get({This, game})});
            false -> ok
        end,
        erlang:get({This, scene})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

unquote(Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        case ((((erlang:get({Value, '$class'})):length(Value) >= 2) andalso (erlang:get({Value, '$class'})):startsWith(Value, "\"")) andalso (erlang:get({Value, '$class'})):endsWith(Value, "\"")) of
            true ->
            Literal = (erlang:get({Value, '$class'})):substring(Value, 1, ((((erlang:get({Value, '$class'})):length(Value) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (allbinary_java:index_of(Literal, $\\) < 0) of
                true ->
                throw({'$return', Literal});
                false -> ok
            end,
            Text = 'StringBuilder':new(),
            lists:foreach(fun(I) ->
                Ch = lists:nth((I) + 1, Literal),
                case ((Ch =:= $\\) andalso ((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < string:length(Literal))) of
                    true ->
                    Escaped = lists:nth((begin I = ((I + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000), I end) + 1, Literal),
                    case ((Escaped =/= $\\) andalso (Escaped =/= $")) of
                        true ->
                        (erlang:get({Text, '$class'})):append(Text, [$\\]);
                        false -> ok
                    end,
                    (erlang:get({Text, '$class'})):append(Text, [Escaped]);
                    false ->
                    (erlang:get({Text, '$class'})):append(Text, [Ch])
                end
            end, allbinary_java:seq(0, string:length(Literal) - 1)),
            throw({'$return', begin ReleaseValue_N73017 = (erlang:get({Text, '$class'})):toString(Text), allbinary_java:release(Text), ReleaseValue_N73017 end});
            false -> ok
        end,
        Value
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

compare(Left, Op, Right) when is_number(Left), (is_list(Op) orelse Op =:= undefined), is_number(Right) ->
        try
        begin
            Switch_N73109 = Op,
            case lists:member(Switch_N73109, ["=", "=="]) of true ->
                throw({'$return', (Left == Right)}); false ->
            case lists:member(Switch_N73109, ["!=", "<>"]) of true ->
                throw({'$return', (Left /= Right)}); false ->
            case lists:member(Switch_N73109, ["<"]) of true ->
                throw({'$return', (Left < Right)}); false ->
            case lists:member(Switch_N73109, ["<="]) of true ->
                throw({'$return', (Left =< Right)}); false ->
            case lists:member(Switch_N73109, [">"]) of true ->
                throw({'$return', (Left > Right)}); false ->
            case lists:member(Switch_N73109, [">="]) of true ->
                throw({'$return', (Left >= Right)}); false ->
            begin
                erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Comparison ", Op])}) end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

expressionProperty(This, AnyType, Name) when (is_list(Name) orelse Name =:= undefined) ->
        'GDInstructionOperands':property(AnyType, Name).

halfExtent(AnyType, Horizontal) when is_boolean(Horizontal) ->
        try
        Width = case Horizontal of true -> erlang:get({AnyType, width}); false -> erlang:get({AnyType, height}) end,
        Height = case Horizontal of true -> erlang:get({AnyType, height}); false -> erlang:get({AnyType, width}) end,
        Angle = ((erlang:get({AnyType, '$class'})):'Angle'(AnyType) rem 180),
        case (Angle =:= 0) of
            true ->
            throw({'$return', (Width * 0.5)});
            false -> ok
        end,
        case (erlang:abs(Angle) =:= 90) of
            true ->
            throw({'$return', (Height * 0.5)});
            false -> ok
        end,
        Radians = ((Angle) * math:pi() / 180),
        ((((erlang:abs(math:cos(Radians)) * Width) + (erlang:abs(math:sin(Radians)) * Height))) * 0.5)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

edgeCoordinate(Layer, Side) when (is_list(Side) orelse Side =:= undefined) ->
        Horizontal = (("BoundingBoxLeft" =:= Side) orelse ("BoundingBoxRight" =:= Side)),
        ('GDInstructionOperands':property(allbinary_java:handout({Layer, gdObject}), Side) - (case Horizontal of true -> (erlang:get({Layer, '$class'})):spriteOriginX(Layer); false -> (erlang:get({Layer, '$class'})):spriteOriginY(Layer) end)).

movingCenter(Layer, Horizontal) when is_boolean(Horizontal) ->
        try
        Origin = case Horizontal of true -> (erlang:get({Layer, '$class'})):spriteOriginX(Layer); false -> (erlang:get({Layer, '$class'})):spriteOriginY(Layer) end,
        case (Origin =:= 0) of
            true ->
            throw({'$return', 'GDInstructionOperands':property(allbinary_java:handout({Layer, gdObject}), case Horizontal of true -> "BoundingBoxCenterX"; false -> "BoundingBoxCenterY" end)});
            false -> ok
        end,
        ((case Horizontal of true -> ((fun(Target_N74781) -> (erlang:get({Target_N74781, '$class'})):'X'(Target_N74781) end)(erlang:get({Layer, gdObject})) + (erlang:get({erlang:get({Layer, gdObject}), width}) * 0.5)); false -> ((fun(Target_N74719) -> (erlang:get({Target_N74719, '$class'})):'Y'(Target_N74719) end)(erlang:get({Layer, gdObject})) + (erlang:get({erlang:get({Layer, gdObject}), height}) * 0.5)) end) - Origin)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

distanceToClosestEdge(Center, Moving) ->
        try
        X = 'GDInstructionOperands':movingCenter(Moving, true),
        Y = 'GDInstructionOperands':movingCenter(Moving, false),
        Left = 'GDInstructionOperands':edgeCoordinate(Center, "BoundingBoxLeft"),
        Right = 'GDInstructionOperands':edgeCoordinate(Center, "BoundingBoxRight"),
        Top = 'GDInstructionOperands':edgeCoordinate(Center, "BoundingBoxTop"),
        Bottom = 'GDInstructionOperands':edgeCoordinate(Center, "BoundingBoxBottom"),
        case ((((X >= Left) andalso (X =< Right)) andalso (Y >= Top)) andalso (Y =< Bottom)) of
            true ->
            throw({'$return', erlang:min(erlang:min((X - Left), (Right - X)), erlang:min((Y - Top), (Bottom - Y)))});
            false -> ok
        end,
        allbinary_java:math_hypot((X - erlang:max(Left, erlang:min(Right, X))), (Y - erlang:max(Top, erlang:min(Bottom, Y))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
rectangleObjects(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        case allbinary_java:instance_of((fun(Target_N75801) -> (erlang:get({Target_N75801, '$class'})):get(Target_N75801, Name) end)(erlang:get({This, arguments})), 'GDGameLayer') of
            true ->
            (fun(Target_N75892) -> (erlang:get({Target_N75892, '$class'})):clear(Target_N75892) end)(erlang:get({This, 'other_pGDInstructionOperands'})),
            (fun(Target_N75915) -> (erlang:get({Target_N75915, '$class'})):add(Target_N75915, (fun(Target_N75938) -> (erlang:get({Target_N75938, '$class'})):get(Target_N75938, Name) end)(erlang:get({This, arguments}))) end)(erlang:get({This, 'other_pGDInstructionOperands'}));
            false ->
            (erlang:get({This, '$class'})):collect(This, Name, erlang:get({This, 'other_pGDInstructionOperands'}))
        end.

property(AnyType, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        begin
            Switch_N76046 = Name,
            case lists:member(Switch_N76046, ["Opacity"]) of true ->
                throw({'$return', allbinary_java:handout({AnyType, opacity})}); false ->
            case lists:member(Switch_N76046, ["CurrentTime"]) of true ->
                throw({'$return', (fun(Target_N76112) -> (erlang:get({Target_N76112, '$class'})):time(Target_N76112) end)(erlang:get({AnyType, video}))}); false ->
            case lists:member(Switch_N76046, ["Duration"]) of true ->
                throw({'$return', (fun(Target_N76156) -> (erlang:get({Target_N76156, '$class'})):duration(Target_N76156) end)(erlang:get({AnyType, video}))}); false ->
            case lists:member(Switch_N76046, ["Volume"]) of true ->
                throw({'$return', (fun(Target_N76200) -> (erlang:get({Target_N76200, '$class'})):volume(Target_N76200) end)(erlang:get({AnyType, video}))}); false ->
            case lists:member(Switch_N76046, ["PlaybackSpeed"]) of true ->
                throw({'$return', 1.0}); false ->
            case lists:member(Switch_N76046, ["Width"]) of true ->
                throw({'$return', erlang:get({AnyType, width})}); false ->
            case lists:member(Switch_N76046, ["Height"]) of true ->
                throw({'$return', erlang:get({AnyType, height})}); false ->
            case lists:member(Switch_N76046, ["X"]) of true ->
                throw({'$return', (erlang:get({AnyType, '$class'})):'X'(AnyType)}); false ->
            case lists:member(Switch_N76046, ["Y"]) of true ->
                throw({'$return', (erlang:get({AnyType, '$class'})):'Y'(AnyType)}); false ->
            case lists:member(Switch_N76046, ["BoundingBoxLeft"]) of true ->
                throw({'$return', (((erlang:get({AnyType, '$class'})):'X'(AnyType) + (erlang:get({AnyType, width}) * 0.5)) - 'GDInstructionOperands':halfExtent(AnyType, true))}); false ->
            case lists:member(Switch_N76046, ["BoundingBoxTop"]) of true ->
                throw({'$return', (((erlang:get({AnyType, '$class'})):'Y'(AnyType) + (erlang:get({AnyType, height}) * 0.5)) - 'GDInstructionOperands':halfExtent(AnyType, false))}); false ->
            case lists:member(Switch_N76046, ["CenterX", "BoundingBoxCenterX"]) of true ->
                throw({'$return', ((erlang:get({AnyType, '$class'})):'X'(AnyType) + (erlang:get({AnyType, width}) * ((0.5 - erlang:get({AnyType, maskAnchorX})))))}); false ->
            case lists:member(Switch_N76046, ["CenterY", "BoundingBoxCenterY"]) of true ->
                throw({'$return', ((erlang:get({AnyType, '$class'})):'Y'(AnyType) + (erlang:get({AnyType, height}) * ((0.5 - erlang:get({AnyType, maskAnchorY})))))}); false ->
            case lists:member(Switch_N76046, ["BoundingBoxRight"]) of true ->
                throw({'$return', (((erlang:get({AnyType, '$class'})):'X'(AnyType) + (erlang:get({AnyType, width}) * 0.5)) + 'GDInstructionOperands':halfExtent(AnyType, true))}); false ->
            case lists:member(Switch_N76046, ["BoundingBoxBottom"]) of true ->
                throw({'$return', (((erlang:get({AnyType, '$class'})):'Y'(AnyType) + (erlang:get({AnyType, height}) * 0.5)) + 'GDInstructionOperands':halfExtent(AnyType, false))}); false ->
            case lists:member(Switch_N76046, ["Animation"]) of true ->
                throw({'$return', allbinary_java:handout({AnyType, animation})}); false ->
            case lists:member(Switch_N76046, ["AnimationSpeedScale"]) of true ->
                throw({'$return', allbinary_java:handout({AnyType, timeScale})}); false ->
            case lists:member(Switch_N76046, ["SpineObject::Animation", "SpineObject::SpineObject::Animation"]) of true ->
                throw({'$return', allbinary_java:handout({AnyType, animationMixingDuration})}); false ->
            case lists:member(Switch_N76046, ["ZOrder"]) of true ->
                throw({'$return', (erlang:get({AnyType, zOrder}) - erlang:get({AnyType, placementDepthBase}))}); false ->
            case lists:member(Switch_N76046, ["Direction"]) of true ->
                throw({'$return', (erlang:get({AnyType, '$class'})):directionOrAngle(AnyType)}); false ->
            case lists:member(Switch_N76046, ["ScaleX"]) of true ->
                throw({'$return', allbinary_java:handout({AnyType, scaleX})}); false ->
            case lists:member(Switch_N76046, ["ScaleY"]) of true ->
                throw({'$return', allbinary_java:handout({AnyType, scaleY})}); false ->
            case lists:member(Switch_N76046, ["Angle"]) of true ->
                throw({'$return', (erlang:get({AnyType, '$class'})):'Angle'(AnyType)}); false ->
            begin
                erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Object property ", Name])}) end end end end end end end end end end end end end end end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

operator(Expression, Operators) when (is_list(Expression) orelse Expression =:= undefined), (is_list(Operators) orelse Operators =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N77449'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N77449'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N77449', depth}, {local, ?MODULE, 'N77449', last}, {local, ?MODULE, 'N77449', quoted}, {local, ?MODULE, 'N77449', previous}, {local, ?MODULE, 'N77449', i}]] end,
        try
        erlang:put({local, ?MODULE, 'N77449', depth}, 0),
        erlang:put({local, ?MODULE, 'N77449', last}, (-1)),
        erlang:put({local, ?MODULE, 'N77449', quoted}, false),
        erlang:put({local, ?MODULE, 'N77449', i}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N77449', i}) < string:length(Expression)) of true ->
            try
            Ch = lists:nth((erlang:get({local, ?MODULE, 'N77449', i})) + 1, Expression),
            case (erlang:get({local, ?MODULE, 'N77449', quoted}) andalso (Ch =:= $\\)) of
                true ->
                erlang:put({local, ?MODULE, 'N77449', i}, ((erlang:get({local, ?MODULE, 'N77449', i}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                throw('$continue');
                false -> ok
            end,
            case (Ch =:= $") of
                true ->
                erlang:put({local, ?MODULE, 'N77449', quoted}, (not erlang:get({local, ?MODULE, 'N77449', quoted})));
                false -> ok
            end,
            case erlang:get({local, ?MODULE, 'N77449', quoted}) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case ((Ch =:= $() orelse (Ch =:= $[)) of
                true ->
                erlang:put({local, ?MODULE, 'N77449', depth}, ((erlang:get({local, ?MODULE, 'N77449', depth}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            case ((Ch =:= $)) orelse (Ch =:= $])) of
                true ->
                erlang:put({local, ?MODULE, 'N77449', depth}, ((erlang:get({local, ?MODULE, 'N77449', depth}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N77449', depth}) < 0) of
                true ->
                erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unbalanced expression ", Expression])});
                false -> ok
            end,
            case ((erlang:get({local, ?MODULE, 'N77449', depth}) =:= 0) andalso (allbinary_java:index_of(Operators, Ch) >= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N77449', previous}, (((erlang:get({local, ?MODULE, 'N77449', i}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N77449', previous}) >= 0) andalso 'Character':isWhitespace(lists:nth((erlang:get({local, ?MODULE, 'N77449', previous})) + 1, Expression))) of true ->
                    erlang:put({local, ?MODULE, 'N77449', previous}, ((erlang:get({local, ?MODULE, 'N77449', previous}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    Loop();
                false -> ok end end)(),
                case ((erlang:get({local, ?MODULE, 'N77449', previous}) < 0) orelse (allbinary_java:index_of("+-*/(", lists:nth((erlang:get({local, ?MODULE, 'N77449', previous})) + 1, Expression)) >= 0)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case ((((erlang:get({local, ?MODULE, 'N77449', previous}) > 0) andalso (allbinary_java:index_of("eE", lists:nth((erlang:get({local, ?MODULE, 'N77449', previous})) + 1, Expression)) >= 0)) andalso 'Character':isDigit(lists:nth(((((erlang:get({local, ?MODULE, 'N77449', previous}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 1, Expression))) andalso (((Ch =:= $+) orelse (Ch =:= $-)))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N77449', last}, erlang:get({local, ?MODULE, 'N77449', i}));
                false -> ok
            end
            catch throw:'$continue' -> ok end,
            erlang:put({local, ?MODULE, 'N77449', i}, ((erlang:get({local, ?MODULE, 'N77449', i}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        case ((erlang:get({local, ?MODULE, 'N77449', depth}) =/= 0) orelse erlang:get({local, ?MODULE, 'N77449', quoted})) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unbalanced expression ", Expression])});
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N77449', last})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N77449'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

term(Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        Term = (erlang:get({Value, '$class'})):trim(Value),
        case lists:prefix("this.gdUtil.", Term) of
            true ->
            throw({'$return', string:slice(Term, string:length("this.gdUtil."))});
            false -> ok
        end,
        case lists:prefix("gdUtil.", Term) of
            true ->
            throw({'$return', string:slice(Term, string:length("gdUtil."))});
            false -> ok
        end,
        Term
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

path(Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        Name = (erlang:get({Value, '$class'})):trim(Value),
        case lists:prefix("this.globals.", Name) of
            true ->
            throw({'$return', string:slice(Name, string:length("this.globals."))});
            false -> ok
        end,
        case lists:prefix("this.gameGlobals.", Name) of
            true ->
            throw({'$return', string:slice(Name, string:length("this.gameGlobals."))});
            false -> ok
        end,
        case lists:prefix("globals.", Name) of
            true ->
            throw({'$return', string:slice(Name, string:length("globals."))});
            false -> ok
        end,
        case lists:prefix("gameGlobals.", Name) of
            true ->
            throw({'$return', string:slice(Name, string:length("gameGlobals."))});
            false -> ok
        end,
        case lists:prefix("this.", Name) of
            true ->
            throw({'$return', string:slice(Name, string:length("this."))});
            false -> ok
        end,
        Name
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
scope(This, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        try
        case (lists:prefix("this.gameGlobals.", Expression) orelse lists:prefix("gameGlobals.", Expression)) of
            true ->
            throw({'$return', erlang:get({This, game})});
            false -> ok
        end,
        case (lists:prefix("this.", Expression) orelse lists:prefix("globals.", Expression)) of
            true ->
            throw({'$return', erlang:get({This, scene})});
            false -> ok
        end,
        (erlang:get({This, '$class'})):owner(This, Expression)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

stringValue(Value) ->
        try
        case allbinary_java:instance_of(Value, 'Number') of
            true ->
            Number = Value,
            case ((erlang:get({Number, '$class'})):doubleValue(Number) =:= (erlang:get({Number, '$class'})):longValue(Number)) of
                true ->
                throw({'$return', allbinary_java:to_string((erlang:get({Number, '$class'})):longValue(Number))});
                false -> ok
            end;
            false -> ok
        end,
        allbinary_java:to_string(Value)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
variableText(This, Owner, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        Open = allbinary_java:index_of(Path, $[),
        case (((Open > 0) andalso lists:suffix("]", Path)) andalso (not (string:find(Path, "][") =/= nomatch))) of
            true ->
            Base = string:slice(Path, 0, (Open) - (0)),
            case (fun(Target_N80147) -> (erlang:get({Target_N80147, '$class'})):has(Target_N80147, Owner, Base) end)(erlang:get({This, variables})) of
                true ->
                Array = (fun(Target_N80208) -> (erlang:get({Target_N80208, '$class'})):get(Target_N80208, Owner, Base) end)(erlang:get({This, variables})),
                case (fun(Target_N80265) -> (erlang:get({Target_N80265, '$class'})):isArray(Target_N80265) end)(erlang:get({Array, '$class'})) of
                    true ->
                    Index = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Path, (((Open + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Path) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((Open + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
                    case ((Index < 0) orelse (Index >= 'JavaArray':getLength(Array))) of
                        true ->
                        throw({'$return', ""});
                        false -> ok
                    end,
                    throw({'$return', 'GDInstructionOperands':stringValue('JavaArray':get(Array, Index))});
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        case (not (fun(Target_N80562) -> (erlang:get({Target_N80562, '$class'})):has(Target_N80562, Owner, Path) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', ""});
            false -> ok
        end,
        'GDInstructionOperands':stringValue((fun(Target_N80637) -> (erlang:get({Target_N80637, '$class'})):get(Target_N80637, Owner, Path) end)(erlang:get({This, variables})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

channel(Hue, Saturation, Lightness, Offset) when is_number(Hue), is_number(Saturation), is_number(Lightness), is_integer(Offset) ->
        K = (((float(Offset) + (Hue / 30.0))) rem 12.0),
        Amplitude = (Saturation * erlang:min(Lightness, (1.0 - Lightness))),
        Factor = erlang:max((-1), erlang:min(1, erlang:min((K - 3.0), (9.0 - K)))),
        trunc(erlang:round((255.0 * ((Lightness - (Amplitude * Factor)))))).

% throws Exception
rgbMean(This, Arguments) when (is_list(Arguments) orelse Arguments =:= undefined) ->
        Last = 'GDInstructionOperands':operator(Arguments, ","),
        First = 'GDInstructionOperands':operator((erlang:get({Arguments, '$class'})):substring(Arguments, 0, Last), ","),
        Low = 'GDRichText':rgb((erlang:get({This, '$class'})):text(This, (erlang:get({Arguments, '$class'})):substring(Arguments, 0, First))),
        High = 'GDRichText':rgb((erlang:get({This, '$class'})):text(This, (erlang:get({Arguments, '$class'})):substring(Arguments, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Last))),
        Ratio = (erlang:get({This, '$class'})):number(This, (erlang:get({Arguments, '$class'})):substring(Arguments, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        Color = 'StringBuilder':new(),
        lists:foreach(fun(Shift) ->
            case (Shift < 16) of
                true ->
                (erlang:get({Color, '$class'})):append(Color, [$;]);
                false -> ok
            end,
            A = (((((Low) band 16#FFFFFFFF) bsr (Shift))) band 255),
            B = (((((High) band 16#FFFFFFFF) bsr (Shift))) band 255),
            (erlang:get({Color, '$class'})):append(Color, erlang:max(0, erlang:min(255, trunc(erlang:round((float(A) + (Ratio * float(((((B - A) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))))))))
        end, allbinary_java:seq(16, 0, -8)),
        begin ReleaseValue_N82127 = (erlang:get({Color, '$class'})):toString(Color), allbinary_java:release(Color), ReleaseValue_N82127 end.

% throws Exception
hslToRgb(This, Arguments) when (is_list(Arguments) orelse Arguments =:= undefined) ->
        Last = 'GDInstructionOperands':operator(Arguments, ","),
        case (Last =< 0) of
            true ->
            erlang:error({'IllegalArgumentException', "Expected HSL components"});
            false -> ok
        end,
        First = 'GDInstructionOperands':operator((erlang:get({Arguments, '$class'})):substring(Arguments, 0, Last), ","),
        case ((First =< 0) orelse ('GDInstructionOperands':operator((erlang:get({Arguments, '$class'})):substring(Arguments, 0, First), ",") >= 0)) of
            true ->
            erlang:error({'IllegalArgumentException', "Expected three HSL components"});
            false -> ok
        end,
        Hue = (((((erlang:get({This, '$class'})):number(This, (erlang:get({Arguments, '$class'})):substring(Arguments, 0, First)) rem 360.0) + 360.0)) rem 360.0),
        Saturation = allbinary_java:divide(erlang:max(0, erlang:min(100, (erlang:get({This, '$class'})):number(This, (erlang:get({Arguments, '$class'})):substring(Arguments, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Last)))), 100),
        Lightness = allbinary_java:divide(erlang:max(0, erlang:min(100, (erlang:get({This, '$class'})):number(This, (erlang:get({Arguments, '$class'})):substring(Arguments, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))), 100),
        allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(['GDInstructionOperands':channel(Hue, Saturation, Lightness, 0), ";"]), 'GDInstructionOperands':channel(Hue, Saturation, Lightness, 8)]), ";"]), 'GDInstructionOperands':channel(Hue, Saturation, Lightness, 4)]).

% throws Exception
cameraLayer(This, Arguments) when (is_list(Arguments) orelse Arguments =:= undefined) ->
        Comma = 'GDInstructionOperands':operator(Arguments, ","),
        (erlang:get({This, '$class'})):text(This, case (Comma < 0) of true -> Arguments; false -> (erlang:get({Arguments, '$class'})):substring(Arguments, 0, Comma) end).

% throws Exception
structurePath(This, Raw) when (is_list(Raw) orelse Raw =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N83354'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N83354'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N83354', start}, {local, ?MODULE, 'N83354', open}]] end,
        try
        try
        Path = 'GDInstructionOperands':path(Raw),
        Result = 'StringBuilder':new(),
        erlang:put({local, ?MODULE, 'N83354', start}, 0),
        erlang:put({local, ?MODULE, 'N83354', open}, allbinary_java:index_of(Path, $[)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N83354', open}) >= 0) of true ->
            End = allbinary_java:index_of(Path, $], erlang:get({local, ?MODULE, 'N83354', open})),
            case (End =:= (-1)) of
                true ->
                throw({'$return', begin ReleaseValue_N83641 = Path, allbinary_java:release(Result), ReleaseValue_N83641 end});
                false -> ok
            end,
            Identifier = string:slice(Path, (((erlang:get({local, ?MODULE, 'N83354', open}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (End) - ((((erlang:get({local, ?MODULE, 'N83354', open}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            Base = string:slice(Path, 0, (erlang:get({local, ?MODULE, 'N83354', open})) - (0)),
            ArrayOwner = (erlang:get({This, '$class'})):owner(This, Base),
            case (((erlang:get({local, ?MODULE, 'N83354', start}) =:= 0) andalso (fun(Target_N83883) -> (erlang:get({Target_N83883, '$class'})):has(Target_N83883, ArrayOwner, Base) end)(erlang:get({This, variables}))) andalso (fun(Target_N83922) -> (erlang:get({Target_N83922, '$class'})):isArray(Target_N83922) end)(allbinary_java:get_class((fun(Target_N83936) -> (erlang:get({Target_N83936, '$class'})):get(Target_N83936, ArrayOwner, Base) end)(erlang:get({This, variables}))))) of
                true ->
                (fun(Target_N84545) -> (erlang:get({Target_N84545, '$class'})):append(Target_N84545, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Identifier))) end)((fun(Target_N84552) -> (erlang:get({Target_N84552, '$class'})):append(Target_N84552, [$.]) end)((erlang:get({Result, '$class'})):append(Result, Base)));
                false ->
                case ((allbinary_java:index_of(Identifier, $.) > 0) andalso (not lists:prefix("\"", Identifier))) of
                true ->
                (fun(Target_N84442) -> (erlang:get({Target_N84442, '$class'})):append(Target_N84442, (erlang:get({This, '$class'})):text(This, Identifier)) end)((fun(Target_N84449) -> (erlang:get({Target_N84449, '$class'})):append(Target_N84449, [$.]) end)((erlang:get({Result, '$class'})):append(Result, Path, erlang:get({local, ?MODULE, 'N83354', start}), erlang:get({local, ?MODULE, 'N83354', open}))));
                false ->
                case (fun(Target_N84048) -> (erlang:get({Target_N84048, '$class'})):containsKey(Target_N84048, Identifier) end)(erlang:get({This, arguments})) of
                true ->
                (fun(Target_N84331) -> (erlang:get({Target_N84331, '$class'})):append(Target_N84331, (fun(Target_N84398) -> (erlang:get({Target_N84398, '$class'})):get(Target_N84398, Identifier) end)(erlang:get({This, arguments}))) end)((fun(Target_N84338) -> (erlang:get({Target_N84338, '$class'})):append(Target_N84338, [$.]) end)((erlang:get({Result, '$class'})):append(Result, Path, erlang:get({local, ?MODULE, 'N83354', start}), erlang:get({local, ?MODULE, 'N83354', open}))));
                false ->
                case (lists:prefix("\"", Identifier) orelse lists:suffix(")", Identifier)) of
                true ->
                (fun(Target_N84228) -> (erlang:get({Target_N84228, '$class'})):append(Target_N84228, (erlang:get({This, '$class'})):text(This, Identifier)) end)((fun(Target_N84235) -> (erlang:get({Target_N84235, '$class'})):append(Target_N84235, [$.]) end)((erlang:get({Result, '$class'})):append(Result, Path, erlang:get({local, ?MODULE, 'N83354', start}), erlang:get({local, ?MODULE, 'N83354', open}))));
                false ->
                (fun(Target_N84140) -> (erlang:get({Target_N84140, '$class'})):append(Target_N84140, Identifier) end)((fun(Target_N84147) -> (erlang:get({Target_N84147, '$class'})):append(Target_N84147, [$.]) end)((erlang:get({Result, '$class'})):append(Result, Path, erlang:get({local, ?MODULE, 'N83354', start}), erlang:get({local, ?MODULE, 'N83354', open}))))
            end
            end
            end
            end,
            erlang:put({local, ?MODULE, 'N83354', start}, (((End + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N83354', open}, allbinary_java:index_of(Path, $[, erlang:get({local, ?MODULE, 'N83354', start}))),
            Loop();
        false -> ok end end)(),
        begin ReleaseValue_N84734 = (fun(Target_N84737) -> (erlang:get({Target_N84737, '$class'})):toString(Target_N84737) end)((erlang:get({Result, '$class'})):append(Result, string:slice(Path, erlang:get({local, ?MODULE, 'N83354', start})))), allbinary_java:release(Result), ReleaseValue_N84734 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N83354'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
objectText(This, Name, Field) when (is_list(Name) orelse Name =:= undefined), (is_list(Field) orelse Field =:= undefined) ->
        try
        (erlang:get({This, '$class'})):collect(This, Name, erlang:get({This, 'other_pGDInstructionOperands'})),
        case (fun(Target_N84893) -> (erlang:get({Target_N84893, '$class'})):isEmpty(Target_N84893) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
            true ->
            throw({'$return', ""});
            false -> ok
        end,
        Owner = allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}),
        case (fun(Target_N85001) -> (erlang:get({Target_N85001, '$class'})):has(Target_N85001, Owner, Field) end)(erlang:get({This, variables})) of true -> (erlang:get({This, '$class'})):variableText(This, Owner, Field); false -> "" end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
choose(This, Argument) when (is_list(Argument) orelse Argument =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N85159', choices}, (fun(Target_N85185) -> (erlang:get({Target_N85185, '$class'})):split(Target_N85185, ",", (-1)) end)((erlang:get({This, '$class'})):text(This, Argument))),
        array:get((fun(Target_N85258) -> (erlang:get({Target_N85258, '$class'})):'Random'(Target_N85258, (((array:size(erlang:get({local, ?MODULE, 'N85159', choices})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, util})), erlang:get({local, ?MODULE, 'N85159', choices})).

parseChoice(Raw) when (is_list(Raw) orelse Raw =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N85375'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N85375'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N85375', index}, {local, ?MODULE, 'N85375', digits}]] end,
        try
        try
        Value = string:trim(Raw),
        erlang:put({local, ?MODULE, 'N85375', index}, case ((erlang:get({Value, '$class'})):startsWith(Value, "+") orelse (erlang:get({Value, '$class'})):startsWith(Value, "-")) of true -> 1; false -> 0 end),
        Start = erlang:get({local, ?MODULE, 'N85375', index}),
        (fun Loop() -> case (((erlang:get({local, ?MODULE, 'N85375', index}) < (erlang:get({Value, '$class'})):length(Value)) andalso ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) >= $0)) andalso ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =< $9)) of true ->
            erlang:put({local, ?MODULE, 'N85375', index}, ((erlang:get({local, ?MODULE, 'N85375', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N85375', digits}, (((erlang:get({local, ?MODULE, 'N85375', index}) - Start) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        case ((erlang:get({local, ?MODULE, 'N85375', index}) < (erlang:get({Value, '$class'})):length(Value)) andalso ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =:= $.)) of
            true ->
            erlang:put({local, ?MODULE, 'N85375', index}, ((erlang:get({local, ?MODULE, 'N85375', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (fun Loop() -> case (((erlang:get({local, ?MODULE, 'N85375', index}) < (erlang:get({Value, '$class'})):length(Value)) andalso ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) >= $0)) andalso ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =< $9)) of true ->
                erlang:put({local, ?MODULE, 'N85375', index}, ((erlang:get({local, ?MODULE, 'N85375', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                erlang:put({local, ?MODULE, 'N85375', digits}, ((erlang:get({local, ?MODULE, 'N85375', digits}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)();
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N85375', digits}) =:= 0) of
            true ->
            throw({'$return', 'Double':'NaN'()});
            false -> ok
        end,
        case ((erlang:get({local, ?MODULE, 'N85375', index}) < (erlang:get({Value, '$class'})):length(Value)) andalso ((((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =:= $E) orelse ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =:= $e)))) of
            true ->
            Exp = allbinary_java:first(erlang:get({local, ?MODULE, 'N85375', index}), erlang:put({local, ?MODULE, 'N85375', index}, ((erlang:get({local, ?MODULE, 'N85375', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            case ((erlang:get({local, ?MODULE, 'N85375', index}) < (erlang:get({Value, '$class'})):length(Value)) andalso ((((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =:= $-) orelse ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =:= $+)))) of
                true ->
                erlang:put({local, ?MODULE, 'N85375', index}, ((erlang:get({local, ?MODULE, 'N85375', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            After = erlang:get({local, ?MODULE, 'N85375', index}),
            (fun Loop() -> case (((erlang:get({local, ?MODULE, 'N85375', index}) < (erlang:get({Value, '$class'})):length(Value)) andalso ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) >= $0)) andalso ((erlang:get({Value, '$class'})):charAt(Value, erlang:get({local, ?MODULE, 'N85375', index})) =< $9)) of true ->
                erlang:put({local, ?MODULE, 'N85375', index}, ((erlang:get({local, ?MODULE, 'N85375', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)(),
            case (erlang:get({local, ?MODULE, 'N85375', index}) =:= After) of
                true ->
                erlang:put({local, ?MODULE, 'N85375', index}, Exp);
                false -> ok
            end;
            false -> ok
        end,
        'Double':parseDouble((erlang:get({Value, '$class'})):substring(Value, 0, erlang:get({local, ?MODULE, 'N85375', index})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N85375'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

digits(This, Value, Size) when is_integer(Value), is_integer(Size) ->
        Text = allbinary_java:to_string(Value),
        case ((erlang:get({Text, '$class'})):length(Text) < Size) of true -> allbinary_java:string_concat([string:slice("000", 0, ((((Size - (erlang:get({Text, '$class'})):length(Text)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), Text]); false -> Text end.

% throws Exception
text(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        Expression = 'GDInstructionOperands':term(Value),
        case ((Expression =:= "") orelse (Expression =:= "EMPTY_STRING")) of
            true ->
            throw({'$return', ""});
            false -> ok
        end,
        Plus = 'GDInstructionOperands':operator(Expression, "+"),
        case (Plus > 0) of
            true ->
            throw({'$return', ((erlang:get({This, '$class'})):text(This, string:slice(Expression, 0, (Plus) - (0))) + (erlang:get({This, '$class'})):text(This, string:slice(Expression, (((Plus + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))});
            false -> ok
        end,
        case lists:prefix("\"", Expression) of
            true ->
            throw({'$return', 'GDInstructionOperands':unquote(Expression)});
            false -> ok
        end,
        case lists:suffix(".ClickedButtonId()", Expression) of
            true ->
            ObjectName = 'GDInstructionOperands':path(string:slice(Expression, 0, (allbinary_java:index_of(Expression, ".ClickedButtonId()")) - (0))),
            throw({'$return', (fun(Target_N87458) -> (erlang:get({Target_N87458, '$class'})):getOrDefault(Target_N87458, ObjectName, "") end)(erlang:get({erlang:get({This, state}), titleClicks}))});
            false -> ok
        end,
        Open = allbinary_java:index_of(Expression, $(),
        case ((Open >= 0) andalso lists:suffix(")", Expression)) of
            true ->
            Function = string:slice(Expression, 0, (Open) - (0)),
            Arg = string:trim(string:slice(Expression, (((Open + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((Open + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
            case lists:prefix("DialogueTree::", Function) of
                true ->
                Operation = 'GDInstructionOperands':term(string:slice(Function, string:length("DialogueTree::"))),
                case ("Option" =:= Operation) of
                    true ->
                    throw({'$return', (fun(Target_N87927) -> (erlang:get({Target_N87927, '$class'})):option(Target_N87927, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)(erlang:get({erlang:get({This, state}), dialogue}))});
                    false -> ok
                end,
                case ("OptionsCount" =:= Operation) of
                    true ->
                    throw({'$return', allbinary_java:to_string((fun(Target_N88042) -> (erlang:get({Target_N88042, '$class'})):optionCount(Target_N88042) end)(erlang:get({erlang:get({This, state}), dialogue})))});
                    false -> ok
                end,
                throw({'$return', (fun(Target_N88078) -> (erlang:get({Target_N88078, '$class'})):expression(Target_N88078, Operation, 'GDInstructionOperands':unquote(Arg)) end)(erlang:get({erlang:get({This, state}), dialogue}))});
                false -> ok
            end,
            case (((lists:suffix(".PickedChoice", Function) orelse lists:suffix(".FocusedChoice", Function)) orelse lists:suffix(".Speaker", Function)) orelse lists:suffix(".Portrait", Function)) of
                true ->
                (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, (allbinary_java:index_of(Function, $.)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                case (not (fun(Target_N88344) -> (erlang:get({Target_N88344, '$class'})):isEmpty(Target_N88344) end)(erlang:get({This, 'other_pGDInstructionOperands'}))) of
                    true ->
                    Box = allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), dialogueBox}),
                    case (Box =/= erlang:get(allbinary_java:static_key('GDDialogueBox', 'EMPTY'))) of
                        true ->
                        case lists:suffix(".PickedChoice", Function) of
                            true ->
                            throw({'$return', (erlang:get({Box, '$class'})):picked(Box, (fun(Target_N88524) -> (erlang:get({Target_N88524, '$class'})):frameIndex(Target_N88524) end)(erlang:get({This, state})))});
                            false -> ok
                        end,
                        case lists:suffix(".FocusedChoice", Function) of
                            true ->
                            throw({'$return', (erlang:get({Box, '$class'})):focusedChoice(Box)});
                            false -> ok
                        end,
                        case lists:suffix(".Speaker", Function) of
                            true ->
                            throw({'$return', (erlang:get({Box, '$class'})):speaker(Box)});
                            false -> ok
                        end,
                        throw({'$return', (erlang:get({Box, '$class'})):portrait(Box)});
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            case ((lists:suffix(".SelectedItem", Function) orelse lists:suffix(".LockedItemChoice", Function)) orelse lists:suffix(".FocusedItem", Function)) of
                true ->
                (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, (allbinary_java:index_of(Function, $.)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                case (fun(Target_N88851) -> (erlang:get({Target_N88851, '$class'})):isEmpty(Target_N88851) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                    true ->
                    throw({'$return', ""});
                    false -> ok
                end,
                Owner = (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})),
                case (erlang:get({Owner, characterSelector}) =/= erlang:get(allbinary_java:static_key('GDCharacterSelector', 'EMPTY'))) of
                    true ->
                    case lists:suffix(".LockedItemChoice", Function) of
                        true ->
                        throw({'$return', (fun(Target_N89024) -> (erlang:get({Target_N89024, '$class'})):lockedChoice(Target_N89024) end)(erlang:get({Owner, characterSelector}))});
                        false -> ok
                    end,
                    case lists:suffix(".FocusedItem", Function) of
                        true ->
                        throw({'$return', (fun(Target_N89086) -> (erlang:get({Target_N89086, '$class'})):focused(Target_N89086) end)(erlang:get({Owner, characterSelector}))});
                        false -> ok
                    end,
                    throw({'$return', (fun(Target_N89117) -> (erlang:get({Target_N89117, '$class'})):selected(Target_N89117) end)(erlang:get({Owner, characterSelector}))});
                    false -> ok
                end,
                throw({'$return', (erlang:get({This, '$class'})):variableText(This, allbinary_java:handout({Owner, gdObject}), "SelectedItemId")});
                false -> ok
            end,
            case ((lists:suffix(".ItemIcon", Function) orelse lists:suffix(".EquippedItem", Function)) orelse lists:suffix(".FailureReason", Function)) of
                true ->
                (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, (allbinary_java:index_of(Function, $.)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                case (fun(Target_N89351) -> (erlang:get({Target_N89351, '$class'})):isEmpty(Target_N89351) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                    true ->
                    throw({'$return', ""});
                    false -> ok
                end,
                Shop = erlang:get({(fun(Target_N89411) -> (erlang:get({Target_N89411, '$class'})):get(Target_N89411, 0) end)(erlang:get({This, 'other_pGDInstructionOperands'})), shop}),
                case lists:suffix(".FailureReason", Function) of
                    true ->
                    throw({'$return', (erlang:get({Shop, '$class'})):failure(Shop)});
                    false -> ok
                end,
                throw({'$return', case lists:suffix(".ItemIcon", Function) of true -> (erlang:get({Shop, '$class'})):image(Shop, (erlang:get({This, '$class'})):text(This, Arg)); false -> (erlang:get({Shop, '$class'})):equipped(Shop, (erlang:get({This, '$class'})):text(This, Arg)) end});
                false -> ok
            end,
            case ((Function =:= "SettingsDialog::ChoiceValue") orelse (Function =:= "SettingsDialog::this.gdUtil.ChoiceValue")) of
                true ->
                throw({'$return', (fun(Target_N89686) -> (erlang:get({Target_N89686, '$class'})):label(Target_N89686, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({erlang:get({This, state}), dialogs}))});
                false -> ok
            end,
            case ((string:find(Function, ".Swipe::") =/= nomatch) andalso lists:suffix("Average4Direction", Function)) of
                true ->
                throw({'$return', (fun(Target_N89804) -> (erlang:get({Target_N89804, '$class'})):average(Target_N89804, false) end)(erlang:get({erlang:get({This, state}), objectSwipe}))});
                false -> ok
            end,
            case ((string:find(Function, ".Swipe::") =/= nomatch) andalso lists:suffix("Average8Direction", Function)) of
                true ->
                throw({'$return', (fun(Target_N89904) -> (erlang:get({Target_N89904, '$class'})):average(Target_N89904, true) end)(erlang:get({erlang:get({This, state}), objectSwipe}))});
                false -> ok
            end,
            begin
                Switch_N89942 = Function,
                case lists:member(Switch_N89942, [""]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):text(This, Arg)}); false ->
                case lists:member(Switch_N89942, ["FileSystem.DesktopPath", "FileSystem::DesktopPath", "FileSystem::this.gdUtil.DesktopPath"]) of true ->
                    throw({'$return', (fun(Target_N90040) -> (erlang:get({Target_N90040, '$class'})):desktopPath(Target_N90040) end)('GDDirectories':getInstance())}); false ->
                case lists:member(Switch_N89942, ["FileSystem.DocumentsPath", "FileSystem::DocumentsPath", "FileSystem::this.gdUtil.DocumentsPath"]) of true ->
                    throw({'$return', (fun(Target_N90110) -> (erlang:get({Target_N90110, '$class'})):documentsPath(Target_N90110) end)('GDDirectories':getInstance())}); false ->
                case lists:member(Switch_N89942, ["FileSystem.PathDelimiter", "FileSystem::PathDelimiter", "FileSystem::this.gdUtil.PathDelimiter"]) of true ->
                    throw({'$return', allbinary_java:to_string('FileSystem':'PathDelimiter'())}); false ->
                case lists:member(Switch_N89942, ["FileSystem.UserHomePath", "FileSystem::UserHomePath", "FileSystem::this.gdUtil.UserHomePath"]) of true ->
                    throw({'$return', 'FileSystem':'UserHomePath'()}); false ->
                case lists:member(Switch_N89942, ["FileSystem.DirectoryName", "FileSystem::DirectoryName", "FileSystem::this.gdUtil.DirectoryName"]) of true ->
                    throw({'$return', 'FileSystem':'DirectoryName'((erlang:get({This, '$class'})):text(This, Arg))}); false ->
                case lists:member(Switch_N89942, ["FileSystem.ExtensionName", "FileSystem::ExtensionName", "FileSystem::this.gdUtil.ExtensionName"]) of true ->
                    throw({'$return', 'FileSystem':'ExtensionName'((erlang:get({This, '$class'})):text(This, Arg))}); false ->
                case lists:member(Switch_N89942, ["LastPressedKey"]) of true ->
                    throw({'$return', (fun(Target_N90471) -> (erlang:get({Target_N90471, '$class'})):lastPressedKey(Target_N90471) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N89942, ["Toolbar::SelectedTool", "Toolbar::this.gdUtil.SelectedTool"]) of true ->
                    throw({'$return', allbinary_java:handout({erlang:get({This, state}), selectedTool})}); false ->
                case lists:member(Switch_N89942, ["NewLine"]) of true ->
                    throw({'$return', "\n"}); false ->
                case lists:member(Switch_N89942, ["GetArgumentAsString"]) of true ->
                    throw({'$return', 'GDInstructionOperands':stringValue((fun(Target_N90603) -> (erlang:get({Target_N90603, '$class'})):getOrDefault(Target_N90603, 'GDInstructionOperands':unquote(Arg), "") end)(erlang:get({This, arguments})))}); false ->
                case lists:member(Switch_N89942, ["VariableString"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):variableText(This, (erlang:get({This, '$class'})):scope(This, Arg), case (string:find(Arg, "[") =/= nomatch) of true -> (erlang:get({This, '$class'})):structurePath(This, Arg); false -> 'GDInstructionOperands':path(Arg) end)}); false ->
                case lists:member(Switch_N89942, ["GlobalVariableString"]) of true ->
                    GlobalTextPath = case ((string:find(Arg, "][") =/= nomatch) orelse (string:find(Arg, ".") =/= nomatch)) of true -> (erlang:get({This, '$class'})):structurePath(This, Arg); false -> 'GDInstructionOperands':path(Arg) end,
                    case (fun(Target_N90948) -> (erlang:get({Target_N90948, '$class'})):containsKey(Target_N90948, GlobalTextPath) end)(erlang:get({erlang:get({This, game}), implicitStructureStrings})) of
                        true ->
                        throw({'$return', (fun(Target_N90994) -> (erlang:get({Target_N90994, '$class'})):get(Target_N90994, GlobalTextPath) end)(erlang:get({erlang:get({This, game}), implicitStructureStrings}))});
                        false -> ok
                    end,
                    throw({'$return', (erlang:get({This, '$class'})):variableText(This, erlang:get({This, game}), GlobalTextPath)}); false ->
                case lists:member(Switch_N89942, ["Choose::RandomString", "Choose::this.gdUtil.RandomString"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):choose(This, Arg)}); false ->
                case lists:member(Switch_N89942, ["ArrayTools::Join", "ArrayTools::this.gdUtil.Join"]) of true ->
                    Comma = 'GDInstructionOperands':operator(Arg, ","),
                    Source = string:trim(string:slice(Arg, 0, (Comma) - (0))),
                    Values = (fun(Target_N91309) -> (erlang:get({Target_N91309, '$class'})):get(Target_N91309, (erlang:get({This, '$class'})):scope(This, Source), 'GDInstructionOperands':path(Source)) end)(erlang:get({This, variables})),
                    case (not allbinary_java:instance_of(Values, '')) of
                        true ->
                        throw({'$return', ""});
                        false -> ok
                    end,
                    throw({'$return', allbinary_java:string_join((erlang:get({This, '$class'})):text(This, string:slice(Arg, (((Comma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), Values)}); false ->
                case lists:member(Switch_N89942, ["StrReplaceAll", "StrReplaceOne"]) of true ->
                    Last = 'GDInstructionOperands':operator(Arg, ","),
                    First = 'GDInstructionOperands':operator(string:slice(Arg, 0, (Last) - (0)), ","),
                    Whole = (erlang:get({This, '$class'})):text(This, string:slice(Arg, 0, (First) - (0))),
                    Find = (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Last) - ((((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                    Replacement = (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    case (Function =:= "StrReplaceAll") of
                        true ->
                        throw({'$return', (erlang:get({Whole, '$class'})):replace(Whole, Find, Replacement)});
                        false -> ok
                    end,
                    Found = allbinary_java:index_of(Whole, Find),
                    throw({'$return', case (Found < 0) of true -> Whole; false -> allbinary_java:string_concat([allbinary_java:string_concat([string:slice(Whole, 0, (Found) - (0)), Replacement]), string:slice(Whole, (((Found + string:length(Find)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))]) end}); false ->
                case lists:member(Switch_N89942, ["SubStr"]) of true ->
                    End = 'GDInstructionOperands':operator(Arg, ","),
                    Split = 'GDInstructionOperands':operator(string:slice(Arg, 0, (End) - (0)), ","),
                    Original = (erlang:get({This, '$class'})):text(This, string:slice(Arg, 0, (Split) - (0))),
                    Begin = erlang:min(string:length(Original), erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Split + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (End) - ((((Split + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))))),
                    Length = erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((End + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
                    throw({'$return', string:slice(Original, Begin, ((Begin + erlang:min(Length, (((string:length(Original) - Begin) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) - (Begin))}); false ->
                case lists:member(Switch_N89942, ["VoiceRecognition::RetrieveStatus", "VoiceRecognition::this.gdUtil.RetrieveStatus"]) of true ->
                    throw({'$return', (fun(Target_N92873) -> (erlang:get({Target_N92873, '$class'})):status(Target_N92873) end)(erlang:get({erlang:get({This, state}), voiceRecognition}))}); false ->
                case lists:member(Switch_N89942, ["VoiceRecognition::RetrieveError", "VoiceRecognition::this.gdUtil.RetrieveError"]) of true ->
                    throw({'$return', (fun(Target_N92933) -> (erlang:get({Target_N92933, '$class'})):error(Target_N92933) end)(erlang:get({erlang:get({This, state}), voiceRecognition}))}); false ->
                case lists:member(Switch_N89942, ["VoiceRecognition::RetrievetResultText", "VoiceRecognition::this.gdUtil.RetrievetResultText"]) of true ->
                    throw({'$return', (fun(Target_N92993) -> (erlang:get({Target_N92993, '$class'})):result(Target_N92993) end)(erlang:get({erlang:get({This, state}), voiceRecognition}))}); false ->
                case lists:member(Switch_N89942, ["Gamepads::this.gdUtil.GamepadType"]) of true ->
                    throw({'$return', (fun(Target_N93040) -> (erlang:get({Target_N93040, '$class'})):gamepadType(Target_N93040, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N89942, ["Gamepads::this.gdUtil.LastButtonString"]) of true ->
                    LayoutComma = 'GDInstructionOperands':operator(Arg, ","),
                    throw({'$return', (fun(Target_N93173) -> (erlang:get({Target_N93173, '$class'})):lastGamepadButton(Target_N93173, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (LayoutComma) - (0)))), (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((LayoutComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N89942, ["CommonUtils::this.gdUtil.ToLocaleString"]) of true ->
                    throw({'$return', (fun(Target_N93318) -> (erlang:get({Target_N93318, '$class'})):format(Target_N93318, (erlang:get({This, '$class'})):number(This, Arg)) end)('NumberFormat':getNumberInstance())}); false ->
                case lists:member(Switch_N89942, ["TimeFormatter::ClipTime", "TimeFormatter::this.gdUtil.ClipTime"]) of true ->
                    begin
                        Seconds = erlang:max(0, erlang:round((erlang:get({This, '$class'})):number(This, Arg))),
                        Partial = allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({This, '$class'})):digits(This, ((Seconds div 60) rem 60), 2), ":"]), (erlang:get({This, '$class'})):digits(This, (Seconds rem 60), 2)]),
                        throw({'$return', case (Seconds < 3600) of true -> Partial; false -> allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({This, '$class'})):digits(This, (Seconds div 3600), 2), ":"]), Partial]) end})
                    end; false ->
                case lists:member(Switch_N89942, ["TimeFormatter::this.gdUtil.SecondsToHHMMSS000"]) of true ->
                    Millis = allbinary_java:math_floorMod(allbinary_java:d2l((((erlang:get({This, '$class'})):number(This, Arg) * 1000.0))), 86400000),
                    Clock = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({This, '$class'})):digits(This, (Millis div 3600000), 2), ":"]), (erlang:get({This, '$class'})):digits(This, ((Millis div 60000) rem 60), 2)]), ":"]), (erlang:get({This, '$class'})):digits(This, ((Millis div 1000) rem 60), 2)]), "."]), (erlang:get({This, '$class'})):digits(This, (Millis rem 1000), 3)]),
                    throw({'$return', case (Millis < 3600000) of true -> string:slice(Clock, 3); false -> Clock end}); false ->
                case lists:member(Switch_N89942, ["PlayerAuthentication::this.gdUtil.Username"]) of true ->
                    throw({'$return', ""}); false ->
                case lists:member(Switch_N89942, ["SwipeGesture::Layer", "SwipeGesture::this.gdUtil.Layer"]) of true ->
                    throw({'$return', erlang:get({erlang:get({erlang:get({This, state}), swipe}), layer})}); false ->
                case lists:member(Switch_N89942, ["LargeNumberToString", "ToString"]) of true ->
                    throw({'$return', 'GDInstructionOperands':stringValue((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N89942, ["PlayingCard::Color", "PlayingCard::this.gdUtil.Color"]) of true ->
                    throw({'$return', 'GDInstructionOperands':cardColor((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N89942, ["ColorConversion::HslToRgb", "ColorConversion::this.gdUtil.HslToRgb"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):hslToRgb(This, Arg)}); false ->
                case lists:member(Switch_N89942, ["ColorConversion::RgbMean", "ColorConversion::this.gdUtil.RgbMean"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):rgbMean(This, Arg)}); false ->
                begin
                    case (lists:suffix(".VariableString", Function) andalso (erlang:get({This, selected}) < (fun(Target_N94517) -> (erlang:get({Target_N94517, '$class'})):size(Target_N94517) end)(erlang:get({This, selection})))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N86935', anyType}, allbinary_java:handout({(fun(Target_N94568) -> (erlang:get({Target_N94568, '$class'})):get(Target_N94568, erlang:get({This, selected})) end)(erlang:get({This, selection})), gdObject})),
                        case (Function =:= allbinary_java:string_concat([erlang:get({erlang:get({local, ?MODULE, 'N86935', anyType}), name}), ".VariableString"])) of
                            true ->
                            throw({'$return', (erlang:get({This, '$class'})):variableText(This, erlang:get({local, ?MODULE, 'N86935', anyType}), 'GDInstructionOperands':path(Arg))});
                            false -> ok
                        end;
                        false -> ok
                    end,
                    case lists:suffix(".AnimationName", Function) of
                        true ->
                        (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, ((((string:length(Function) - string:length(".AnimationName")) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                        case (fun(Target_N94848) -> (erlang:get({Target_N94848, '$class'})):isEmpty(Target_N94848) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                            true ->
                            throw({'$return', ""});
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N86935', anyType}, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject})),
                        throw({'$return', (fun(Target_N94953) -> (erlang:get({Target_N94953, '$class'})):getAnimationFromIndex(Target_N94953, allbinary_java:handout({erlang:get({local, ?MODULE, 'N86935', anyType}), animation})) end)(erlang:get({local, ?MODULE, 'N86935', anyType}))});
                        false -> ok
                    end,
                    case lists:suffix(".ObjectName", Function) of
                        true ->
                        (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, ((((string:length(Function) - string:length(".ObjectName")) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                        throw({'$return', case (fun(Target_N95114) -> (erlang:get({Target_N95114, '$class'})):isEmpty(Target_N95114) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of true -> ""; false -> erlang:get({erlang:get({(fun(Target_N95147) -> (erlang:get({Target_N95147, '$class'})):get(Target_N95147, 0) end)(erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}), name}) end});
                        false -> ok
                    end,
                    case lists:suffix(".String", Function) of
                        true ->
                        (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, ((((string:length(Function) - string:length(".String")) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                        throw({'$return', case (fun(Target_N95306) -> (erlang:get({Target_N95306, '$class'})):isEmpty(Target_N95306) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of true -> ""; false -> (fun(Target_N95325) -> (erlang:get({Target_N95325, '$class'})):'Text'(Target_N95325) end)((fun(Target_N95332) -> (erlang:get({Target_N95332, '$class'})):get(Target_N95332, 0) end)(erlang:get({This, 'other_pGDInstructionOperands'}))) end});
                        false -> ok
                    end,
                    case lists:suffix("GDGameLayer.Text", Function) of
                        true ->
                        (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, ((((string:length(Function) - string:length("GDGameLayer.Text")) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                        throw({'$return', case (fun(Target_N95490) -> (erlang:get({Target_N95490, '$class'})):isEmpty(Target_N95490) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of true -> ""; false -> (fun(Target_N95509) -> (erlang:get({Target_N95509, '$class'})):'Text'(Target_N95509) end)((erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'}))) end});
                        false -> ok
                    end,
                    case lists:suffix(".VariableString", Function) of
                        true ->
                        throw({'$return', (erlang:get({This, '$class'})):objectText(This, string:slice(Function, 0, (allbinary_java:index_of(Function, $.)) - (0)), Arg)});
                        false -> ok
                    end,
                    case (lists:suffix(".Animation::Name", Function) orelse lists:suffix(".Animation::this.gdUtil.Name", Function)) of
                        true ->
                        (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, (allbinary_java:index_of(Function, $.)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                        case (fun(Target_N95794) -> (erlang:get({Target_N95794, '$class'})):isEmpty(Target_N95794) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                            true ->
                            throw({'$return', ""});
                            false -> ok
                        end,
                        Animated = allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}),
                        throw({'$return', (erlang:get({Animated, '$class'})):getAnimationFromIndex(Animated, allbinary_java:handout({Animated, animation}))});
                        false -> ok
                    end,
                    case lists:suffix(".AnimationName", Function) of
                        true ->
                        (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, ((((string:length(Function) - string:length(".AnimationName")) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                        case (fun(Target_N96057) -> (erlang:get({Target_N96057, '$class'})):isEmpty(Target_N96057) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                            true ->
                            throw({'$return', ""});
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N86935', anyType}, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject})),
                        throw({'$return', (fun(Target_N96162) -> (erlang:get({Target_N96162, '$class'})):getAnimationFromIndex(Target_N96162, allbinary_java:handout({erlang:get({local, ?MODULE, 'N86935', anyType}), animation})) end)(erlang:get({local, ?MODULE, 'N86935', anyType}))});
                        false -> ok
                    end,
                    case lists:suffix(".ObjectName", Function) of
                        true ->
                        case (not (fun(Target_N96239) -> (erlang:get({Target_N96239, '$class'})):isEmpty(Target_N96239) end)(erlang:get({erlang:get({This, state}), clickedObject}))) of
                            true ->
                            throw({'$return', allbinary_java:handout({erlang:get({This, state}), clickedObject})});
                            false -> ok
                        end,
                        (erlang:get({This, '$class'})):collect(This, string:slice(Function, 0, ((((string:length(Function) - 11) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
                        throw({'$return', case (fun(Target_N96381) -> (erlang:get({Target_N96381, '$class'})):isEmpty(Target_N96381) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of true -> ""; false -> erlang:get({erlang:get({(fun(Target_N96414) -> (erlang:get({Target_N96414, '$class'})):get(Target_N96414, 0) end)(erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}), name}) end});
                        false -> ok
                    end,
                    case lists:suffix(".Layer", Function) of
                        true ->
                        erlang:put({local, ?MODULE, 'N86935', name}, string:slice(Function, 0, ((((string:length(Function) - 6) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0))),
                        case allbinary_java:instance_of((fun(Target_N96570) -> (erlang:get({Target_N96570, '$class'})):get(Target_N96570, erlang:get({local, ?MODULE, 'N86935', name})) end)(erlang:get({This, arguments})), 'GDGameLayer') of
                            true ->
                            throw({'$return', allbinary_java:handout({erlang:get({((fun(Target_N96637) -> (erlang:get({Target_N96637, '$class'})):get(Target_N96637, erlang:get({local, ?MODULE, 'N86935', name})) end)(erlang:get({This, arguments}))), gdObject}), gdLayerName})});
                            false -> ok
                        end,
                        case ((erlang:get({This, selected}) < (fun(Target_N96705) -> (erlang:get({Target_N96705, '$class'})):size(Target_N96705) end)(erlang:get({This, selection}))) andalso (erlang:get({local, ?MODULE, 'N86935', name}) =:= erlang:get({erlang:get({(fun(Target_N96756) -> (erlang:get({Target_N96756, '$class'})):get(Target_N96756, erlang:get({This, selected})) end)(erlang:get({This, selection})), gdObject}), name}))) of
                            true ->
                            throw({'$return', allbinary_java:handout({erlang:get({(fun(Target_N96816) -> (erlang:get({Target_N96816, '$class'})):get(Target_N96816, erlang:get({This, selected})) end)(erlang:get({This, selection})), gdObject}), gdLayerName})});
                            false -> ok
                        end,
                        (erlang:get({This, '$class'})):collect(This, erlang:get({local, ?MODULE, 'N86935', name}), erlang:get({This, 'other_pGDInstructionOperands'})),
                        throw({'$return', case (fun(Target_N96898) -> (erlang:get({Target_N96898, '$class'})):isEmpty(Target_N96898) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of true -> ""; false -> allbinary_java:handout({erlang:get({(fun(Target_N96931) -> (erlang:get({Target_N96931, '$class'})):get(Target_N96931, 0) end)(erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}), gdLayerName}) end});
                        false -> ok
                    end,
                    throw({'$return', 'GDInstructionOperands':stringValue((erlang:get({This, '$class'})):number(This, Expression))}) end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end
            end;
            false -> ok
        end,
        case (fun(Target_N97023) -> (erlang:get({Target_N97023, '$class'})):containsKey(Target_N97023, Expression) end)(erlang:get({erlang:get({This, state}), eventNumbers})) of
            true ->
            throw({'$return', 'GDInstructionOperands':stringValue((fun(Target_N97086) -> (erlang:get({Target_N97086, '$class'})):get(Target_N97086, Expression) end)(erlang:get({erlang:get({This, state}), eventNumbers})))});
            false -> ok
        end,
        case (fun(Target_N97133) -> (erlang:get({Target_N97133, '$class'})):containsKey(Target_N97133, Expression) end)(erlang:get({This, arguments})) of
            true ->
            throw({'$return', 'GDInstructionOperands':stringValue((fun(Target_N97188) -> (erlang:get({Target_N97188, '$class'})):get(Target_N97188, Expression) end)(erlang:get({This, arguments})))});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N86935', name}, 'GDInstructionOperands':path(Expression)),
        Separator = allbinary_java:index_of(Expression, $.),
        case ((((Separator > 0) andalso (not lists:prefix("this.", Expression))) andalso (not lists:prefix("globals.", Expression))) andalso (not lists:prefix("gameGlobals.", Expression))) of
            true ->
            (erlang:get({This, '$class'})):collect(This, string:slice(Expression, 0, (Separator) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
            case (not (fun(Target_N97529) -> (erlang:get({Target_N97529, '$class'})):isEmpty(Target_N97529) end)(erlang:get({This, 'other_pGDInstructionOperands'}))) of
                true ->
                Data = allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}),
                Property = string:slice(Expression, (((Separator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                ArrayStart = allbinary_java:index_of(Property, $[),
                case (((ArrayStart > 0) andalso lists:suffix("]", Property)) andalso (fun(Target_N97796) -> (erlang:get({Target_N97796, '$class'})):has(Target_N97796, Data, string:slice(Property, 0, (ArrayStart) - (0))) end)(erlang:get({This, variables}))) of
                    true ->
                    throw({'$return', (erlang:get({This, '$class'})):variableText(This, Data, Property)});
                    false -> ok
                end,
                case (fun(Target_N97903) -> (erlang:get({Target_N97903, '$class'})):has(Target_N97903, Data, Property) end)(erlang:get({This, variables})) of
                    true ->
                    throw({'$return', (erlang:get({This, '$class'})):variableText(This, Data, Property)});
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        Bracket = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N86935', name}), $[),
        case (((Bracket > 0) andalso lists:suffix("]", erlang:get({local, ?MODULE, 'N86935', name}))) andalso (fun(Target_N98094) -> (erlang:get({Target_N98094, '$class'})):has(Target_N98094, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N86935', name})), string:slice(erlang:get({local, ?MODULE, 'N86935', name}), 0, (Bracket) - (0))) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):variableText(This, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N86935', name})), erlang:get({local, ?MODULE, 'N86935', name}))});
            false -> ok
        end,
        Close = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N86935', name}), "].", (((Bracket + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        case ((Bracket > 0) andalso (Close > Bracket)) of
            true ->
            Index = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(erlang:get({local, ?MODULE, 'N86935', name}), (((Bracket + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Close) - ((((Bracket + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
            erlang:put({local, ?MODULE, 'N86935', field}, allbinary_java:string_concat([allbinary_java:string_concat([string:slice(erlang:get({local, ?MODULE, 'N86935', name}), 0, ((((Bracket + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), Index]), string:slice(erlang:get({local, ?MODULE, 'N86935', name}), Close)])),
            case (fun(Target_N98565) -> (erlang:get({Target_N98565, '$class'})):containsKey(Target_N98565, erlang:get({local, ?MODULE, 'N86935', field})) end)(erlang:get({erlang:get({This, state}), structureStrings})) of
                true ->
                throw({'$return', (fun(Target_N98611) -> (erlang:get({Target_N98611, '$class'})):get(Target_N98611, erlang:get({local, ?MODULE, 'N86935', field})) end)(erlang:get({erlang:get({This, state}), structureStrings}))});
                false -> ok
            end,
            ChildPath = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N86935', field})),
            ChildOwner = (erlang:get({This, '$class'})):scope(This, Expression),
            case (fun(Target_N98768) -> (erlang:get({Target_N98768, '$class'})):has(Target_N98768, ChildOwner, ChildPath) end)(erlang:get({This, variables})) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):variableText(This, ChildOwner, ChildPath)});
                false -> ok
            end;
            false -> ok
        end,
        Scope = (erlang:get({This, '$class'})):scope(This, Expression),
        case (fun(Target_N98910) -> (erlang:get({Target_N98910, '$class'})):has(Target_N98910, Scope, erlang:get({local, ?MODULE, 'N86935', name})) end)(erlang:get({This, variables})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):variableText(This, Scope, erlang:get({local, ?MODULE, 'N86935', name}))});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N86935', field}, allbinary_java:index_of(Expression, $.)),
        case ((erlang:get({local, ?MODULE, 'N86935', field}) > 0) andalso 'Character':isJavaIdentifierStart(lists:nth((0) + 1, Expression))) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):objectText(This, string:slice(Expression, 0, (erlang:get({local, ?MODULE, 'N86935', field})) - (0)), string:slice(Expression, (((erlang:get({local, ?MODULE, 'N86935', field}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))});
            false -> ok
        end,
        Expression
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
numericVariable(This, Scope, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case ((Scope =:= erlang:get({This, scene})) andalso (fun(Target_N99307) -> (erlang:get({Target_N99307, '$class'})):containsKey(Target_N99307, Path) end)(erlang:get({erlang:get({This, state}), sliderNumbers}))) of
            true ->
            throw({'$return', (fun(Target_N99354) -> (erlang:get({Target_N99354, '$class'})):get(Target_N99354, Path) end)(erlang:get({erlang:get({This, state}), sliderNumbers}))});
            false -> ok
        end,
        case (not (fun(Target_N99403) -> (erlang:get({Target_N99403, '$class'})):has(Target_N99403, Scope, Path) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Value = (fun(Target_N99476) -> (erlang:get({Target_N99476, '$class'})):get(Target_N99476, Scope, Path) end)(erlang:get({This, variables})),
        case allbinary_java:instance_of(Value, 'Number') of
            true ->
            throw({'$return', (erlang:get({(Value), '$class'})):doubleValue((Value))});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'Boolean') of
            true ->
            throw({'$return', float(case (erlang:get({true, '$class'})):equals(true, Value) of true -> 1; false -> 0 end)});
            false -> ok
        end,
        Literal = string:trim((erlang:get({Value, '$class'})):toString(Value)),
        case (Literal =:= "") of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        'Double':parseDouble(Literal)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
behaviorValue(This, Layer, Function, Argument) when (is_list(Function) orelse Function =:= undefined), (is_list(Argument) orelse Argument =:= undefined) ->
        try
        Method = (erlang:get({Function, '$class'})):replace(Function, "::this.gdUtil.", "::"),
        case (string:find(Method, ".PlayingCard::") =/= nomatch) of
            true ->
            throw({'$return', 'GDInstructionOperands':cardNumber((erlang:get({This, '$class'})):cardId(This, Layer, "PlayingCard"), string:slice(Method, (allbinary_java:last_index_of(Method, "::") + 2)))});
            false -> ok
        end,
        case lists:suffix("::AimingAngle", Method) of
            true ->
            throw({'$return', (fun(Target_N100113) -> (erlang:get({Target_N100113, '$class'})):angle(Target_N100113) end)((fun(Target_N100120) -> (erlang:get({Target_N100120, '$class'})):turret(Target_N100120, string:slice(Method, (allbinary_java:index_of(Method, $.) + 1), (allbinary_java:index_of(Method, "::")) - ((allbinary_java:index_of(Method, $.) + 1)))) end)(erlang:get({Layer, gdObject})))});
            false -> ok
        end,
        case (lists:suffix(".PathPainter::IntersectionX", Method) orelse lists:suffix(".PathPainter::IntersectionY", Method)) of
            true ->
            case (fun(Target_N100288) -> (erlang:get({Target_N100288, '$class'})):containsKey(Target_N100288, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths})) of
                true ->
                Path = (fun(Target_N100349) -> (erlang:get({Target_N100349, '$class'})):get(Target_N100349, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths})),
                throw({'$return', case lists:suffix("IntersectionX", Method) of true -> allbinary_java:handout({Path, hitX}); false -> allbinary_java:handout({Path, hitY}) end});
                false -> ok
            end,
            Field = allbinary_java:string_concat(["__behavior.PathPainter.MarchingSquare", string:slice(Method, (allbinary_java:index_of(Method, "::") + 2))]),
            case (fun(Target_N100566) -> (erlang:get({Target_N100566, '$class'})):has(Target_N100566, allbinary_java:handout({Layer, gdObject}), Field) end)(erlang:get({This, variables})) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Layer, gdObject}), Field)});
                false -> ok
            end;
            false -> ok
        end,
        erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unknown behavior expression ", Function])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
groupCenter(This, Group, Horizontal) when (is_list(Group) orelse Group =:= undefined), is_boolean(Horizontal) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N100798'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N100798'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N100798', min}, {local, ?MODULE, 'N100798', max}]] end,
        try
        Layers = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, string:trim(Group), Layers),
        erlang:put({local, ?MODULE, 'N100798', min}, 'Double':'POSITIVE_INFINITY'()),
        erlang:put({local, ?MODULE, 'N100798', max}, 'Double':'NEGATIVE_INFINITY'()),
        lists:foreach(fun(Layer) ->
            try
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N100798', min}, erlang:min(erlang:get({local, ?MODULE, 'N100798', min}), 'GDInstructionOperands':property(allbinary_java:handout({Layer, gdObject}), case Horizontal of true -> "BoundingBoxLeft"; false -> "BoundingBoxTop" end))),
            erlang:put({local, ?MODULE, 'N100798', max}, erlang:max(erlang:get({local, ?MODULE, 'N100798', max}), 'GDInstructionOperands':property(allbinary_java:handout({Layer, gdObject}), case Horizontal of true -> "BoundingBoxRight"; false -> "BoundingBoxBottom" end)))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Layers)),
        case (erlang:get({local, ?MODULE, 'N100798', min}) =< erlang:get({local, ?MODULE, 'N100798', max})) of true -> (((erlang:get({local, ?MODULE, 'N100798', min}) + erlang:get({local, ?MODULE, 'N100798', max}))) * 0.5); false -> 0 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N100798'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
betweenPositions(This, Coordinates, Distance) when (is_list(Coordinates) orelse Coordinates =:= undefined), is_boolean(Distance) ->
        try
        Third = 'GDInstructionOperands':operator(Coordinates, ","),
        Second = 'GDInstructionOperands':operator(string:slice(Coordinates, 0, (Third) - (0)), ","),
        First = 'GDInstructionOperands':operator(string:slice(Coordinates, 0, (Second) - (0)), ","),
        X1 = (erlang:get({This, '$class'})):number(This, string:slice(Coordinates, 0, (First) - (0))),
        Y1 = (erlang:get({This, '$class'})):number(This, string:slice(Coordinates, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Second) - ((((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        X2 = (erlang:get({This, '$class'})):number(This, string:slice(Coordinates, (((Second + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Third) - ((((Second + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        Y2 = (erlang:get({This, '$class'})):number(This, string:slice(Coordinates, (((Third + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        case Distance of
            true ->
            throw({'$return', allbinary_java:math_hypot((X2 - X1), (Y2 - Y1))});
            false -> ok
        end,
        ((math:atan2((Y2 - Y1), (X2 - X1))) * 180 / math:pi())
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
number(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N102217'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N102217'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N102217', split}, {local, ?MODULE, 'N102217', separator}, {local, ?MODULE, 'N102217', separator}, {local, ?MODULE, 'N102217', horizontal}, {local, ?MODULE, 'N102217', min}, {local, ?MODULE, 'N102217', max}, {local, ?MODULE, 'N102217', item}, {local, ?MODULE, 'N102217', idExpression}, {local, ?MODULE, 'N102217', touchSeparator}, {local, ?MODULE, 'N102217', center}, {local, ?MODULE, 'N102217', splitAt}, {local, ?MODULE, 'N102217', numbers}, {local, ?MODULE, 'N102217', 'end'}, {local, ?MODULE, 'N102217', splitAt}, {local, ?MODULE, 'N102217', item}, {local, ?MODULE, 'N102217', separator}, {local, ?MODULE, 'N102217', dot}, {local, ?MODULE, 'N102217', layer}, {local, ?MODULE, 'N102217', property}, {local, ?MODULE, 'N102217', property}, {local, ?MODULE, 'N102217', center}, {local, ?MODULE, 'N102217', horizontal}, {local, ?MODULE, 'N102217', item}, {local, ?MODULE, 'N102217', dot}, {local, ?MODULE, 'N102217', index}, {local, ?MODULE, 'N102217', rows}, {local, ?MODULE, 'N102217', index}]] end,
        try
        try
        Expression = 'GDInstructionOperands':term(Value),
        case (Expression =:= "") of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        case ((Expression =:= "gameTickTimeDelayHelper.startTime") orelse (Expression =:= "this.gameTickTimeDelayHelper.startTime")) of
            true ->
            throw({'$return', allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), startTime})});
            false -> ok
        end,
        try
            throw({'$return', 'Double':parseDouble(Expression)})
        catch Class_N102414:Exception_N102414:Stack_N102414 when Exception_N102414 =/= '$break', Exception_N102414 =/= '$continue', (not is_tuple(Exception_N102414) orelse (element(1, Exception_N102414) =/= '$return' andalso element(1, Exception_N102414) =/= '$break' andalso element(1, Exception_N102414) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N102414, [['NumberFormatException']]) of
            1 -> NotLiteral = Exception_N102414,
            ok;
            _ -> erlang:raise(Class_N102414, Exception_N102414, Stack_N102414) end
        end,
        erlang:put({local, ?MODULE, 'N102217', split}, 'GDInstructionOperands':operator(Expression, "+-")),
        case (erlang:get({local, ?MODULE, 'N102217', split}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N102217', split}, 'GDInstructionOperands':operator(Expression, "*/"));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N102217', split}) > 0) of
            true ->
            Left = (erlang:get({This, '$class'})):number(This, string:slice(Expression, 0, (erlang:get({local, ?MODULE, 'N102217', split})) - (0))),
            Right = (erlang:get({This, '$class'})):number(This, string:slice(Expression, (((erlang:get({local, ?MODULE, 'N102217', split}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            begin
                Switch_N102800 = lists:nth((erlang:get({local, ?MODULE, 'N102217', split})) + 1, Expression),
                case lists:member(Switch_N102800, [$+]) of true ->
                    throw({'$return', (Left + Right)}); false ->
                case lists:member(Switch_N102800, [$-]) of true ->
                    throw({'$return', (Left - Right)}); false ->
                case lists:member(Switch_N102800, [$*]) of true ->
                    throw({'$return', (Left * Right)}); false ->
                begin
                    throw({'$return', (Left / Right)}) end end end end
            end;
            false -> ok
        end,
        case lists:prefix("-", Expression) of
            true ->
            throw({'$return', (-(erlang:get({This, '$class'})):number(This, string:slice(Expression, 1)))});
            false -> ok
        end,
        Open = allbinary_java:index_of(Expression, $(),
        case ((Open >= 0) andalso lists:suffix(")", Expression)) of
            true ->
            Function = string:slice(Expression, 0, (Open) - (0)),
            Arg = string:slice(Expression, (((Open + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((Open + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            case (string:find(Function, ".Swipe::") =/= nomatch) of
                true ->
                throw({'$return', (fun(Target_N103374) -> (erlang:get({Target_N103374, '$class'})):measure(Target_N103374, Function) end)(erlang:get({erlang:get({This, state}), objectSwipe}))});
                false -> ok
            end,
            case lists:prefix("SwipeGesture::", Function) of
                true ->
                throw({'$return', (fun(Target_N103450) -> (erlang:get({Target_N103450, '$class'})):value(Target_N103450, Function, (fun(Target_N103486) -> (erlang:get({Target_N103486, '$class'})):sceneTime(Target_N103486) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), swipe}))});
                false -> ok
            end,
            begin
                Switch_N103511 = Function,
                case lists:member(Switch_N103511, ["Gamepads::GamepadCount", "Gamepads::this.gdUtil.GamepadCount"]) of true ->
                    throw({'$return', (fun(Target_N103554) -> (erlang:get({Target_N103554, '$class'})):gamepadCount(Target_N103554) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["SpriteMultitouchJoystick::StickAngle", "SpriteMultitouchJoystick::this.gdUtil.StickAngle", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::this.gdUtil.StickForce"]) of true ->
                    begin
                        erlang:put({local, ?MODULE, 'N102217', separator}, 'GDInstructionOperands':operator(Arg, ",")),
                        case (erlang:get({local, ?MODULE, 'N102217', separator}) < 0) of
                            true ->
                            throw({'$return', 0.0});
                            false -> ok
                        end,
                        throw({'$return', (fun(Target_N103734) -> (erlang:get({Target_N103734, '$class'})):touchStick(Target_N103734, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (erlang:get({local, ?MODULE, 'N102217', separator})) - (0)))), (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((erlang:get({local, ?MODULE, 'N102217', separator}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), lists:suffix("StickAngle", Function)) end)(erlang:get({This, state}))})
                    end; false ->
                case lists:member(Switch_N103511, ["Gamepads::StickAngle", "Gamepads::this.gdUtil.StickAngle", "Gamepads::StickForce", "Gamepads::this.gdUtil.StickForce"]) of true ->
                    begin
                        StickComma = 'GDInstructionOperands':operator(Arg, ","),
                        throw({'$return', (fun(Target_N104009) -> (erlang:get({Target_N104009, '$class'})):stick(Target_N104009, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (StickComma) - (0)))), (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((StickComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), lists:suffix("StickAngle", Function)) end)(erlang:get({This, state}))})
                    end; false ->
                case lists:member(Switch_N103511, ["Gamepads::LastButtonID", "Gamepads::this.gdUtil.LastButtonID"]) of true ->
                    throw({'$return', (fun(Target_N104192) -> (erlang:get({Target_N104192, '$class'})):lastButtonId(Target_N104192, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["Gamepads::AxisValue", "Gamepads::this.gdUtil.AxisValue"]) of true ->
                    begin
                        LastComma = 'GDInstructionOperands':operator(Arg, ","),
                        FirstComma = 'GDInstructionOperands':operator(string:slice(Arg, 0, (LastComma) - (0)), ","),
                        throw({'$return', (fun(Target_N104427) -> (erlang:get({Target_N104427, '$class'})):axisValue(Target_N104427, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (FirstComma) - (0)))), (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((FirstComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (LastComma) - ((((FirstComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))), (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((LastComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, state}))})
                    end; false ->
                case lists:member(Switch_N103511, ["SettingsDialog::NumberValue", "SettingsDialog::this.gdUtil.NumberValue"]) of true ->
                    throw({'$return', (fun(Target_N104645) -> (erlang:get({Target_N104645, '$class'})):number(Target_N104645, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({erlang:get({This, state}), dialogs}))}); false ->
                case lists:member(Switch_N103511, ["StrFind"]) of true ->
                    begin
                        erlang:put({local, ?MODULE, 'N102217', separator}, 'GDInstructionOperands':operator(Arg, ",")),
                        case (erlang:get({local, ?MODULE, 'N102217', separator}) < 0) of
                            true ->
                            throw({'$return', float((-1))});
                            false -> ok
                        end,
                        Searched = (erlang:get({This, '$class'})):text(This, string:slice(Arg, 0, (erlang:get({local, ?MODULE, 'N102217', separator})) - (0))),
                        throw({'$return', allbinary_java:index_of(Searched, (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((erlang:get({local, ?MODULE, 'N102217', separator}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))})
                    end; false ->
                case lists:member(Switch_N103511, ["StrLength"]) of true ->
                    throw({'$return', float((fun(Target_N104994) -> (erlang:get({Target_N104994, '$class'})):length(Target_N104994) end)((erlang:get({This, '$class'})):text(This, Arg)))}); false ->
                case lists:member(Switch_N103511, ["DistanceBetweenPositions"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):betweenPositions(This, Arg, true)}); false ->
                case lists:member(Switch_N103511, ["DeviceSensors::OrientationAlpha", "DeviceSensors::this.gdUtil.OrientationAlpha"]) of true ->
                    throw({'$return', (fun(Target_N105103) -> (erlang:get({Target_N105103, '$class'})):orientationAlpha(Target_N105103) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["DeviceSensors::OrientationBeta", "DeviceSensors::this.gdUtil.OrientationBeta"]) of true ->
                    throw({'$return', (fun(Target_N105155) -> (erlang:get({Target_N105155, '$class'})):orientationBeta(Target_N105155) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["DeviceSensors::OrientationGamma", "DeviceSensors::this.gdUtil.OrientationGamma"]) of true ->
                    throw({'$return', (fun(Target_N105207) -> (erlang:get({Target_N105207, '$class'})):orientationGamma(Target_N105207) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["SaveState::TimeSinceLastSave", "SaveState::this.gdUtil.TimeSinceLastSave"]) of true ->
                    throw({'$return', (fun(Target_N105259) -> (erlang:get({Target_N105259, '$class'})):elapsed(Target_N105259, true, (fun(Target_N105291) -> (erlang:get({Target_N105291, '$class'})):sceneTime(Target_N105291) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), saves}))}); false ->
                case lists:member(Switch_N103511, ["SaveState::TimeSinceLastLoad", "SaveState::this.gdUtil.TimeSinceLastLoad"]) of true ->
                    throw({'$return', (fun(Target_N105345) -> (erlang:get({Target_N105345, '$class'})):elapsed(Target_N105345, false, (fun(Target_N105377) -> (erlang:get({Target_N105377, '$class'})):sceneTime(Target_N105377) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), saves}))}); false ->
                case lists:member(Switch_N103511, ["ToRad"]) of true ->
                    throw({'$return', (((erlang:get({This, '$class'})):number(This, Arg)) * math:pi() / 180)}); false ->
                case lists:member(Switch_N103511, ["ToDeg"]) of true ->
                    throw({'$return', (((erlang:get({This, '$class'})):number(This, Arg)) * 180 / math:pi())}); false ->
                case lists:member(Switch_N103511, ["cos"]) of true ->
                    throw({'$return', math:cos((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["sign"]) of true ->
                    throw({'$return', allbinary_java:math_signum((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["sin"]) of true ->
                    throw({'$return', math:sin((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["atan2"]) of true ->
                    Axes = 'GDInstructionOperands':operator(Arg, ","),
                    throw({'$return', math:atan2((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (Axes) - (0))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Axes + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))}); false ->
                case lists:member(Switch_N103511, ["AngleBetweenPositions"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):betweenPositions(This, Arg, false)}); false ->
                case lists:member(Switch_N103511, ["FindCenterOfObjects::CenterOfObjectsX", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX", "FindCenterOfObjects::CenterOfObjectsY", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY"]) of true ->
                    begin
                        (erlang:get({This, '$class'})):collect(This, 'GDInstructionOperands':path(Arg), erlang:get({This, 'other_pGDInstructionOperands'})),
                        erlang:put({local, ?MODULE, 'N102217', horizontal}, lists:suffix("X", Function)),
                        erlang:put({local, ?MODULE, 'N102217', min}, 'Integer':'MAX_VALUE'()),
                        erlang:put({local, ?MODULE, 'N102217', max}, 'Integer':'MIN_VALUE'()),
                        lists:foreach(fun(Item_N106192) -> erlang:put({local, ?MODULE, 'N102217', item}, Item_N106192),
                            case (not (fun(Target_N106207) -> (erlang:get({Target_N106207, '$class'})):isDestroyed(Target_N106207) end)(erlang:get({local, ?MODULE, 'N102217', item}))) of
                                true ->
                                erlang:put({local, ?MODULE, 'N102217', min}, erlang:min(erlang:get({local, ?MODULE, 'N102217', min}), case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> (fun(Target_N106296) -> (erlang:get({Target_N106296, '$class'})):getXP(Target_N106296) end)(erlang:get({local, ?MODULE, 'N102217', item})); false -> (fun(Target_N106280) -> (erlang:get({Target_N106280, '$class'})):getYP(Target_N106280) end)(erlang:get({local, ?MODULE, 'N102217', item})) end)),
                                erlang:put({local, ?MODULE, 'N102217', max}, erlang:max(erlang:get({local, ?MODULE, 'N102217', max}), case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> (fun(Target_N106384) -> (erlang:get({Target_N106384, '$class'})):getX2(Target_N106384) end)(erlang:get({local, ?MODULE, 'N102217', item})); false -> (fun(Target_N106368) -> (erlang:get({Target_N106368, '$class'})):getY2(Target_N106368) end)(erlang:get({local, ?MODULE, 'N102217', item})) end));
                                false -> ok
                            end
                        end, allbinary_java:for_each_list(erlang:get({This, 'other_pGDInstructionOperands'}))),
                        case (erlang:get({local, ?MODULE, 'N102217', max}) < erlang:get({local, ?MODULE, 'N102217', min})) of
                            true ->
                            throw({'$return', (case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> ((fun(Target_N106561) -> (erlang:get({Target_N106561, '$class'})):cameraLeft(Target_N106561, "") end)(erlang:get({This, state})) + allbinary_java:divide((fun(Target_N106591) -> (erlang:get({Target_N106591, '$class'})):'SceneWindowWidth'(Target_N106591) end)(erlang:get({This, util})), 2)); false -> ((fun(Target_N106502) -> (erlang:get({Target_N106502, '$class'})):cameraTop(Target_N106502, "") end)(erlang:get({This, state})) + allbinary_java:divide((fun(Target_N106532) -> (erlang:get({Target_N106532, '$class'})):'SceneWindowHeight'(Target_N106532) end)(erlang:get({This, util})), 2)) end)});
                            false -> ok
                        end,
                        throw({'$return', (((float(erlang:get({local, ?MODULE, 'N102217', max})) + float(erlang:get({local, ?MODULE, 'N102217', min})))) / 2.0)})
                    end; false ->
                case lists:member(Switch_N103511, ["DungeonGenerator::RoomID", "DungeonGenerator::this.gdUtil.RoomID", "DungeonGenerator::NeighborCount", "DungeonGenerator::this.gdUtil.NeighborCount"]) of true ->
                    (erlang:get({This, '$class'})):collect(This, 'GDInstructionOperands':path(Arg), erlang:get({This, 'other_pGDInstructionOperands'})),
                    throw({'$return', case (fun(Target_N106787) -> (erlang:get({Target_N106787, '$class'})):isEmpty(Target_N106787) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of true -> 0; false -> (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}), case lists:suffix("RoomID", Function) of true -> "__DungeonGenerator.RoomID"; false -> "__DungeonGenerator.Neighbors" end) end}); false ->
                case lists:member(Switch_N103511, ["MinesweeperFunctions::NeighborCount", "MinesweeperFunctions::this.gdUtil.NeighborCount"]) of true ->
                    (erlang:get({This, '$class'})):collect(This, 'GDInstructionOperands':path(Arg), erlang:get({This, 'other_pGDInstructionOperands'})),
                    throw({'$return', case (fun(Target_N106985) -> (erlang:get({Target_N106985, '$class'})):isEmpty(Target_N106985) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of true -> 0; false -> (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}), erlang:get(allbinary_java:static_key('GDInstructionOperands', 'GRID_NEIGHBORS'))) end}); false ->
                case lists:member(Switch_N103511, ["Count"]) of true ->
                    throw({'$return', float((erlang:get({This, '$class'})):countInstances(This, 'GDInstructionOperands':path(Arg), true))}); false ->
                case lists:member(Switch_N103511, ["", "Variable", "VariableNumber"]) of true ->
                    case ((((string:find(Arg, "][") =/= nomatch) orelse (string:find(Arg, "].") =/= nomatch)) orelse (string:find(Arg, ".VariableString(") =/= nomatch)) orelse (string:find(Arg, "[\"") =/= nomatch)) of
                        true ->
                        throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, (erlang:get({This, '$class'})):scope(This, Arg), (erlang:get({This, '$class'})):structurePath(This, Arg))});
                        false -> ok
                    end,
                    throw({'$return', (erlang:get({This, '$class'})):number(This, Arg)}); false ->
                case lists:member(Switch_N103511, ["GlobalVariable"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, erlang:get({This, game}), 'GDInstructionOperands':path(Arg))}); false ->
                case lists:member(Switch_N103511, ["GetArgumentAsNumber"]) of true ->
                    begin
                        Argument = string:trim((fun(Target_N107504) -> (erlang:get({Target_N107504, '$class'})):toString(Target_N107504) end)((fun(Target_N107511) -> (erlang:get({Target_N107511, '$class'})):getOrDefault(Target_N107511, 'GDInstructionOperands':unquote(Arg), 0) end)(erlang:get({This, arguments})))),
                        throw({'$return', case (Argument =:= "") of true -> 0.0; false -> 'Double':parseDouble(Argument) end})
                    end; false ->
                case lists:member(Switch_N103511, ["SceneWindowWidth", "CameraWidth"]) of true ->
                    throw({'$return', (fun(Target_N107671) -> (erlang:get({Target_N107671, '$class'})):'SceneWindowWidth'(Target_N107671) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["ScreenHeight", "SceneWindowHeight", "CameraHeight"]) of true ->
                    throw({'$return', (fun(Target_N107736) -> (erlang:get({Target_N107736, '$class'})):'SceneWindowHeight'(Target_N107736) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["MouseX", "CursorX"]) of true ->
                    CenterX = ((fun(Target_N107807) -> (erlang:get({Target_N107807, '$class'})):'SceneWindowWidth'(Target_N107807) end)(erlang:get({This, util})) / 2.0),
                    MouseLayerX = (erlang:get({This, '$class'})):cameraLayer(This, Arg),
                    throw({'$return', (((fun(Target_N107910) -> (erlang:get({Target_N107910, '$class'})):projectedOrigin(Target_N107910, MouseLayerX, true) end)(erlang:get({This, state})) + CenterX) + allbinary_java:divide((((fun(Target_N107964) -> (erlang:get({Target_N107964, '$class'})):'MouseX'(Target_N107964) end)(erlang:get({This, util})) - CenterX)), (fun(Target_N107993) -> (erlang:get({Target_N107993, '$class'})):cameraZoom(Target_N107993, MouseLayerX) end)(erlang:get({This, state}))))}); false ->
                case lists:member(Switch_N103511, ["MouseY", "CursorY"]) of true ->
                    CenterY = ((fun(Target_N108077) -> (erlang:get({Target_N108077, '$class'})):'SceneWindowHeight'(Target_N108077) end)(erlang:get({This, util})) / 2.0),
                    MouseLayerY = (erlang:get({This, '$class'})):cameraLayer(This, Arg),
                    throw({'$return', (((fun(Target_N108180) -> (erlang:get({Target_N108180, '$class'})):projectedOrigin(Target_N108180, MouseLayerY, false) end)(erlang:get({This, state})) + CenterY) + allbinary_java:divide((((fun(Target_N108234) -> (erlang:get({Target_N108234, '$class'})):'MouseY'(Target_N108234) end)(erlang:get({This, util})) - CenterY)), (fun(Target_N108263) -> (erlang:get({Target_N108263, '$class'})):cameraZoom(Target_N108263, MouseLayerY) end)(erlang:get({This, state}))))}); false ->
                case lists:member(Switch_N103511, ["min", "max"]) of true ->
                    Divider = 'GDInstructionOperands':operator(Arg, ","),
                    Lhs = (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (Divider) - (0))),
                    Rhs = (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Divider + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    throw({'$return', case ("min" =:= Function) of true -> erlang:min(Lhs, Rhs); false -> erlang:max(Lhs, Rhs) end}); false ->
                case lists:member(Switch_N103511, ["lerp"]) of true ->
                    Weight = 'GDInstructionOperands':operator(Arg, ","),
                    Boundary = 'GDInstructionOperands':operator(string:slice(Arg, 0, (Weight) - (0)), ","),
                    From = (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (Boundary) - (0))),
                    throw({'$return', (From + ((((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Boundary + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Weight) - ((((Boundary + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) - From)) * (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Weight + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))))}); false ->
                case lists:member(Switch_N103511, ["clamp"]) of true ->
                    Last = 'GDInstructionOperands':operator(Arg, ","),
                    First = 'GDInstructionOperands':operator(string:slice(Arg, 0, (Last) - (0)), ","),
                    throw({'$return', erlang:max((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Last) - ((((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))), erlang:min((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (First) - (0)))))}); false ->
                case lists:member(Switch_N103511, ["PinchGesture::CurrentCenterX", "PinchGesture::this.gdUtil.CurrentCenterX"]) of true ->
                    throw({'$return', (fun(Target_N109413) -> (erlang:get({Target_N109413, '$class'})):pinchCenter(Target_N109413, true, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["PinchGesture::CurrentCenterY", "PinchGesture::this.gdUtil.CurrentCenterY"]) of true ->
                    throw({'$return', (fun(Target_N109494) -> (erlang:get({Target_N109494, '$class'})):pinchCenter(Target_N109494, false, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["StartedTouchOrMouseCount", "StartedTouchCount"]) of true ->
                    throw({'$return', (fun(Target_N109575) -> (erlang:get({Target_N109575, '$class'})):startedTouches(Target_N109575) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["StartedTouchOrMouseId", "StartedTouchId"]) of true ->
                    throw({'$return', (fun(Target_N109627) -> (erlang:get({Target_N109627, '$class'})):startedId(Target_N109627, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["TouchX", "TouchY"]) of true ->
                    erlang:put({local, ?MODULE, 'N102217', idExpression}, Arg),
                    erlang:put({local, ?MODULE, 'N102217', touchSeparator}, 'GDInstructionOperands':operator(erlang:get({local, ?MODULE, 'N102217', idExpression}), ",")),
                    (fun Loop() -> case (erlang:get({local, ?MODULE, 'N102217', touchSeparator}) >= 0) of true ->
                        erlang:put({local, ?MODULE, 'N102217', idExpression}, string:slice(erlang:get({local, ?MODULE, 'N102217', idExpression}), 0, (erlang:get({local, ?MODULE, 'N102217', touchSeparator})) - (0))),
                        erlang:put({local, ?MODULE, 'N102217', touchSeparator}, 'GDInstructionOperands':operator(erlang:get({local, ?MODULE, 'N102217', idExpression}), ",")),
                        Loop();
                    false -> ok end end)(),
                    TouchId = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, erlang:get({local, ?MODULE, 'N102217', idExpression}))),
                    throw({'$return', (fun(Target_N109989) -> (erlang:get({Target_N109989, '$class'})):touchCoordinate(Target_N109989, TouchId, ("TouchX" =:= Function)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["ToNumber"]) of true ->
                    try
                        throw({'$return', 'Double':parseDouble((erlang:get({This, '$class'})):text(This, Arg))})
                    catch Class_N110059:Exception_N110059:Stack_N110059 when Exception_N110059 =/= '$break', Exception_N110059 =/= '$continue', (not is_tuple(Exception_N110059) orelse (element(1, Exception_N110059) =/= '$return' andalso element(1, Exception_N110059) =/= '$break' andalso element(1, Exception_N110059) =/= '$continue')) ->
                        case allbinary_java:catch_index(Exception_N110059, [['NumberFormatException']]) of
                        1 -> Invalid = Exception_N110059,
                        throw({'$return', 0.0});
                        _ -> erlang:raise(Class_N110059, Exception_N110059, Stack_N110059) end
                    end,
                    throw({'$return', math:sqrt((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["sqrt"]) of true ->
                    throw({'$return', math:sqrt((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["mod"]) of true ->
                    ModuloComma = 'GDInstructionOperands':operator(Arg, ","),
                    Divisor = (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((ModuloComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    throw({'$return', case (Divisor == 0.0) of true -> 0; false -> ((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (ModuloComma) - (0))) rem Divisor) end}); false ->
                case lists:member(Switch_N103511, ["pow"]) of true ->
                    PowerComma = 'GDInstructionOperands':operator(Arg, ","),
                    throw({'$return', math:pow((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (PowerComma) - (0))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((PowerComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))}); false ->
                case lists:member(Switch_N103511, ["floor"]) of true ->
                    throw({'$return', erlang:floor((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["ReadPixels::this.gdUtil.ReadPixelRed", "ReadPixels::this.gdUtil.ReadPixelGreen", "ReadPixels::this.gdUtil.ReadPixelBlue", "ReadPixels::this.gdUtil.ReadPixelAlpha", "ReadPixels::ReadPixelRed", "ReadPixels::ReadPixelGreen", "ReadPixels::ReadPixelBlue", "ReadPixels::ReadPixelAlpha"]) of true ->
                    PixelComma = 'GDInstructionOperands':operator(Arg, ","),
                    Px = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (PixelComma) - (0)))),
                    Py = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((PixelComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                    throw({'$return', (fun(Target_N111064) -> (erlang:get({Target_N111064, '$class'})):channel(Target_N111064, Function, Px, Py) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["roundTo"]) of true ->
                    RoundSeparator = 'GDInstructionOperands':operator(Arg, ","),
                    Precision = math:pow(10, (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((RoundSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                    throw({'$return', (erlang:floor((((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (RoundSeparator) - (0))) * Precision) + 0.5)) / Precision)}); false ->
                case lists:member(Switch_N103511, ["round"]) of true ->
                    throw({'$return', erlang:floor(((erlang:get({This, '$class'})):number(This, Arg) + 0.5))}); false ->
                case lists:member(Switch_N103511, ["ceil"]) of true ->
                    throw({'$return', erlang:ceil((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY"]) of true ->
                    throw({'$return', (erlang:get({This, '$class'})):groupCenter(This, Arg, lists:suffix("X", Function))}); false ->
                case lists:member(Switch_N103511, ["PlayingCard::Value", "PlayingCard::this.gdUtil.Value", "PlayingCard::SuiteId", "PlayingCard::this.gdUtil.SuiteId"]) of true ->
                    throw({'$return', 'GDInstructionOperands':cardNumber((erlang:get({This, '$class'})):number(This, Arg), (fun(Target_N111726) -> (erlang:get({Target_N111726, '$class'})):replace(Target_N111726, "this.gdUtil.", "") end)(string:slice(Function, (allbinary_java:last_index_of(Function, "::") + 2))))}); false ->
                case lists:member(Switch_N103511, ["PlayingCard::Count", "PlayingCard::this.gdUtil.Count"]) of true ->
                    throw({'$return', (erlang:get(allbinary_java:static_key('GDInstructionOperands', 'RANKS_PER_SUIT')) * erlang:get(allbinary_java:static_key('GDInstructionOperands', 'SUITS')))}); false ->
                case lists:member(Switch_N103511, ["RectangleMovement::DistanceToClosestEdge", "RectangleMovement::this.gdUtil.DistanceToClosestEdge"]) of true ->
                    begin
                        EdgeSeparator = 'GDInstructionOperands':operator(Arg, ","),
                        case (EdgeSeparator < 0) of
                            true ->
                            throw({'$return', 0.0});
                            false -> ok
                        end,
                        (erlang:get({This, '$class'})):rectangleObjects(This, string:trim(string:slice(Arg, 0, (EdgeSeparator) - (0)))),
                        case (fun(Target_N112060) -> (erlang:get({Target_N112060, '$class'})):isEmpty(Target_N112060) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                            true ->
                            throw({'$return', 0.0});
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N102217', center}, (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'}))),
                        (erlang:get({This, '$class'})):rectangleObjects(This, string:trim(string:slice(Arg, (((EdgeSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                        case (fun(Target_N112219) -> (erlang:get({Target_N112219, '$class'})):isEmpty(Target_N112219) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                            true ->
                            throw({'$return', 0.0});
                            false -> ok
                        end,
                        throw({'$return', 'GDInstructionOperands':distanceToClosestEdge(erlang:get({local, ?MODULE, 'N102217', center}), (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})))})
                    end; false ->
                case lists:member(Switch_N103511, ["PlayingCard::MaxValue", "PlayingCard::this.gdUtil.MaxValue"]) of true ->
                    throw({'$return', (erlang:get(allbinary_java:static_key('GDInstructionOperands', 'RANKS_PER_SUIT')) - 1)}); false ->
                case lists:member(Switch_N103511, ["CurvedMovement::PathEndX", "CurvedMovement::PathEndY", "CurvedMovement::this.gdUtil.PathEndX", "CurvedMovement::this.gdUtil.PathEndY"]) of true ->
                    throw({'$return', (fun(Target_N112428) -> (erlang:get({Target_N112428, '$class'})):endpoint(Target_N112428, (erlang:get({This, '$class'})):text(This, Arg), lists:suffix("X", Function)) end)(erlang:get({erlang:get({This, state}), curves}))}); false ->
                case lists:member(Switch_N103511, ["XFromAngleAndDistance", "YFromAngleAndDistance"]) of true ->
                    begin
                        erlang:put({local, ?MODULE, 'N102217', splitAt}, 'GDInstructionOperands':operator(Arg, ",")),
                        case (erlang:get({local, ?MODULE, 'N102217', splitAt}) < 0) of
                            true ->
                            erlang:error({'IllegalArgumentException', "Expected angle and distance"});
                            false -> ok
                        end,
                        Radians = (((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (erlang:get({local, ?MODULE, 'N102217', splitAt})) - (0)))) * math:pi() / 180),
                        Distance = (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((erlang:get({local, ?MODULE, 'N102217', splitAt}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                        throw({'$return', (Distance * (case lists:prefix("X", Function) of true -> math:cos(Radians); false -> math:sin(Radians) end))})
                    end; false ->
                case lists:member(Switch_N103511, ["Choose::RandomNumber", "Choose::this.gdUtil.RandomNumber"]) of true ->
                    throw({'$return', 'GDInstructionOperands':parseChoice((erlang:get({This, '$class'})):choose(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["RandomWithStep"]) of true ->
                    StepSeparator = 'GDInstructionOperands':operator(Arg, ","),
                    LimitSeparator = 'GDInstructionOperands':operator(string:slice(Arg, 0, (StepSeparator) - (0)), ","),
                    throw({'$return', (fun(Target_N113166) -> (erlang:get({Target_N113166, '$class'})):'RandomWithStep'(Target_N113166, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (LimitSeparator) - (0)))), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((LimitSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (StepSeparator) - ((((LimitSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((StepSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["Noise::Seed", "Noise::this.gdUtil.Seed"]) of true ->
                    throw({'$return', (fun(Target_N113398) -> (erlang:get({Target_N113398, '$class'})):seed(Target_N113398) end)(erlang:get({erlang:get({This, state}), noise}))}); false ->
                case lists:member(Switch_N103511, ["Noise::Simplex2", "Noise::this.gdUtil.Simplex2"]) of true ->
                    begin
                        NoiseSeparator = 'GDInstructionOperands':operator(Arg, ","),
                        throw({'$return', (fun(Target_N113524) -> (erlang:get({Target_N113524, '$class'})):noise2d(Target_N113524, "", (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (NoiseSeparator) - (0))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((NoiseSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, state}))})
                    end; false ->
                case lists:member(Switch_N103511, ["Noise::Noise2d", "Noise::this.gdUtil.Noise2d"]) of true ->
                    begin
                        NoiseSecondComma = 'GDInstructionOperands':operator(Arg, ","),
                        NoiseFirstComma = 'GDInstructionOperands':operator(string:slice(Arg, 0, (NoiseSecondComma) - (0)), ","),
                        Generator = (erlang:get({This, '$class'})):text(This, string:slice(Arg, 0, (NoiseFirstComma) - (0))),
                        throw({'$return', (fun(Target_N113909) -> (erlang:get({Target_N113909, '$class'})):noise2d(Target_N113909, Generator, (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((NoiseFirstComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (NoiseSecondComma) - ((((NoiseFirstComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((NoiseSecondComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, state}))})
                    end; false ->
                case lists:member(Switch_N103511, ["ExtendedMath::Map", "ExtendedMath::this.gdUtil.Map"]) of true ->
                    begin
                        erlang:put({local, ?MODULE, 'N102217', numbers}, array:new(5, {default, 0.0})),
                        erlang:put({local, ?MODULE, 'N102217', 'end'}, string:length(Arg)),
                        lists:foreach(fun(Index) ->
                            Start = 'GDInstructionOperands':operator(string:slice(Arg, 0, (erlang:get({local, ?MODULE, 'N102217', 'end'})) - (0)), ","),
                            erlang:put({local, ?MODULE, 'N102217', numbers}, array:set(Index, (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({local, ?MODULE, 'N102217', 'end'})) - ((((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))), erlang:get({local, ?MODULE, 'N102217', numbers}))),
                            erlang:put({local, ?MODULE, 'N102217', 'end'}, Start)
                        end, allbinary_java:seq(4, 0, -1)),
                        case (array:get(2, erlang:get({local, ?MODULE, 'N102217', numbers})) == array:get(1, erlang:get({local, ?MODULE, 'N102217', numbers}))) of
                            true ->
                            throw({'$return', array:get(3, erlang:get({local, ?MODULE, 'N102217', numbers}))});
                            false -> ok
                        end,
                        throw({'$return', (array:get(3, erlang:get({local, ?MODULE, 'N102217', numbers})) + ((((array:get(0, erlang:get({local, ?MODULE, 'N102217', numbers})) - array:get(1, erlang:get({local, ?MODULE, 'N102217', numbers})))) * ((array:get(4, erlang:get({local, ?MODULE, 'N102217', numbers})) - array:get(3, erlang:get({local, ?MODULE, 'N102217', numbers}))))) / ((array:get(2, erlang:get({local, ?MODULE, 'N102217', numbers})) - array:get(1, erlang:get({local, ?MODULE, 'N102217', numbers}))))))})
                    end; false ->
                case lists:member(Switch_N103511, ["RandomFloat"]) of true ->
                    throw({'$return', (fun(Target_N114690) -> (erlang:get({Target_N114690, '$class'})):'RandomFloat'(Target_N114690, (erlang:get({This, '$class'})):number(This, Arg)) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["RandomFloatInRange"]) of true ->
                    FloatComma = 'GDInstructionOperands':operator(Arg, ","),
                    throw({'$return', (fun(Target_N114815) -> (erlang:get({Target_N114815, '$class'})):'RandomFloatInRange'(Target_N114815, (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (FloatComma) - (0))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((FloatComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["RandomInRange"]) of true ->
                    Comma = 'GDInstructionOperands':operator(Arg, ","),
                    throw({'$return', (fun(Target_N115013) -> (erlang:get({Target_N115013, '$class'})):'RandomInRange'(Target_N115013, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (Comma) - (0)))), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((Comma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["Random"]) of true ->
                    throw({'$return', (fun(Target_N115166) -> (erlang:get({Target_N115166, '$class'})):'Random'(Target_N115166, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["DialogueTree::OptionsCount", "DialogueTree::this.gdUtil.OptionsCount"]) of true ->
                    throw({'$return', (fun(Target_N115251) -> (erlang:get({Target_N115251, '$class'})):optionCount(Target_N115251) end)(erlang:get({erlang:get({This, state}), dialogue}))}); false ->
                case lists:member(Switch_N103511, ["AngleDifference"]) of true ->
                    AngleSeparator = 'GDInstructionOperands':operator(Arg, ","),
                    throw({'$return', allbinary_java:math_IEEEremainder(((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (AngleSeparator) - (0))) - (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((AngleSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))), 360.0)}); false ->
                case lists:member(Switch_N103511, ["exp"]) of true ->
                    throw({'$return', math:exp((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["abs"]) of true ->
                    throw({'$return', erlang:abs((erlang:get({This, '$class'})):number(This, Arg))}); false ->
                case lists:member(Switch_N103511, ["MousePointerLock::MovementX", "MousePointerLock::this.gdUtil.MovementX", "MousePointerLock::MovementY", "MousePointerLock::this.gdUtil.MovementY"]) of true ->
                    (fun(Target_N115663) -> (erlang:get({Target_N115663, '$class'})):hover(Target_N115663, (fun(Target_N115691) -> (erlang:get({Target_N115691, '$class'})):'MouseX'(Target_N115691) end)(erlang:get({This, util})), (fun(Target_N115710) -> (erlang:get({Target_N115710, '$class'})):'MouseY'(Target_N115710) end)(erlang:get({This, util}))) end)(erlang:get({erlang:get({This, state}), relativePointer})),
                    throw({'$return', case lists:suffix("MovementX", Function) of true -> allbinary_java:handout({erlang:get({erlang:get({This, state}), relativePointer}), dx}); false -> allbinary_java:handout({erlang:get({erlang:get({This, state}), relativePointer}), dy}) end}); false ->
                case lists:member(Switch_N103511, ["MousePointerLock::TouchSpeedFactor", "MousePointerLock::this.gdUtil.TouchSpeedFactor"]) of true ->
                    throw({'$return', allbinary_java:handout({erlang:get({erlang:get({This, state}), relativePointer}), touchSpeed})}); false ->
                case lists:member(Switch_N103511, ["MousePointerLock::TouchX", "MousePointerLock::this.gdUtil.TouchX", "MousePointerLock::TouchY", "MousePointerLock::this.gdUtil.TouchY"]) of true ->
                    throw({'$return', (fun(Target_N115935) -> (erlang:get({Target_N115935, '$class'})):touchCoordinate(Target_N115935, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg)), lists:suffix("TouchX", Function)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["WithThreeJS::this.gdUtil.CameraAngle"]) of true ->
                    Axis = (erlang:get({This, '$class'})):text(This, Arg),
                    case ("X" =:= Axis) of
                        true ->
                        throw({'$return', (-allbinary_java:math_IEEEremainder(allbinary_java:handout({erlang:get({This, state}), cameraPitch}), 360))});
                        false -> ok
                    end,
                    case ("Y" =:= Axis) of
                        true ->
                        throw({'$return', allbinary_java:math_IEEEremainder(allbinary_java:handout({erlang:get({This, state}), cameraYaw}), 360)});
                        false -> ok
                    end,
                    erlang:error({'UnsupportedOperationException', allbinary_java:string_concat(["Camera axis ", Axis])}); false ->
                case lists:member(Switch_N103511, ["TimerElapsedTime"]) of true ->
                    throw({'$return', (fun(Target_N116303) -> (erlang:get({Target_N116303, '$class'})):timerSeconds(Target_N116303, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["Raycaster3D::IntersectionX", "Raycaster3D::this.gdUtil.IntersectionX"]) of true ->
                    throw({'$return', allbinary_java:handout({erlang:get({This, state}), intersectionX})}); false ->
                case lists:member(Switch_N103511, ["Raycaster3D::IntersectionY", "Raycaster3D::this.gdUtil.IntersectionY"]) of true ->
                    throw({'$return', allbinary_java:handout({erlang:get({This, state}), intersectionY})}); false ->
                case lists:member(Switch_N103511, ["ColorConversion::Hue", "ColorConversion::this.gdUtil.Hue"]) of true ->
                    throw({'$return', (erlang:get({'Hsl':new('GDInstruction':tintColor((erlang:get({This, '$class'})):text(This, Arg))), hue}) * 360)}); false ->
                case lists:member(Switch_N103511, ["ColorConversion::Saturation", "ColorConversion::this.gdUtil.Saturation"]) of true ->
                    throw({'$return', (erlang:get({'Hsl':new('GDInstruction':tintColor((erlang:get({This, '$class'})):text(This, Arg))), saturation}) * 100)}); false ->
                case lists:member(Switch_N103511, ["ColorConversion::Lightness", "ColorConversion::this.gdUtil.Lightness"]) of true ->
                    throw({'$return', (erlang:get({'Hsl':new('GDInstruction':tintColor((erlang:get({This, '$class'})):text(This, Arg))), lightness}) * 100)}); false ->
                case lists:member(Switch_N103511, ["LinkTools::CostSum", "LinkTools::this.gdUtil.CostSum"]) of true ->
                    (erlang:get({This, '$class'})):collect(This, string:trim(Arg), erlang:get({This, 'other_pGDInstructionOperands'})),
                    case (fun(Target_N116871) -> (erlang:get({Target_N116871, '$class'})):isEmpty(Target_N116871) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                        true ->
                        throw({'$return', 0.0});
                        false -> ok
                    end,
                    throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}), allbinary_java:handout(allbinary_java:static_key('GDLinkedGrid', 'DISTANCE')))}); false ->
                case lists:member(Switch_N103511, ["FPS::FPS", "FPS::PreciseFPS"]) of true ->
                    throw({'$return', (fun(Target_N117005) -> (erlang:get({Target_N117005, '$class'})):frameRate(Target_N117005) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["TimeDelta"]) of true ->
                    throw({'$return', (fun(Target_N117044) -> (erlang:get({Target_N117044, '$class'})):'TimeDelta'(Target_N117044) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["SoundChannelVolume", "MusicChannelVolume"]) of true ->
                    begin
                        VolumeChannel = (fun(Target_N117116) -> (erlang:get({Target_N117116, '$class'})):get(Target_N117116, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)((case ("SoundChannelVolume" =:= Function) of true -> allbinary_java:handout({erlang:get({This, game}), soundChannels}); false -> allbinary_java:handout({erlang:get({This, game}), musicChannels}) end)),
                        throw({'$return', case (VolumeChannel =:= undefined) of true -> 0; false -> (erlang:get({VolumeChannel, volume}) + erlang:get({VolumeChannel, volumeFraction})) end})
                    end; false ->
                case lists:member(Switch_N103511, ["MusicChannelPlayingOffset"]) of true ->
                    Music = (fun(Target_N117351) -> (erlang:get({Target_N117351, '$class'})):get(Target_N117351, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)(erlang:get({erlang:get({This, game}), musicChannels})),
                    throw({'$return', case (Music =:= undefined) of true -> 0; false -> ((fun(Target_N117461) -> (erlang:get({Target_N117461, '$class'})):getMediaTime(Target_N117461) end)(erlang:get({Music, player})) / 1000000.0) end}); false ->
                case lists:member(Switch_N103511, ["TimeFromStart"]) of true ->
                    throw({'$return', ((fun(Target_N117519) -> (erlang:get({Target_N117519, '$class'})):sceneTime(Target_N117519) end)(erlang:get({This, state})) * 0.001)}); false ->
                case lists:member(Switch_N103511, ["TimeScale"]) of true ->
                    throw({'$return', allbinary_java:handout({erlang:get({This, state}), timeScale})}); false ->
                case lists:member(Switch_N103511, ["LayerTimeScale"]) of true ->
                    throw({'$return', (fun(Target_N117602) -> (erlang:get({Target_N117602, '$class'})):getOrDefault(Target_N117602, (erlang:get({This, '$class'})):text(This, Arg), 1.0) end)(erlang:get({erlang:get({This, state}), layerTimeScale}))}); false ->
                case lists:member(Switch_N103511, ["Time"]) of true ->
                    throw({'$return', (fun(Target_N117678) -> (erlang:get({Target_N117678, '$class'})):'Time'(Target_N117678, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({This, util}))}); false ->
                case lists:member(Switch_N103511, ["CameraZoom"]) of true ->
                    throw({'$return', (fun(Target_N117742) -> (erlang:get({Target_N117742, '$class'})):cameraZoom(Target_N117742, (erlang:get({This, '$class'})):cameraLayer(This, Arg)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["CameraX", "CameraCenterX"]) of true ->
                    throw({'$return', ((fun(Target_N117823) -> (erlang:get({Target_N117823, '$class'})):cameraLeft(Target_N117823, (erlang:get({This, '$class'})):cameraLayer(This, Arg)) end)(erlang:get({This, state})) + ((fun(Target_N117871) -> (erlang:get({Target_N117871, '$class'})):'SceneWindowWidth'(Target_N117871) end)(erlang:get({This, util})) / 2.0))}); false ->
                case lists:member(Switch_N103511, ["CameraY", "CameraCenterY"]) of true ->
                    throw({'$return', ((fun(Target_N117933) -> (erlang:get({Target_N117933, '$class'})):cameraTop(Target_N117933, (erlang:get({This, '$class'})):cameraLayer(This, Arg)) end)(erlang:get({This, state})) + ((fun(Target_N117981) -> (erlang:get({Target_N117981, '$class'})):'SceneWindowHeight'(Target_N117981) end)(erlang:get({This, util})) / 2.0))}); false ->
                case lists:member(Switch_N103511, ["CameraRotation", "VueRotation", "CameraAngle"]) of true ->
                    throw({'$return', (fun(Target_N118052) -> (erlang:get({Target_N118052, '$class'})):getOrDefault(Target_N118052, (erlang:get({This, '$class'})):cameraLayer(This, Arg), 0.0) end)(erlang:get({erlang:get({This, state}), cameraAngles}))}); false ->
                case lists:member(Switch_N103511, ["CameraBorderLeft"]) of true ->
                    throw({'$return', (fun(Target_N118128) -> (erlang:get({Target_N118128, '$class'})):cameraLeft(Target_N118128, (erlang:get({This, '$class'})):cameraLayer(This, Arg)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["CameraBorderTop"]) of true ->
                    throw({'$return', (fun(Target_N118192) -> (erlang:get({Target_N118192, '$class'})):cameraTop(Target_N118192, (erlang:get({This, '$class'})):cameraLayer(This, Arg)) end)(erlang:get({This, state}))}); false ->
                case lists:member(Switch_N103511, ["CameraBorderRight"]) of true ->
                    throw({'$return', ((fun(Target_N118260) -> (erlang:get({Target_N118260, '$class'})):cameraLeft(Target_N118260, (erlang:get({This, '$class'})):cameraLayer(This, Arg)) end)(erlang:get({This, state})) + (fun(Target_N118304) -> (erlang:get({Target_N118304, '$class'})):'SceneWindowWidth'(Target_N118304) end)(erlang:get({This, util})))}); false ->
                case lists:member(Switch_N103511, ["CameraBorderBottom"]) of true ->
                    throw({'$return', ((fun(Target_N118348) -> (erlang:get({Target_N118348, '$class'})):cameraTop(Target_N118348, (erlang:get({This, '$class'})):cameraLayer(This, Arg)) end)(erlang:get({This, state})) + (fun(Target_N118392) -> (erlang:get({Target_N118392, '$class'})):'SceneWindowHeight'(Target_N118392) end)(erlang:get({This, util})))}); false ->
                case lists:member(Switch_N103511, ["ArrayTools::IndexOf", "ArrayTools::this.gdUtil.IndexOf"]) of true ->
                    erlang:put({local, ?MODULE, 'N102217', splitAt}, 'GDInstructionOperands':operator(Arg, ",")),
                    case (erlang:get({local, ?MODULE, 'N102217', splitAt}) < 0) of
                        true ->
                        throw({'$return', float((-1))});
                        false -> ok
                    end,
                    SourceName = 'GDInstructionOperands':path(string:trim(string:slice(Arg, 0, (erlang:get({local, ?MODULE, 'N102217', splitAt})) - (0)))),
                    Items = (fun(Target_N118654) -> (erlang:get({Target_N118654, '$class'})):get(Target_N118654, (erlang:get({This, '$class'})):scope(This, SourceName), SourceName) end)(erlang:get({This, variables})),
                    case (not (fun(Target_N118729) -> (erlang:get({Target_N118729, '$class'})):isArray(Target_N118729) end)(erlang:get({Items, '$class'}))) of
                        true ->
                        throw({'$return', float((-1))});
                        false -> ok
                    end,
                    Sought = (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((erlang:get({local, ?MODULE, 'N102217', splitAt}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    lists:foreach(fun(At) ->
                        allbinary_java:took({local, ?MODULE, 'N102217', item}, 'JavaArray':get(Items, At)),
                        case (allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N102217', item}), 'Number') andalso ((fun(Target_N118963) -> (erlang:get({Target_N118963, '$class'})):doubleValue(Target_N118963) end)((allbinary_java:handout({local, ?MODULE, 'N102217', item}))) == Sought)) of
                            true ->
                            throw({'$return', float(At)});
                            false -> ok
                        end
                    end, allbinary_java:seq(0, 'JavaArray':getLength(Items) - 1)),
                    throw({'$return', float((-1))}); false ->
                case lists:member(Switch_N103511, ["Inventory::Count", "Inventories::ItemCount", "Inventories::this.gdUtil.ItemCount", "Inventories::ItemCapacity", "Inventories::this.gdUtil.ItemCapacity"]) of true ->
                    erlang:put({local, ?MODULE, 'N102217', separator}, 'GDInstructionOperands':operator(Arg, ",")),
                    case (erlang:get({local, ?MODULE, 'N102217', separator}) < 0) of
                        true ->
                        throw({'$return', 0.0});
                        false -> ok
                    end,
                    InventoryName = (erlang:get({This, '$class'})):text(This, string:slice(Arg, 0, (erlang:get({local, ?MODULE, 'N102217', separator})) - (0))),
                    ItemName = (erlang:get({This, '$class'})):text(This, string:slice(Arg, (((erlang:get({local, ?MODULE, 'N102217', separator}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    case (ItemName =:= "") of
                        true ->
                        throw({'$return', 0.0});
                        false -> ok
                    end,
                    throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, erlang:get({This, scene}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Inventories.", InventoryName]), "."]), ItemName]), (case lists:suffix("ItemCapacity", Function) of true -> ".Capacity"; false -> ".Count" end)]))}); false ->
                case lists:member(Switch_N103511, ["SceneInstancesCount"]) of true ->
                    throw({'$return', float((erlang:get({This, '$class'})):countInstances(This, 'GDInstructionOperands':path(Arg), false))}); false ->
                case lists:member(Switch_N103511, ["PickedInstancesCount"]) of true ->
                    throw({'$return', float((erlang:get({This, '$class'})):countInstances(This, 'GDInstructionOperands':path(Arg), true))}); false ->
                case lists:member(Switch_N103511, ["VariableChildCount"]) of true ->
                    throw({'$return', (fun(Target_N119747) -> (erlang:get({Target_N119747, '$class'})):count(Target_N119747, (erlang:get({This, '$class'})):scope(This, Arg), case (string:find(Arg, "][") =/= nomatch) of true -> (erlang:get({This, '$class'})):structurePath(This, Arg); false -> 'GDInstructionOperands':path(Arg) end) end)(erlang:get({This, variables}))}); false ->
                case lists:member(Switch_N103511, ["GlobalVariableChildCount"]) of true ->
                    throw({'$return', (fun(Target_N119887) -> (erlang:get({Target_N119887, '$class'})):count(Target_N119887, erlang:get({This, game}), 'GDInstructionOperands':path(Arg)) end)(erlang:get({This, variables}))}); false ->
                begin
                    erlang:put({local, ?MODULE, 'N102217', dot}, allbinary_java:index_of(Function, $.)),
                    case (erlang:get({local, ?MODULE, 'N102217', dot}) > 0) of
                        true ->
                        Name = string:slice(Function, 0, (erlang:get({local, ?MODULE, 'N102217', dot})) - (0)),
                        Method = string:slice(Function, (((erlang:get({local, ?MODULE, 'N102217', dot}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        erlang:put({local, ?MODULE, 'N102217', layer}, undefined),
                        case ((erlang:get({This, selected}) < (fun(Target_N120226) -> (erlang:get({Target_N120226, '$class'})):size(Target_N120226) end)(erlang:get({This, selection}))) andalso (Name =:= erlang:get({erlang:get({(fun(Target_N120277) -> (erlang:get({Target_N120277, '$class'})):get(Target_N120277, erlang:get({This, selected})) end)(erlang:get({This, selection})), gdObject}), name}))) of
                            true ->
                            erlang:put({local, ?MODULE, 'N102217', layer}, (fun(Target_N120459) -> (erlang:get({Target_N120459, '$class'})):get(Target_N120459, erlang:get({This, selected})) end)(erlang:get({This, selection})));
                            false ->
                            (erlang:get({This, '$class'})):collect(This, Name, erlang:get({This, 'other_pGDInstructionOperands'})),
                            case (fun(Target_N120360) -> (erlang:get({Target_N120360, '$class'})):isEmpty(Target_N120360) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                                true ->
                                throw({'$return', 0.0});
                                false -> ok
                            end,
                            erlang:put({local, ?MODULE, 'N102217', layer}, (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})))
                        end,
                        BehaviorSeparator = allbinary_java:index_of(Method, "::"),
                        case (erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), dialogueBox}) =/= erlang:get(allbinary_java:static_key('GDDialogueBox', 'EMPTY'))) of
                            true ->
                            case (Method =:= "LineCount") of
                                true ->
                                throw({'$return', (fun(Target_N120629) -> (erlang:get({Target_N120629, '$class'})):lineCount(Target_N120629) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), dialogueBox}))});
                                false -> ok
                            end,
                            case (Method =:= "CurrentLineIndex") of
                                true ->
                                throw({'$return', (fun(Target_N120691) -> (erlang:get({Target_N120691, '$class'})):lineIndex(Target_N120691) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), dialogueBox}))});
                                false -> ok
                            end;
                            false -> ok
                        end,
                        case ((erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), weaponHud}) =/= erlang:get(allbinary_java:static_key('GDWeaponHud', 'EMPTY'))) andalso (Method =:= "ActiveSlot")) of
                            true ->
                            throw({'$return', (fun(Target_N120798) -> (erlang:get({Target_N120798, '$class'})):selected(Target_N120798) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), weaponHud}))});
                            false -> ok
                        end,
                        case lists:prefix("FireBullet::", Method) of
                            true ->
                            Stat = 'GDInstructionOperands':term(string:slice(Method, string:length("FireBullet::"))),
                            case (Stat =:= "ReloadTimeLeft") of
                                true ->
                                throw({'$return', erlang:max(0, ((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), "__behavior.FireBullet.ReloadDuration") - (fun(Target_N121034) -> (erlang:get({Target_N121034, '$class'})):readObjectTimer(Target_N121034, erlang:get({local, ?MODULE, 'N102217', layer}), "__FireBullet.ReloadingTimer") end)(erlang:get({This, state}))))});
                                false -> ok
                            end,
                            case ((((Stat =:= "ShotsPerReload") orelse (Stat =:= "ShotsBeforeNextReload")) orelse (Stat =:= "AmmoQuantity")) orelse (Stat =:= "ReloadDuration")) of
                                true ->
                                throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), allbinary_java:string_concat(["__behavior.FireBullet.", Stat]))});
                                false -> ok
                            end;
                            false -> ok
                        end,
                        case (erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), upgradePicker}) =/= erlang:get(allbinary_java:static_key('GDUpgradePicker', 'EMPTY'))) of
                            true ->
                            case ((Method =:= "RerollCount") orelse (Method =:= "this.gdUtil.RerollCount")) of
                                true ->
                                throw({'$return', allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), upgradePicker}), rerolls})});
                                false -> ok
                            end,
                            case ((Method =:= "CardCount") orelse (Method =:= "this.gdUtil.CardCount")) of
                                true ->
                                throw({'$return', (fun(Target_N121444) -> (erlang:get({Target_N121444, '$class'})):count(Target_N121444) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), upgradePicker}))});
                                false -> ok
                            end;
                            false -> ok
                        end,
                        case lists:prefix("PlayingCard::", Method) of
                            true ->
                            throw({'$return', (erlang:get({This, '$class'})):behaviorValue(This, erlang:get({local, ?MODULE, 'N102217', layer}), Function, Arg)});
                            false -> ok
                        end,
                        case (((BehaviorSeparator > 0) andalso lists:suffix("Id", Method)) andalso (Arg =:= "")) of
                            true ->
                            Behavior = string:slice(Method, 0, ((((BehaviorSeparator + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)),
                            erlang:put({local, ?MODULE, 'N102217', property}, 'GDInstructionOperands':term(string:slice(Method, (((BehaviorSeparator + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                            throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), allbinary_java:string_concat([Behavior, erlang:get({local, ?MODULE, 'N102217', property})]))});
                            false -> ok
                        end,
                        case ((Method =:= "TweenBehavior::Progress") orelse (Method =:= "TweenBehavior::this.gdUtil.Progress")) of
                            true ->
                            throw({'$return', (fun(Target_N121912) -> (erlang:get({Target_N121912, '$class'})):progress(Target_N121912, erlang:get({local, ?MODULE, 'N102217', layer}), (erlang:get({This, '$class'})):text(This, Arg), (fun(Target_N121970) -> (erlang:get({Target_N121970, '$class'})):sceneTime(Target_N121970) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), tweens}))});
                            false -> ok
                        end,
                        case ((("JoystickAngle" =:= Method) orelse ("JoystickForce" =:= Method)) orelse ("StickAngle" =:= Method)) of
                            true ->
                            throw({'$return', (fun(Target_N122085) -> (erlang:get({Target_N122085, '$class'})):joystick(Target_N122085, erlang:get({local, ?MODULE, 'N102217', layer}), (not ("JoystickForce" =:= Method))) end)(erlang:get({This, state}))});
                            false -> ok
                        end,
                        case (("StickForce" =:= Method) andalso allbinary_java:instance_of(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), 'SoftJoystickInterface')) of
                            true ->
                            throw({'$return', (fun(Target_N122214) -> (erlang:get({Target_N122214, '$class'})):joystick(Target_N122214, erlang:get({local, ?MODULE, 'N102217', layer}), false) end)(erlang:get({This, state}))});
                            false -> ok
                        end,
                        case ((Method =:= "PlatformerObject::MaxSpeed") orelse (Method =:= "PlatformerObject::this.gdUtil.MaxSpeed")) of
                            true ->
                            throw({'$return', (fun(Target_N122314) -> (erlang:get({Target_N122314, '$class'})):maximumSpeed(Target_N122314, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), platforms}))});
                            false -> ok
                        end,
                        case lists:prefix("PlatformerObject::", Method) of
                            true ->
                            Setting = (fun(Target_N122405) -> (erlang:get({Target_N122405, '$class'})):replace(Target_N122405, "this.gdUtil.", "") end)(string:slice(Method, (((BehaviorSeparator + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                            begin
                                Switch_N122476 = Setting,
                                case lists:member(Switch_N122476, ["Gravity"]) of true ->
                                    throw({'$return', (fun(Target_N122506) -> (erlang:get({Target_N122506, '$class'})):gravity(Target_N122506, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
                                case lists:member(Switch_N122476, ["MaxFallingSpeed"]) of true ->
                                    throw({'$return', (fun(Target_N122564) -> (erlang:get({Target_N122564, '$class'})):maxFall(Target_N122564, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
                                case lists:member(Switch_N122476, ["JumpSustainTime"]) of true ->
                                    throw({'$return', (fun(Target_N122622) -> (erlang:get({Target_N122622, '$class'})):sustain(Target_N122622, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
                                case lists:member(Switch_N122476, ["JumpSpeed"]) of true ->
                                    throw({'$return', (fun(Target_N122680) -> (erlang:get({Target_N122680, '$class'})):jumpSpeed(Target_N122680, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), platforms}))}); false -> ok end end end end
                            end;
                            false -> ok
                        end,
                        case lists:prefix("PlatformerEvaluator::", Method) of
                            true ->
                            Measurement = (fun(Target_N122775) -> (erlang:get({Target_N122775, '$class'})):replace(Target_N122775, "this.gdUtil.", "") end)(string:slice(Method, (((BehaviorSeparator + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                            JumpSeparator = 'GDInstructionOperands':operator(Arg, ","),
                            case ((Measurement =:= "JumpPeakY") orelse (Measurement =:= "JumpPeakTime")) of
                                true ->
                                throw({'$return', (fun(Target_N122969) -> (erlang:get({Target_N122969, '$class'})):evaluateJump(Target_N122969, erlang:get({local, ?MODULE, 'N102217', layer}), Measurement, 0, (erlang:get({This, '$class'})):number(This, Arg)) end)(erlang:get({erlang:get({This, state}), platforms}))});
                                false -> ok
                            end,
                            case ((JumpSeparator >= 0) andalso ((((Measurement =:= "JumpY") orelse (Measurement =:= "JumpUpTime")) orelse (Measurement =:= "JumpDownTime")))) of
                                true ->
                                throw({'$return', (fun(Target_N123161) -> (erlang:get({Target_N123161, '$class'})):evaluateJump(Target_N123161, erlang:get({local, ?MODULE, 'N102217', layer}), Measurement, (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (JumpSeparator) - (0))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((JumpSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({erlang:get({This, state}), platforms}))});
                                false -> ok
                            end;
                            false -> ok
                        end,
                        case (lists:suffix("::CurrentSpeed", Method) orelse lists:suffix("::this.gdUtil.CurrentSpeed", Method)) of
                            true ->
                            throw({'$return', (fun(Target_N123371) -> (erlang:get({Target_N123371, '$class'})):horizontalSpeed(Target_N123371, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), platforms}))});
                            false -> ok
                        end,
                        case (lists:prefix("Physics2::", Method) orelse lists:prefix("Physics2Behavior::", Method)) of
                            true ->
                            erlang:put({local, ?MODULE, 'N102217', property}, (fun(Target_N123490) -> (erlang:get({Target_N123490, '$class'})):replace(Target_N123490, "this.gdUtil.", "") end)(string:slice(Method, (allbinary_java:index_of(Method, "::") + 2)))),
                            case (erlang:get({local, ?MODULE, 'N102217', property}) =:= "TimeScale") of
                                true ->
                                throw({'$return', (fun(Target_N123610) -> (erlang:get({Target_N123610, '$class'})):timeScale(Target_N123610) end)((fun(Target_N123617) -> (erlang:get({Target_N123617, '$class'})):physics(Target_N123617) end)(erlang:get({This, state})))});
                                false -> ok
                            end,
                            case ((string:find(erlang:get({local, ?MODULE, 'N102217', property}), "Joint") =/= nomatch) andalso (not (erlang:get({local, ?MODULE, 'N102217', property}) =:= "JointReactionForce"))) of
                                true ->
                                throw({'$return', (fun(Target_N123708) -> (erlang:get({Target_N123708, '$class'})):jointValue(Target_N123708, erlang:get({local, ?MODULE, 'N102217', property}), allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)((fun(Target_N123715) -> (erlang:get({Target_N123715, '$class'})):physics(Target_N123715) end)(erlang:get({This, state})))});
                                false -> ok
                            end,
                            case (erlang:get({local, ?MODULE, 'N102217', property}) =:= "Mass") of
                                true ->
                                throw({'$return', (fun(Target_N123814) -> (erlang:get({Target_N123814, '$class'})):mass(Target_N123814, erlang:get({local, ?MODULE, 'N102217', layer})) end)((fun(Target_N123821) -> (erlang:get({Target_N123821, '$class'})):physics(Target_N123821) end)(erlang:get({This, state})))});
                                false -> ok
                            end,
                            case (erlang:get({local, ?MODULE, 'N102217', property}) =:= "MassCenterX") of
                                true ->
                                throw({'$return', (fun(Target_N123890) -> (erlang:get({Target_N123890, '$class'})):massCenter(Target_N123890, erlang:get({local, ?MODULE, 'N102217', layer}), true) end)((fun(Target_N123897) -> (erlang:get({Target_N123897, '$class'})):physics(Target_N123897) end)(erlang:get({This, state})))});
                                false -> ok
                            end,
                            case (erlang:get({local, ?MODULE, 'N102217', property}) =:= "MassCenterY") of
                                true ->
                                throw({'$return', (fun(Target_N123970) -> (erlang:get({Target_N123970, '$class'})):massCenter(Target_N123970, erlang:get({local, ?MODULE, 'N102217', layer}), false) end)((fun(Target_N123977) -> (erlang:get({Target_N123977, '$class'})):physics(Target_N123977) end)(erlang:get({This, state})))});
                                false -> ok
                            end,
                            case (erlang:get({local, ?MODULE, 'N102217', property}) =:= "LinearVelocityAngle") of
                                true ->
                                case (not (fun(Target_N124054) -> (erlang:get({Target_N124054, '$class'})):ready(Target_N124054) end)((fun(Target_N124061) -> (erlang:get({Target_N124061, '$class'})):physics(Target_N124061) end)(erlang:get({This, state})))) of
                                    true ->
                                    throw({'$return', 0.0});
                                    false -> ok
                                end,
                                throw({'$return', ((math:atan2((fun(Target_N124135) -> (erlang:get({Target_N124135, '$class'})):velocity(Target_N124135, erlang:get({local, ?MODULE, 'N102217', layer}), false) end)((fun(Target_N124142) -> (erlang:get({Target_N124142, '$class'})):physics(Target_N124142) end)(erlang:get({This, state}))), (fun(Target_N124177) -> (erlang:get({Target_N124177, '$class'})):velocity(Target_N124177, erlang:get({local, ?MODULE, 'N102217', layer}), true) end)((fun(Target_N124184) -> (erlang:get({Target_N124184, '$class'})):physics(Target_N124184) end)(erlang:get({This, state}))))) * 180 / math:pi())});
                                false -> ok
                            end,
                            case ((erlang:get({local, ?MODULE, 'N102217', property}) =:= "LinearVelocity") orelse (erlang:get({local, ?MODULE, 'N102217', property}) =:= "LinearVelocityLength")) of
                                true ->
                                case (not (fun(Target_N124293) -> (erlang:get({Target_N124293, '$class'})):ready(Target_N124293) end)((fun(Target_N124300) -> (erlang:get({Target_N124300, '$class'})):physics(Target_N124300) end)(erlang:get({This, state})))) of
                                    true ->
                                    throw({'$return', 0.0});
                                    false -> ok
                                end,
                                throw({'$return', allbinary_java:math_hypot((fun(Target_N124357) -> (erlang:get({Target_N124357, '$class'})):velocity(Target_N124357, erlang:get({local, ?MODULE, 'N102217', layer}), true) end)((fun(Target_N124364) -> (erlang:get({Target_N124364, '$class'})):physics(Target_N124364) end)(erlang:get({This, state}))), (fun(Target_N124399) -> (erlang:get({Target_N124399, '$class'})):velocity(Target_N124399, erlang:get({local, ?MODULE, 'N102217', layer}), false) end)((fun(Target_N124406) -> (erlang:get({Target_N124406, '$class'})):physics(Target_N124406) end)(erlang:get({This, state}))))});
                                false -> ok
                            end,
                            case ((erlang:get({local, ?MODULE, 'N102217', property}) =:= "LinearVelocityX") orelse (erlang:get({local, ?MODULE, 'N102217', property}) =:= "LinearVelocityY")) of
                                true ->
                                case (fun(Target_N124509) -> (erlang:get({Target_N124509, '$class'})):ready(Target_N124509) end)((fun(Target_N124516) -> (erlang:get({Target_N124516, '$class'})):physics(Target_N124516) end)(erlang:get({This, state}))) of
                                    true ->
                                    throw({'$return', (fun(Target_N124544) -> (erlang:get({Target_N124544, '$class'})):velocity(Target_N124544, erlang:get({local, ?MODULE, 'N102217', layer}), lists:suffix("X", erlang:get({local, ?MODULE, 'N102217', property}))) end)((fun(Target_N124551) -> (erlang:get({Target_N124551, '$class'})):physics(Target_N124551) end)(erlang:get({This, state})))});
                                    false -> ok
                                end;
                                false -> ok
                            end;
                            false -> ok
                        end,
                        case (lists:suffix("::JointReactionForce", Method) orelse lists:suffix("::this.gdUtil.JointReactionForce", Method)) of
                            true ->
                            throw({'$return', (fun(Target_N124677) -> (erlang:get({Target_N124677, '$class'})):reactionForce(Target_N124677, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, Arg))) end)((fun(Target_N124684) -> (erlang:get({Target_N124684, '$class'})):physics(Target_N124684) end)(erlang:get({This, state})))});
                            false -> ok
                        end,
                        case lists:prefix("RectangleMovement::", Method) of
                            true ->
                            throw({'$return', (fun(Target_N124775) -> (erlang:get({Target_N124775, '$class'})):value(Target_N124775, (fun(Target_N124800) -> (erlang:get({Target_N124800, '$class'})):replace(Target_N124800, "this.gdUtil.", "") end)(string:slice(Method, (allbinary_java:last_index_of(Method, $:) + 1)))) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), rectanglePath}))});
                            false -> ok
                        end,
                        case (lists:prefix("SpeedPathMovement::", Method) andalso lists:suffix("MovementAngle", Method)) of
                            true ->
                            throw({'$return', (fun(Target_N124938) -> (erlang:get({Target_N124938, '$class'})):angle(Target_N124938, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), curves}))});
                            false -> ok
                        end,
                        case (lists:prefix("SpeedPathMovement::", Method) andalso lists:suffix("Speed", Method)) of
                            true ->
                            throw({'$return', (fun(Target_N125042) -> (erlang:get({Target_N125042, '$class'})):speed(Target_N125042, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), curves}))});
                            false -> ok
                        end,
                        case (("TopDownMovement::Angle" =:= Method) orelse ("TopDownMovement::this.gdUtil.Angle" =:= Method)) of
                            true ->
                            throw({'$return', (fun(Target_N125146) -> (erlang:get({Target_N125146, '$class'})):angle(Target_N125146, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), topDown}))});
                            false -> ok
                        end,
                        case ((Method =:= "Territory::Completion") orelse (Method =:= "Territory::this.gdUtil.Completion")) of
                            true ->
                            throw({'$return', (fun(Target_N125250) -> (erlang:get({Target_N125250, '$class'})):completion(Target_N125250) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                            false -> ok
                        end,
                        case lists:prefix("MarchingSquaresBehavior::", Method) of
                            true ->
                            FieldMethod = 'GDInstructionOperands':term(string:slice(Method, (allbinary_java:index_of(Method, "::") + 2))),
                            case ("CellWidth" =:= FieldMethod) of
                                true ->
                                throw({'$return', (fun(Target_N125447) -> (erlang:get({Target_N125447, '$class'})):cellWidth(Target_N125447) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case ("CellHeight" =:= FieldMethod) of
                                true ->
                                throw({'$return', (fun(Target_N125509) -> (erlang:get({Target_N125509, '$class'})):cellHeight(Target_N125509) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case ("ContourThreshold" =:= FieldMethod) of
                                true ->
                                throw({'$return', (fun(Target_N125571) -> (erlang:get({Target_N125571, '$class'})):threshold(Target_N125571) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case ("DimensionX" =:= FieldMethod) of
                                true ->
                                throw({'$return', (fun(Target_N125633) -> (erlang:get({Target_N125633, '$class'})):columns(Target_N125633) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case ("DimensionY" =:= FieldMethod) of
                                true ->
                                throw({'$return', (fun(Target_N125695) -> (erlang:get({Target_N125695, '$class'})):rows(Target_N125695) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case (("AreaLeft" =:= FieldMethod) orelse ("AreaTop" =:= FieldMethod)) of
                                true ->
                                throw({'$return', 0.0});
                                false -> ok
                            end,
                            case ("AreaRight" =:= FieldMethod) of
                                true ->
                                throw({'$return', (fun(Target_N125827) -> (erlang:get({Target_N125827, '$class'})):width(Target_N125827) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case ("AreaBottom" =:= FieldMethod) of
                                true ->
                                throw({'$return', (fun(Target_N125889) -> (erlang:get({Target_N125889, '$class'})):height(Target_N125889) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case ((("NormalX" =:= FieldMethod) orelse ("NormalY" =:= FieldMethod)) orelse ("NormalZ" =:= FieldMethod)) of
                                true ->
                                NormalSeparator = 'GDInstructionOperands':operator(Arg, ","),
                                throw({'$return', (fun(Target_N126068) -> (erlang:get({Target_N126068, '$class'})):normal(Target_N126068, (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (NormalSeparator) - (0))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((NormalSeparator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), (lists:nth((6) + 1, FieldMethod) - $X)) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end,
                            case ("FieldValue" =:= FieldMethod) of
                                true ->
                                PointComma = 'GDInstructionOperands':operator(Arg, ","),
                                throw({'$return', (fun(Target_N126321) -> (erlang:get({Target_N126321, '$class'})):valueAt(Target_N126321, (erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (PointComma) - (0))), (erlang:get({This, '$class'})):number(This, string:slice(Arg, (((PointComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), field}))});
                                false -> ok
                            end;
                            false -> ok
                        end,
                        case (((string:find(Method, "::") =/= nomatch) andalso (not lists:prefix("DraggableSliderControl::", Method))) andalso (not lists:prefix("Physics2::this.gdUtil.LinearVelocity", Method))) of
                            true ->
                            throw({'$return', (erlang:get({This, '$class'})):behaviorValue(This, erlang:get({local, ?MODULE, 'N102217', layer}), Function, Arg)});
                            false -> ok
                        end,
                        case ((Method =:= "Charges") orelse (Method =:= "this.gdUtil.Charges")) of
                            true ->
                            throw({'$return', (fun(Target_N126654) -> (erlang:get({Target_N126654, '$class'})):charges(Target_N126654, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), abilities}))});
                            false -> ok
                        end,
                        case (Method =:= "ForceLength") of
                            true ->
                            throw({'$return', (fun(Target_N126741) -> (erlang:get({Target_N126741, '$class'})):speed(Target_N126741, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), eventForces}))});
                            false -> ok
                        end,
                        case ((Method =:= "ForceX") orelse (Method =:= "ForceY")) of
                            true ->
                            throw({'$return', (fun(Target_N126845) -> (erlang:get({Target_N126845, '$class'})):component(Target_N126845, erlang:get({local, ?MODULE, 'N102217', layer}), (Method =:= "ForceX"), (fun(Target_N126904) -> (erlang:get({Target_N126904, '$class'})):frameIndex(Target_N126904) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), eventForces}))});
                            false -> ok
                        end,
                        case (Method =:= "ForceAngle") of
                            true ->
                            throw({'$return', (fun(Target_N126963) -> (erlang:get({Target_N126963, '$class'})):angle(Target_N126963, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), eventForces}))});
                            false -> ok
                        end,
                        case (Method =:= "ObjectTimerElapsedTime") of
                            true ->
                            throw({'$return', (fun(Target_N127039) -> (erlang:get({Target_N127039, '$class'})):readObjectTimer(Target_N127039, erlang:get({local, ?MODULE, 'N102217', layer}), (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({This, state}))});
                            false -> ok
                        end,
                        case (Method =:= "AngleToObject") of
                            true ->
                            (erlang:get({This, '$class'})):collect(This, string:trim(Arg), erlang:get({This, 'other_pGDInstructionOperands'})),
                            case (fun(Target_N127174) -> (erlang:get({Target_N127174, '$class'})):isEmpty(Target_N127174) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                                true ->
                                throw({'$return', 0.0});
                                false -> ok
                            end,
                            erlang:put({local, ?MODULE, 'N102217', center}, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject})),
                            throw({'$return', ((math:atan2(((fun(Target_N127317) -> (erlang:get({Target_N127317, '$class'})):'CenterY'(Target_N127317) end)(erlang:get({local, ?MODULE, 'N102217', center})) - (fun(Target_N127333) -> (erlang:get({Target_N127333, '$class'})):'CenterY'(Target_N127333) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))), ((fun(Target_N127362) -> (erlang:get({Target_N127362, '$class'})):'CenterX'(Target_N127362) end)(erlang:get({local, ?MODULE, 'N102217', center})) - (fun(Target_N127378) -> (erlang:get({Target_N127378, '$class'})):'CenterX'(Target_N127378) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))))) * 180 / math:pi())});
                            false -> ok
                        end,
                        case (Method =:= "AngleToPosition") of
                            true ->
                            AngleSeparatorForPoint = 'GDInstructionOperands':operator(Arg, ","),
                            throw({'$return', ((math:atan2(((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((AngleSeparatorForPoint + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) - (fun(Target_N127594) -> (erlang:get({Target_N127594, '$class'})):'CenterY'(Target_N127594) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))), ((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (AngleSeparatorForPoint) - (0))) - (fun(Target_N127668) -> (erlang:get({Target_N127668, '$class'})):'CenterX'(Target_N127668) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))))) * 180 / math:pi())});
                            false -> ok
                        end,
                        case (Method =:= "VariableChildCount") of
                            true ->
                            throw({'$return', (fun(Target_N127735) -> (erlang:get({Target_N127735, '$class'})):count(Target_N127735, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), 'GDInstructionOperands':path(Arg)) end)(erlang:get({This, variables}))});
                            false -> ok
                        end,
                        case (Method =:= "Sprite") of
                            true ->
                            throw({'$return', (fun(Target_N127838) -> (erlang:get({Target_N127838, '$class'})):getFrame(Target_N127838) end)((fun(Target_N127845) -> (erlang:get({Target_N127845, '$class'})):getIndexedAnimationInterface(Target_N127845) end)(erlang:get({local, ?MODULE, 'N102217', layer})))});
                            false -> ok
                        end,
                        case (Method =:= "XOffset") of
                            true ->
                            throw({'$return', allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), textureOffsetX})});
                            false -> ok
                        end,
                        case (Method =:= "YOffset") of
                            true ->
                            throw({'$return', allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), textureOffsetY})});
                            false -> ok
                        end,
                        case (Method =:= "ClaimedReward") of
                            true ->
                            throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), "ClaimedAmount")});
                            false -> ok
                        end,
                        case (Method =:= "ActiveSlot") of
                            true ->
                            throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), "ActiveSlotNum")});
                            false -> ok
                        end,
                        case (Method =:= "Variable") of
                            true ->
                            throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), Arg)});
                            false -> ok
                        end,
                        case ("Physics2::this.gdUtil.LinearVelocityX" =:= Method) of
                            true ->
                            throw({'$return', (fun(Target_N128228) -> (erlang:get({Target_N128228, '$class'})):isMovingX(Target_N128228) end)(erlang:get({local, ?MODULE, 'N102217', layer}))});
                            false -> ok
                        end,
                        case ("Physics2::this.gdUtil.LinearVelocityY" =:= Method) of
                            true ->
                            throw({'$return', (fun(Target_N128282) -> (erlang:get({Target_N128282, '$class'})):isMovingY(Target_N128282) end)(erlang:get({local, ?MODULE, 'N102217', layer}))});
                            false -> ok
                        end,
                        case ("DistanceToPosition" =:= Method) of
                            true ->
                            DistanceComma = 'GDInstructionOperands':operator(Arg, ","),
                            throw({'$return', allbinary_java:math_hypot(((erlang:get({This, '$class'})):number(This, string:slice(Arg, 0, (DistanceComma) - (0))) - (fun(Target_N128463) -> (erlang:get({Target_N128463, '$class'})):'CenterX'(Target_N128463) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))), ((erlang:get({This, '$class'})):number(This, string:slice(Arg, (((DistanceComma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) - (fun(Target_N128542) -> (erlang:get({Target_N128542, '$class'})):'CenterY'(Target_N128542) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))))});
                            false -> ok
                        end,
                        case ("Distance" =:= Method) of
                            true ->
                            (erlang:get({This, '$class'})):collect(This, Arg, erlang:get({This, 'other_pGDInstructionOperands'})),
                            case (fun(Target_N128644) -> (erlang:get({Target_N128644, '$class'})):isEmpty(Target_N128644) end)(erlang:get({This, 'other_pGDInstructionOperands'})) of
                                true ->
                                throw({'$return', 0.0});
                                false -> ok
                            end,
                            Target = allbinary_java:handout({(fun(Target_N128704) -> (erlang:get({Target_N128704, '$class'})):get(Target_N128704, 0) end)(erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}),
                            throw({'$return', allbinary_java:math_hypot(((erlang:get({Target, '$class'})):'CenterX'(Target) - (fun(Target_N128787) -> (erlang:get({Target_N128787, '$class'})):'CenterX'(Target_N128787) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))), ((erlang:get({Target, '$class'})):'CenterY'(Target) - (fun(Target_N128832) -> (erlang:get({Target_N128832, '$class'})):'CenterY'(Target_N128832) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}))))});
                            false -> ok
                        end,
                        case ("ChosenLevel" =:= Method) of
                            true ->
                            throw({'$return', allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), selector}), chosen})});
                            false -> ok
                        end,
                        case ("ItemLevel" =:= Method) of
                            true ->
                            throw({'$return', (fun(Target_N128959) -> (erlang:get({Target_N128959, '$class'})):level(Target_N128959, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), shop}))});
                            false -> ok
                        end,
                        case ("Money" =:= Method) of
                            true ->
                            throw({'$return', (fun(Target_N129046) -> (erlang:get({Target_N129046, '$class'})):money(Target_N129046, (erlang:get({This, '$class'})):text(This, Arg)) end)(erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), shop}))});
                            false -> ok
                        end,
                        case (("Scale::Value" =:= Method) orelse ("Scale::this.gdUtil.Value" =:= Method)) of
                            true ->
                            throw({'$return', allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), scaleX})});
                            false -> ok
                        end,
                        case (("Value" =:= Method) orelse ("this.gdUtil.Value" =:= Method)) of
                            true ->
                            throw({'$return', (fun(Target_N129251) -> (erlang:get({Target_N129251, '$class'})):get(Target_N129251, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), panelControls}))});
                            false -> ok
                        end,
                        case (("DraggableSliderControl::this.gdUtil.Value" =:= Method) orelse ("DraggableSliderControl::Value" =:= Method)) of
                            true ->
                            throw({'$return', (fun(Target_N129355) -> (erlang:get({Target_N129355, '$class'})):getOrDefault(Target_N129355, erlang:get({local, ?MODULE, 'N102217', layer}), 0.0) end)(erlang:get({erlang:get({This, state}), sliderValues}))});
                            false -> ok
                        end,
                        case ((((("PointX" =:= Method) orelse ("PointY" =:= Method))) andalso (fun(Target_N129467) -> (erlang:get({Target_N129467, '$class'})):hasPhysics(Target_N129467) end)(erlang:get({This, state}))) andalso (fun(Target_N129487) -> (erlang:get({Target_N129487, '$class'})):hasAnchor(Target_N129487, erlang:get({local, ?MODULE, 'N102217', layer}), 'GDInstructionOperands':path('GDInstructionOperands':unquote(Arg))) end)((fun(Target_N129494) -> (erlang:get({Target_N129494, '$class'})):physics(Target_N129494) end)(erlang:get({This, state})))) of
                            true ->
                            throw({'$return', (fun(Target_N129580) -> (erlang:get({Target_N129580, '$class'})):anchorValue(Target_N129580, erlang:get({local, ?MODULE, 'N102217', layer}), 'GDInstructionOperands':path('GDInstructionOperands':unquote(Arg)), ("PointX" =:= Method)) end)((fun(Target_N129587) -> (erlang:get({Target_N129587, '$class'})):physics(Target_N129587) end)(erlang:get({This, state})))});
                            false -> ok
                        end,
                        case (("PointX" =:= Method) orelse ("PointY" =:= Method)) of
                            true ->
                            erlang:put({local, ?MODULE, 'N102217', horizontal}, ("PointX" =:= Method)),
                            Point = 'GDInstructionOperands':path('GDInstructionOperands':unquote(Arg)),
                            case ((fun(Target_N129890) -> (erlang:get({Target_N129890, '$class'})):hasOffsetOrigin(Target_N129890, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), Point) end)(erlang:get({This, state})) andalso (not (fun(Target_N129940) -> (erlang:get({Target_N129940, '$class'})):usesLayerBounds(Target_N129940, erlang:get({local, ?MODULE, 'N102217', layer})) end)(erlang:get({erlang:get({This, state}), platforms})))) of
                                true ->
                                throw({'$return', (fun(Target_N129988) -> (erlang:get({Target_N129988, '$class'})):spriteWorldPoint(Target_N129988, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), Point, erlang:get({local, ?MODULE, 'N102217', horizontal})) end)(erlang:get({This, state}))});
                                false -> ok
                            end,
                            Coordinate = (fun(Target_N130064) -> (erlang:get({Target_N130064, '$class'})):pointOffset(Target_N130064, erlang:get({local, ?MODULE, 'N102217', layer}), Point, case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> 0; false -> 1 end, case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> erlang:get({This, pointOffsetX}); false -> erlang:get({This, pointOffsetY}) end) end)(erlang:get({This, state})),
                            Scale = case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), scaleX}); false -> allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), scaleY}) end,
                            Offset = erlang:round((erlang:abs(Scale) * Coordinate)),
                            Dimension = case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), width}); false -> erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), height}) end,
                            throw({'$return', ((case erlang:get({local, ?MODULE, 'N102217', horizontal}) of true -> (fun(Target_N130474) -> (erlang:get({Target_N130474, '$class'})):getXP(Target_N130474) end)(erlang:get({local, ?MODULE, 'N102217', layer})); false -> (fun(Target_N130458) -> (erlang:get({Target_N130458, '$class'})):getYP(Target_N130458) end)(erlang:get({local, ?MODULE, 'N102217', layer})) end) + (case (Scale < 0.0) of true -> (((Dimension - Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> Offset end))});
                            false -> ok
                        end,
                        throw({'$return', (erlang:get({This, '$class'})):expressionProperty(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N102217', layer}), gdObject}), Method)});
                        false -> ok
                    end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end
            end,
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unsupported numeric expression ", Expression])});
            false -> ok
        end,
        case (fun(Target_N130642) -> (erlang:get({Target_N130642, '$class'})):containsKey(Target_N130642, Expression) end)(erlang:get({This, arguments})) of
            true ->
            throw({'$return', 'Double':parseDouble((fun(Target_N130697) -> (erlang:get({Target_N130697, '$class'})):toString(Target_N130697) end)((fun(Target_N130704) -> (erlang:get({Target_N130704, '$class'})):get(Target_N130704, Expression) end)(erlang:get({This, arguments}))))});
            false -> ok
        end,
        case (fun(Target_N130744) -> (erlang:get({Target_N130744, '$class'})):containsKey(Target_N130744, Expression) end)(erlang:get({erlang:get({This, state}), eventNumbers})) of
            true ->
            throw({'$return', (fun(Target_N130790) -> (erlang:get({Target_N130790, '$class'})):get(Target_N130790, Expression) end)(erlang:get({erlang:get({This, state}), eventNumbers}))});
            false -> ok
        end,
        ArrayStart = allbinary_java:index_of(Expression, $[),
        ArrayEnd = allbinary_java:index_of(Expression, "].", (((ArrayStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        case (((ArrayStart > 0) andalso (ArrayEnd > ArrayStart)) andalso (not (fun(Target_N131009) -> (erlang:get({Target_N131009, '$class'})):isEmpty(Target_N131009) end)(erlang:get({erlang:get({This, state}), structureStrings})))) of
            true ->
            ArrayName = 'GDInstructionOperands':path(string:slice(Expression, 0, (ArrayStart) - (0))),
            erlang:put({local, ?MODULE, 'N102217', item}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Expression, (((ArrayStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (ArrayEnd) - ((((ArrayStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))))),
            Key = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([ArrayName, [$[]]), erlang:get({local, ?MODULE, 'N102217', item})]), string:slice(Expression, ArrayEnd)]),
            case (fun(Target_N131322) -> (erlang:get({Target_N131322, '$class'})):containsKey(Target_N131322, Key) end)(erlang:get({erlang:get({This, state}), structureStrings})) of
                true ->
                ValueText = (fun(Target_N131383) -> (erlang:get({Target_N131383, '$class'})):get(Target_N131383, Key) end)(erlang:get({erlang:get({This, state}), structureStrings})),
                throw({'$return', case (ValueText =:= "") of true -> 0; false -> 'Double':parseDouble(ValueText) end});
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N102217', dot}, allbinary_java:index_of(Expression, $.)),
        case ((erlang:get({local, ?MODULE, 'N102217', dot}) > 0) andalso (not lists:prefix("this.", Expression))) of
            true ->
            (erlang:get({This, '$class'})):collect(This, string:slice(Expression, 0, (erlang:get({local, ?MODULE, 'N102217', dot})) - (0)), erlang:get({This, 'other_pGDInstructionOperands'})),
            case (not (fun(Target_N131676) -> (erlang:get({Target_N131676, '$class'})):isEmpty(Target_N131676) end)(erlang:get({This, 'other_pGDInstructionOperands'}))) of
                true ->
                Owner = allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, 'other_pGDInstructionOperands'})), gdObject}),
                Path = string:slice(Expression, (((erlang:get({local, ?MODULE, 'N102217', dot}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Bracket = allbinary_java:index_of(Path, $[),
                case ((Bracket > 0) andalso lists:suffix("]", Path)) of
                    true ->
                    FieldName = string:slice(Path, 0, (Bracket) - (0)),
                    case (not (fun(Target_N132016) -> (erlang:get({Target_N132016, '$class'})):has(Target_N132016, Owner, FieldName) end)(erlang:get({This, variables}))) of
                        true ->
                        throw({'$return', 0.0});
                        false -> ok
                    end,
                    Array = (fun(Target_N132089) -> (erlang:get({Target_N132089, '$class'})):get(Target_N132089, Owner, FieldName) end)(erlang:get({This, variables})),
                    erlang:put({local, ?MODULE, 'N102217', index}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Path, (((Bracket + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Path) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((Bracket + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))))),
                    case (((not (fun(Target_N132271) -> (erlang:get({Target_N132271, '$class'})):isArray(Target_N132271) end)(erlang:get({Array, '$class'}))) orelse (erlang:get({local, ?MODULE, 'N102217', index}) < 0)) orelse (erlang:get({local, ?MODULE, 'N102217', index}) >= 'JavaArray':getLength(Array))) of
                        true ->
                        throw({'$return', 0.0});
                        false -> ok
                    end,
                    throw({'$return', 'Double':parseDouble((fun(Target_N132391) -> (erlang:get({Target_N132391, '$class'})):toString(Target_N132391) end)('JavaArray':get(Array, erlang:get({local, ?MODULE, 'N102217', index}))))});
                    false -> ok
                end,
                throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, Owner, Path)});
                false -> ok
            end;
            false -> ok
        end,
        BracketStart = allbinary_java:index_of(Expression, $[),
        case ((BracketStart > 0) andalso lists:suffix("]", Expression)) of
            true ->
            Container = string:slice(Expression, 0, (BracketStart) - (0)),
            Parent = (erlang:get({This, '$class'})):scope(This, Container),
            Field = 'GDInstructionOperands':path(Container),
            case (not (fun(Target_N132775) -> (erlang:get({Target_N132775, '$class'})):has(Target_N132775, Parent, Field) end)(erlang:get({This, variables}))) of
                true ->
                throw({'$return', 0.0});
                false -> ok
            end,
            Values = (fun(Target_N132848) -> (erlang:get({Target_N132848, '$class'})):get(Target_N132848, Parent, Field) end)(erlang:get({This, variables})),
            case ((not (fun(Target_N132913) -> (erlang:get({Target_N132913, '$class'})):isArray(Target_N132913) end)(erlang:get({Values, '$class'}))) andalso (string:find(string:slice(Expression, BracketStart), ".") =/= nomatch)) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):numericVariable(This, Parent, (erlang:get({This, '$class'})):structurePath(This, Expression))});
                false -> ok
            end,
            Nested = allbinary_java:index_of(Expression, "][", (((BracketStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case ((Nested > 0) andalso allbinary_java:instance_of(Values, '')) of
                true ->
                Row = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Expression, (((BracketStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Nested) - ((((BracketStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
                Col = allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Expression, (((Nested + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((Nested + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
                erlang:put({local, ?MODULE, 'N102217', rows}, Values),
                case ((((Row < 0) orelse (Row >= array:size(erlang:get({local, ?MODULE, 'N102217', rows})))) orelse (Col < 0)) orelse (Col >= array:size(array:get(Row, erlang:get({local, ?MODULE, 'N102217', rows}))))) of
                    true ->
                    throw({'$return', 0.0});
                    false -> ok
                end,
                throw({'$return', 'Double':parseDouble(array:get(Col, array:get(Row, erlang:get({local, ?MODULE, 'N102217', rows}))))});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N102217', index}, allbinary_java:d2i((erlang:get({This, '$class'})):number(This, string:slice(Expression, (((BracketStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((BracketStart + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))))),
            case (((not (fun(Target_N133774) -> (erlang:get({Target_N133774, '$class'})):isArray(Target_N133774) end)(erlang:get({Values, '$class'}))) orelse (erlang:get({local, ?MODULE, 'N102217', index}) < 0)) orelse (erlang:get({local, ?MODULE, 'N102217', index}) >= 'JavaArray':getLength(Values))) of
                true ->
                throw({'$return', 0.0});
                false -> ok
            end,
            Entry = 'JavaArray':get(Values, erlang:get({local, ?MODULE, 'N102217', index})),
            case (Entry =:= undefined) of
                true ->
                throw({'$return', 0.0});
                false -> ok
            end,
            case allbinary_java:instance_of(Entry, 'Number') of
                true ->
                throw({'$return', (erlang:get({(Entry), '$class'})):doubleValue((Entry))});
                false -> ok
            end,
            throw({'$return', 'Double':parseDouble((erlang:get({Entry, '$class'})):toString(Entry))});
            false -> ok
        end,
        (erlang:get({This, '$class'})):numericVariable(This, (erlang:get({This, '$class'})):scope(This, Expression), 'GDInstructionOperands':path(Expression))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N102217'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

