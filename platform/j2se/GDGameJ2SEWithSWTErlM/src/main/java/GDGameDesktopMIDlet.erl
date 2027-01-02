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

-module('GDGameDesktopMIDlet').
-allbinary_java_name('GDGameMIDlet').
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
        'GDGameSoftwareInfo':setTempClientInformation((fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):getInstance(Target_N66440) end)('GDGameClientInformationInterfaceFactory':getFactoryInstance())),
        MotionGesturesHandler = (fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):getMotionGesturesHandler(Target_N66485) end)((fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):getMotionGestureRecognizer(Target_N66492) end)(erlang:get({This, motionRecognizer}))),
        (erlang:get({MotionGesturesHandler, '$class'})):addListenerInterface(MotionGesturesHandler, 'GameMotionGestureListener':new('MotionGestureReceiveInterfaceFactory':getInstance())),
        (erlang:get({MotionGesturesHandler, '$class'})):addListenerInterface(MotionGesturesHandler, 'GDGameMotionGestureListener':new()),
        'DefaultGameInitializationListener':new().

init(This) ->
        try
            LogUtil = 'LogUtil':getInstance(),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:handout({erlang:get({This, commonStrings}), 'START'}), This, allbinary_java:handout({erlang:get({This, commonStrings}), 'INIT'})),
            (fun(Target_N66780) -> (erlang:get({Target_N66780, '$class'})):setClassLoader(Target_N66780, (fun(Target_N66805) -> (erlang:get({Target_N66805, '$class'})):getClassLoader(Target_N66805) end)(allbinary_java:get_class(This))) end)('ResourceUtil':getInstance()),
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
            (fun(Target_N67582) -> (erlang:get({Target_N67582, '$class'})):setDefaultValue(Target_N67582, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0)) end)(erlang:get({GameConfigurationCentral, 'VIBRATION'})),
            (fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):setDefault(Target_N67636) end)(erlang:get({GameConfigurationCentral, 'VIBRATION'})),
            (fun(Target_N67664) -> (erlang:get({Target_N67664, '$class'})):setDefaultValue(Target_N67664, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 4)) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})),
            (fun(Target_N67718) -> (erlang:get({Target_N67718, '$class'})):setDefault(Target_N67718) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})),
            (fun(Target_N67746) -> (erlang:get({Target_N67746, '$class'})):setDefaultValue(Target_N67746, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 9)) end)(erlang:get({GameConfigurationCentral, 'SPEED'})),
            (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):setDefault(Target_N67800) end)(erlang:get({GameConfigurationCentral, 'SPEED'})),
            (fun(Target_N67828) -> (erlang:get({Target_N67828, '$class'})):setDefaultValue(Target_N67828, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0)) end)(erlang:get({GameConfigurationCentral, 'PLAYER_INPUT_WAIT'})),
            (fun(Target_N67882) -> (erlang:get({Target_N67882, '$class'})):setDefault(Target_N67882) end)(erlang:get({GameConfigurationCentral, 'PLAYER_INPUT_WAIT'})),
            (fun(Target_N67910) -> (erlang:get({Target_N67910, '$class'})):setDefaultValue(Target_N67910, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3)) end)(erlang:get({GameConfigurationCentral, 'SCALE'})),
            (fun(Target_N67964) -> (erlang:get({Target_N67964, '$class'})):setDefault(Target_N67964) end)(erlang:get({GameConfigurationCentral, 'SCALE'}))
        catch Class_N66655:Exception_N66655:Stack_N66655 when Exception_N66655 =/= '$break', Exception_N66655 =/= '$continue', (not is_tuple(Exception_N66655) orelse (element(1, Exception_N66655) =/= '$return' andalso element(1, Exception_N66655) =/= '$break' andalso element(1, Exception_N66655) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N66655, [['Exception']]) of
            1 -> E = Exception_N66655,
            (fun(Target_N68004) -> (erlang:get({Target_N68004, '$class'})):put(Target_N68004, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, allbinary_java:handout({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N66655, Exception_N66655, Stack_N66655) end
        end.

stopAll(This) ->
        try
            (fun(Target_N68145) -> (erlang:get({Target_N68145, '$class'})):stopAll(Target_N68145) end)('Sounds':new('EarlySoundsFactory':getInstance())),
            (fun(Target_N68188) -> (erlang:get({Target_N68188, '$class'})):stopAll(Target_N68188) end)('Sounds':new('GDGameSoundsFactory':getInstance()))
        catch Class_N68134:Exception_N68134:Stack_N68134 when Exception_N68134 =/= '$break', Exception_N68134 =/= '$continue', (not is_tuple(Exception_N68134) orelse (element(1, Exception_N68134) =/= '$return' andalso element(1, Exception_N68134) =/= '$break' andalso element(1, Exception_N68134) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N68134, [['Exception']]) of
            1 -> E = Exception_N68134,
            (fun(Target_N68243) -> (erlang:get({Target_N68243, '$class'})):put(Target_N68243, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "stopAll", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N68134, Exception_N68134, Stack_N68134) end
        end.

mouseClicked(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        ok;
mouseClicked(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseClicked(This, Argument1, Argument2, Argument3).

mousePressed(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            (fun(Target_N68468) -> (erlang:get({Target_N68468, '$class'})):processStartMotionEvent(Target_N68468, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N68457:Exception_N68457:Stack_N68457 when Exception_N68457 =/= '$break', Exception_N68457 =/= '$continue', (not is_tuple(Exception_N68457) orelse (element(1, Exception_N68457) =/= '$return' andalso element(1, Exception_N68457) =/= '$break' andalso element(1, Exception_N68457) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N68457, [['Exception']]) of
            1 -> E = Exception_N68457,
            (fun(Target_N68545) -> (erlang:get({Target_N68545, '$class'})):put(Target_N68545, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mousePressed", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N68457, Exception_N68457, Stack_N68457) end
        end;
mousePressed(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mousePressed(This, Argument1, Argument2, Argument3).

mouseReleased(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            erlang:put({This, dragged}, false),
            (fun(Target_N68766) -> (erlang:get({Target_N68766, '$class'})):processEndMotionEvent(Target_N68766, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N68727:Exception_N68727:Stack_N68727 when Exception_N68727 =/= '$break', Exception_N68727 =/= '$continue', (not is_tuple(Exception_N68727) orelse (element(1, Exception_N68727) =/= '$return' andalso element(1, Exception_N68727) =/= '$break' andalso element(1, Exception_N68727) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N68727, [['Exception']]) of
            1 -> E = Exception_N68727,
            (fun(Target_N68839) -> (erlang:get({Target_N68839, '$class'})):put(Target_N68839, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseReleased", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N68727, Exception_N68727, Stack_N68727) end
        end;
mouseReleased(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseReleased(This, Argument1, Argument2, Argument3).

mouseMoved(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            case erlang:get({This, dragged}) of
                true ->
                (fun(Target_N69143) -> (erlang:get({Target_N69143, '$class'})):processDraggedMotionEvent(Target_N69143, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}));
                false ->
                (fun(Target_N69075) -> (erlang:get({Target_N69075, '$class'})):processMovedMotionEvent(Target_N69075, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
            end
        catch Class_N69045:Exception_N69045:Stack_N69045 when Exception_N69045 =/= '$break', Exception_N69045 =/= '$continue', (not is_tuple(Exception_N69045) orelse (element(1, Exception_N69045) =/= '$return' andalso element(1, Exception_N69045) =/= '$break' andalso element(1, Exception_N69045) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N69045, [['Exception']]) of
            1 -> E = Exception_N69045,
            (fun(Target_N69223) -> (erlang:get({Target_N69223, '$class'})):put(Target_N69223, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseMoved", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N69045, Exception_N69045, Stack_N69045) end
        end;
mouseMoved(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseMoved(This, Argument1, Argument2, Argument3).

mouseDragged(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            erlang:put({This, dragged}, true),
            (fun(Target_N69474) -> (erlang:get({Target_N69474, '$class'})):processDraggedMotionEvent(Target_N69474, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N69435:Exception_N69435:Stack_N69435 when Exception_N69435 =/= '$break', Exception_N69435 =/= '$continue', (not is_tuple(Exception_N69435) orelse (element(1, Exception_N69435) =/= '$return' andalso element(1, Exception_N69435) =/= '$break' andalso element(1, Exception_N69435) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N69435, [['Exception']]) of
            1 -> E = Exception_N69435,
            (fun(Target_N69547) -> (erlang:get({Target_N69547, '$class'})):put(Target_N69547, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseDragged", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N69435, Exception_N69435, Stack_N69435) end
        end;
mouseDragged(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseDragged(This, Argument1, Argument2, Argument3).

mouseWheelMoved(This, X, Y, Button) when is_integer(X), is_integer(Y), is_integer(Button) ->
        try
            (fun(Target_N69740) -> (erlang:get({Target_N69740, '$class'})):processScrolledMotionEvent(Target_N69740, X, Y, erlang:get({This, 'DEVICE_ID'}), Button) end)(erlang:get({This, motionRecognizer}))
        catch Class_N69729:Exception_N69729:Stack_N69729 when Exception_N69729 =/= '$break', Exception_N69729 =/= '$continue', (not is_tuple(Exception_N69729) orelse (element(1, Exception_N69729) =/= '$return' andalso element(1, Exception_N69729) =/= '$break' andalso element(1, Exception_N69729) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N69729, [['Exception']]) of
            1 -> E = Exception_N69729,
            (fun(Target_N69817) -> (erlang:get({Target_N69817, '$class'})):put(Target_N69817, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseWheelMoved", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N69729, Exception_N69729, Stack_N69729) end
        end;
mouseWheelMoved(This, Argument1, Argument2, Argument3) ->
    'GDGameMIDlet':mouseWheelMoved(This, Argument1, Argument2, Argument3).

