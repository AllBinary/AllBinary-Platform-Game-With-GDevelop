% Generated Code Do Not Modify
% package org.allbinary.game.layer.form
% import org.allbinary.game.input.event.DownKeyEventListenerInterface
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.RawKeyEventListener
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GDForm').
-allbinary_package('org.allbinary.game.layer.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RawKeyEventListener
% implements DownKeyEventListenerInterface
-allbinary_implements(['RawKeyEventListener', 'DownKeyEventListenerInterface']).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

onEventRaw(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        ok.

submit(This) ->
        ok.

open(This) ->
        ok.

% throws Exception
close(This) ->
        ok.

onMotionGestureEvent(This, MotionGestureEvent) ->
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

onEvent(This, EventObject) ->
        ok.

append(This, GameLayerAsItem) ->
        (-1).

delete(This, ItemNum) when is_integer(ItemNum) ->
        ok.

deleteAll(This) ->
        ok.

get(This, ItemNum) when is_integer(ItemNum) ->
        erlang:error({'RuntimeException'}).

getHeight(This) ->
        (-1).

getWidth(This) ->
        (-1).

insert(This, ItemNum, GameLayerAsItem) when is_integer(ItemNum) ->
        ok.

set(This, ItemNum, GameLayerAsItem) when is_integer(ItemNum) ->
        ok.

setItemStateListener(This, IListener) ->
        ok.

size(This) ->
        0.

fireItemStateListener(This, GameLayerAsItem) ->
        ok.

fireItemStateListener(This) ->
        ok.

hideNotify(This) ->
        ok.

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        ok.

keyReleased(This, KeyCode) when is_integer(KeyCode) ->
        ok.

keyRepeated(This, KeyCode) when is_integer(KeyCode) ->
        ok.

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok.

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok.

showNotify(This) ->
        ok.

traverse(This, KeyCode, Top, Bottom) when is_integer(KeyCode), is_integer(Top), is_integer(Bottom) ->
        (-1).

getTopVisibleIndex(This, Top) when is_integer(Top) ->
        (-1).

getBottomVisibleIndex(This, Bottom) when is_integer(Bottom) ->
        (-1).

getHeightToItem(This, ItemIndex) when is_integer(ItemIndex) ->
        (-1).

reset(This) ->
        ok.

