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
% package org.allbinary.input.motion.button
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.graphics.CellPositionFactory

-module('GDGameWithSensorTouchButtonsBuilder').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseTouchInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseTouchInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseTouchInput':'$init'(This),
    init_fields(This).


getList(This) ->
        try
        try
            (fun(Target_N65853) -> (erlang:get({Target_N65853, '$class'})):putF(Target_N65853, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            List = 'BasicArrayListD':new(),
            TouchButtonLocationHelper = 'TouchButtonLocationHelper':new(),
            BasicTouchButtonCellPositionFactory = 'BasicTouchButtonCellPositionFactory':new(),
            CommonButtons = 'CommonButtons':getInstance(),
            AnimationInterface = (fun(Target_N66095) -> (erlang:get({Target_N66095, '$class'})):getInstance(Target_N66095, 0) end)('NullAnimationFactory':getFactoryInstance()),
            HintAnimationInterface = AnimationInterface,
            BasicTouchInputFactory = 'BasicTouchInputFactory':getInstance(),
            LEFT = 'FullTouchButton':createButton(erlang:get({BasicTouchInputFactory, 'LEFT'}), 'TouchButtonTurnLeftResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'BOTTOM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            LEFT2 = 'FullTouchButton':new(erlang:get({BasicTouchInputFactory, 'LEFT'}), AnimationInterface, HintAnimationInterface, erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'BOTTOM_SECOND_FROM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            LEFT3 = 'FullTouchButton':new(erlang:get({BasicTouchInputFactory, 'LEFT'}), AnimationInterface, HintAnimationInterface, erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_BOTTOM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            LEFT4 = 'FullTouchButton':new(erlang:get({BasicTouchInputFactory, 'LEFT'}), AnimationInterface, HintAnimationInterface, erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_BOTTOM_SECOND_FROM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            RIGHT = 'FullTouchButton':createButton(erlang:get({BasicTouchInputFactory, 'RIGHT'}), 'TouchButtonTurnRightResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'BOTTOM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            RIGHT2 = 'FullTouchButton':new(erlang:get({BasicTouchInputFactory, 'RIGHT'}), AnimationInterface, HintAnimationInterface, erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'BOTTOM_SECOND_FROM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            RIGHT3 = 'FullTouchButton':new(erlang:get({BasicTouchInputFactory, 'RIGHT'}), AnimationInterface, HintAnimationInterface, erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_BOTTOM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            RIGHT4 = 'FullTouchButton':new(erlang:get({BasicTouchInputFactory, 'RIGHT'}), AnimationInterface, HintAnimationInterface, erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            (erlang:get({List, '$class'})):add(List, LEFT),
            (erlang:get({List, '$class'})):add(List, LEFT2),
            (erlang:get({List, '$class'})):add(List, LEFT3),
            (erlang:get({List, '$class'})):add(List, LEFT4),
            (erlang:get({List, '$class'})):add(List, RIGHT),
            (erlang:get({List, '$class'})):add(List, RIGHT2),
            (erlang:get({List, '$class'})):add(List, RIGHT3),
            (erlang:get({List, '$class'})):add(List, RIGHT4),
            case (erlang:get({BasicTouchButtonCellPositionFactory, 'THIRD_FROM_BOTTOM_RIGHT'}) =/= erlang:get({'CellPositionFactory':getInstance(), 'NONE'})) of
                true ->
                WEAPON = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_FIVE'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'THIRD_FROM_BOTTOM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
                (erlang:get({List, '$class'})):add(List, WEAPON);
                false -> ok
            end,
            SPECIAL3 = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_SIX'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'TOP_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            SPECIAL4 = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_SEVEN_TESTING_ONLY'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'TOP_SECOND_FROM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            (erlang:get({List, '$class'})):add(List, SPECIAL3),
            (erlang:get({List, '$class'})):add(List, SPECIAL4),
            throw({'$return', List})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68214) -> (erlang:get({Target_N68214, '$class'})):put(Target_N68214, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_LIST'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N68289) -> (erlang:get({Target_N68289, '$class'})):getImmutableInstance(Target_N68289) end)('BasicArrayListUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

