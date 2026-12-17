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
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('ScrollBarAnimation').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'animationInterfaceArray_pScrollBarAnimation', undefined),
    allbinary_java:init_field(This, 'width_pScrollBarAnimation', 0),
    allbinary_java:init_field(This, 'height_pScrollBarAnimation', 0),
    allbinary_java:init_field(This, 'dy_pScrollBarAnimation', 0),
    allbinary_java:init_field(This, 'value_pScrollBarAnimation', 0),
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
        erlang:put({This, 'animationInterfaceArray_pScrollBarAnimation'}, AnimationInterfaceArray),
        erlang:put({This, 'dy_pScrollBarAnimation'}, (fun(Target_N65970) -> (erlang:get({Target_N65970, '$class'})):getDy(Target_N65970) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'})))),
        erlang:put({This, 'width_pScrollBarAnimation'}, Width),
        erlang:put({This, 'height_pScrollBarAnimation'}, Height).

dxhack(This) ->
        try
        case 'J2MEUtil':isHTML() of
            true ->
            throw({'$return', ((erlang:get({This, 'height_pScrollBarAnimation'}) * 2) div 3)});
            false ->
            throw({'$return', erlang:get({This, 'height_pScrollBarAnimation'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setFrame(This, FrameIndex) when is_integer(FrameIndex) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66277'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66277'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66277', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N66277', index}, array:size(erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66277', index}, erlang:get({local, ?MODULE, 'N66277', index}) - 1), erlang:get({local, ?MODULE, 'N66277', index}) end >= 0) of true ->
            (fun(Target_N66296) -> (erlang:get({Target_N66296, '$class'})):setFrame(Target_N66296, FrameIndex) end)(array:get(erlang:get({local, ?MODULE, 'N66277', index}), erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66277'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):getFrame(Target_N66467) end)(array:get(0, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))).

getSize(This) ->
        (fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):getSize(Target_N66535) end)(array:get(0, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))).

previousFrame(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66592'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66592'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66592', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N66592', index}, array:size(erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66592', index}, erlang:get({local, ?MODULE, 'N66592', index}) - 1), erlang:get({local, ?MODULE, 'N66592', index}) end >= 0) of true ->
            (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):previousFrame(Target_N66611) end)(array:get(erlang:get({local, ?MODULE, 'N66592', index}), erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66592'}, LocalsDepth),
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
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66859'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66859'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66859', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N66859', index}, array:size(erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66859', index}, erlang:get({local, ?MODULE, 'N66859', index}) - 1), erlang:get({local, ?MODULE, 'N66859', index}) end >= 0) of true ->
            (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):nextFrame(Target_N66878) end)(array:get(erlang:get({local, ?MODULE, 'N66859', index}), erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66859'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        Size = array:size(erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'})),
        lists:foreach(fun(Index) ->
            (fun(Target_N67076) -> (erlang:get({Target_N67076, '$class'})):paintXY(Target_N67076, Graphics, X, Y) end)(array:get(Index, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'})))
        end, allbinary_java:seq(0, Size - 1));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        Size = array:size(erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'})),
        lists:foreach(fun(Index) ->
            (fun(Target_N67357) -> (erlang:get({Target_N67357, '$class'})):paintThreedXYZ(Target_N67357, Graphics, X, Y, Z) end)(array:get(Index, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'})))
        end, allbinary_java:seq(0, Size - 1));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getAnimationInterfaceArray(This) ->
        erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}).

setAnimationInterfaceArray(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        erlang:put({This, 'animationInterfaceArray_pScrollBarAnimation'}, AnimationInterfaceArray);
setAnimationInterfaceArray(This, Argument1) ->
    'IndexedAnimation':setAnimationInterfaceArray(This, Argument1).

setValue(This, Value) when is_integer(Value) ->
        case ((Value >= 0) andalso (Value < 101)) of
            true ->
            erlang:put({This, 'value_pScrollBarAnimation'}, Value),
            NewDy = (erlang:get({This, 'dy_pScrollBarAnimation'}) + (((Value * erlang:get({This, 'height_pScrollBarAnimation'})) div 100))),
            (fun(Target_N67921) -> (erlang:get({Target_N67921, '$class'})):setDy(Target_N67921, NewDy) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'})));
            false -> ok
        end;
setValue(This, Argument1) ->
    'IndexedAnimation':setValue(This, Argument1).

setValue2(This, ThumbY) when is_integer(ThumbY) ->
        erlang:put({local, ?MODULE, 'N68003', usedThumbX}, ThumbY),
        MaxY = erlang:get({This, 'height_pScrollBarAnimation'}),
        case ((ThumbY >= erlang:get({This, 'dy_pScrollBarAnimation'})) andalso (ThumbY < (erlang:get({This, 'dy_pScrollBarAnimation'}) + erlang:get({This, 'height_pScrollBarAnimation'})))) of
            true ->
            ok;
            false ->
            case (ThumbY < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N68003', usedThumbX}, 0);
            false ->
            case (ThumbY > MaxY) of
            true ->
            erlang:put({local, ?MODULE, 'N68003', usedThumbX}, MaxY);
            false -> ok
        end
        end
        end,
        erlang:put({local, ?MODULE, 'N68003', value}, (((100 * erlang:get({local, ?MODULE, 'N68003', usedThumbX})) div erlang:get({This, 'height_pScrollBarAnimation'})))),
        case (erlang:get({local, ?MODULE, 'N68003', value}) > 100) of
            true ->
            erlang:put({local, ?MODULE, 'N68003', value}, 100);
            false -> ok
        end,
        (erlang:get({This, '$class'})):setValue(This, erlang:get({local, ?MODULE, 'N68003', value}));
setValue2(This, Argument1) ->
    'IndexedAnimation':setValue2(This, Argument1).

getThumbDy(This) ->
        (fun(Target_N68459) -> (erlang:get({Target_N68459, '$class'})):getDy(Target_N68459) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))).

getThumbHeight(This) ->
        (fun(Target_N68516) -> (erlang:get({Target_N68516, '$class'})):getHeight(Target_N68516) end)(array:get(3, erlang:get({This, 'animationInterfaceArray_pScrollBarAnimation'}))).

getValue(This) ->
        erlang:get({This, 'value_pScrollBarAnimation'}).

setFocus(This, HasFocus) when is_boolean(HasFocus) ->
        erlang:put({This, hasFocus}, HasFocus);
setFocus(This, Argument1) ->
    'IndexedAnimation':setFocus(This, Argument1).

