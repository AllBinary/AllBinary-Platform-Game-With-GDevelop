%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.animation.compound
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.text.CustomTextAnimation
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('SliderAnimation').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'animationInterfaceArray_pSliderAnimation', undefined),
    allbinary_java:init_field(This, 'width_pSliderAnimation', 0),
    allbinary_java:init_field(This, 'height_pSliderAnimation', 0),
    allbinary_java:init_field(This, 'dx_pSliderAnimation', 0),
    allbinary_java:init_field(This, 'value_pSliderAnimation', 0),
    allbinary_java:init_field(This, hasFocus, false),
    ok.


new(AnimationInterfaceArray, Width, Height, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined), is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterfaceArray, Width, Height, AnimationBehavior),
    This.

'$init'(This, AnimationInterfaceArray, Width, Height, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined), is_integer(Width), is_integer(Height) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, 'animationInterfaceArray_pSliderAnimation'}, AnimationInterfaceArray),
        erlang:put({This, 'dx_pSliderAnimation'}, (fun(Target_N66055) -> (erlang:get({Target_N66055, '$class'})):getDx(Target_N66055) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'})))),
        erlang:put({This, 'width_pSliderAnimation'}, Width),
        erlang:put({This, 'height_pSliderAnimation'}, Height),
        Animation = array:get(4, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'})),
        case erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) of
            true ->
            erlang:put({local, ?MODULE, 'N65985', h}, (erlang:get({This, '$class'})):dxhack(This)),
            (erlang:get({Animation, '$class'})):setDy(Animation, (((-erlang:get({local, ?MODULE, 'N65985', h})) div 3) * 2));
            false ->
            erlang:put({local, ?MODULE, 'N65985', h}, (erlang:get({This, '$class'})):dxhack(This)),
            (erlang:get({Animation, '$class'})):setDy(Animation, ((-erlang:get({local, ?MODULE, 'N65985', h})) + ((erlang:get({local, ?MODULE, 'N65985', h}) div 10))))
        end.

dxhack(This) ->
        try
        case 'J2MEUtil':isHTML() of
            true ->
            throw({'$return', ((erlang:get({This, 'height_pSliderAnimation'}) * 2) div 3)});
            false ->
            throw({'$return', erlang:get({This, 'height_pSliderAnimation'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setFrame(This, FrameIndex) when is_integer(FrameIndex) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66651'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66651'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66651', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N66651', index}, array:size(erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66651', index}, erlang:get({local, ?MODULE, 'N66651', index}) - 1), erlang:get({local, ?MODULE, 'N66651', index}) end >= 0) of true ->
            (fun(Target_N66670) -> (erlang:get({Target_N66670, '$class'})):setFrame(Target_N66670, FrameIndex) end)(array:get(erlang:get({local, ?MODULE, 'N66651', index}), erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66651'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):getFrame(Target_N66841) end)(array:get(0, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))).

getSize(This) ->
        (fun(Target_N66909) -> (erlang:get({Target_N66909, '$class'})):getSize(Target_N66909) end)(array:get(0, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))).

previousFrame(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66966'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66966'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66966', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N66966', index}, array:size(erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66966', index}, erlang:get({local, ?MODULE, 'N66966', index}) - 1), erlang:get({local, ?MODULE, 'N66966', index}) end >= 0) of true ->
            (fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):previousFrame(Target_N66985) end)(array:get(erlang:get({local, ?MODULE, 'N66966', index}), erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66966'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

% throws Exception
nextFrame(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67233'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67233'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67233', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67233', index}, array:size(erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67233', index}, erlang:get({local, ?MODULE, 'N67233', index}) - 1), erlang:get({local, ?MODULE, 'N67233', index}) end >= 0) of true ->
            (fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):nextFrame(Target_N67252) end)(array:get(erlang:get({local, ?MODULE, 'N67233', index}), erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67233'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        Size = array:size(erlang:get({This, 'animationInterfaceArray_pSliderAnimation'})),
        lists:foreach(fun(Index) ->
            (fun(Target_N67450) -> (erlang:get({Target_N67450, '$class'})):paintXY(Target_N67450, Graphics, X, Y) end)(array:get(Index, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'})))
        end, allbinary_java:seq(0, Size - 1));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        Size = array:size(erlang:get({This, 'animationInterfaceArray_pSliderAnimation'})),
        lists:foreach(fun(Index) ->
            (fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):paintThreedXYZ(Target_N67731, Graphics, X, Y, Z) end)(array:get(Index, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'})))
        end, allbinary_java:seq(0, Size - 1));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getAnimationInterfaceArray(This) ->
        erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}).

setAnimationInterfaceArray(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        erlang:put({This, 'animationInterfaceArray_pSliderAnimation'}, AnimationInterfaceArray);
setAnimationInterfaceArray(This, Argument1) ->
    'IndexedAnimation':setAnimationInterfaceArray(This, Argument1).

setValue(This, Value) when is_integer(Value) ->
        case ((Value >= 0) andalso (Value < 101)) of
            true ->
            erlang:put({This, 'value_pSliderAnimation'}, Value),
            NewDx = (erlang:get({This, 'dx_pSliderAnimation'}) + (((Value * erlang:get({This, 'width_pSliderAnimation'})) div 100))),
            (fun(Target_N68295) -> (erlang:get({Target_N68295, '$class'})):setDx(Target_N68295, NewDx) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
            CustomTextAnimation = (array:get(4, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))),
            (erlang:get({CustomTextAnimation, '$class'})):setText(CustomTextAnimation, allbinary_java:to_string(erlang:get({This, 'value_pSliderAnimation'}))),
            (erlang:get({CustomTextAnimation, '$class'})):setDx(CustomTextAnimation, ((NewDx + (((erlang:get({This, '$class'})):getThumbWidth(This) div 2))) - (allbinary_java:divide((erlang:get({CustomTextAnimation, '$class'})):getWidth(CustomTextAnimation), 2))));
            false -> ok
        end;
setValue(This, Argument1) ->
    'IndexedAnimation':setValue(This, Argument1).

setValue2(This, ThumbX) when is_integer(ThumbX) ->
        erlang:put({local, ?MODULE, 'N68593', usedThumbX}, ThumbX),
        MaxX = erlang:get({This, 'width_pSliderAnimation'}),
        case ((ThumbX >= erlang:get({This, 'dx_pSliderAnimation'})) andalso (ThumbX < (erlang:get({This, 'dx_pSliderAnimation'}) + erlang:get({This, 'width_pSliderAnimation'})))) of
            true ->
            ok;
            false ->
            case (ThumbX < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N68593', usedThumbX}, 0);
            false ->
            case (ThumbX > MaxX) of
            true ->
            erlang:put({local, ?MODULE, 'N68593', usedThumbX}, MaxX);
            false -> ok
        end
        end
        end,
        erlang:put({local, ?MODULE, 'N68593', value}, (((100 * erlang:get({local, ?MODULE, 'N68593', usedThumbX})) div erlang:get({This, 'width_pSliderAnimation'})))),
        case (erlang:get({local, ?MODULE, 'N68593', value}) > 100) of
            true ->
            erlang:put({local, ?MODULE, 'N68593', value}, 100);
            false -> ok
        end,
        (erlang:get({This, '$class'})):setValue(This, erlang:get({local, ?MODULE, 'N68593', value}));
setValue2(This, Argument1) ->
    'IndexedAnimation':setValue2(This, Argument1).

getThumbDx(This) ->
        (fun(Target_N69049) -> (erlang:get({Target_N69049, '$class'})):getDx(Target_N69049) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))).

getThumbWidth(This) ->
        (fun(Target_N69106) -> (erlang:get({Target_N69106, '$class'})):getWidth(Target_N69106) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pSliderAnimation'}))).

getValue(This) ->
        erlang:get({This, 'value_pSliderAnimation'}).

setFocus(This, HasFocus) when is_boolean(HasFocus) ->
        erlang:put({This, hasFocus}, HasFocus);
setFocus(This, Argument1) ->
    'IndexedAnimation':setFocus(This, Argument1).

