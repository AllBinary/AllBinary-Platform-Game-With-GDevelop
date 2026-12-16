<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">D desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_J2MEUtil;
static import org_allbinary_game_init_GDGameStaticInitializerFactory;
static import org_allbinary_game_level_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
static import org_allbinary_input_accelerometer_AccelerometerSensorFactory;
static import org_allbinary_input_gyro_AllBinaryOrientationSensor;
static import org_allbinary_input_gyro_GyroSensorFactory;
static import org_allbinary_media_audio_GDGameSoundsFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_ai_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_IntermissionFactory;
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>static import org_allbinary_canvas_FullScreenUtil;
</xsl:text></xsl:if>
<xsl:text>static import org_allbinary_debug_DebugFactory;
static import org_allbinary_debug_NoDebug;
static import org_allbinary_game_GDGameCommandFactory;
static import org_allbinary_game_configuration_GameSpeed;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeature;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_combat_canvas_CombatGameCanvas;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_displayable_canvas_BaseMenuBehavior;
static import org_allbinary_game_displayable_canvas_GamePerformanceInitUpdatePaintable;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_event_DownKeyEventHandler;
static import org_allbinary_game_input_event_UpKeyEventHandler;
static import org_allbinary_game_input_OptimizedGameInputLayerProcessorForCollidableLayer;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_identification_GroupLayerManagerListener;
static import org_allbinary_game_layout_BaseGDNodeStats;
static import org_allbinary_game_layout_GDNodeStatsFactory;
static import org_allbinary_game_gd_resource_GDResources;
static import org_allbinary_game_score_NoHighScoresFactory;
static import org_allbinary_game_state_GameState;
static import org_allbinary_game_tick_OptimizedTickableLayerProcessor;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_SmallBasicColorCacheFactory;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_media_audio_music_MusicManagerFactory;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_graphics_opengles_CurrentDisplayableFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_InitUpdatePaintable;
static import org_allbinary_graphics_paint_NullInitUpdatePaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_layer_event_LayerManagerEventHandler;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_AllBinaryVibration;
static import org_allbinary_media_audio_AllBinaryMediaManager;
static import org_allbinary_game_displayable_canvas_GameProcessor;
static import org_allbinary_game_displayable_canvas_InitGameProcessor;
static import org_allbinary_media_audio_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory;
static import org_allbinary_media_audio_PlayerQueue;
static import org_allbinary_media_audio_PrimaryPlayerQueueFactory;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_music_MusicManager;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_canvas_GDGameInputProcessor;
static import org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation;
static import org_allbinary_game_canvas_GDGameGlobals;

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas : org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias GDGameStaticInitializerFactory = org_allbinary_game_init_GDGameStaticInitializerFactory.GDGameStaticInitializerFactory;
    alias GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = org_allbinary_game_level_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
    alias AccelerometerSensorFactory = org_allbinary_input_accelerometer_AccelerometerSensorFactory.AccelerometerSensorFactory;
    alias AllBinaryOrientationSensor = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor;
    alias GyroSensorFactory = org_allbinary_input_gyro_GyroSensorFactory.GyroSensorFactory;
    alias GDGameSoundsFactory = org_allbinary_media_audio_GDGameSoundsFactory.GDGameSoundsFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = org_allbinary_ai_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias IntermissionFactory = org_allbinary_game_IntermissionFactory.IntermissionFactory;
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>    alias FullScreenUtil = org_allbinary_canvas_FullScreenUtil.FullScreenUtil;
</xsl:text></xsl:if>
<xsl:text>    alias DebugFactory = org_allbinary_debug_DebugFactory.DebugFactory;
    alias NoDebug = org_allbinary_debug_NoDebug.NoDebug;
    alias GDGameCommandFactory = org_allbinary_game_GDGameCommandFactory.GDGameCommandFactory;
    alias GameSpeed = org_allbinary_game_configuration_GameSpeed.GameSpeed;
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeature = org_allbinary_game_configuration_feature_GameFeature.GameFeature;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias CombatGameCanvas = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias BaseMenuBehavior = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior;
    alias GamePerformanceInitUpdatePaintable = org_allbinary_game_displayable_canvas_GamePerformanceInitUpdatePaintable.GamePerformanceInitUpdatePaintable;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias DownKeyEventHandler = org_allbinary_game_input_event_DownKeyEventHandler.DownKeyEventHandler;
    alias UpKeyEventHandler = org_allbinary_game_input_event_UpKeyEventHandler.UpKeyEventHandler;
    alias OptimizedGameInputLayerProcessorForCollidableLayer = org_allbinary_game_input_OptimizedGameInputLayerProcessorForCollidableLayer.OptimizedGameInputLayerProcessorForCollidableLayer;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GroupLayerManagerListener = org_allbinary_game_layer_identification_GroupLayerManagerListener.GroupLayerManagerListener;
    alias BaseGDNodeStats = org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats;
    alias GDNodeStatsFactory = org_allbinary_game_layout_GDNodeStatsFactory.GDNodeStatsFactory;
    alias GDResources = org_allbinary_game_gd_resource_GDResources.GDResources;
    alias NoHighScoresFactory = org_allbinary_game_score_NoHighScoresFactory.NoHighScoresFactory;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias OptimizedTickableLayerProcessor = org_allbinary_game_tick_OptimizedTickableLayerProcessor.OptimizedTickableLayerProcessor;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias SmallBasicColorCacheFactory = org_allbinary_graphics_color_SmallBasicColorCacheFactory.SmallBasicColorCacheFactory;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias MusicManagerFactory = org_allbinary_media_audio_music_MusicManagerFactory.MusicManagerFactory;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias CurrentDisplayableFactory = org_allbinary_graphics_opengles_CurrentDisplayableFactory.CurrentDisplayableFactory;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    alias NullInitUpdatePaintable = org_allbinary_graphics_paint_NullInitUpdatePaintable.NullInitUpdatePaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias LayerManagerEventHandler = org_allbinary_layer_event_LayerManagerEventHandler.LayerManagerEventHandler;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias AllBinaryVibration = org_allbinary_media_AllBinaryVibration.AllBinaryVibration;
    alias AllBinaryMediaManager = org_allbinary_media_audio_AllBinaryMediaManager.AllBinaryMediaManager;
    alias GameProcessor = org_allbinary_game_displayable_canvas_GameProcessor.GameProcessor;
    alias InitGameProcessor = org_allbinary_game_displayable_canvas_InitGameProcessor.InitGameProcessor;
    alias GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory = org_allbinary_media_audio_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory;
    alias PlayerQueue = org_allbinary_media_audio_PlayerQueue.PlayerQueue;
    alias PrimaryPlayerQueueFactory = org_allbinary_media_audio_PrimaryPlayerQueueFactory.PrimaryPlayerQueueFactory;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias MusicManager = org_allbinary_media_audio_music_MusicManager.MusicManager;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias GDGameInputProcessor = org_allbinary_game_canvas_GDGameInputProcessor.GDGameInputProcessor;
    alias GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation = org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation;
    alias GDGameGlobals = org_allbinary_game_canvas_GDGameGlobals.GDGameGlobals;
    private BasicColorUtil basicColorUtil;
    private SmallBasicColorCacheFactory smallBasicColorCacheFactory;
    private ImageCache imageCache;
    private string GD_LAYOUT_COLOR = "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color";
    private int WAIT;
    private int portion = 4;
    private GDResources gdResources;
    private BaseGDNodeStats gdNodeStatsFactory;
    private StringMaker stringBuilder;
    private SpecialAnimation specialAnimation;
    private PaintableInterface tileLayerPaintable;
    private GDGameInputProcessor gdGameInputProcessor;
    private DownKeyEventHandler downKeyEventHandler;
    private UpKeyEventHandler upKeyEventHandler;
    private SmallIntegerSingletonFactory smallIntegerSingletonFactory;
    private MusicManager musicManager;
    private AbeClientInformationInterface abeClientInformation;
    private InitGameProcessor initGameProcessor;
    private InitUpdatePaintable gamePerformanceInitUpdatePaintable;
    private AllBinaryOrientationSensor gyroOrientationSensor;
    private AllBinaryOrientationSensor accelerometerOrientationSensor;
    private TimeDelayHelper playerTimeDelayHelper;
    private PlayerQueue primaryPlayerQueue;
    private PlayerQueue secondaryPlayerQueue;
    private Features features;
    private GameFeature soundGameFeature;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
{
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.WAIT = GameSpeed.getInstance().getDelay();
    this.gdResources = GDResources.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.stringBuilder = new StringMaker();
    this.specialAnimation = SpecialAnimation.getInstance();
    this.tileLayerPaintable = NullPaintable.getInstance();
    this.gdGameInputProcessor = new GDGameInputProcessor();
    this.downKeyEventHandler = DownKeyEventHandler.getInstance();
    this.upKeyEventHandler = UpKeyEventHandler.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.initGameProcessor = new InitGameProcessor(this);
    this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();
    this.gyroOrientationSensor = GyroSensorFactory.getInstance();
    this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    this.playerTimeDelayHelper = new TimeDelayHelper(2000);
    this.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
    this.features = Features.getInstance();
    this.soundGameFeature = GameFeatureFactory.getInstance().SOUND;
}
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "getInGameMenuBehavior") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "getInGameMenuBehavior").length &gt; 0) alias getInGameMenuBehavior = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.getInGameMenuBehavior;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "setProcessGameProcessorInit") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "setProcessGameProcessorInit").length &gt; 0) alias setProcessGameProcessorInit = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.setProcessGameProcessorInit;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "open") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "open").length &gt; 0) alias open = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.open;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "close") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "close").length &gt; 0) alias close = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.close;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "initSpecialPaint") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "initSpecialPaint").length &gt; 0) alias initSpecialPaint = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.initSpecialPaint;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "mediaInit") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "mediaInit").length &gt; 0) alias mediaInit = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.mediaInit;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "updateTouch") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "updateTouch").length &gt; 0) alias updateTouch = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.updateTouch;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "initConfigurable") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "initConfigurable").length &gt; 0) alias initConfigurable = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.initConfigurable;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "threadInit") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "threadInit").length &gt; 0) alias threadInit = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.threadInit;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "buildGame") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "buildGame").length &gt; 0) alias buildGame = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.buildGame;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "setGameState") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "setGameState").length &gt; 0) alias setGameState = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.setGameState;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "draw") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "draw").length &gt; 0) alias draw = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.draw;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "processGame") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "processGame").length &gt; 0) alias processGame = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.processGame;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "processPlayingGame") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "processPlayingGame").length &gt; 0) alias processPlayingGame = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.processPlayingGame;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "nextSong") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "nextSong").length &gt; 0) alias nextSong = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.nextSong;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "endGameThread") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "endGameThread").length &gt; 0) alias endGameThread = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.endGameThread;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "addCommands") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "addCommands").length &gt; 0) alias addCommands = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.addCommands;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "handleRawKey") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "handleRawKey").length &gt; 0) alias handleRawKey = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.handleRawKey;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "addKeyInputListener") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "addKeyInputListener").length &gt; 0) alias addKeyInputListener = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.addKeyInputListener;
</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "removeAllGameKeyInputListenersOnBuild") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "removeAllGameKeyInputListenersOnBuild").length &gt; 0) alias removeAllGameKeyInputListenersOnBuild = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.removeAllGameKeyInputListenersOnBuild;
</xsl:text></xsl:if>
<xsl:text>    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "removeKeyInputListener") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "removeKeyInputListener").length &gt; 0) alias removeKeyInputListener = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.removeKeyInputListener;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "setRunning") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "setRunning").length &gt; 0) alias setRunning = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.setRunning;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "end2") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "end2").length &gt; 0) alias end2 = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.end2;
    static if (__traits(hasMember, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "end") &amp;&amp; __traits(getOverloads, org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas, "end").length &gt; 0) alias end = org_allbinary_game_combat_canvas_CombatGameCanvas.CombatGameCanvas.end;
    

    this(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory(), false);
        this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas();
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>        this.imageCache.initProgress();
        string[] resourceStringArray = this.gdResources.resourceStringArray;
        this.gdResources.currentLayoutRequiredTotal = cast(int) resourceStringArray.length;
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>        this.gdResources.currentLayoutRequiredTotal = 0;
</xsl:text></xsl:if>
<xsl:text>        this.abeClientInformation = abeClientInformation;
        this.musicManager = MusicManagerFactory.createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().soundList);
        this.cleanupGame();
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());
        BasicColor backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, </xsl:text><xsl:choose>
    <xsl:when test="events/events/events/actions[type/value = 'SceneBackground']">
        <xsl:for-each select="(events/events/events/actions[type/value = 'SceneBackground'])[1]/parameters">
            <xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/>
        </xsl:for-each>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="concat(r, ', ', v, ', ', b)"/></xsl:otherwise>
</xsl:choose><xsl:text>));
        BasicColor foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 255 - cast(int) (backgroundBasicColor.red), 255 - cast(int) (backgroundBasicColor.green), 255 - cast(int) (backgroundBasicColor.blue)));
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }
    

    override BaseMenuBehavior getInGameMenuBehavior()
    {
        return BaseMenuBehavior.getInstance();
    }
    

    override void setProcessGameProcessorInit()
    {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(new GameProcessor(this));
            if (this.getMainStateProcessor() is this.initGameProcessor) {
                if (this.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor);
        }
    }
    

    void setPlayingGameState()
    {
        this.setWait(this.WAIT);
        this.setGameSpecificPaintableP(new class Paintable
        {
            private SpecialAnimation jlazy_specialAnimation;
            @property SpecialAnimation specialAnimation() { if (jlazy_specialAnimation is null) { jlazy_specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance(); } return jlazy_specialAnimation; }

            override void paint(Graphics graphics)
            {
                this.specialAnimation.paintXY(graphics, 0, 0);
            }

            override void paintThreed(Graphics graphics)
            {
                this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0);
            }
        });
    }
    

    override void open()
    {
        super.open();
        this.specialAnimation.open();
    }
    

    override void close()
    {
        super.close();
        this.specialAnimation.close();
    }
    

    override void initSpecialPaint()
    {
        super.initSpecialPaint();
        GameNotificationEventHandler.getInstance().enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
    }
    

    override void mediaInit()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init_(GDGameSoundsFactory.getInstance());
    }
    

    override void updateTouch()
    {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
    }
    

    override void initConfigurable(AbeClientInformationInterface abeClientInformation)
    {
        try {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
                AllBinaryVibration.init_();
                super.initConfigurablePortion(this.portion);
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }
    

    override void threadInit()
    {
        try {
            int portion = 60;
            super.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, "Main Processors");
                this.setWait(this.WAIT);
                this.loadState();
                BasicArrayList list = new BasicArrayListD();
                Features features = Features.getInstance();
                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, "Initializing Game");
            }
            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput());
            this.buildGame(false);
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener());
</xsl:text></xsl:if>
<xsl:text>        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }
    

    void buildGame(bool isProgress)
    {
        this.specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance(this, this.gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        int portion = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Building Game Level");
        AllBinaryGameLayerManager layerManager = this.getLayerManager();
        new GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(layerManager).build();
        progressCanvas.addNormalPortion(this.portion, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build");
        if (this.gameLayerManager.getGameInfo().getGameType() !is GameTypeFactory.getInstance().BOT) {
        }
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    override void setGameState(GameState gameState)
    {
        super.setGameState(gameState);
        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() is intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() is intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() is intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }
    

    override void draw(Graphics graphics)
    {
        this.clear(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.tileLayerPaintable.paint(graphics);
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        this.getTouchPaintableP().paint(graphics);
    }
    

    override void processGame()
    {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }
    

    override void processPlayingGame()
    {
        this.gdNodeStatsFactory.reset();
        this.musicManager.process();
        this.gdGameInputProcessor.process(this.gameLayerManager, this.specialAnimation);
        super.processPlayingGame();
        this.specialAnimation.process();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
    }
    

    override void nextSong(Sound nextSongSound, int leftVolume, int rightVolume)
    {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }
    

    override void endGameThread()
    {
        super.endGameThread();
        this.musicManager.stop();
    }
    

    override void addCommands()
    {
        GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
</xsl:text>
<xsl:for-each select="../layouts[contains(name, 'in_game_options')]"><xsl:text>        this.addCommand(gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT);
</xsl:text></xsl:for-each>
<xsl:text>    }
    

    override void handleRawKey(int keyCode, int deviceId, bool repeated)
    {
    }
    

    override void addKeyInputListener(PlayerGameInput playerGameInput)
    {
        super.addKeyInputListener(playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }
    

</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    override void removeAllGameKeyInputListenersOnBuild()
    {
    }
</xsl:text></xsl:if>
<xsl:text>    

    override void removeKeyInputListener(PlayerGameInput playerGameInput)
    {
        super.removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }
    

    override void setRunning(bool running)
    {
        super.setRunning(running);
        try {
            Features features = Features.getInstance();
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, SET_RUNNING, e);
        }
    }
    

    override void end2()
    {
    }
    

    override void end()
    {
        try {
            super.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            GDGameGlobals.getInstance().reset();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
        }
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
