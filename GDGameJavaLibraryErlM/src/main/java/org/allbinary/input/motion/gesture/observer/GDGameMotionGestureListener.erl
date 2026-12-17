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
% package org.allbinary.input.motion.gesture.observer
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDGameMotionGestureListener').
-allbinary_package('org.allbinary.input.motion.gesture.observer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MotionGestureEventListener
-allbinary_implements(['MotionGestureEventListener']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGDGameMotionGestureListener'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGDGameMotionGestureListener'}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66262) -> (erlang:get({Target_N66262, '$class'})):putF(Target_N66262, erlang:get({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'START'}), This, erlang:get({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'NOT_IMPLEMENTED'}), This).

onUpMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDownMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onLeftMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onRightMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalDownRightMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalDownLeftMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalUpRightMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalUpLeftMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

onPressedMotionGestureEvent(This, Ev) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67149'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67149'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67149', draggableGameLayer}]] end,
        try
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        Point = (erlang:get({Ev, '$class'})):getCurrentPoint(Ev),
        Size = (erlang:get({AllBinaryGameLayerManager, '$class'})):getSize(AllBinaryGameLayerManager),
        erlang:put({local, ?MODULE, 'N67149', draggableGameLayer}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67149', draggableGameLayer}, (erlang:get({AllBinaryGameLayerManager, '$class'})):getLayerAt(AllBinaryGameLayerManager, Index)),
            case ((fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):size(Target_N67455) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'})) =:= 0) of
                true ->
                case erlang:get({erlang:get({local, ?MODULE, 'N67149', draggableGameLayer}), isDraggable}) of
                    true ->
                    case (fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):isInside(Target_N67511, (fun(Target_N67531) -> (erlang:get({Target_N67531, '$class'})):getXP(Target_N67531) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (fun(Target_N67547) -> (erlang:get({Target_N67547, '$class'})):getYP(Target_N67547) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (fun(Target_N67563) -> (erlang:get({Target_N67563, '$class'})):getX2(Target_N67563) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):getY2(Target_N67579) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, 'rectangleCollisionUtil_pGDGameMotionGestureListener'})) of
                        true ->
                        erlang:put({erlang:get({local, ?MODULE, 'N67149', draggableGameLayer}), isDropped}, false),
                        erlang:put({erlang:get({local, ?MODULE, 'N67149', draggableGameLayer}), isDragged}, true),
                        (fun(Target_N67699) -> (erlang:get({Target_N67699, '$class'})):add(Target_N67699, erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'}));
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67149'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

released(This, Ev) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67857'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67857'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67857', draggableGameLayer}]] end,
        try
        try
            Size = (fun(Target_N67891) -> (erlang:get({Target_N67891, '$class'})):size(Target_N67891) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'})),
            erlang:put({local, ?MODULE, 'N67857', draggableGameLayer}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67857', draggableGameLayer}, (fun(Target_N67979) -> (erlang:get({Target_N67979, '$class'})):get(Target_N67979, Index) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'}))),
                erlang:put({erlang:get({local, ?MODULE, 'N67857', draggableGameLayer}), isDragged}, false),
                erlang:put({erlang:get({local, ?MODULE, 'N67857', draggableGameLayer}), isDropped}, true)
            end, allbinary_java:seq(0, Size - 1)),
            (fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):clear(Target_N68147) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'EXCEPTION_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68287) -> (erlang:get({Target_N68287, '$class'})):toString(Target_N68287, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)('StringUtil':getInstance())),
            (fun(Target_N68336) -> (erlang:get({Target_N68336, '$class'})):put(Target_N68336, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "release", E) end)(erlang:get({This, logUtil}))
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67857'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

onMotionGestureEvent(This, Ev) ->
        try
            MotionGestureInput = (erlang:get({Ev, '$class'})):getMotionGesture(Ev),
            case (MotionGestureInput =:= erlang:get({'TouchMotionGestureFactory':getInstance(), 'PRESSED'})) of
                true ->
                (erlang:get({This, '$class'})):onPressedMotionGestureEvent(This, Ev);
                false ->
                case (MotionGestureInput =:= erlang:get({'TouchMotionGestureFactory':getInstance(), 'RELEASED'})) of
                true ->
                (erlang:get({This, '$class'})):released(This, Ev);
                false -> ok
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'EXCEPTION_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68794) -> (erlang:get({Target_N68794, '$class'})):toString(Target_N68794, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)('StringUtil':getInstance())),
            (fun(Target_N68843) -> (erlang:get({Target_N68843, '$class'})):put(Target_N68843, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "onMotionGestureEvent", E) end)(erlang:get({This, logUtil}))
        end.

