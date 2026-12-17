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
% package org.allbinary.game.layer.form
% import org.allbinary.game.input.KeyInterface
% import org.allbinary.game.input.event.DownGameKeyEventListenerInterface
% import org.allbinary.game.input.event.DownKeyEventListenerInterface
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventListenerInterface
% import org.allbinary.game.input.event.RawKeyEventListener
% import org.allbinary.game.input.event.UpGameKeyEventListenerInterface
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GDFormInput').
-allbinary_package('org.allbinary.game.layer.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements KeyInterface
% implements DownGameKeyEventListenerInterface
% implements BaseMotionGestureEventListener
% implements RawKeyEventListener
% implements DownKeyEventListenerInterface
-allbinary_implements(['KeyInterface', 'DownGameKeyEventListenerInterface', 'BaseMotionGestureEventListener', 'RawKeyEventListener', 'DownKeyEventListenerInterface']).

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


onEventRaw(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        ok.

onEvent(This, EventObject) ->
        ok.

onPressGameKeyEvent(This, GameKeyEvent) ->
        ok.

onDownGameKeyEvent(This, GameKeyEvent) ->
        ok.

% throws Exception
onDownKeyEvent(This, KeyInteger) ->
        ok.

% throws Exception
onDownKey(This, KeyInteger) ->
        ok.

onUpGameKeyEvent(This, GameKeyEvent) ->
        ok.

onMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        ok.

keyReleased(This, KeyCode) when is_integer(KeyCode) ->
        ok.

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok.

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok.

reset(This) ->
        ok.

