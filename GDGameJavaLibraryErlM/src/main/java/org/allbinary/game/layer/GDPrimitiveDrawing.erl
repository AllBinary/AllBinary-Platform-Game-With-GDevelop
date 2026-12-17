% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.vector.ARectangleFilledAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.CircularIndexUtil

-module('GDPrimitiveDrawing').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, animationListArray}, array:from_list(['BasicArrayListD':new(), 'BasicArrayListD':new(), 'BasicArrayListD':new(), 'BasicArrayListD':new(), 'BasicArrayListD':new(), 'BasicArrayListD':new(), 'BasicArrayListD':new(), 'BasicArrayListD':new(), 'BasicArrayListD':new()])),
    erlang:put({This, 'circularIndexUtil_pGDPrimitiveDrawing'}, 'CircularIndexUtil':createInstance(array:size(erlang:get({This, animationListArray})))),
    erlang:put({This, colorAnimationInUseList}, 'BasicArrayListD':new()),
    erlang:put({This, colorAnimationCacheList}, 'BasicArrayListD':new()),
    erlang:put({This, aRetangleFilledAnimationInUseList}, 'BasicArrayListD':new()),
    erlang:put({This, aRetangleFilledAnimationCacheList}, 'BasicArrayListD':new()),
    erlang:put({This, animationList}, array:get((array:size(erlang:get({This, animationListArray})) - 1), erlang:get({This, animationListArray}))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Animation':'$init'(This),
    init_fields(This).


nextFrame(This) ->
        erlang:put({This, animationList}, array:get((fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):getIndex(Target_N66410) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
        (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):next(Target_N66446) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})),
        (fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):clear(Target_N66469) end)(array:get((fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):getIndex(Target_N66479) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
        (fun(Target_N66519) -> (erlang:get({Target_N66519, '$class'})):addAllList(Target_N66519, erlang:get({This, colorAnimationInUseList})) end)(erlang:get({This, colorAnimationCacheList})),
        (fun(Target_N66556) -> (erlang:get({Target_N66556, '$class'})):clear(Target_N66556) end)(erlang:get({This, colorAnimationInUseList})),
        (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):addAllList(Target_N66579, erlang:get({This, aRetangleFilledAnimationInUseList})) end)(erlang:get({This, aRetangleFilledAnimationCacheList})),
        (fun(Target_N66616) -> (erlang:get({Target_N66616, '$class'})):clear(Target_N66616) end)(erlang:get({This, aRetangleFilledAnimationInUseList})).

addFillColor(This, BasicColor) ->
        case ((fun(Target_N66679) -> (erlang:get({Target_N66679, '$class'})):size(Target_N66679) end)(erlang:get({This, colorAnimationCacheList})) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66664', colorAnimation}, 'Animation':new()),
            (fun(Target_N66982) -> (erlang:get({Target_N66982, '$class'})):setBasicColorP(Target_N66982, BasicColor) end)(erlang:get({local, ?MODULE, 'N66664', colorAnimation})),
            (fun(Target_N67013) -> (erlang:get({Target_N67013, '$class'})):add(Target_N67013, erlang:get({local, ?MODULE, 'N66664', colorAnimation})) end)(array:get((fun(Target_N67023) -> (erlang:get({Target_N67023, '$class'})):getIndex(Target_N67023) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):add(Target_N67070, erlang:get({local, ?MODULE, 'N66664', colorAnimation})) end)(erlang:get({This, colorAnimationInUseList}));
            false ->
            erlang:put({local, ?MODULE, 'N66664', colorAnimation}, (fun(Target_N66729) -> (erlang:get({Target_N66729, '$class'})):removeAt(Target_N66729, ((fun(Target_N66753) -> (erlang:get({Target_N66753, '$class'})):size(Target_N66753) end)(erlang:get({This, colorAnimationCacheList})) - 1)) end)(erlang:get({This, colorAnimationCacheList}))),
            (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):setBasicColorP(Target_N66807, BasicColor) end)(erlang:get({local, ?MODULE, 'N66664', colorAnimation})),
            (fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):add(Target_N66838, erlang:get({local, ?MODULE, 'N66664', colorAnimation})) end)(array:get((fun(Target_N66848) -> (erlang:get({Target_N66848, '$class'})):getIndex(Target_N66848) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N66895) -> (erlang:get({Target_N66895, '$class'})):add(Target_N66895, erlang:get({local, ?MODULE, 'N66664', colorAnimation})) end)(erlang:get({This, colorAnimationInUseList}))
        end.

addFillRectangle(This, X, Y, X2, Y2) when is_integer(X), is_integer(Y), is_integer(X2), is_integer(Y2) ->
        case ((fun(Target_N67163) -> (erlang:get({Target_N67163, '$class'})):size(Target_N67163) end)(erlang:get({This, aRetangleFilledAnimationCacheList})) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67148', rectangleFilledAnimation}, 'ARectangleFilledAnimation':new()),
            erlang:put({erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation}), x}, X),
            erlang:put({erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation}), y}, Y),
            (fun(Target_N67655) -> (erlang:get({Target_N67655, '$class'})):setWidth(Target_N67655, (X2 - X)) end)(erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})),
            (fun(Target_N67699) -> (erlang:get({Target_N67699, '$class'})):setHeight(Target_N67699, (Y2 - Y)) end)(erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})),
            (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):add(Target_N67743, erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})) end)(array:get((fun(Target_N67753) -> (erlang:get({Target_N67753, '$class'})):getIndex(Target_N67753) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):add(Target_N67800, erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})) end)(erlang:get({This, aRetangleFilledAnimationInUseList}));
            false ->
            erlang:put({local, ?MODULE, 'N67148', rectangleFilledAnimation}, (fun(Target_N67213) -> (erlang:get({Target_N67213, '$class'})):removeAt(Target_N67213, ((fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):size(Target_N67237) end)(erlang:get({This, aRetangleFilledAnimationCacheList})) - 1)) end)(erlang:get({This, aRetangleFilledAnimationCacheList}))),
            erlang:put({erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation}), x}, X),
            erlang:put({erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation}), y}, Y),
            (fun(Target_N67357) -> (erlang:get({Target_N67357, '$class'})):setWidth(Target_N67357, (X2 - X)) end)(erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})),
            (fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):setHeight(Target_N67401, (Y2 - Y)) end)(erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})),
            (fun(Target_N67445) -> (erlang:get({Target_N67445, '$class'})):add(Target_N67445, erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})) end)(array:get((fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):getIndex(Target_N67455) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N67502) -> (erlang:get({Target_N67502, '$class'})):add(Target_N67502, erlang:get({local, ?MODULE, 'N67148', rectangleFilledAnimation})) end)(erlang:get({This, aRetangleFilledAnimationInUseList}))
        end;
addFillRectangle(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':addFillRectangle(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        AnimationList = erlang:get({This, animationList}),
        Size = (erlang:get({AnimationList, '$class'})):size(AnimationList),
        lists:foreach(fun(Index) ->
            (fun(Target_N68044) -> (erlang:get({Target_N68044, '$class'})):paintXY(Target_N68044, Graphics, X, Y) end)(((erlang:get({AnimationList, '$class'})):get(AnimationList, Index)))
        end, allbinary_java:seq(0, Size - 1));
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68292'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68292'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68292', animation}]] end,
        try
        AnimationList = erlang:get({This, animationList}),
        Size = (erlang:get({AnimationList, '$class'})):size(AnimationList),
        erlang:put({local, ?MODULE, 'N68292', animation}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68292', animation}, (erlang:get({AnimationList, '$class'})):get(AnimationList, Index)),
            (fun(Target_N68485) -> (erlang:get({Target_N68485, '$class'})):paintThreedXYZ(Target_N68485, Graphics, X, Y, Z) end)(erlang:get({local, ?MODULE, 'N68292', animation}))
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68292'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

