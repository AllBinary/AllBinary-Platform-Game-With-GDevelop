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
% import org.allbinary.input.gyro.SensorGameUpdateProcessor

-module('GDGameNeededTouchButtonsBuilder').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance(SensorGameUpdateProcessor) ->
        try
        case (erlang:get({SensorGameUpdateProcessor, '$class'})):isAnySensor(SensorGameUpdateProcessor) of
            true ->
            throw({'$return', 'GDGameNeededWithSensorTouchButtonsBuilder':new()});
            false ->
            case (fun(Target_N65648) -> (erlang:get({Target_N65648, '$class'})):isMultiTouch(Target_N65648) end)('TouchScreenFactory':getInstance()) of
            true ->
            throw({'$return', 'GDGameNeededMultiTouchButtonsBuilder':new()});
            false ->
            throw({'$return', 'GDGameNeededMultiTouchButtonsBuilder':new()})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

