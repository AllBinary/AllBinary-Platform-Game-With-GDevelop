% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPositionTweens
% import java.util.ArrayList
% import java.util.HashSet
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDPositionTweens

-module('Transition').
-allbinary_package('org.allbinary.game.canvas.GDPositionTweens').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, layer, undefined),
    allbinary_java:init_field(This, owner, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, horizontal, false),
    allbinary_java:init_field(This, distance, 0.0),
    allbinary_java:init_field(This, angular, false),
    allbinary_java:init_field(This, resizing, false),
    allbinary_java:init_field(This, scaling, false),
    allbinary_java:init_field(This, initialScaleX, 0.0),
    allbinary_java:init_field(This, initialScaleY, 0.0),
    allbinary_java:init_field(This, initialSize, 0),
    allbinary_java:init_field(This, alpha, false),
    allbinary_java:init_field(This, initialOpacity, 0.0),
    allbinary_java:init_field(This, initialAngle, 0),
    allbinary_java:init_field(This, easing, undefined),
    allbinary_java:init_field(This, start, 0),
    allbinary_java:init_field(This, duration, 0),
    allbinary_java:init_field(This, destroy, false),
    allbinary_java:init_field(This, advanced, 0),
    allbinary_java:init_field(This, otherDistance, 0.0),
    allbinary_java:init_field(This, otherAdvanced, 0),
    ok.

'$fields'() -> [layer, owner, name, horizontal, distance, angular, resizing, scaling, initialScaleX, initialScaleY, initialSize, alpha, initialOpacity, initialAngle, easing, start, duration, destroy, advanced, otherDistance, otherAdvanced].


new(Layer, Name, Horizontal, Target, Easing, Start, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_boolean(Horizontal), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration), is_boolean(Destroy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer, Name, Horizontal, Target, Easing, Start, Duration, Destroy),
    This.

'$init'(This, Layer, Name, Horizontal, Target, Easing, Start, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_boolean(Horizontal), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration), is_boolean(Destroy) ->
    init_fields(This),
        allbinary_java:rput({This, layer}, Layer),
        allbinary_java:rput({This, owner}, allbinary_java:handout({Layer, gdObject})),
        allbinary_java:rput({This, name}, Name),
        erlang:put({This, horizontal}, Horizontal),
        erlang:put({This, distance}, (Target - (case Horizontal of true -> (erlang:get({Layer, '$class'})):getXP(Layer); false -> (erlang:get({Layer, '$class'})):getYP(Layer) end))),
        allbinary_java:rput({This, easing}, Easing),
        erlang:put({This, start}, Start),
        erlang:put({This, duration}, Duration),
        erlang:put({This, destroy}, Destroy).

progress(This, Now) when is_integer(Now) ->
        case (erlang:get({This, duration}) =< 0) of true -> 1.0; false -> erlang:max(0, erlang:min(1, (float(((((Now - erlang:get({This, start})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))) / float(erlang:get({This, duration}))))) end.

% throws Exception
update(This, Now) when is_integer(Now) ->
        try
        case ((erlang:get({erlang:get({This, layer}), gdObject}) =/= erlang:get({This, owner})) orelse (fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):isDestroyed(Target_N66910) end)(erlang:get({This, layer}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        T = (erlang:get({This, '$class'})):progress(This, Now),
        (erlang:get({This, '$class'})):apply(This, 'GDPositionTweens':eased(T, erlang:get({This, easing}))),
        case ((T >= 1.0) andalso erlang:get({This, destroy})) of
            true ->
            (fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):setDestroyed(Target_N67098, true) end)(erlang:get({This, layer}));
            false -> ok
        end,
        (T >= 1.0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
apply(This, Progress) when is_number(Progress) ->
        Amount = trunc(erlang:round((erlang:get({This, distance}) * Progress))),
        Delta = (((Amount - erlang:get({This, advanced})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({This, advanced}, Amount),
        OtherAmount = trunc(erlang:round((erlang:get({This, otherDistance}) * Progress))),
        OtherDelta = (((OtherAmount - erlang:get({This, otherAdvanced})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({This, otherAdvanced}, OtherAmount),
        case erlang:get({This, scaling}) of
            true ->
            erlang:put({erlang:get({This, owner}), scaleX}, ((erlang:get({This, initialScaleX}) + (erlang:get({This, distance}) * Progress)))),
            erlang:put({erlang:get({This, owner}), scaleY}, ((erlang:get({This, initialScaleY}) + (erlang:get({This, otherDistance}) * Progress)))),
            (fun(Target_N68480) -> (erlang:get({Target_N68480, '$class'})):updateGDObject(Target_N68480, 0) end)(erlang:get({This, layer}));
            false ->
            case erlang:get({This, resizing}) of
            true ->
            Dimension = erlang:max(0, (((erlang:get({This, initialSize}) + Amount) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (fun(Target_N68155) -> (erlang:get({Target_N68155, '$class'})):updateSize(Target_N68155, case erlang:get({This, horizontal}) of true -> Dimension; false -> allbinary_java:handout({erlang:get({erlang:get({This, layer}), gdObject}), width}) end, case erlang:get({This, horizontal}) of true -> allbinary_java:handout({erlang:get({erlang:get({This, layer}), gdObject}), height}); false -> Dimension end) end)(erlang:get({erlang:get({This, layer}), gdObject})),
            (fun(Target_N68289) -> (erlang:get({Target_N68289, '$class'})):updateSize(Target_N68289) end)(erlang:get({This, layer}));
            false ->
            case erlang:get({This, alpha}) of
            true ->
            erlang:put({erlang:get({erlang:get({This, layer}), gdObject}), opacity}, ((erlang:get({This, initialOpacity}) + (erlang:get({This, distance}) * Progress)))),
            (fun(Target_N68040) -> (erlang:get({Target_N68040, '$class'})):updateGDObject(Target_N68040, 0) end)(erlang:get({This, layer}));
            false ->
            case erlang:get({This, angular}) of
            true ->
            case (Delta =/= 0) of
                true ->
                (fun(Target_N67860) -> (erlang:get({Target_N67860, '$class'})):setAngle(Target_N67860, ((((((erlang:get({This, initialAngle}) + Amount) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 16#8000) band 16#FFFF - 16#8000), erlang:get({This, layer})) end)(erlang:get({erlang:get({This, layer}), gdObject}));
                false -> ok
            end;
            false ->
            case ((Delta =/= 0) orelse (OtherDelta =/= 0)) of
            true ->
            (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):setPosition(Target_N67634, ((fun(Target_N67658) -> (erlang:get({Target_N67658, '$class'})):getXP(Target_N67658) end)(erlang:get({This, layer})) + (case erlang:get({This, horizontal}) of true -> Delta; false -> OtherDelta end)), ((fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):getYP(Target_N67717) end)(erlang:get({This, layer})) + (case erlang:get({This, horizontal}) of true -> OtherDelta; false -> Delta end)), (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):getZP(Target_N67772) end)(erlang:get({This, layer}))) end)(erlang:get({This, layer})),
            (fun(Target_N67797) -> (erlang:get({Target_N67797, '$class'})):updateGDObject(Target_N67797, 0) end)(erlang:get({This, layer}));
            false -> ok
        end
        end
        end
        end
        end.

