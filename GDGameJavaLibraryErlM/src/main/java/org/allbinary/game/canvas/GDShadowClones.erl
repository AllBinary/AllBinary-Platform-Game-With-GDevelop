% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDShadowClones.Pose
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDExtensionObjectList

-module('GDShadowClones').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'owner_pGDShadowClones', undefined),
    allbinary_java:rput({This,'clones_pGDShadowClones'}, 'ArrayList':new()),
    allbinary_java:rput({This,'history_pGDShadowClones'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'head_pGDShadowClones', 0),
    ok.

'$fields'() -> ['owner_pGDShadowClones', 'clones_pGDShadowClones', 'history_pGDShadowClones', 'head_pGDShadowClones'].


new(Owner) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Owner),
    This.

'$init'(This, Owner) ->
    init_fields(This),
        allbinary_java:rput({This, 'owner_pGDShadowClones'}, Owner).

% throws Exception
trim(This, Count) when is_integer(Count) ->
        (fun Loop() -> case ((fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):size(Target_N66220) end)(erlang:get({This, 'clones_pGDShadowClones'})) > Count) of true ->
            Clone = (fun(Target_N66005) -> (erlang:get({Target_N66005, '$class'})):remove(Target_N66005, ((((fun(Target_N66029) -> (erlang:get({Target_N66029, '$class'})):size(Target_N66029) end)(erlang:get({This, 'clones_pGDShadowClones'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'clones_pGDShadowClones'})),
            (fun(Target_N66074) -> (erlang:get({Target_N66074, '$class'})):remove(Target_N66074, Clone) end)(erlang:get({erlang:get({This, 'owner_pGDShadowClones'}), linkedGDGameLayerList})),
            (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):remove(Target_N66116, erlang:get({This, 'owner_pGDShadowClones'})) end)(erlang:get({Clone, linkedGDGameLayerList})),
            case (not (erlang:get({Clone, '$class'})):isDestroyed(Clone)) of
                true ->
                (erlang:get({Clone, '$class'})):setDestroyed(Clone, true);
                false -> ok
            end,
            Loop();
        false -> ok end end)().

% throws Exception
expired(This) ->
        try
        case (not (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):isDestroyed(Target_N66315) end)(erlang:get({This, 'owner_pGDShadowClones'}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({This, '$class'})):trim(This, 0),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

scale(Value, End, Ratio, CopyScale, CopyFlip) when is_number(Value), is_number(End), is_number(Ratio), is_boolean(CopyScale), is_boolean(CopyFlip) ->
        Magnitude = case (End /= 1.0) of true -> ((erlang:abs(Value) * ((1.0 - Ratio))) + (End * Ratio)); false -> case CopyScale of true -> erlang:abs(Value); false -> 1 end end,
        (case (CopyFlip andalso (Value < 0.0)) of true -> (-Magnitude); false -> Magnitude end).

% throws Exception
animate(This, State, Factory, Count, Gap, Start, End, TargetScale, ScaleX, ScaleY, Angle, Animation, Frame, Horizontal, Vertical) when is_integer(Count), is_integer(Gap), is_number(Start), is_number(End), is_number(TargetScale), is_boolean(ScaleX), is_boolean(ScaleY), is_boolean(Angle), is_boolean(Animation), is_boolean(Frame), is_boolean(Horizontal), is_boolean(Vertical) ->
        case (((Count < 0) orelse (Gap < 0)) orelse ((Count * erlang:max(Gap, 1)) >= 'Integer':'MAX_VALUE'())) of
            true ->
            erlang:error({'IllegalArgumentException', "Invalid shadow history size"});
            false -> ok
        end,
        Source = allbinary_java:handout({erlang:get({This, 'owner_pGDShadowClones'}), gdObject}),
        Size = ((((Count * Gap) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((fun(Target_N67059) -> (erlang:get({Target_N67059, '$class'})):size(Target_N67059) end)(erlang:get({This, 'history_pGDShadowClones'})) =/= Size) of
            true ->
            (fun(Target_N67095) -> (erlang:get({Target_N67095, '$class'})):clear(Target_N67095) end)(erlang:get({This, 'history_pGDShadowClones'})),
            erlang:put({This, 'head_pGDShadowClones'}, 0),
            lists:foreach(fun(I) ->
                Initial = 'Pose':new(),
                (erlang:get({Initial, '$class'})):read(Initial, erlang:get({This, 'owner_pGDShadowClones'})),
                (fun(Target_N67230) -> (erlang:get({Target_N67230, '$class'})):add(Target_N67230, Initial) end)(erlang:get({This, 'history_pGDShadowClones'}))
            end, allbinary_java:seq(0, Size - 1));
            false -> ok
        end,
        (fun(Target_N67333) -> (erlang:get({Target_N67333, '$class'})):read(Target_N67333, erlang:get({This, 'owner_pGDShadowClones'})) end)((fun(Target_N67340) -> (erlang:get({Target_N67340, '$class'})):get(Target_N67340, erlang:get({This, 'head_pGDShadowClones'})) end)(erlang:get({This, 'history_pGDShadowClones'}))),
        (erlang:get({This, '$class'})):trim(This, Count),
        LastOpacity = erlang:max(End, (((Start - End)) / float(((((Count + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
        LastScale = erlang:max(TargetScale, (1.0 / float(((((Count + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
        lists:foreach(fun(I) ->
            Pose = (fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):get(Target_N67636, ((((((erlang:get({This, 'head_pGDShadowClones'}) + Size) - (((I + 1)) * Gap)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Size)) end)(erlang:get({This, 'history_pGDShadowClones'})),
            case (((fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):size(Target_N67765) end)(erlang:get({This, 'clones_pGDShadowClones'})) =:= I) orelse (fun(Target_N67793) -> (erlang:get({Target_N67793, '$class'})):isDestroyed(Target_N67793) end)((fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):get(Target_N67800, I) end)(erlang:get({This, 'clones_pGDShadowClones'})))) of
                true ->
                Next = (erlang:get({Factory, '$class'})):create(Factory, State, allbinary_java:handout({Pose, 'x_pPose'}), allbinary_java:handout({Pose, 'y_pPose'}), allbinary_java:handout({Source, gdLayerName})),
                case ((fun(Target_N67953) -> (erlang:get({Target_N67953, '$class'})):size(Target_N67953) end)(erlang:get({This, 'clones_pGDShadowClones'})) =:= I) of
                    true ->
                    (fun(Target_N68068) -> (erlang:get({Target_N68068, '$class'})):add(Target_N68068, Next) end)(erlang:get({This, 'clones_pGDShadowClones'}));
                    false ->
                    (fun(Target_N67989) -> (erlang:get({Target_N67989, '$class'})):remove(Target_N67989, (fun(Target_N68017) -> (erlang:get({Target_N68017, '$class'})):set(Target_N68017, I, Next) end)(erlang:get({This, 'clones_pGDShadowClones'}))) end)(erlang:get({erlang:get({This, 'owner_pGDShadowClones'}), linkedGDGameLayerList}))
                end,
                (fun(Target_N68105) -> (erlang:get({Target_N68105, '$class'})):add(Target_N68105, Next) end)(erlang:get({erlang:get({This, 'owner_pGDShadowClones'}), linkedGDGameLayerList})),
                (fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):add(Target_N68147, erlang:get({This, 'owner_pGDShadowClones'})) end)(erlang:get({Next, linkedGDGameLayerList})),
                allbinary_java:rput({erlang:get({Next, gdObject}), zOrder}, (erlang:get({Source, zOrder}) - 1)),
                (erlang:get({Next, '$class'})):moveDXYZ(Next, 0, 0, (erlang:get({erlang:get({Next, gdObject}), zOrder}) - (erlang:get({Next, '$class'})):getZP(Next))),
                (erlang:get({State, '$class'})):updateDepth(State, Next);
                false -> ok
            end,
            Clone = (fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):get(Target_N68372, I) end)(erlang:get({This, 'clones_pGDShadowClones'})),
            AnyType = allbinary_java:handout({Clone, gdObject}),
            Ratio = (((float(I) + 1.0)) / float(Count)),
            (erlang:get({Clone, '$class'})):setPosition(Clone, allbinary_java:handout({Pose, 'x_pPose'}), allbinary_java:handout({Pose, 'y_pPose'}), allbinary_java:handout({AnyType, zOrder})),
            allbinary_java:rput({AnyType, opacity}, float(((erlang:get({Source, opacity}) * (((Start * ((1.0 - Ratio))) + (LastOpacity * Ratio))))))),
            allbinary_java:rput({AnyType, scaleX}, 'GDShadowClones':scale(erlang:get({Pose, 'scaleX_pPose'}), LastScale, Ratio, ScaleX, Horizontal)),
            allbinary_java:rput({AnyType, scaleY}, 'GDShadowClones':scale(erlang:get({Pose, 'scaleY_pPose'}), LastScale, Ratio, ScaleY, Vertical)),
            case Angle of
                true ->
                (erlang:get({AnyType, '$class'})):setAngle(AnyType, erlang:get({Pose, 'angle_pPose'}), Clone);
                false -> ok
            end,
            case (Animation andalso (erlang:get({AnyType, '$class'})):setAnimationByIndex(AnyType, erlang:get({Pose, 'animation_pPose'}))) of
                true ->
                (erlang:get({Clone, '$class'})):resetAnimation(Clone);
                false -> ok
            end,
            case Frame of
                true ->
                (erlang:get({Clone, '$class'})):pauseAnimation(Clone),
                (erlang:get({Clone, '$class'})):changeFrame(Clone, erlang:get({Pose, 'frame_pPose'}));
                false -> ok
            end,
            (erlang:get({Clone, '$class'})):updateGDObject(Clone, 0)
        end, allbinary_java:seq(0, Count - 1)),
        erlang:put({This, 'head_pGDShadowClones'}, (((((erlang:get({This, 'head_pGDShadowClones'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Size)).

