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
% package org.allbinary.game.canvas.GDGamePhase1Canvas
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.game.init.GDGameStaticInitializerFactory
% import org.allbinary.game.level.GDGamePhase1LevelBuilder
% import org.allbinary.input.accelerometer.AccelerometerSensorFactory
% import org.allbinary.input.gyro.AllBinaryOrientationSensor
% import org.allbinary.input.gyro.GyroSensorFactory
% import org.allbinary.media.audio.GDGameSoundsFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.IntermissionFactory
% import org.allbinary.canvas.FullScreenUtil
% import org.allbinary.debug.DebugFactory
% import org.allbinary.debug.NoDebug
% import org.allbinary.game.GDGameCommandFactory
% import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
% import org.allbinary.game.configuration.GameSpeed
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeature
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.combat.canvas.CombatGameCanvas
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.displayable.canvas.BaseMenuBehavior
% import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
% import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.event.DownKeyEventHandler
% import org.allbinary.game.input.event.UpKeyEventHandler
% import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.PaintableLayerComposite
% import org.allbinary.game.layer.PlayerGameInputGameLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.map.GDGeographicMap
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.game.gd.resource.GDLazyResources
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.score.NoHighScoresFactory
% import org.allbinary.game.state.GameState
% import org.allbinary.game.tick.OptimizedTickableLayerProcessor
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.media.audio.music.MusicManagerFactory
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.graphics.opengles.CurrentDisplayableFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.InitUpdatePaintable
% import org.allbinary.graphics.paint.NullInitUpdatePaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.layer.event.LayerManagerEventHandler
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.AllBinaryVibration
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.game.displayable.canvas.GameProcessor
% import org.allbinary.game.displayable.canvas.InitGameProcessor
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.media.audio.GD0GameMusicFactory
% import org.allbinary.media.audio.PlayerQueue
% import org.allbinary.media.audio.PrimaryPlayerQueueFactory
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.audio.music.MusicManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.game.canvas.GDGamePhase1Canvas

-module('GDGamePhase1Canvas_Anon_setPlayingGameState_1').
-allbinary_package('org.allbinary.game.canvas.GDGamePhase1Canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, specialAnimation, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'Paintable':'$init'(This),
        init_fields(This),
        erlang:put({This, specialAnimation}, 'GD0SpecialAnimation':getInstance()).

paint(This, Graphics) ->
        (fun(Target_N68515) -> (erlang:get({Target_N68515, '$class'})):paintXY(Target_N68515, Graphics, 0, 0) end)(erlang:get({This, specialAnimation})).

paintThreed(This, Graphics) ->
        (fun(Target_N68612) -> (erlang:get({Target_N68612, '$class'})):paintThreedXYZ(Target_N68612, Graphics, 0, 0, 0) end)(erlang:get({This, specialAnimation})).


