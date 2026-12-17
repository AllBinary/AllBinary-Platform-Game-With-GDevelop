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
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.graphics.CellPositionFactory

-module('GDGameMultiTouchButtonsBuilder').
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
            (fun(Target_N65828) -> (erlang:get({Target_N65828, '$class'})):putF(Target_N65828, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            List = 'BasicArrayListD':new(),
            TouchButtonLocationHelper = 'TouchButtonLocationHelper':new(),
            BasicTouchButtonCellPositionFactory = 'BasicTouchButtonCellPositionFactory':new(),
            FeaturedAnimationInterfaceFactoryInterfaceFactory = 'FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance(),
            CommonButtons = 'CommonButtons':getInstance(),
            BasicTouchInputFactory = 'BasicTouchInputFactory':getInstance(),
            UP = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'UP'}), 'TouchButtonUpResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_BOTTOM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            DOWN = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'DOWN'}), 'TouchButtonDownResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'BOTTOM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            LEFT = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'LEFT'}), 'TouchButtonTurnLeftResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'BOTTOM_SECOND_FROM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            RIGHT = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'RIGHT'}), 'TouchButtonTurnRightResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'BOTTOM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            LEFT_STRAFE = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_FOUR'}), 'TouchButtonStrafeLeftResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            RIGHT_STRAFE = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_THREE'}), 'TouchButtonStrafeRightResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_BOTTOM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            (erlang:get({List, '$class'})):add(List, UP),
            (erlang:get({List, '$class'})):add(List, DOWN),
            (erlang:get({List, '$class'})):add(List, LEFT),
            (erlang:get({List, '$class'})):add(List, RIGHT),
            (erlang:get({List, '$class'})):add(List, LEFT_STRAFE),
            (erlang:get({List, '$class'})):add(List, RIGHT_STRAFE),
            case (erlang:get({BasicTouchButtonCellPositionFactory, 'THIRD_FROM_BOTTOM_RIGHT'}) =/= erlang:get({'CellPositionFactory':getInstance(), 'NONE'})) of
                true ->
                WEAPON = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_TWO'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'THIRD_FROM_BOTTOM_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
                (erlang:get({List, '$class'})):add(List, WEAPON);
                false -> ok
            end,
            ZOOM_IN = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_ONE'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'TOP_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            ZOOM_OUT = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_FIVE'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'TOP_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            SPECIAL3 = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_SIX'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'TOP_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            SPECIAL4 = 'TouchButton':createButton(erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_SEVEN_TESTING_ONLY'}), 'TouchButtonGenericActionResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'TOP_SECOND_FROM_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
            (erlang:get({List, '$class'})):add(List, ZOOM_IN),
            (erlang:get({List, '$class'})):add(List, ZOOM_OUT),
            (erlang:get({List, '$class'})):add(List, SPECIAL3),
            (erlang:get({List, '$class'})):add(List, SPECIAL4),
            throw({'$return', List})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68139) -> (erlang:get({Target_N68139, '$class'})):put(Target_N68139, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_LIST'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N68214) -> (erlang:get({Target_N68214, '$class'})):getImmutableInstance(Target_N68214) end)('BasicArrayListUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

