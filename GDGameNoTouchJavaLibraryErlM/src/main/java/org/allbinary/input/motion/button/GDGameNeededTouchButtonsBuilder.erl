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
% import org.allbinary.input.motion.button.BaseTouchInput
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.gyro.SensorGameUpdateProcessor

-module('GDGameNeededTouchButtonsBuilder').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseTouchInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseTouchInput', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDGameNeededTouchButtonsBuilder':new()),
    ok.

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


getInstance(SensorGameUpdateProcessor) ->
        erlang:get(allbinary_java:static_key('GDGameNeededTouchButtonsBuilder', instance)).

build(This) ->
        (fun(Target_N65944) -> (erlang:get({Target_N65944, '$class'})):putF(Target_N65944, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "build") end)(erlang:get({This, logUtil})).

