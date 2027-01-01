% Generated Code Do Not Modify
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.configuration.feature.SensorFeatureFactory
% import org.allbinary.input.motion.AllMotionRecognizer
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.audio.EarlySoundsFactory
% import org.allbinary.media.audio.Sounds
% import org.allbinary.game.init.DefaultGameInitializationListener
% import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
% import org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory
% import org.allbinary.media.audio.GDGameSoundsFactory
% import org.microemu.app.MidletJOGLInterface

-module('GDGameMIDlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements MidletJOGLInterface
-allbinary_super(['GDGameMIDlet']).
-allbinary_implements(['MidletJOGLInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDGameMIDlet', Function, Arguments).

init_fields(This) ->
    erlang:put({This,'DEVICE_ID'}, 0),
    allbinary_java:rput({This,motionRecognizer}, 'AllMotionRecognizer':new()),
    erlang:put({This,dragged}, false),
    ok.

'$fields'() -> ['DEVICE_ID', motionRecognizer, dragged].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GDGameMIDlet':'$init'(This, 'GDGameClientInformationInterfaceFactory':getFactoryInstance()),
        init_fields(This),
        'GDGameSoftwareInfo':setTempClientInformation((fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):getInstance(Target_N66439) end)('GDGameClientInformationInterfaceFactory':getFactoryInstance())),
        MotionGesturesHandler = (fun(Target_N66484) -> (erlang:get({Target_N66484, '$class'})):getMotionGesturesHandler(Target_N66484) end)((fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):getMotionGestureRecognizer(Target_N66491) end)(erlang:get({This, motionRecognizer}))),
        (erlang:get({MotionGesturesHandler, '$class'})):addListenerInterface(MotionGesturesHandler, 'GameMotionGestureListener':new('MotionGestureReceiveInterfaceFactory':getInstance())),
        (erlang:get({MotionGesturesHandler, '$class'})):addListenerInterface(MotionGesturesHandler, 'GDGameMotionGestureListener':new()),
        'DefaultGameInitializationListener':new().

init(This) ->
        try
            LogUtil = 'LogUtil':getInstance(),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:handout({erlang:get({This, commonStrings}), 'START'}), This, allbinary_java:handout({erlang:get({This, commonStrings}), 'INIT'})),
            (fun(Target_N66779) -> (erlang:get({Target_N66779, '$class'})):setClassLoader(Target_N66779, (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):getClassLoader(Target_N66804) end)(allbinary_java:get_class(This))) end)('ResourceUtil':getInstance()),
            Features = 'Features':getInstance(),
            GameFeatureFactory = 'GameFeatureFactory':getInstance(),
            InputFeatureFactory = 'InputFeatureFactory':getInstance(),
            GraphicsFeatureFactory = 'GraphicsFeatureFactory':getInstance(),
            SensorFeatureFactory = 'SensorFeatureFactory':getInstance(),
            (erlang:get({Features, '$class'})):removeDefault(Features, allbinary_java:handout({SensorFeatureFactory, 'ORIENTATION_SENSORS'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({SensorFeatureFactory, 'NO_ORIENTATION'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({GraphicsFeatureFactory, 'IMAGE_GRAPHICS'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({GraphicsFeatureFactory, 'SPRITE_FULL_GRAPHICS'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({GameFeatureFactory, 'HEALTH_BARS'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({GameFeatureFactory, 'DAMAGE_FLOATERS'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({GameFeatureFactory, 'DROPPED_ITEMS'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({GameFeatureFactory, 'SOUND'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({InputFeatureFactory, 'MULTI_KEY_PRESS'})),
            (erlang:get({Features, '$class'})):addDefault(Features, allbinary_java:handout({InputFeatureFactory, 'REMOVE_DUPLICATE_KEY_PRESSES'})),
            GameConfigurationCentral = 'GameConfigurationCentral':getInstance(),
            SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
            (fun(Target_N67581) -> (erlang:get({Target_N67581, '$class'})):setDefaultValue(Target_N67581, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0)) end)(erlang:get({GameConfigurationCentral, 'VIBRATION'})),
            (fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):setDefault(Target_N67635) end)(erlang:get({GameConfigurationCentral, 'VIBRATION'})),
            (fun(Target_N67663) -> (erlang:get({Target_N67663, '$class'})):setDefaultValue(Target_N67663, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 4)) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})),
            (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):setDefault(Target_N67717) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})),
            (fun(Target_N67745) -> (erlang:get({Target_N67745, '$class'})):setDefaultValue(Target_N67745, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 9)) end)(erlang:get({GameConfigurationCentral, 'SPEED'})),
            (fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):setDefault(Target_N67799) end)(erlang:get({GameConfigurationCentral, 'SPEED'})),
            (fun(Target_N67827) -> (erlang:get({Target_N67827, '$class'})):setDefaultValue(Target_N67827, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0)) end)(erlang:get({GameConfigurationCentral, 'PLAYER_INPUT_WAIT'})),
            (fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):setDefault(Target_N67881) end)(erlang:get({GameConfigurationCentral, 'PLAYER_INPUT_WAIT'})),
            (fun(Target_N67909) -> (erlang:get({Target_N67909, '$class'})):setDefaultValue(Target_N67909, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3)) end)(erlang:get({GameConfigurationCentral, 'SCALE'})),
            (fun(Target_N67963) -> (erlang:get({Target_N67963, '$class'})):setDefault(Target_N67963) end)(erlang:get({GameConfigurationCentral, 'SCALE'}))
        catch Class_N66654:Exception_N66654:Stack_N66654 when Exception_N66654 =/= '$break', Exception_N66654 =/= '$continue', (not is_tuple(Exception_N66654) orelse (element(1, Exception_N66654) =/= '$return' andalso element(1, Exception_N66654) =/= '$break' andalso element(1, Exception_N66654) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N66654, [['Exception']]) of
            1 -> E = Exception_N66654,
            (fun(Target_N68003) -> (erlang:get({Target_N68003, '$class'})):put(Target_N68003, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, allbinary_java:handout({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N66654, Exception_N66654, Stack_N66654) end
        end.

stopAll(This) ->
        try
            (fun(Target_N68144) -> (erlang:get({Target_N68144, '$class'})):stopAll(Target_N68144) end)('Sounds':new('EarlySoundsFactory':getInstance())),
            (fun(Target_N68187) -> (erlang:get({Target_N68187, '$class'})):stopAll(Target_N68187) end)('Sounds':new('GDGameSoundsFactory':getInstance()))
        catch Class_N68133:Exception_N68133:Stack_N68133 when Exception_N68133 =/= '$break', Exception_N68133 =/= '$continue', (not is_tuple(Exception_N68133) orelse (element(1, Exception_N68133) =/= '$return' andalso element(1, Exception_N68133) =/= '$break' andalso element(1, Exception_N68133) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N68133, [['Exception']]) of
            1 -> E = Exception_N68133,
            (fun(Target_N68242) -> (erlang:get({Target_N68242, '$class'})):put(Target_N68242, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "stopAll", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N68133, Exception_N68133, Stack_N68133) end
        end.

mouseClicked(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        ok;
mouseClicked(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseClicked(This, Argument1, Argument2, Argument3).

mousePressed(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            (fun(Target_N68467) -> (erlang:get({Target_N68467, '$class'})):processStartMotionEvent(Target_N68467, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N68456:Exception_N68456:Stack_N68456 when Exception_N68456 =/= '$break', Exception_N68456 =/= '$continue', (not is_tuple(Exception_N68456) orelse (element(1, Exception_N68456) =/= '$return' andalso element(1, Exception_N68456) =/= '$break' andalso element(1, Exception_N68456) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N68456, [['Exception']]) of
            1 -> E = Exception_N68456,
            (fun(Target_N68544) -> (erlang:get({Target_N68544, '$class'})):put(Target_N68544, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mousePressed", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N68456, Exception_N68456, Stack_N68456) end
        end;
mousePressed(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mousePressed(This, Argument1, Argument2, Argument3).

mouseReleased(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            erlang:put({This, dragged}, false),
            (fun(Target_N68765) -> (erlang:get({Target_N68765, '$class'})):processEndMotionEvent(Target_N68765, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N68726:Exception_N68726:Stack_N68726 when Exception_N68726 =/= '$break', Exception_N68726 =/= '$continue', (not is_tuple(Exception_N68726) orelse (element(1, Exception_N68726) =/= '$return' andalso element(1, Exception_N68726) =/= '$break' andalso element(1, Exception_N68726) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N68726, [['Exception']]) of
            1 -> E = Exception_N68726,
            (fun(Target_N68838) -> (erlang:get({Target_N68838, '$class'})):put(Target_N68838, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseReleased", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N68726, Exception_N68726, Stack_N68726) end
        end;
mouseReleased(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseReleased(This, Argument1, Argument2, Argument3).

mouseMoved(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            case erlang:get({This, dragged}) of
                true ->
                (fun(Target_N69142) -> (erlang:get({Target_N69142, '$class'})):processDraggedMotionEvent(Target_N69142, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}));
                false ->
                (fun(Target_N69074) -> (erlang:get({Target_N69074, '$class'})):processMovedMotionEvent(Target_N69074, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
            end
        catch Class_N69044:Exception_N69044:Stack_N69044 when Exception_N69044 =/= '$break', Exception_N69044 =/= '$continue', (not is_tuple(Exception_N69044) orelse (element(1, Exception_N69044) =/= '$return' andalso element(1, Exception_N69044) =/= '$break' andalso element(1, Exception_N69044) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N69044, [['Exception']]) of
            1 -> E = Exception_N69044,
            (fun(Target_N69222) -> (erlang:get({Target_N69222, '$class'})):put(Target_N69222, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseMoved", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N69044, Exception_N69044, Stack_N69044) end
        end;
mouseMoved(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseMoved(This, Argument1, Argument2, Argument3).

mouseDragged(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            erlang:put({This, dragged}, true),
            (fun(Target_N69473) -> (erlang:get({Target_N69473, '$class'})):processDraggedMotionEvent(Target_N69473, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N69434:Exception_N69434:Stack_N69434 when Exception_N69434 =/= '$break', Exception_N69434 =/= '$continue', (not is_tuple(Exception_N69434) orelse (element(1, Exception_N69434) =/= '$return' andalso element(1, Exception_N69434) =/= '$break' andalso element(1, Exception_N69434) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N69434, [['Exception']]) of
            1 -> E = Exception_N69434,
            (fun(Target_N69546) -> (erlang:get({Target_N69546, '$class'})):put(Target_N69546, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseDragged", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N69434, Exception_N69434, Stack_N69434) end
        end;
mouseDragged(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseDragged(This, Argument1, Argument2, Argument3).

mouseWheelMoved(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            (fun(Target_N69739) -> (erlang:get({Target_N69739, '$class'})):processScrolledMotionEvent(Target_N69739, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N69728:Exception_N69728:Stack_N69728 when Exception_N69728 =/= '$break', Exception_N69728 =/= '$continue', (not is_tuple(Exception_N69728) orelse (element(1, Exception_N69728) =/= '$return' andalso element(1, Exception_N69728) =/= '$break' andalso element(1, Exception_N69728) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N69728, [['Exception']]) of
            1 -> E = Exception_N69728,
            (fun(Target_N69816) -> (erlang:get({Target_N69816, '$class'})):put(Target_N69816, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseWheelMoved", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N69728, Exception_N69728, Stack_N69728) end
        end;
mouseWheelMoved(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseWheelMoved(This, Argument1, Argument2, Argument3).

