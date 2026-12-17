% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GDMotionGestureEventListener').
-allbinary_package('org.allbinary.input.motion.gesture.observer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BaseMotionGestureEventListener
-allbinary_implements(['BaseMotionGestureEventListener']).

static_init() ->
    erlang:put({?MODULE, 'NULL_GD_MOTION_GESTURE_EVENT_LISTENER'}, 'GDMotionGestureEventListener':new()),
    ok.

init_fields(This) ->
    erlang:put({This, initialized}, false),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


onEvent(This, EventObject) ->
        ok.

onMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

