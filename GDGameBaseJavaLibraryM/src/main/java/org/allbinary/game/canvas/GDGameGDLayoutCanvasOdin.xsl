<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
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
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.CommandListener
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.init.GDGameStaticInitializerFactory
// jimport org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
// jimport org.allbinary.input.accelerometer.AccelerometerSensorFactory
// jimport org.allbinary.input.gyro.AllBinaryOrientationSensor
// jimport org.allbinary.input.gyro.GyroSensorFactory
// jimport org.allbinary.media.audio.GDGameSoundsFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.GameInfo
// jimport org.allbinary.game.GameTypeFactory
// jimport org.allbinary.game.IntermissionFactory
// jimport org.allbinary.canvas.FullScreenUtil
// jimport org.allbinary.debug.DebugFactory
// jimport org.allbinary.debug.NoDebug
// jimport org.allbinary.game.GDGameCommandFactory
// jimport org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
// jimport org.allbinary.game.configuration.GameSpeed
// jimport org.allbinary.game.configuration.event.ChangedGameFeatureListener
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GameFeature
// jimport org.allbinary.game.configuration.feature.GameFeatureFactory
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.game.combat.canvas.CombatGameCanvas
// jimport org.allbinary.game.commands.GameCommandsFactory
// jimport org.allbinary.game.displayable.canvas.BaseMenuBehavior
// jimport org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
// jimport org.allbinary.game.displayable.canvas.StartIntermissionPaintable
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.game.input.PlayerGameInput
// jimport org.allbinary.game.input.event.DownKeyEventHandler
// jimport org.allbinary.game.input.event.UpKeyEventHandler
// jimport org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.PaintableLayerComposite
// jimport org.allbinary.game.layer.PlayerGameInputGameLayer
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.layout.BaseGDNodeStats
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.map.GDGeographicMap
// jimport org.allbinary.game.gd.resource.GDResources
// jimport org.allbinary.game.gd.resource.GDLazyResources
// jimport org.allbinary.game.score.BasicHighScoresFactory
// jimport org.allbinary.game.score.NoHighScoresFactory
// jimport org.allbinary.game.state.GameState
// jimport org.allbinary.game.tick.OptimizedTickableLayerProcessor
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.command.MyCommandsFactory
// jimport org.allbinary.media.audio.music.MusicManagerFactory
// jimport org.allbinary.game.layer.hud.event.GameNotificationEventHandler
// jimport org.allbinary.graphics.opengles.CurrentDisplayableFactory
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.graphics.paint.NullPaintable
// jimport org.allbinary.graphics.paint.InitUpdatePaintable
// jimport org.allbinary.graphics.paint.NullInitUpdatePaintable
// jimport org.allbinary.graphics.paint.Paintable
// jimport org.allbinary.graphics.paint.PaintableInterface
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.layer.event.LayerManagerEventHandler
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.media.AllBinaryVibration
// jimport org.allbinary.media.audio.AllBinaryMediaManager
// jimport org.allbinary.game.displayable.canvas.GameProcessor
// jimport org.allbinary.game.displayable.canvas.InitGameProcessor
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
// jimport org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
// jimport org.allbinary.media.audio.PlayerQueue
// jimport org.allbinary.media.audio.PrimaryPlayerQueueFactory
// jimport org.allbinary.media.audio.SecondaryPlayerQueueFactory
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.media.audio.music.MusicManager
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

// jclass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas extends CombatGameCanvas
// jfield GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas basicColorUtil smallBasicColorCacheFactory imageCache GD_LAYOUT_COLOR WAIT portion gdResources gdNodeStatsFactory stringBuilder specialAnimation tileLayerPaintable gdGameInputProcessor downKeyEventHandler upKeyEventHandler smallIntegerSingletonFactory musicManager abeClientInformation initGameProcessor gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__sinit: i64 = 0;
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__clinit :: proc() -&gt; i64 {
    if GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__sinit != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__sinit = 1;
    CombatGameCanvas__clinit();
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__initFields :: proc(this: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_imageCache(this, ImageCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_GD_LAYOUT_COLOR(this, jr_str("GDLayout1Color"));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_WAIT(this, jm_getDelay_0(GameSpeed__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_portion(this, 4);
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gdResources(this, GDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_stringBuilder(this, StringMaker__new_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_specialAnimation(this, SpecialAnimation__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_tileLayerPaintable(this, NullPaintable__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gdGameInputProcessor(this, GDGameInputProcessor__new_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_downKeyEventHandler(this, DownKeyEventHandler__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_upKeyEventHandler(this, UpKeyEventHandler__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_initGameProcessor(this, InitGameProcessor__new_1(this));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gamePerformanceInitUpdatePaintable(this, GamePerformanceInitUpdatePaintable__new_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gyroOrientationSensor(this, GyroSensorFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_accelerometerOrientationSensor(this, AccelerometerSensorFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_playerTimeDelayHelper(this, TimeDelayHelper__new_1(2000));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_primaryPlayerQueue(this, PrimaryPlayerQueueFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_secondaryPlayerQueue(this, SecondaryPlayerQueueFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_features(this, Features__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_soundGameFeature(this, jgetf_SOUND(GameFeatureFactory__s_getInstance_0()));
    if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__init_3 :: proc(this: i64, p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_commandListener: i64 = p_commandListener;
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
        CombatGameCanvas__init_5(this, l_commandListener, l_allBinaryGameLayerManager, NoHighScoresFactory__s_getInstance_0(), GDGameStaticInitializerFactory__new_0(), 0);
        if jexc != 0 { return 0; }
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__initFields(this);
        jsetf_currentLayoutRequiredTotal(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdResources(this), 0);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_abeClientInformation(this, l_abeClientInformation);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_musicManager(this, MusicManagerFactory__s_createMusicManager_1(jgetf_soundList(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory__s_getInstance_0())));
        if jexc != 0 { return 0; }
        jm_cleanupGame_0(this);
        if jexc != 0 { return 0; }
        jm_addListener_1(LayerManagerEventHandler__s_getInstance_0(), GroupLayerManagerListener__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_backgroundBasicColor: i64 = jm_getAndOrCreate_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_smallBasicColorCacheFactory(this), jm_getARGB_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_basicColorUtil(this), 255, 99, 99, 99));
        if jexc != 0 { return 0; }
        l_foregroundBasicColor: i64 = jm_getAndOrCreate_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_smallBasicColorCacheFactory(this), jm_getARGB_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_basicColorUtil(this), 255, ji(255 - jgetf_red(l_backgroundBasicColor)), ji(255 - jgetf_green(l_backgroundBasicColor)), ji(255 - jgetf_blue(l_backgroundBasicColor))));
        if jexc != 0 { return 0; }
        jm_setBackgroundBasicColor_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_backgroundBasicColor);
        if jexc != 0 { return 0; }
        jm_setForegroundBasicColor_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_foregroundBasicColor);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__new_3 :: proc(p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__clinit();
    this := jnew(jcid_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, jsize_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__init_3(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager);
    if jexc != 0 { return 0; }
    return this;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_getInGameMenuBehavior_0 :: proc(this: i64) -&gt; i64 {
        { return BaseMenuBehavior__s_getInstance_0(); }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_setProcessGameProcessorInit_0 :: proc(this: i64) -&gt; i64 {
        if jt(jm_isInGame_0(ProgressCanvasFactory__s_getInstance_0())) {
            jm_setProcessGameProcessor_1(this, GameProcessor__new_1(this));
            if jexc != 0 { return 0; }
            if jt(jb(jm_getMainStateProcessor_0(this) == GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_initGameProcessor(this))) {
                if jt(jb(jm_getGameState_0(this) == jgetf_PLAYING_GAME_STATE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameStateFactory(this)))) {
                    jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
                    if jexc != 0 { return 0; }
                }
            }
        } else {
            jm_setProcessGameProcessor_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_initGameProcessor(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_setPlayingGameState_0 :: proc(this: i64) -&gt; i64 {
        jm_setWait_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_WAIT(this));
        if jexc != 0 { return 0; }
        jm_setGameSpecificPaintableP_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__new_1(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_open_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_open_0(this);
        if jexc != 0 { return 0; }
        jm_open_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_close_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_close_0(this);
        if jexc != 0 { return 0; }
        jm_close_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_initSpecialPaint_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_initSpecialPaint_0(this);
        if jexc != 0 { return 0; }
        jsetf_enabled(GameNotificationEventHandler__s_getInstance_0(), 0);
        if jexc != 0 { return 0; }
        jm_setStartIntermissionPaintable_1(this, NullInitUpdatePaintable__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_mediaInit_0 :: proc(this: i64) -&gt; i64 {
        jm_putF_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_START(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jr_str("mediaInit"));
        if jexc != 0 { return 0; }
        AllBinaryMediaManager__s_init_1(GDGameSoundsFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_updateTouch_0 :: proc(this: i64) -&gt; i64 {
        l_gameInfo: i64 = jm_getGameInfo_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_initConfigurable_1 :: proc(this: i64, p_abeClientInformation: i64) -&gt; i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
        for {
            l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
            if jexc != 0 { break; }
            if jt(jm_isChanged_0(ChangedGameFeatureListener__s_getInstance_0())) {
                CombatGameCanvas__m_initConfigurable_1(this, l_abeClientInformation);
                if jexc != 0 { break; }
                AllBinaryVibration__s_init_0();
                if jexc != 0 { break; }
                CombatGameCanvas__m_initConfigurablePortion_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this));
                if jexc != 0 { break; }
                jm_setChanged_1(ChangedGameFeatureListener__s_getInstance_0(), 0);
                if jexc != 0 { break; }
                if jt(jnot(jm_isRunning_0(this))) {
                    { return 0; }
                }
            } else {
                jm_addNormalPortion_2(l_progressCanvas, 4, jr_str("Skipping Configurable"));
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_EXCEPTION(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jr_str("initConfigurable"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_threadInit_0 :: proc(this: i64) -&gt; i64 {
        for {
            l_portion: i64 = 60;
            CombatGameCanvas__m_initApp_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_abeClientInformation(this));
            if jexc != 0 { break; }
            if jt(jnot(jm_isRunning_0(this))) {
                { return 0; }
            }
            if jt(jnot(jm_isInitialized_0(this))) {
                if jt(jnot(jm_isRunning_0(this))) {
                    { return 0; }
                }
                l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
                if jexc != 0 { break; }
                jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Main Processors"));
                if jexc != 0 { break; }
                jm_setWait_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_WAIT(this));
                if jexc != 0 { break; }
                jm_loadState_0(this);
                if jexc != 0 { break; }
                l_list: i64 = BasicArrayListD__new_0();
                if jexc != 0 { break; }
                l_features: i64 = Features__s_getInstance_0();
                if jexc != 0 { break; }
                l_gameFeatureFactory: i64 = GameFeatureFactory__s_getInstance_0();
                if jexc != 0 { break; }
                if jt(jm_isFeature_1(l_features, jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0());
                    if jexc != 0 { break; }
                }
                if jt(jm_isFeature_1(l_features, jgetf_GAME_INPUT_LAYER_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedGameInputLayerProcessorForCollidableLayer__new_0());
                    if jexc != 0 { break; }
                }
                if jt(jm_isFeature_1(l_features, jgetf_TICKABLE_LAYER_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedTickableLayerProcessor__new_0());
                    if jexc != 0 { break; }
                }
                jm_setLayerProcessorList_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_list);
                if jexc != 0 { break; }
                jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Initializing Game"));
                if jexc != 0 { break; }
            }
            jm_addPlayerGameInput_1(this, jm_getPlayerGameInput_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdGameInputProcessor(this)));
            if jexc != 0 { break; }
            jm_buildGame_1(this, 0);
            if jexc != 0 { break; }
            jm_initOnRun_2(FullScreenUtil__s_getInstance_0(), this, jm_getCustomCommandListener_0(this));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_EXCEPTION(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jr_str("_init"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_buildGame_1 :: proc(this: i64, p_isProgress: i64) -&gt; i64 {
    l_isProgress: i64 = p_isProgress;
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_specialAnimation(this, GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation__s_getInstance_2(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this)));
        if jexc != 0 { return 0; }
        jm_setPlayingGameState_0(this);
        if jexc != 0 { return 0; }
        jm_loadResources_1(this, jm_getCurrentLevel_0(jm_getGameInfo_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this))));
        if jexc != 0 { return 0; }
        l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_portion: i64 = 30;
        if jt(jb(jt(l_isProgress) &amp;&amp; jt(jm_isMainCanvas_0(this)))) {
            jm_start_0(l_progressCanvas);
            if jexc != 0 { return 0; }
            jm_commandAction_2(jm_getCustomCommandListener_0(this), jgetf_SET_DISPLAYABLE(MyCommandsFactory__s_getInstance_0()), l_progressCanvas);
            if jexc != 0 { return 0; }
            l_portion = 4;
        }
        jm_clear_0(PrimaryPlayerQueueFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_clear_0(SecondaryPlayerQueueFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        if jt(jnot(jm_isRunning_0(this))) {
            { return 0; }
        }
        jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Building Game Level"));
        if jexc != 0 { return 0; }
        l_layerManager: i64 = jm_getLayerManager_0(this);
        if jexc != 0 { return 0; }
        jm_build_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__new_1(l_layerManager));
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Set Background"));
        if jexc != 0 { return 0; }
        if jt(jnot(jm_isRunning_0(this))) {
            { return 0; }
        }
        jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Ending Custom Build"));
        if jexc != 0 { return 0; }
        if jt(jb(jm_getGameType_0(jm_getGameInfo_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this))) != jgetf_BOT(GameTypeFactory__s_getInstance_0()))) {
        }
        CombatGameCanvas__m_buildGame_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this));
        if jexc != 0 { return 0; }
        jm_setEnabled_1(jm_getStartIntermissionInterface_0(this), 1);
        if jexc != 0 { return 0; }
        jm_setEnabled_1(jm_getEndLevelIntermissionInterface_0(this), 0);
        if jexc != 0 { return 0; }
        jm_setGameState_1(this, jgetf_PLAYING_GAME_STATE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameStateFactory(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_setGameState_1 :: proc(this: i64, p_gameState: i64) -&gt; i64 {
    l_gameState: i64 = p_gameState;
        CombatGameCanvas__m_setGameState_1(this, l_gameState);
        if jexc != 0 { return 0; }
        l_intermissionFactory: i64 = IntermissionFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jm_getGameState_0(this) == jgetf_PLAYING_GAME_STATE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameStateFactory(this)))) {
            jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
            if jexc != 0 { return 0; }
        } else if jt(jb(jt(jb(jt(jb(jm_getGameState_0(this) == jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))) || jt(jb(jm_getGameState_0(this) == jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))))) || jt(jb(jm_getGameState_0(this) == jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))))) {
        } else {
            jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_draw_1 :: proc(this: i64, p_graphics: i64) -&gt; i64 {
    l_graphics: i64 = p_graphics;
        jm_clear_1(this, l_graphics);
        if jexc != 0 { return 0; }
        jm_setBasicColorP_2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_basicSetColorUtil(this), l_graphics, jm_getForegroundBasicColor_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this)));
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_tileLayerPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_graphics, 0, 0);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_nonBotPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameSpecificPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_touchPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_saveFrame_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_screenCapture(this));
        if jexc != 0 { return 0; }
        jm_paint_1(jm_getTouchPaintableP_0(this), l_graphics);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_processGame_0 :: proc(this: i64) -&gt; i64 {
        if jt(jm_isTimeTNT_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_playerTimeDelayHelper(this))) {
            if jt(jm_isFeature_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_features(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_soundGameFeature(this))) {
            }
        }
        CombatGameCanvas__m_processGame_0(this);
        if jexc != 0 { return 0; }
        jm_update_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gamePerformanceInitUpdatePaintable(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_processPlayingGame_0 :: proc(this: i64) -&gt; i64 {
        jm_reset_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdNodeStatsFactory(this));
        if jexc != 0 { return 0; }
        jm_process_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_musicManager(this));
        if jexc != 0 { return 0; }
        jm_process_2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdGameInputProcessor(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
        CombatGameCanvas__m_processPlayingGame_0(this);
        if jexc != 0 { return 0; }
        jm_process_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
        jm_log_2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdNodeStatsFactory(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_stringBuilder(this), this);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_nextSong_3 :: proc(this: i64, p_nextSongSound: i64, p_leftVolume: i64, p_rightVolume: i64) -&gt; i64 {
    l_nextSongSound: i64 = p_nextSongSound;
    l_leftVolume: i64 = p_leftVolume;
    l_rightVolume: i64 = p_rightVolume;
        jm_nextSong_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_musicManager(this), l_nextSongSound, l_leftVolume, l_rightVolume);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_endGameThread_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_endGameThread_0(this);
        if jexc != 0 { return 0; }
        jm_stop_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_musicManager(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_addCommands_0 :: proc(this: i64) -&gt; i64 {
        l_gdGameCommandFactory: i64 = GDGameCommandFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_gameCommandsFactory: i64 = GameCommandsFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_myCommandsFactory: i64 = MyCommandsFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(DebugFactory__s_getInstance_0() != NoDebug__s_getInstance_0())) {
            jm_addCommand_1(this, jgetf_START_TRACE(l_gameCommandsFactory));
            if jexc != 0 { return 0; }
        }
        jm_addCommand_1(this, jgetf_RESTART_COMMAND(l_gameCommandsFactory));
        if jexc != 0 { return 0; }
        jm_addCommand_1(this, jgetf_PAUSE_COMMAND(l_myCommandsFactory));
        if jexc != 0 { return 0; }
        jm_addCommand_1(this, jgetf_QUIT_COMMAND(l_gameCommandsFactory));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_handleRawKey_3 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64, p_repeated: i64) -&gt; i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    l_repeated: i64 = p_repeated;
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_addKeyInputListener_1 :: proc(this: i64, p_playerGameInput: i64) -&gt; i64 {
    l_playerGameInput: i64 = p_playerGameInput;
        CombatGameCanvas__m_addKeyInputListener_1(this, l_playerGameInput);
        if jexc != 0 { return 0; }
        jm_addListenerSingleThreaded_1(jm_getInstanceForPlayer_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_downKeyEventHandler(this), jm_getPlayerInputId_0(l_playerGameInput)), l_playerGameInput);
        if jexc != 0 { return 0; }
        jm_addListenerSingleThreaded_1(jm_getInstanceForPlayer_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_upKeyEventHandler(this), jm_getPlayerInputId_0(l_playerGameInput)), l_playerGameInput);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_removeAllGameKeyInputListenersOnBuild_0 :: proc(this: i64) -&gt; i64 {
</xsl:text></xsl:when><xsl:otherwise><xsl:text>    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_GD_LAYOUT_COLOR(this, jr_str("GDLayout2Color"));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_WAIT(this, jm_getDelay_0(GameSpeed__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_portion(this, 4);
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gdResources(this, GDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_stringBuilder(this, StringMaker__new_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_specialAnimation(this, SpecialAnimation__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_tileLayerPaintable(this, NullPaintable__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gdGameInputProcessor(this, GDGameInputProcessor__new_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_downKeyEventHandler(this, DownKeyEventHandler__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_upKeyEventHandler(this, UpKeyEventHandler__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_initGameProcessor(this, InitGameProcessor__new_1(this));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gamePerformanceInitUpdatePaintable(this, GamePerformanceInitUpdatePaintable__new_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_gyroOrientationSensor(this, GyroSensorFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_accelerometerOrientationSensor(this, AccelerometerSensorFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_playerTimeDelayHelper(this, TimeDelayHelper__new_1(2000));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_primaryPlayerQueue(this, PrimaryPlayerQueueFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_secondaryPlayerQueue(this, SecondaryPlayerQueueFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_features(this, Features__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_soundGameFeature(this, jgetf_SOUND(GameFeatureFactory__s_getInstance_0()));
    if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__init_3 :: proc(this: i64, p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_commandListener: i64 = p_commandListener;
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
        CombatGameCanvas__init_5(this, l_commandListener, l_allBinaryGameLayerManager, NoHighScoresFactory__s_getInstance_0(), GDGameStaticInitializerFactory__new_0(), 0);
        if jexc != 0 { return 0; }
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__initFields(this);
        jm_initProgress_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_imageCache(this));
        if jexc != 0 { return 0; }
        l_resourceStringArray: i64 = jgetf_resourceStringArray(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdResources(this));
        jsetf_currentLayoutRequiredTotal(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdResources(this), jr_alen(l_resourceStringArray));
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_abeClientInformation(this, l_abeClientInformation);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_musicManager(this, MusicManagerFactory__s_createMusicManager_1(jgetf_soundList(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory__s_getInstance_0())));
        if jexc != 0 { return 0; }
        jm_cleanupGame_0(this);
        if jexc != 0 { return 0; }
        jm_addListener_1(LayerManagerEventHandler__s_getInstance_0(), GroupLayerManagerListener__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_backgroundBasicColor: i64 = jm_getAndOrCreate_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_smallBasicColorCacheFactory(this), jm_getARGB_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_basicColorUtil(this), 255, 209, 209, 209));
        if jexc != 0 { return 0; }
        l_foregroundBasicColor: i64 = jm_getAndOrCreate_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_smallBasicColorCacheFactory(this), jm_getARGB_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_basicColorUtil(this), 255, ji(255 - jgetf_red(l_backgroundBasicColor)), ji(255 - jgetf_green(l_backgroundBasicColor)), ji(255 - jgetf_blue(l_backgroundBasicColor))));
        if jexc != 0 { return 0; }
        jm_setBackgroundBasicColor_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_backgroundBasicColor);
        if jexc != 0 { return 0; }
        jm_setForegroundBasicColor_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_foregroundBasicColor);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__new_3 :: proc(p_abeClientInformation: i64, p_commandListener: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__clinit();
    this := jnew(jcid_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, jsize_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__init_3(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager);
    if jexc != 0 { return 0; }
    return this;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_getInGameMenuBehavior_0 :: proc(this: i64) -&gt; i64 {
        { return BaseMenuBehavior__s_getInstance_0(); }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_setProcessGameProcessorInit_0 :: proc(this: i64) -&gt; i64 {
        if jt(jm_isInGame_0(ProgressCanvasFactory__s_getInstance_0())) {
            jm_setProcessGameProcessor_1(this, GameProcessor__new_1(this));
            if jexc != 0 { return 0; }
            if jt(jb(jm_getMainStateProcessor_0(this) == GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_initGameProcessor(this))) {
                if jt(jb(jm_getGameState_0(this) == jgetf_PLAYING_GAME_STATE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameStateFactory(this)))) {
                    jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
                    if jexc != 0 { return 0; }
                }
            }
        } else {
            jm_setProcessGameProcessor_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_initGameProcessor(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_setPlayingGameState_0 :: proc(this: i64) -&gt; i64 {
        jm_setWait_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_WAIT(this));
        if jexc != 0 { return 0; }
        jm_setGameSpecificPaintableP_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__new_1(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_open_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_open_0(this);
        if jexc != 0 { return 0; }
        jm_open_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_close_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_close_0(this);
        if jexc != 0 { return 0; }
        jm_close_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_initSpecialPaint_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_initSpecialPaint_0(this);
        if jexc != 0 { return 0; }
        jsetf_enabled(GameNotificationEventHandler__s_getInstance_0(), 0);
        if jexc != 0 { return 0; }
        jm_setStartIntermissionPaintable_1(this, NullInitUpdatePaintable__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_mediaInit_0 :: proc(this: i64) -&gt; i64 {
        jm_putF_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_START(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jr_str("mediaInit"));
        if jexc != 0 { return 0; }
        AllBinaryMediaManager__s_init_1(GDGameSoundsFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_updateTouch_0 :: proc(this: i64) -&gt; i64 {
        l_gameInfo: i64 = jm_getGameInfo_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_initConfigurable_1 :: proc(this: i64, p_abeClientInformation: i64) -&gt; i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
        for {
            l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
            if jexc != 0 { break; }
            if jt(jm_isChanged_0(ChangedGameFeatureListener__s_getInstance_0())) {
                CombatGameCanvas__m_initConfigurable_1(this, l_abeClientInformation);
                if jexc != 0 { break; }
                AllBinaryVibration__s_init_0();
                if jexc != 0 { break; }
                CombatGameCanvas__m_initConfigurablePortion_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this));
                if jexc != 0 { break; }
                jm_setChanged_1(ChangedGameFeatureListener__s_getInstance_0(), 0);
                if jexc != 0 { break; }
                if jt(jnot(jm_isRunning_0(this))) {
                    { return 0; }
                }
            } else {
                jm_addNormalPortion_2(l_progressCanvas, 4, jr_str("Skipping Configurable"));
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_EXCEPTION(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jr_str("initConfigurable"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_threadInit_0 :: proc(this: i64) -&gt; i64 {
        for {
            l_portion: i64 = 60;
            CombatGameCanvas__m_initApp_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_abeClientInformation(this));
            if jexc != 0 { break; }
            if jt(jnot(jm_isRunning_0(this))) {
                { return 0; }
            }
            if jt(jnot(jm_isInitialized_0(this))) {
                if jt(jnot(jm_isRunning_0(this))) {
                    { return 0; }
                }
                l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
                if jexc != 0 { break; }
                jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Main Processors"));
                if jexc != 0 { break; }
                jm_setWait_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_WAIT(this));
                if jexc != 0 { break; }
                jm_loadState_0(this);
                if jexc != 0 { break; }
                l_list: i64 = BasicArrayListD__new_0();
                if jexc != 0 { break; }
                l_features: i64 = Features__s_getInstance_0();
                if jexc != 0 { break; }
                l_gameFeatureFactory: i64 = GameFeatureFactory__s_getInstance_0();
                if jexc != 0 { break; }
                if jt(jm_isFeature_1(l_features, jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0());
                    if jexc != 0 { break; }
                }
                if jt(jm_isFeature_1(l_features, jgetf_GAME_INPUT_LAYER_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedGameInputLayerProcessorForCollidableLayer__new_0());
                    if jexc != 0 { break; }
                }
                if jt(jm_isFeature_1(l_features, jgetf_TICKABLE_LAYER_PROCESSOR(l_gameFeatureFactory))) {
                    jm_add_1(l_list, OptimizedTickableLayerProcessor__new_0());
                    if jexc != 0 { break; }
                }
                jm_setLayerProcessorList_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_list);
                if jexc != 0 { break; }
                jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Initializing Game"));
                if jexc != 0 { break; }
            }
            jm_addPlayerGameInput_1(this, jm_getPlayerGameInput_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdGameInputProcessor(this)));
            if jexc != 0 { break; }
            jm_buildGame_1(this, 0);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_EXCEPTION(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jr_str("_init"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_buildGame_1 :: proc(this: i64, p_isProgress: i64) -&gt; i64 {
    l_isProgress: i64 = p_isProgress;
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uset_specialAnimation(this, GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation__s_getInstance_2(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this)));
        if jexc != 0 { return 0; }
        jm_setPlayingGameState_0(this);
        if jexc != 0 { return 0; }
        jm_loadResources_1(this, jm_getCurrentLevel_0(jm_getGameInfo_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this))));
        if jexc != 0 { return 0; }
        l_progressCanvas: i64 = ProgressCanvasFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_portion: i64 = 30;
        if jt(jb(jt(l_isProgress) &amp;&amp; jt(jm_isMainCanvas_0(this)))) {
            jm_start_0(l_progressCanvas);
            if jexc != 0 { return 0; }
            jm_commandAction_2(jm_getCustomCommandListener_0(this), jgetf_SET_DISPLAYABLE(MyCommandsFactory__s_getInstance_0()), l_progressCanvas);
            if jexc != 0 { return 0; }
            l_portion = 4;
        }
        jm_clear_0(PrimaryPlayerQueueFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_clear_0(SecondaryPlayerQueueFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        if jt(jnot(jm_isRunning_0(this))) {
            { return 0; }
        }
        jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Building Game Level"));
        if jexc != 0 { return 0; }
        l_layerManager: i64 = jm_getLayerManager_0(this);
        if jexc != 0 { return 0; }
        jm_build_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__new_1(l_layerManager));
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Set Background"));
        if jexc != 0 { return 0; }
        if jt(jnot(jm_isRunning_0(this))) {
            { return 0; }
        }
        jm_addNormalPortion_2(l_progressCanvas, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this), jr_str("Ending Custom Build"));
        if jexc != 0 { return 0; }
        if jt(jb(jm_getGameType_0(jm_getGameInfo_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this))) != jgetf_BOT(GameTypeFactory__s_getInstance_0()))) {
        }
        CombatGameCanvas__m_buildGame_1(this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_portion(this));
        if jexc != 0 { return 0; }
        jm_setEnabled_1(jm_getStartIntermissionInterface_0(this), 1);
        if jexc != 0 { return 0; }
        jm_setEnabled_1(jm_getEndLevelIntermissionInterface_0(this), 0);
        if jexc != 0 { return 0; }
        jm_setGameState_1(this, jgetf_PLAYING_GAME_STATE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameStateFactory(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_setGameState_1 :: proc(this: i64, p_gameState: i64) -&gt; i64 {
    l_gameState: i64 = p_gameState;
        CombatGameCanvas__m_setGameState_1(this, l_gameState);
        if jexc != 0 { return 0; }
        l_intermissionFactory: i64 = IntermissionFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jm_getGameState_0(this) == jgetf_PLAYING_GAME_STATE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameStateFactory(this)))) {
            jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
            if jexc != 0 { return 0; }
        } else if jt(jb(jt(jb(jt(jb(jm_getGameState_0(this) == jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))) || jt(jb(jm_getGameState_0(this) == jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))))) || jt(jb(jm_getGameState_0(this) == jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE(l_intermissionFactory))))) {
        } else {
            jm_setMainStateProcessor_1(this, jm_getProcessGameProcessor_0(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_draw_1 :: proc(this: i64, p_graphics: i64) -&gt; i64 {
    l_graphics: i64 = p_graphics;
        jm_clear_1(this, l_graphics);
        if jexc != 0 { return 0; }
        jm_setBasicColorP_2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_basicSetColorUtil(this), l_graphics, jm_getForegroundBasicColor_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this)));
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_tileLayerPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), l_graphics, 0, 0);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_nonBotPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameSpecificPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_touchPaintable(this), l_graphics);
        if jexc != 0 { return 0; }
        jm_saveFrame_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_screenCapture(this));
        if jexc != 0 { return 0; }
        jm_paint_1(jm_getTouchPaintableP_0(this), l_graphics);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_processGame_0 :: proc(this: i64) -&gt; i64 {
        if jt(jm_isTimeTNT_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_playerTimeDelayHelper(this))) {
            if jt(jm_isFeature_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_features(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_soundGameFeature(this))) {
            }
        }
        CombatGameCanvas__m_processGame_0(this);
        if jexc != 0 { return 0; }
        jm_update_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gamePerformanceInitUpdatePaintable(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_processPlayingGame_0 :: proc(this: i64) -&gt; i64 {
        jm_reset_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdNodeStatsFactory(this));
        if jexc != 0 { return 0; }
        jm_process_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_musicManager(this));
        if jexc != 0 { return 0; }
        jm_process_2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdGameInputProcessor(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gameLayerManager(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
        CombatGameCanvas__m_processPlayingGame_0(this);
        if jexc != 0 { return 0; }
        jm_process_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
        if jexc != 0 { return 0; }
        jm_log_2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_gdNodeStatsFactory(this), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_stringBuilder(this), this);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_nextSong_3 :: proc(this: i64, p_nextSongSound: i64, p_leftVolume: i64, p_rightVolume: i64) -&gt; i64 {
    l_nextSongSound: i64 = p_nextSongSound;
    l_leftVolume: i64 = p_leftVolume;
    l_rightVolume: i64 = p_rightVolume;
        jm_nextSong_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_musicManager(this), l_nextSongSound, l_leftVolume, l_rightVolume);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_endGameThread_0 :: proc(this: i64) -&gt; i64 {
        CombatGameCanvas__m_endGameThread_0(this);
        if jexc != 0 { return 0; }
        jm_stop_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_musicManager(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_addCommands_0 :: proc(this: i64) -&gt; i64 {
        l_gdGameCommandFactory: i64 = GDGameCommandFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_gameCommandsFactory: i64 = GameCommandsFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_myCommandsFactory: i64 = MyCommandsFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(DebugFactory__s_getInstance_0() != NoDebug__s_getInstance_0())) {
            jm_addCommand_1(this, jgetf_START_TRACE(l_gameCommandsFactory));
            if jexc != 0 { return 0; }
        }
        jm_addCommand_1(this, jgetf_RESTART_COMMAND(l_gameCommandsFactory));
        if jexc != 0 { return 0; }
        jm_addCommand_1(this, jgetf_PAUSE_COMMAND(l_myCommandsFactory));
        if jexc != 0 { return 0; }
        jm_addCommand_1(this, jgetf_QUIT_COMMAND(l_gameCommandsFactory));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_handleRawKey_3 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64, p_repeated: i64) -&gt; i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    l_repeated: i64 = p_repeated;
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_addKeyInputListener_1 :: proc(this: i64, p_playerGameInput: i64) -&gt; i64 {
    l_playerGameInput: i64 = p_playerGameInput;
        CombatGameCanvas__m_addKeyInputListener_1(this, l_playerGameInput);
        if jexc != 0 { return 0; }
        jm_addListenerSingleThreaded_1(jm_getInstanceForPlayer_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_downKeyEventHandler(this), jm_getPlayerInputId_0(l_playerGameInput)), l_playerGameInput);
        if jexc != 0 { return 0; }
        jm_addListenerSingleThreaded_1(jm_getInstanceForPlayer_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_upKeyEventHandler(this), jm_getPlayerInputId_0(l_playerGameInput)), l_playerGameInput);
        if jexc != 0 { return 0; }
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_removeKeyInputListener_1 :: proc(this: i64, p_playerGameInput: i64) -&gt; i64 {
    l_playerGameInput: i64 = p_playerGameInput;
        CombatGameCanvas__m_removeKeyInputListener_1(this, l_playerGameInput);
        if jexc != 0 { return 0; }
        jm_removeListener_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_downKeyEventHandler(this), l_playerGameInput);
        if jexc != 0 { return 0; }
        jm_removeListener_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_upKeyEventHandler(this), l_playerGameInput);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_setRunning_1 :: proc(this: i64, p_running: i64) -&gt; i64 {
    l_running: i64 = p_running;
        CombatGameCanvas__m_setRunning_1(this, l_running);
        if jexc != 0 { return 0; }
        for {
            l_features: i64 = Features__s_getInstance_0();
            if jexc != 0 { break; }
            if jt(jb(jt((jb(jt(jm_isDefault_1(l_features, jgetf_OPENGL(OpenGLFeatureFactory__s_getInstance_0()))) || jt(J2MEUtil__s_isHTML_0())))) &amp;&amp; jt(jnot(l_running)))) {
                l_currentDisplayableFactory: i64 = CurrentDisplayableFactory__s_getInstance_0();
                if jexc != 0 { break; }
                jm_clearRunnable_0(l_currentDisplayableFactory);
                if jexc != 0 { break; }
                jm_end_0(this);
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_EXCEPTION(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_SET_RUNNING(this), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_end2_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__m_end_0 :: proc(this: i64) -&gt; i64 {
        for {
            CombatGameCanvas__m_end_0(this);
            if jexc != 0 { break; }
            jm_stop_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_musicManager(this));
            if jexc != 0 { break; }
            jm_cleanupManager_0(this);
            if jexc != 0 { break; }
            jm_reset_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_specialAnimation(this));
            if jexc != 0 { break; }
            jm_reset_0(GDGameGlobals__s_getInstance_0());
            if jexc != 0 { break; }
            jm_putF_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_END(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jgetf_END(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_logUtil(this), jgetf_EXCEPTION(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), this, jgetf_END(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

// jclass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1 extends Paintable
// jfield GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1 jouter specialAnimation
// jouter GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1 GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__clinit :: proc() -&gt; i64 { return 0; }
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__initFields :: proc(this: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__uset_specialAnimation(this, GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    this := jnew(jcid_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1, jsize_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1);
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__uset_jouter(this, p_jouter);
    Paintable__init_0(this);
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__m_paint_1 :: proc(this: i64, p_graphics: i64) -&gt; i64 {
    l_graphics: i64 = p_graphics;
                jm_paintXY_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__uget_specialAnimation(this), l_graphics, 0, 0);
                if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__m_paintThreed_1 :: proc(this: i64, p_graphics: i64) -&gt; i64 {
    l_graphics: i64 = p_graphics;
                jm_paintThreedXYZ_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1__uget_specialAnimation(this), l_graphics, 0, 0, 0);
                if jexc != 0 { return 0; }
    return 0;
}

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
