% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.HashMap
% import org.jbox2d.common.Vec2
% import org.jbox2d.dynamics.joints.Joint
% import org.jbox2d.dynamics.joints.DistanceJoint
% import org.jbox2d.dynamics.joints.FrictionJoint
% import org.jbox2d.dynamics.joints.GearJoint
% import org.jbox2d.dynamics.joints.MouseJoint
% import org.jbox2d.dynamics.joints.PrismaticJoint
% import org.jbox2d.dynamics.joints.PulleyJoint
% import org.jbox2d.dynamics.joints.RevoluteJoint
% import org.jbox2d.dynamics.joints.RopeJoint
% import org.jbox2d.dynamics.joints.WeldJoint
% import org.jbox2d.dynamics.joints.WheelJoint

-module('GDPhysicsJointSettings').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    ok.

'$fields'() -> [].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


axisAngle(Axis) ->
        ((math:atan2(allbinary_java:handout({Axis, y}), allbinary_java:handout({Axis, x}))) * 180 / math:pi()).

id(Joints, Joint) ->
        try
        lists:foreach(fun(Key) ->
            case (Joint =:= (erlang:get({Joints, '$class'})):get(Joints, Key)) of
                true ->
                throw({'$return', Key});
                false -> ok
            end
        end, allbinary_java:for_each_list((erlang:get({Joints, '$class'})):keySet(Joints))),
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

read(Joints, Joint, Property, Scale, InverseDt) when (is_list(Property) orelse Property =:= undefined), is_number(Scale), is_number(InverseDt) ->
        try
        case allbinary_java:instance_of(Joint, 'DistanceJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("DistanceJointDampingRatio" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):getDampingRatio(Target_N66441) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("DistanceJointFrequency" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):getFrequency(Target_N66495) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("DistanceJointLength" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N66553) -> (erlang:get({Target_N66553, '$class'})):getLength(Target_N66553) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'RevoluteJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("RevoluteJointReferenceAngle" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):getReferenceAngle(Target_N66726) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("RevoluteJointAngle" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):getJointAngle(Target_N66799) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("RevoluteJointSpeed" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N66872) -> (erlang:get({Target_N66872, '$class'})):getJointSpeed(Target_N66872) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("RevoluteJointMinAngle" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):getLowerLimit(Target_N66945) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("RevoluteJointMaxAngle" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):getUpperLimit(Target_N67018) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("RevoluteJointMaxMotorTorque" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):getMaxMotorTorque(Target_N67074) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("RevoluteJointMotorTorque" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):getMotorTorque(Target_N67128, InverseDt) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("RevoluteJointMotorSpeed" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):getMotorSpeed(Target_N67210) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("RevoluteJointMotorEnabled" =:= Property) of
                true ->
                throw({'$return', float(case (fun(Target_N67269) -> (erlang:get({Target_N67269, '$class'})):isMotorEnabled(Target_N67269) end)(erlang:get({local, ?MODULE, 'N66317', current})) of true -> 1; false -> 0 end)});
                false -> ok
            end,
            case ("RevoluteJointLimitsEnabled" =:= Property) of
                true ->
                throw({'$return', float(case (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):isLimitEnabled(Target_N67335) end)(erlang:get({local, ?MODULE, 'N66317', current})) of true -> 1; false -> 0 end)});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'PrismaticJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("PrismaticJointAxisAngle" =:= Property) of
                true ->
                throw({'$return', 'GDPhysicsJointSettings':axisAngle((fun(Target_N67508) -> (erlang:get({Target_N67508, '$class'})):getLocalAxisA(Target_N67508) end)(erlang:get({local, ?MODULE, 'N66317', current})))});
                false -> ok
            end,
            case ("PrismaticJointSpeed" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N67568) -> (erlang:get({Target_N67568, '$class'})):getJointSpeed(Target_N67568) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("PrismaticJointTranslation" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):getJointTranslation(Target_N67635) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("PrismaticJointReferenceAngle" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N67715) -> (erlang:get({Target_N67715, '$class'})):getReferenceAngle(Target_N67715) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("PrismaticJointMinTranslation" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N67775) -> (erlang:get({Target_N67775, '$class'})):getLowerLimit(Target_N67775) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("PrismaticJointMaxTranslation" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N67842) -> (erlang:get({Target_N67842, '$class'})):getUpperLimit(Target_N67842) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("PrismaticJointMotorForce" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N67905) -> (erlang:get({Target_N67905, '$class'})):getMotorForce(Target_N67905, InverseDt) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("PrismaticJointMotorSpeed" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N67974) -> (erlang:get({Target_N67974, '$class'})):getMotorSpeed(Target_N67974) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("PrismaticJointMaxMotorForce" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N68037) -> (erlang:get({Target_N68037, '$class'})):getMaxMotorForce(Target_N68037) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("PrismaticJointMotorEnabled" =:= Property) of
                true ->
                throw({'$return', float(case (fun(Target_N68094) -> (erlang:get({Target_N68094, '$class'})):isMotorEnabled(Target_N68094) end)(erlang:get({local, ?MODULE, 'N66317', current})) of true -> 1; false -> 0 end)});
                false -> ok
            end,
            case ("PrismaticJointLimitsEnabled" =:= Property) of
                true ->
                throw({'$return', float(case (fun(Target_N68160) -> (erlang:get({Target_N68160, '$class'})):isLimitEnabled(Target_N68160) end)(erlang:get({local, ?MODULE, 'N66317', current})) of true -> 1; false -> 0 end)});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'PulleyJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("PulleyJointFirstLength" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N68320) -> (erlang:get({Target_N68320, '$class'})):getLengthA(Target_N68320) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("PulleyJointSecondLength" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N68387) -> (erlang:get({Target_N68387, '$class'})):getLengthB(Target_N68387) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("PulleyJointFirstGroundAnchorX" =:= Property) of
                true ->
                throw({'$return', (erlang:get({(fun(Target_N68461) -> (erlang:get({Target_N68461, '$class'})):getGroundAnchorA(Target_N68461) end)(erlang:get({local, ?MODULE, 'N66317', current})), x}) * Scale)});
                false -> ok
            end,
            case ("PulleyJointFirstGroundAnchorY" =:= Property) of
                true ->
                throw({'$return', (erlang:get({(fun(Target_N68536) -> (erlang:get({Target_N68536, '$class'})):getGroundAnchorA(Target_N68536) end)(erlang:get({local, ?MODULE, 'N66317', current})), y}) * Scale)});
                false -> ok
            end,
            case ("PulleyJointSecondGroundAnchorX" =:= Property) of
                true ->
                throw({'$return', (erlang:get({(fun(Target_N68611) -> (erlang:get({Target_N68611, '$class'})):getGroundAnchorB(Target_N68611) end)(erlang:get({local, ?MODULE, 'N66317', current})), x}) * Scale)});
                false -> ok
            end,
            case ("PulleyJointSecondGroundAnchorY" =:= Property) of
                true ->
                throw({'$return', (erlang:get({(fun(Target_N68686) -> (erlang:get({Target_N68686, '$class'})):getGroundAnchorB(Target_N68686) end)(erlang:get({local, ?MODULE, 'N66317', current})), y}) * Scale)});
                false -> ok
            end,
            case ("PulleyJointRatio" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N68750) -> (erlang:get({Target_N68750, '$class'})):getRatio(Target_N68750) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'GearJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("GearJointRatio" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N68897) -> (erlang:get({Target_N68897, '$class'})):getRatio(Target_N68897) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("GearJointFirstJoint" =:= Property) of
                true ->
                throw({'$return', 'GDPhysicsJointSettings':id(Joints, (fun(Target_N68976) -> (erlang:get({Target_N68976, '$class'})):getJoint1(Target_N68976) end)(erlang:get({local, ?MODULE, 'N66317', current})))});
                false -> ok
            end,
            case ("GearJointSecondJoint" =:= Property) of
                true ->
                throw({'$return', 'GDPhysicsJointSettings':id(Joints, (fun(Target_N69057) -> (erlang:get({Target_N69057, '$class'})):getJoint2(Target_N69057) end)(erlang:get({local, ?MODULE, 'N66317', current})))});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'MouseJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("MouseJointTargetX" =:= Property) of
                true ->
                throw({'$return', (erlang:get({(fun(Target_N69217) -> (erlang:get({Target_N69217, '$class'})):getTarget(Target_N69217) end)(erlang:get({local, ?MODULE, 'N66317', current})), x}) * Scale)});
                false -> ok
            end,
            case ("MouseJointTargetY" =:= Property) of
                true ->
                throw({'$return', (erlang:get({(fun(Target_N69292) -> (erlang:get({Target_N69292, '$class'})):getTarget(Target_N69292) end)(erlang:get({local, ?MODULE, 'N66317', current})), y}) * Scale)});
                false -> ok
            end,
            case ("MouseJointMaxForce" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N69356) -> (erlang:get({Target_N69356, '$class'})):getMaxForce(Target_N69356) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("MouseJointFrequency" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N69410) -> (erlang:get({Target_N69410, '$class'})):getFrequency(Target_N69410) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("MouseJointDampingRatio" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N69464) -> (erlang:get({Target_N69464, '$class'})):getDampingRatio(Target_N69464) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'WheelJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("WheelJointAxisAngle" =:= Property) of
                true ->
                throw({'$return', 'GDPhysicsJointSettings':axisAngle((fun(Target_N69628) -> (erlang:get({Target_N69628, '$class'})):getLocalAxisA(Target_N69628) end)(erlang:get({local, ?MODULE, 'N66317', current})))});
                false -> ok
            end,
            case ("WheelJointTranslation" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N69688) -> (erlang:get({Target_N69688, '$class'})):getJointTranslation(Target_N69688) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            case ("WheelJointSpeed" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N69768) -> (erlang:get({Target_N69768, '$class'})):getJointSpeed(Target_N69768) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("WheelJointMaxMotorTorque" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N69824) -> (erlang:get({Target_N69824, '$class'})):getMaxMotorTorque(Target_N69824) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("WheelJointMotorTorque" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N69878) -> (erlang:get({Target_N69878, '$class'})):getMotorTorque(Target_N69878, InverseDt) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("WheelJointMotorSpeed" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N69960) -> (erlang:get({Target_N69960, '$class'})):getMotorSpeed(Target_N69960) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("WheelJointFrequency" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N70016) -> (erlang:get({Target_N70016, '$class'})):getSpringFrequencyHz(Target_N70016) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("WheelJointDampingRatio" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N70070) -> (erlang:get({Target_N70070, '$class'})):getSpringDampingRatio(Target_N70070) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("WheelJointMotorEnabled" =:= Property) of
                true ->
                throw({'$return', float(case (fun(Target_N70127) -> (erlang:get({Target_N70127, '$class'})):isMotorEnabled(Target_N70127) end)(erlang:get({local, ?MODULE, 'N66317', current})) of true -> 1; false -> 0 end)});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'FrictionJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("FrictionJointMaxForce" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N70283) -> (erlang:get({Target_N70283, '$class'})):getMaxForce(Target_N70283) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("FrictionJointMaxTorque" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N70337) -> (erlang:get({Target_N70337, '$class'})):getMaxTorque(Target_N70337) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'RopeJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("RopeJointMaxLength" =:= Property) of
                true ->
                throw({'$return', ((fun(Target_N70488) -> (erlang:get({Target_N70488, '$class'})):getMaxLength(Target_N70488) end)(erlang:get({local, ?MODULE, 'N66317', current})) * Scale)});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        case allbinary_java:instance_of(Joint, 'WeldJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N66317', current}, Joint),
            case ("WeldJointReferenceAngle" =:= Property) of
                true ->
                throw({'$return', (((fun(Target_N70661) -> (erlang:get({Target_N70661, '$class'})):getReferenceAngle(Target_N70661) end)(erlang:get({local, ?MODULE, 'N66317', current}))) * 180 / math:pi())});
                false -> ok
            end,
            case ("WeldJointFrequency" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N70717) -> (erlang:get({Target_N70717, '$class'})):getFrequency(Target_N70717) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            case ("WeldJointDampingRatio" =:= Property) of
                true ->
                throw({'$return', (fun(Target_N70771) -> (erlang:get({Target_N70771, '$class'})):getDampingRatio(Target_N70771) end)(erlang:get({local, ?MODULE, 'N66317', current}))});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        0.0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(Joint, Property, Value, Scale) when (is_list(Property) orelse Property =:= undefined), is_number(Value), is_number(Scale) ->
        try
        case ('Double':isNaN(Value) orelse 'Double':isInfinite(Value)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        V = Value,
        case allbinary_java:instance_of(Joint, 'DistanceJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N70962', target}, Joint),
            case ((Property =:= "DistanceJointLength") andalso (V > 0.0)) of
                true ->
                (fun(Target_N73464) -> (erlang:get({Target_N73464, '$class'})):setLength(Target_N73464, (V / Scale)) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "DistanceJointFrequency") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N73425) -> (erlang:get({Target_N73425, '$class'})):setFrequency(Target_N73425, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "DistanceJointDampingRatio") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N73386) -> (erlang:get({Target_N73386, '$class'})):setDampingRatio(Target_N73386, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false -> ok
            end
            end
            end;
            false ->
            case allbinary_java:instance_of(Joint, 'RevoluteJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N70962', target}, Joint),
            case ((Property =:= "RevoluteJointMaxMotorTorque") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N73141) -> (erlang:get({Target_N73141, '$class'})):setMaxMotorTorque(Target_N73141, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case (Property =:= "RevoluteJointMotorSpeed") of
                true ->
                (fun(Target_N73075) -> (erlang:get({Target_N73075, '$class'})):setMotorSpeed(Target_N73075, float(((Value) * math:pi() / 180))) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false -> ok
            end
            end;
            false ->
            case allbinary_java:instance_of(Joint, 'PrismaticJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N70962', target}, Joint),
            case ((Property =:= "PrismaticJointMaxMotorForce") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N72900) -> (erlang:get({Target_N72900, '$class'})):setMaxMotorForce(Target_N72900, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case (Property =:= "PrismaticJointMotorSpeed") of
                true ->
                (fun(Target_N72848) -> (erlang:get({Target_N72848, '$class'})):setMotorSpeed(Target_N72848, (V / Scale)) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false -> ok
            end
            end;
            false ->
            case allbinary_java:instance_of(Joint, 'MouseJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N70962', target}, Joint),
            case ((Property =:= "MouseJointFrequency") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N72673) -> (erlang:get({Target_N72673, '$class'})):setFrequency(Target_N72673, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "MouseJointDampingRatio") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N72634) -> (erlang:get({Target_N72634, '$class'})):setDampingRatio(Target_N72634, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "MouseJointMaxForce") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N72595) -> (erlang:get({Target_N72595, '$class'})):setMaxForce(Target_N72595, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false -> ok
            end
            end
            end;
            false ->
            case allbinary_java:instance_of(Joint, 'WheelJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N70962', target}, Joint),
            case ((Property =:= "WheelJointFrequency") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N72350) -> (erlang:get({Target_N72350, '$class'})):setSpringFrequencyHz(Target_N72350, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "WheelJointDampingRatio") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N72311) -> (erlang:get({Target_N72311, '$class'})):setSpringDampingRatio(Target_N72311, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "WheelJointMaxMotorTorque") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N72272) -> (erlang:get({Target_N72272, '$class'})):setMaxMotorTorque(Target_N72272, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case (Property =:= "WheelJointMotorSpeed") of
                true ->
                (fun(Target_N72206) -> (erlang:get({Target_N72206, '$class'})):setMotorSpeed(Target_N72206, float(((Value) * math:pi() / 180))) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false -> ok
            end
            end
            end
            end;
            false ->
            case allbinary_java:instance_of(Joint, 'WeldJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N70962', target}, Joint),
            case ((Property =:= "WeldJointFrequency") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N71935) -> (erlang:get({Target_N71935, '$class'})):setFrequency(Target_N71935, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "WeldJointDampingRatio") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N71896) -> (erlang:get({Target_N71896, '$class'})):setDampingRatio(Target_N71896, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false -> ok
            end
            end;
            false ->
            case allbinary_java:instance_of(Joint, 'FrictionJoint') of
            true ->
            erlang:put({local, ?MODULE, 'N70962', target}, Joint),
            case ((Property =:= "FrictionJointMaxTorque") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N71699) -> (erlang:get({Target_N71699, '$class'})):setMaxTorque(Target_N71699, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false ->
                case ((Property =:= "FrictionJointMaxForce") andalso (V >= 0.0)) of
                true ->
                (fun(Target_N71660) -> (erlang:get({Target_N71660, '$class'})):setMaxForce(Target_N71660, V) end)(erlang:get({local, ?MODULE, 'N70962', target}));
                false -> ok
            end
            end;
            false ->
            case (allbinary_java:instance_of(Joint, 'GearJoint') andalso (Property =:= "GearJointRatio")) of
            true ->
            (erlang:get({(Joint), '$class'})):setRatio((Joint), V);
            false ->
            case ((allbinary_java:instance_of(Joint, 'RopeJoint') andalso (Property =:= "RopeJointMaxLength")) andalso (V > 0.0)) of
            true ->
            (erlang:get({(Joint), '$class'})):setMaxLength((Joint), (V / Scale));
            false -> ok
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

