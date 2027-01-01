% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList

-module('GDJointConnector').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'ID'}, "JointID"),
    erlang:put({?MODULE, 'WELD_FREQUENCY'}, 30.0),
    erlang:put({?MODULE, 'WELD_DAMPING'}, 1.0),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'joint_pGDJointConnector', 0),
    allbinary_java:init_field(This, 'distance_pGDJointConnector', 0.0),
    allbinary_java:init_field(This, 'frequency_pGDJointConnector', 0.0),
    allbinary_java:init_field(This, 'damping_pGDJointConnector', 0.0),
    allbinary_java:init_field(This, 'breakingForce_pGDJointConnector', 0.0),
    allbinary_java:init_field(This, 'motor_pGDJointConnector', false),
    allbinary_java:init_field(This, 'speed_pGDJointConnector', 0.0),
    allbinary_java:init_field(This, 'torque_pGDJointConnector', 0.0),
    allbinary_java:init_field(This, 'limits_pGDJointConnector', false),
    allbinary_java:init_field(This, 'lower_pGDJointConnector', 0.0),
    allbinary_java:init_field(This, 'upper_pGDJointConnector', 0.0),
    ok.

'$fields'() -> ['joint_pGDJointConnector', 'distance_pGDJointConnector', 'frequency_pGDJointConnector', 'damping_pGDJointConnector', 'breakingForce_pGDJointConnector', 'motor_pGDJointConnector', 'speed_pGDJointConnector', 'torque_pGDJointConnector', 'limits_pGDJointConnector', 'lower_pGDJointConnector', 'upper_pGDJointConnector'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


configure(This, Distance, Frequency, Damping, BreakingForce, Motor, Speed, Torque, Limits, Lower, Upper) when is_number(Distance), is_number(Frequency), is_number(Damping), is_number(BreakingForce), is_boolean(Motor), is_number(Speed), is_number(Torque), is_boolean(Limits), is_number(Lower), is_number(Upper) ->
        erlang:put({This, 'distance_pGDJointConnector'}, Distance),
        erlang:put({This, 'frequency_pGDJointConnector'}, Frequency),
        erlang:put({This, 'damping_pGDJointConnector'}, Damping),
        erlang:put({This, 'breakingForce_pGDJointConnector'}, BreakingForce),
        erlang:put({This, 'motor_pGDJointConnector'}, Motor),
        erlang:put({This, 'speed_pGDJointConnector'}, Speed),
        erlang:put({This, 'torque_pGDJointConnector'}, Torque),
        erlang:put({This, 'limits_pGDJointConnector'}, Limits),
        erlang:put({This, 'lower_pGDJointConnector'}, Lower),
        erlang:put({This, 'upper_pGDJointConnector'}, Upper).

contains(Area, Point) ->
        Angle = (((erlang:get({Area, '$class'})):'Angle'(Area)) * math:pi() / 180),
        Cos = math:cos(Angle),
        Sin = math:sin(Angle),
        Dx = ((erlang:get({Point, '$class'})):'CenterX'(Point) - (erlang:get({Area, '$class'})):'CenterX'(Area)),
        Dy = ((erlang:get({Point, '$class'})):'CenterY'(Point) - (erlang:get({Area, '$class'})):'CenterY'(Area)),
        ((erlang:abs(((Dx * Cos) + (Dy * Sin))) =< (erlang:get({Area, width}) * 0.5)) andalso (erlang:abs(((Dy * Cos) - (Dx * Sin))) =< (erlang:get({Area, height}) * 0.5))).

number(Value) when is_number(Value) ->
        allbinary_java:to_string(Value).

% throws Exception
create(This, Data, Operation, Marker, First, Second, CommonAnchor) when (is_list(Operation) orelse Operation =:= undefined), is_boolean(CommonAnchor) ->
        try
        A = case CommonAnchor of true -> allbinary_java:handout({Marker, gdObject}); false -> allbinary_java:handout({First, gdObject}) end,
        B = case CommonAnchor of true -> allbinary_java:handout({Marker, gdObject}); false -> allbinary_java:handout({Second, gdObject}) end,
        X1 = allbinary_java:to_string((erlang:get({A, '$class'})):'CenterX'(A)),
        Y1 = allbinary_java:to_string((erlang:get({A, '$class'})):'CenterY'(A)),
        X2 = allbinary_java:to_string((erlang:get({B, '$class'})):'CenterX'(B)),
        Y2 = allbinary_java:to_string((erlang:get({B, '$class'})):'CenterY'(B)),
        Angle = allbinary_java:to_string(((fun(Target_N67758) -> (erlang:get({Target_N67758, '$class'})):'Angle'(Target_N67758) end)(erlang:get({Second, gdObject})) - (fun(Target_N67782) -> (erlang:get({Target_N67782, '$class'})):'Angle'(Target_N67782) end)(erlang:get({First, gdObject})))),
        erlang:put({local, ?MODULE, 'N67279', args}, undefined),
        erlang:put({local, ?MODULE, 'N67279', type}, undefined),
        begin
            Switch_N67898 = Operation,
            case lists:member(Switch_N67898, ["CreateRevoluteJoints"]) of true ->
                erlang:put({local, ?MODULE, 'N67279', type}, "Physics2::AddRevoluteJointBetweenTwoBodies"),
                erlang:put({local, ?MODULE, 'N67279', args}, array:from_list(["", "", allbinary_java:rc_slot(X1), allbinary_java:rc_slot(Y1), "", allbinary_java:rc_slot(X2), allbinary_java:rc_slot(Y2), allbinary_java:rc_slot(allbinary_java:to_string(erlang:get({This, 'limits_pGDJointConnector'}))), allbinary_java:rc_slot(Angle), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'lower_pGDJointConnector'}))), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'upper_pGDJointConnector'}))), allbinary_java:rc_slot(allbinary_java:to_string(erlang:get({This, 'motor_pGDJointConnector'}))), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'speed_pGDJointConnector'}))), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'torque_pGDJointConnector'}))), "no", ""])),
                ok; false ->
            case lists:member(Switch_N67898, ["CreateWeldJoints"]) of true ->
                erlang:put({local, ?MODULE, 'N67279', type}, "Physics2::AddWeldJoint"),
                erlang:put({local, ?MODULE, 'N67279', args}, array:from_list(["", "", allbinary_java:rc_slot(X1), allbinary_java:rc_slot(Y1), "", allbinary_java:rc_slot(X2), allbinary_java:rc_slot(Y2), allbinary_java:rc_slot(Angle), allbinary_java:rc_slot('GDJointConnector':number(erlang:get(allbinary_java:static_key('GDJointConnector', 'WELD_FREQUENCY')))), allbinary_java:rc_slot('GDJointConnector':number(erlang:get(allbinary_java:static_key('GDJointConnector', 'WELD_DAMPING')))), "no", ""])),
                ok; false ->
            case lists:member(Switch_N67898, ["CreateDistanceJoints"]) of true ->
                erlang:put({local, ?MODULE, 'N67279', type}, "Physics2::AddDistanceJoint"),
                erlang:put({local, ?MODULE, 'N67279', args}, array:from_list(["", "", allbinary_java:rc_slot(X1), allbinary_java:rc_slot(Y1), "", allbinary_java:rc_slot(X2), allbinary_java:rc_slot(Y2), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'distance_pGDJointConnector'}))), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'frequency_pGDJointConnector'}))), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'damping_pGDJointConnector'}))), "no", ""])),
                ok; false ->
            case lists:member(Switch_N67898, ["CreateRopeJoints"]) of true ->
                erlang:put({local, ?MODULE, 'N67279', type}, "Physics2::AddRopeJoint"),
                erlang:put({local, ?MODULE, 'N67279', args}, array:from_list(["", "", allbinary_java:rc_slot(X1), allbinary_java:rc_slot(Y1), "", allbinary_java:rc_slot(X2), allbinary_java:rc_slot(Y2), allbinary_java:rc_slot('GDJointConnector':number(erlang:get({This, 'distance_pGDJointConnector'}))), "no", ""])),
                ok; false ->
            begin
                throw({'$return', 0}) end end end end end
        end,
        Action = 'GDInstruction':new(allbinary_java:handout({Data, scene}), allbinary_java:handout({Data, game}), array:new(0, {default, undefined}), erlang:get({local, ?MODULE, 'N67279', type}), false, allbinary_java:handout({local, ?MODULE, 'N67279', args})),
        (fun(Target_N68983) -> (erlang:get({Target_N68983, '$class'})):connect(Target_N68983, erlang:get({local, ?MODULE, 'N67279', type}), First, Second, Action) end)((fun(Target_N68990) -> (erlang:get({Target_N68990, '$class'})):physics(Target_N68990) end)(erlang:get({Data, state})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
connect(This, Data, Operation, Marker, Bodies) when (is_list(Operation) orelse Operation =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69223'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69223'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69223', first}]] end,
        try
        try
        case ((erlang:get({This, 'joint_pGDJointConnector'}) =/= 0) orelse (erlang:get({Marker, '$class'})):isDestroyed(Marker)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Common = ((Operation =:= "CreateWeldJoints") orelse (Operation =:= "CreateRevoluteJoints")),
        erlang:put({local, ?MODULE, 'N69223', first}, Marker),
        try lists:foreach(fun(Candidate) ->
            try
            case (((Candidate =:= erlang:get({local, ?MODULE, 'N69223', first})) orelse (Candidate =:= Marker)) orelse (erlang:get({Candidate, '$class'})):isDestroyed(Candidate)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (not case Common of true -> 'GDJointConnector':contains(allbinary_java:handout({Candidate, gdObject}), allbinary_java:handout({Marker, gdObject})); false -> 'GDJointConnector':contains(allbinary_java:handout({Marker, gdObject}), allbinary_java:handout({Candidate, gdObject})) end) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N69223', first}) =:= Marker) of
                true ->
                erlang:put({local, ?MODULE, 'N69223', first}, Candidate),
                'GDInstruction':link(erlang:get({local, ?MODULE, 'N69223', first}), Marker);
                false ->
                erlang:put({This, 'joint_pGDJointConnector'}, (erlang:get({This, '$class'})):create(This, Data, Operation, Marker, erlang:get({local, ?MODULE, 'N69223', first}), Candidate, Common)),
                case (erlang:get({This, 'joint_pGDJointConnector'}) =/= 0) of
                    true ->
                    'GDInstruction':link(Candidate, Marker),
                    (fun(Target_N69810) -> (erlang:get({Target_N69810, '$class'})):set(Target_N69810, allbinary_java:handout({Marker, gdObject}), erlang:get(allbinary_java:static_key('GDJointConnector', 'ID')), erlang:get({This, 'joint_pGDJointConnector'})) end)(erlang:get({Data, variables}));
                    false -> ok
                end,
                throw('$break')
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Bodies)) catch throw:'$break' -> ok end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69223'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
update(This, Data, Operation) when (is_list(Operation) orelse Operation =:= undefined) ->
        try
        begin
            Switch_N70148 = Operation,
            case lists:member(Switch_N70148, ["SetBreakingForce"]) of true ->
                erlang:put({This, 'breakingForce_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["SetEnableMotor", "SetMotorEnabled"]) of true ->
                erlang:put({This, 'motor_pGDJointConnector'}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 2))),
                ok; false ->
            case lists:member(Switch_N70148, ["SetMotorStrength"]) of true ->
                erlang:put({This, 'torque_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["SetMotorSpeed"]) of true ->
                erlang:put({This, 'speed_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["SetEnableAngleLimits"]) of true ->
                erlang:put({This, 'limits_pGDJointConnector'}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 2))),
                ok; false ->
            case lists:member(Switch_N70148, ["SetClockwiseAngleLimit"]) of true ->
                erlang:put({This, 'upper_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["SetCounterClockwiseAngleLimit"]) of true ->
                erlang:put({This, 'lower_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["SetFrequency"]) of true ->
                erlang:put({This, 'frequency_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["SetDampingRatio"]) of true ->
                erlang:put({This, 'damping_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["SetMaxDistance"]) of true ->
                erlang:put({This, 'distance_pGDJointConnector'}, (erlang:get({Data, '$class'})):n(Data, 2)),
                ok; false ->
            case lists:member(Switch_N70148, ["BreakJointIfNeeded"]) of true ->
                case ((erlang:get({This, 'joint_pGDJointConnector'}) > 0) andalso ((fun(Target_N70877) -> (erlang:get({Target_N70877, '$class'})):reactionForce(Target_N70877, erlang:get({This, 'joint_pGDJointConnector'})) end)((fun(Target_N70884) -> (erlang:get({Target_N70884, '$class'})):physics(Target_N70884) end)(erlang:get({Data, state}))) >= erlang:get({This, 'breakingForce_pGDJointConnector'}))) of
                    true ->
                    (fun(Target_N70944) -> (erlang:get({Target_N70944, '$class'})):remove(Target_N70944, erlang:get({This, 'joint_pGDJointConnector'})) end)((fun(Target_N70951) -> (erlang:get({Target_N70951, '$class'})):physics(Target_N70951) end)(erlang:get({Data, state}))),
                    erlang:put({This, 'joint_pGDJointConnector'}, (-1));
                    false -> ok
                end,
                ok; false ->
            begin
                throw({'$return', false}) end end end end end end end end end end end end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
execute(Data, Type, Picked, Index) when (is_list(Type) orelse Type =:= undefined), (is_tuple(Picked) orelse Picked =:= undefined), is_integer(Index) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71139'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71139'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71139', marker}, {local, ?MODULE, 'N71139', marker}, {local, ?MODULE, 'N71139', marker}]] end,
        try
        try
        Operation = string:slice(Type, (allbinary_java:last_index_of(Type, "::") + 2)),
        case lists:prefix("Create", Operation) of
            true ->
            Bodies = 'ArrayList':new(),
            (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 1), Bodies),
            (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 3), allbinary_java:handout({Data, selection})),
            lists:foreach(fun(Item_N71438) -> erlang:put({local, ?MODULE, 'N71139', marker}, Item_N71438),
                (fun(Target_N71449) -> (erlang:get({Target_N71449, '$class'})):connect(Target_N71449, Data, Operation, erlang:get({local, ?MODULE, 'N71139', marker}), Bodies) end)((fun(Target_N71456) -> (erlang:get({Target_N71456, '$class'})):jointConnector(Target_N71456, erlang:get({local, ?MODULE, 'N71139', marker})) end)(erlang:get({Data, state})))
            end, allbinary_java:for_each_list(erlang:get({Data, selection}))),
            throw({'$return', true});
            false -> ok
        end,
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 0), allbinary_java:handout({Data, selection})),
        case (Index >= 0) of
            true ->
            throw({'$return', ((Index < (fun(Target_N71694) -> (erlang:get({Target_N71694, '$class'})):size(Target_N71694) end)(erlang:get({Data, selection}))) andalso (fun(Target_N71719) -> (erlang:get({Target_N71719, '$class'})):update(Target_N71719, Data, Operation) end)((fun(Target_N71726) -> (erlang:get({Target_N71726, '$class'})):jointConnector(Target_N71726, (fun(Target_N71751) -> (erlang:get({Target_N71751, '$class'})):get(Target_N71751, Index) end)(erlang:get({Data, selection}))) end)(erlang:get({Data, state}))))});
            false -> ok
        end,
        lists:foreach(fun(Item_N71813) -> erlang:put({local, ?MODULE, 'N71139', marker}, Item_N71813),
            case ((erlang:get({local, ?MODULE, 'N71139', marker}) =/= undefined) andalso (fun(Target_N71844) -> (erlang:get({Target_N71844, '$class'})):contains(Target_N71844, erlang:get({local, ?MODULE, 'N71139', marker})) end)(erlang:get({Data, selection}))) of
                true ->
                throw({'$return', (fun(Target_N71888) -> (erlang:get({Target_N71888, '$class'})):update(Target_N71888, Data, Operation) end)((fun(Target_N71895) -> (erlang:get({Target_N71895, '$class'})):jointConnector(Target_N71895, erlang:get({local, ?MODULE, 'N71139', marker})) end)(erlang:get({Data, state})))});
                false -> ok
            end
        end, allbinary_java:for_each_list(Picked)),
        lists:foreach(fun(Item_N71995) -> erlang:put({local, ?MODULE, 'N71139', marker}, Item_N71995),
            case (not (fun(Target_N72010) -> (erlang:get({Target_N72010, '$class'})):update(Target_N72010, Data, Operation) end)((fun(Target_N72017) -> (erlang:get({Target_N72017, '$class'})):jointConnector(Target_N72017, erlang:get({local, ?MODULE, 'N71139', marker})) end)(erlang:get({Data, state})))) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({Data, selection}))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71139'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

