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
-allbinary_rc(1).
% implements MotionGestureEventListener
-allbinary_implements(['MotionGestureEventListener']).

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    allbinary_java:rput({This,'commonStrings_pGDGameMotionGestureListener'}, 'CommonStrings':getInstance()),
    allbinary_java:rput({This,'rectangleCollisionUtil_pGDGameMotionGestureListener'}, 'RectangleCollisionUtil':getInstance()),
    allbinary_java:rput({This,'gameLayerDraggedList_pGDGameMotionGestureListener'}, 'BasicArrayListD':new()),
    ok.

'$fields'() -> [logUtil, 'commonStrings_pGDGameMotionGestureListener', 'rectangleCollisionUtil_pGDGameMotionGestureListener', 'gameLayerDraggedList_pGDGameMotionGestureListener'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66262) -> (erlang:get({Target_N66262, '$class'})):putF(Target_N66262, allbinary_java:handout({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'START'}), This, allbinary_java:handout({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(allbinary_java:handout({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'NOT_IMPLEMENTED'}), This).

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
            try
            case (not allbinary_java:instance_of((erlang:get({AllBinaryGameLayerManager, '$class'})):getLayerAt(AllBinaryGameLayerManager, Index), 'CollidableDestroyableDamageableLayer')) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67149', draggableGameLayer}, (erlang:get({AllBinaryGameLayerManager, '$class'})):getLayerAt(AllBinaryGameLayerManager, Index)),
            case ((fun(Target_N67521) -> (erlang:get({Target_N67521, '$class'})):size(Target_N67521) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'})) =:= 0) of
                true ->
                case erlang:get({erlang:get({local, ?MODULE, 'N67149', draggableGameLayer}), isDraggable}) of
                    true ->
                    case (fun(Target_N67577) -> (erlang:get({Target_N67577, '$class'})):isInside(Target_N67577, (fun(Target_N67597) -> (erlang:get({Target_N67597, '$class'})):getXP(Target_N67597) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):getYP(Target_N67613) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (fun(Target_N67629) -> (erlang:get({Target_N67629, '$class'})):getX2(Target_N67629) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):getY2(Target_N67645) end)(erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, 'rectangleCollisionUtil_pGDGameMotionGestureListener'})) of
                        true ->
                        erlang:put({erlang:get({local, ?MODULE, 'N67149', draggableGameLayer}), isDropped}, false),
                        erlang:put({erlang:get({local, ?MODULE, 'N67149', draggableGameLayer}), isDragged}, true),
                        (fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):add(Target_N67765, erlang:get({local, ?MODULE, 'N67149', draggableGameLayer})) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'}));
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67149'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

released(This, Ev) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67923'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67923'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67923', draggableGameLayer}]] end,
        try
        try
            Size = (fun(Target_N67957) -> (erlang:get({Target_N67957, '$class'})):size(Target_N67957) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'})),
            erlang:put({local, ?MODULE, 'N67923', draggableGameLayer}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67923', draggableGameLayer}, (fun(Target_N68045) -> (erlang:get({Target_N68045, '$class'})):get(Target_N68045, Index) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'}))),
                erlang:put({erlang:get({local, ?MODULE, 'N67923', draggableGameLayer}), isDragged}, false),
                erlang:put({erlang:get({local, ?MODULE, 'N67923', draggableGameLayer}), isDropped}, true)
            end, allbinary_java:seq(0, Size - 1)),
            (fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):clear(Target_N68213) end)(erlang:get({This, 'gameLayerDraggedList_pGDGameMotionGestureListener'}))
        catch Class_N67931:Exception_N67931:Stack_N67931 when Exception_N67931 =/= '$break', Exception_N67931 =/= '$continue', (not is_tuple(Exception_N67931) orelse (element(1, Exception_N67931) =/= '$return' andalso element(1, Exception_N67931) =/= '$break' andalso element(1, Exception_N67931) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N67931, [['Exception']]) of
            1 -> E = Exception_N67931,
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:handout({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'EXCEPTION_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68353) -> (erlang:get({Target_N68353, '$class'})):toString(Target_N68353, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)('StringUtil':getInstance())),
            (fun(Target_N68402) -> (erlang:get({Target_N68402, '$class'})):put(Target_N68402, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "release", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N67931, Exception_N67931, Stack_N67931) end
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67923'}, LocalsDepth),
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
        catch Class_N68534:Exception_N68534:Stack_N68534 when Exception_N68534 =/= '$break', Exception_N68534 =/= '$continue', (not is_tuple(Exception_N68534) orelse (element(1, Exception_N68534) =/= '$return' andalso element(1, Exception_N68534) =/= '$break' andalso element(1, Exception_N68534) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N68534, [['Exception']]) of
            1 -> E = Exception_N68534,
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:handout({erlang:get({This, 'commonStrings_pGDGameMotionGestureListener'}), 'EXCEPTION_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68860) -> (erlang:get({Target_N68860, '$class'})):toString(Target_N68860, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)('StringUtil':getInstance())),
            (fun(Target_N68909) -> (erlang:get({Target_N68909, '$class'})):put(Target_N68909, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "onMotionGestureEvent", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N68534, Exception_N68534, Stack_N68534) end
        end.

