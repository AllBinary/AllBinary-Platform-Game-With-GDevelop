<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

defmodule GDGamePhase1Canvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CombatGameCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initConfigurable), do: AbeClientInformationInterface
  def jparam_type(:jm_setGameState), do: GameState
  def jparam_type(:jm_draw), do: Graphics
  def jparam_type(:jm_addKeyInputListener), do: PlayerGameInput
  def jparam_type(:jm_removeKeyInputListener), do: PlayerGameInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :imageCache, nil)
    JR.put(this, :GD_LAYOUT_COLOR, nil)
    JR.put(this, :WAIT, 0)
    JR.put(this, :portion, 0)
    JR.put(this, :gdResources, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :stringBuilder, nil)
    JR.put(this, :specialAnimation, nil)
    JR.put(this, :tileLayerPaintable, nil)
    JR.put(this, :gdGameInputProcessor, nil)
    JR.put(this, :downKeyEventHandler, nil)
    JR.put(this, :upKeyEventHandler, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :musicManager, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :initGameProcessor, nil)
    JR.put(this, :gamePerformanceInitUpdatePaintable, nil)
    JR.put(this, :gyroOrientationSensor, nil)
    JR.put(this, :accelerometerOrientationSensor, nil)
    JR.put(this, :playerTimeDelayHelper, nil)
    JR.put(this, :primaryPlayerQueue_pGDGamePhase1Canvas, nil)
    JR.put(this, :secondaryPlayerQueue_pGDGamePhase1Canvas, nil)
    JR.put(this, :features, nil)
    JR.put(this, :soundGameFeature, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :imageCache, ImageCacheFactory.jm_getInstance())
        JR.rput(this, :GD_LAYOUT_COLOR, "GDLayout1Color")
        JR.put(this, :WAIT, JR.call(GameSpeed.jm_getInstance(), :jm_getDelay, []))
        JR.put(this, :portion, 4)
        JR.rput(this, :gdResources, GDResources.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :stringBuilder, StringMaker.jnew())
        JR.rput(this, :specialAnimation, SpecialAnimation.jm_getInstance())
        JR.rput(this, :tileLayerPaintable, NullPaintable.jm_getInstance())
        JR.rput(this, :gdGameInputProcessor, GDGameInputProcessor.jnew())
        JR.rput(this, :downKeyEventHandler, DownKeyEventHandler.jm_getInstance())
        JR.rput(this, :upKeyEventHandler, UpKeyEventHandler.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        
        
        JR.rput(this, :initGameProcessor, InitGameProcessor.jnew(this))
        JR.rput(this, :gamePerformanceInitUpdatePaintable, GamePerformanceInitUpdatePaintable.jnew())
        JR.rput(this, :gyroOrientationSensor, GyroSensorFactory.jm_getInstance())
        JR.rput(this, :accelerometerOrientationSensor, AccelerometerSensorFactory.jm_getInstance())
        JR.rput(this, :playerTimeDelayHelper, TimeDelayHelper.jnew(2000))
        JR.rput(this, :primaryPlayerQueue_pGDGamePhase1Canvas, PrimaryPlayerQueueFactory.jm_getInstance())
        JR.rput(this, :secondaryPlayerQueue_pGDGamePhase1Canvas, SecondaryPlayerQueueFactory.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
        JR.rput(this, :soundGameFeature, JR.get(GameFeatureFactory.jm_getInstance(), :SOUND))
    nil
  end


  def jnew(p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager)
    this
  end

  def jinit(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CombatGameCanvas.jinit(this, p_commandListener, p_allBinaryGameLayerManager, NoHighScoresFactory.jm_getInstance(), GDGameStaticInitializerFactory.jnew(), false)
        GDGamePhase1Canvas.jinitfields(this)
        JR.put(JR.get(this, :gdResources), :currentLayoutRequiredTotal, 0)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :musicManager, MusicManagerFactory.jm_createMusicManager(JR.get(GD0GameMusicFactory.jm_getInstance(), :soundList)))
        JR.call(this, :jm_cleanupGame, [])
        JR.call(LayerManagerEventHandler.jm_getInstance(), :jm_addListener, [GroupLayerManagerListener.jm_getInstance()])
        l_backgroundBasicColor = JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 99, 99, 99])])
        l_foregroundBasicColor = JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, (255 - JR.get(l_backgroundBasicColor, :red)), (255 - JR.get(l_backgroundBasicColor, :green)), (255 - JR.get(l_backgroundBasicColor, :blue))])])
        JR.call(JR.get(this, :gameLayerManager), :jm_setBackgroundBasicColor, [l_backgroundBasicColor])
        JR.call(JR.get(this, :gameLayerManager), :jm_setForegroundBasicColor, [l_foregroundBasicColor])
    end)
  end


  def jm_getInGameMenuBehavior(this) do
    _ = this
    BaseMenuBehavior.jm_getInstance()
  end


  def jm_setProcessGameProcessorInit(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_isInGame, []) do
            JR.call(this, :jm_setProcessGameProcessor, [GameProcessor.jnew(this)])
            if (JR.call(this, :jm_getMainStateProcessor, []) == JR.get(this, :initGameProcessor)) do
                if (JR.call(this, :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
                    JR.call(this, :jm_setMainStateProcessor, [JR.call(this, :jm_getProcessGameProcessor, [])])
                end
            end
        else
            JR.call(this, :jm_setProcessGameProcessor, [JR.get(this, :initGameProcessor)])
        end
    end)
  end


  def jm_setPlayingGameState(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_setWait, [JR.get(this, :WAIT)])
        JR.call(this, :jm_setGameSpecificPaintableP, [GDGamePhase1Canvas_Anon_setPlayingGameState_1.jnew()])
    end)
  end


  def jm_open(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_open, [this])
        JR.call(JR.get(this, :specialAnimation), :jm_open, [])
    end)
  end


  def jm_close(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_close, [this])
        JR.call(JR.get(this, :specialAnimation), :jm_close, [])
    end)
  end


  def jm_initSpecialPaint(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_initSpecialPaint, [this])
        JR.rput(GameNotificationEventHandler.jm_getInstance(), :enabled, false)
        JR.call(this, :jm_setStartIntermissionPaintable, [NullInitUpdatePaintable.jm_getInstance()])
    end)
  end


  def jm_mediaInit(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "mediaInit"])
        AllBinaryMediaManager.jm_init(GDGameSoundsFactory.jm_getInstance())
    end)
  end


  def jm_updateTouch(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gameInfo = JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, [])
    end)
  end


  def jm_initConfigurable(this, p_abeClientInformation) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChanged, []) do
                JR.scall(CombatGameCanvas, :jm_initConfigurable, [this, p_abeClientInformation])
                AllBinaryVibration.jm_init()
                JR.scall(CombatGameCanvas, :jm_initConfigurablePortion, [this, JR.get(this, :portion)])
                JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_setChanged, [false])
                if !JR.call(this, :jm_isRunning, []) do
                    throw({:jreturn, nil})
                end
            else
                JR.call(l_progressCanvas, :jm_addNormalPortion, [4, "Skipping Configurable"])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "initConfigurable", JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_threadInit(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_portion = 60
            JR.scall(CombatGameCanvas, :jm_initApp, [this, JR.get(this, :abeClientInformation)])
            if !JR.call(this, :jm_isRunning, []) do
                throw({:jreturn, nil})
            end
            if !JR.call(this, :jm_isInitialized, []) do
                if !JR.call(this, :jm_isRunning, []) do
                    throw({:jreturn, nil})
                end
                l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
                JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Main Processors"])
                JR.call(this, :jm_setWait, [JR.get(this, :WAIT)])
                JR.call(this, :jm_loadState, [])
                l_list = BasicArrayListD.jnew()
                l_features = Features.jm_getInstance()
                l_gameFeatureFactory = GameFeatureFactory.jm_getInstance()
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :ARTIFICIAL_INTELLEGENCE_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew()])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                end
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :GAME_INPUT_LAYER_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedGameInputLayerProcessorForCollidableLayer.jnew()])
                end
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :TICKABLE_LAYER_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedTickableLayerProcessor.jnew()])
                end
                JR.call(JR.get(this, :gameLayerManager), :jm_setLayerProcessorList, [l_list])
                JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Initializing Game"])
            end
            JR.call(this, :jm_addPlayerGameInput, [JR.call(JR.get(this, :gdGameInputProcessor), :jm_getPlayerGameInput, [])])
            JR.call(this, :jm_buildGame, [false])
            JR.call(FullScreenUtil.jm_getInstance(), :jm_initOnRun, [this, JR.call(this, :jm_getCustomCommandListener, [])])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "_init", JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_buildGame(this, p_isProgress) when is_boolean(p_isProgress) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :specialAnimation, GD0SpecialAnimation.jm_getInstance(this, JR.get(this, :gameLayerManager)))
        JR.call(this, :jm_setPlayingGameState, [])
        JR.call(this, :jm_loadResources, [JR.call(JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, []), :jm_getCurrentLevel, [])])
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.lset(f, :portion, 30)
        if (p_isProgress &amp;&amp; JR.call(this, :jm_isMainCanvas, [])) do
            JR.call(l_progressCanvas, :jm_start, [])
            JR.call(JR.call(this, :jm_getCustomCommandListener, []), :jm_commandAction, [JR.get(MyCommandsFactory.jm_getInstance(), :SET_DISPLAYABLE), l_progressCanvas])
            JR.lset(f, :portion, 4)
        end
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_clear, [])
        JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_clear, [])
        if !JR.call(this, :jm_isRunning, []) do
            throw({:jreturn, nil})
        end
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Building Game Level"])
        l_layerManager = JR.call(this, :jm_getLayerManager, [])
        JR.call(GDGamePhase1LevelBuilder.jnew(l_layerManager), :jm_build, [])
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Set Background"])
        if !JR.call(this, :jm_isRunning, []) do
            throw({:jreturn, nil})
        end
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Ending Custom Build"])
        if (JR.call(JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, []), :jm_getGameType, []) != JR.get(GameTypeFactory.jm_getInstance(), :BOT)) do
            nil
        end
        JR.scall(CombatGameCanvas, :jm_buildGame, [this, JR.get(this, :portion)])
        JR.call(JR.call(this, :jm_getStartIntermissionInterface, []), :jm_setEnabled, [true])
        JR.call(JR.call(this, :jm_getEndLevelIntermissionInterface, []), :jm_setEnabled, [false])
        JR.call(this, :jm_setGameState, [JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)])
    end)
  end

  def jm_buildGame(this, a1), do: JR.scall(CombatGameCanvas, :jm_buildGame, [this, a1])


  def jm_setGameState(this, p_gameState) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_setGameState, [this, p_gameState])
        l_intermissionFactory = IntermissionFactory.jm_getInstance()
        if (JR.call(this, :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
            JR.call(this, :jm_setMainStateProcessor, [JR.call(this, :jm_getProcessGameProcessor, [])])
        else
            if (((JR.call(this, :jm_getGameState, []) == JR.get(l_intermissionFactory, :WAIT_LEVEL_INTERMISSION_GAME_STATE)) || (JR.call(this, :jm_getGameState, []) == JR.get(l_intermissionFactory, :SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) || (JR.call(this, :jm_getGameState, []) == JR.get(l_intermissionFactory, :SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) do
            nil
        else
            JR.call(this, :jm_setMainStateProcessor, [JR.call(this, :jm_getProcessGameProcessor, [])])
        end
        end
    end)
  end


  def jm_draw(this, p_graphics) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_clear, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(JR.get(this, :gameLayerManager), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :tileLayerPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :gameLayerManager), :jm_paint, [p_graphics, 0, 0])
        JR.call(JR.get(this, :nonBotPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :gameSpecificPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :touchPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :screenCapture), :jm_saveFrame, [])
        JR.call(JR.call(this, :jm_getTouchPaintableP, []), :jm_paint, [p_graphics])
    end)
  end


  def jm_processGame(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if JR.call(JR.get(this, :playerTimeDelayHelper), :jm_isTimeTNT, []) do
            if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(this, :soundGameFeature)]) do
                nil
            end
        end
        JR.scall(CombatGameCanvas, :jm_processGame, [this])
        JR.call(JR.get(this, :gamePerformanceInitUpdatePaintable), :jm_update, [])
    end)
  end


  def jm_processPlayingGame(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_reset, [])
        JR.call(JR.get(this, :musicManager), :jm_process, [])
        JR.call(JR.get(this, :gdGameInputProcessor), :jm_process, [JR.get(this, :gameLayerManager), JR.get(this, :specialAnimation)])
        JR.scall(CombatGameCanvas, :jm_processPlayingGame, [this])
        JR.call(JR.get(this, :specialAnimation), :jm_process, [])
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_log, [JR.get(this, :stringBuilder), this])
    end)
  end


  def jm_nextSong(this, p_nextSongSound, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :musicManager), :jm_nextSong, [p_nextSongSound, p_leftVolume, p_rightVolume])
    end)
  end

  def jm_nextSong(this, a1, a2, a3), do: JR.scall(CombatGameCanvas, :jm_nextSong, [this, a1, a2, a3])


  def jm_endGameThread(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_endGameThread, [this])
        JR.call(JR.get(this, :musicManager), :jm_stop, [])
    end)
  end


  def jm_addCommands(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdGameCommandFactory = GDGameCommandFactory.jm_getInstance()
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        l_myCommandsFactory = MyCommandsFactory.jm_getInstance()
        if (DebugFactory.jm_getInstance() != NoDebug.jm_getInstance()) do
            JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :START_TRACE)])
        end
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :RESTART_COMMAND)])
        JR.call(this, :jm_addCommand, [JR.get(l_myCommandsFactory, :PAUSE_COMMAND)])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :QUIT_COMMAND)])
    end)
  end


  def jm_handleRawKey(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_handleRawKey(this, a1, a2, a3), do: JR.scall(CombatGameCanvas, :jm_handleRawKey, [this, a1, a2, a3])


  def jm_addKeyInputListener(this, p_playerGameInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_addKeyInputListener, [this, p_playerGameInput])
        JR.call(JR.call(JR.get(this, :downKeyEventHandler), :jm_getInstanceForPlayer, [JR.call(p_playerGameInput, :jm_getPlayerInputId, [])]), :jm_addListenerSingleThreaded, [p_playerGameInput])
        JR.call(JR.call(JR.get(this, :upKeyEventHandler), :jm_getInstanceForPlayer, [JR.call(p_playerGameInput, :jm_getPlayerInputId, [])]), :jm_addListenerSingleThreaded, [p_playerGameInput])
    end)
  end


  def jm_removeAllGameKeyInputListenersOnBuild(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_removeKeyInputListener(this, p_playerGameInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_removeKeyInputListener, [this, p_playerGameInput])
        JR.call(JR.get(this, :downKeyEventHandler), :jm_removeListener, [p_playerGameInput])
        JR.call(JR.get(this, :upKeyEventHandler), :jm_removeListener, [p_playerGameInput])
    end)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(CombatGameCanvas, :jm_setRunning, [this, p_running])
        try do
            l_features = Features.jm_getInstance()
            if (((JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) || J2MEUtil.jm_isHTML())) &amp;&amp; !p_running) do
                l_currentDisplayableFactory = CurrentDisplayableFactory.jm_getInstance()
                JR.call(l_currentDisplayableFactory, :jm_clearRunnable, [])
                JR.call(this, :jm_end, [])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, CombatGameCanvas.jstatic_SET_RUNNING(), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setRunning(this, a1), do: JR.scall(CombatGameCanvas, :jm_setRunning, [this, a1])


  def jm_end2(this) do
    JR.method(fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>      _ = this
      _ = nil
        nil
    end)
  end


  def jm_end(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(CombatGameCanvas, :jm_end, [this])
            JR.call(JR.get(this, :musicManager), :jm_stop, [])
            JR.call(this, :jm_cleanupManager, [])
            JR.call(JR.get(this, :specialAnimation), :jm_reset, [])
            JR.call(GDGameGlobals.jm_getInstance(), :jm_reset, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :END)])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :END), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end



#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDGamePhase1Canvas

defmodule GDGamePhase1Canvas_Anon_setPlayingGameState_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :specialAnimation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        Paintable.jinit(this)
        GDGamePhase1Canvas_Anon_setPlayingGameState_1.jinitfields(this)
        JR.rput(this, :specialAnimation, GD0SpecialAnimation.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :specialAnimation), :jm_paintXY, [p_graphics, 0, 0])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :specialAnimation), :jm_paintThreedXYZ, [p_graphics, 0, 0, 0])
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

defmodule GDGameTitleCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CombatGameCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initConfigurable), do: AbeClientInformationInterface
  def jparam_type(:jm_setGameState), do: GameState
  def jparam_type(:jm_draw), do: Graphics
  def jparam_type(:jm_addKeyInputListener), do: PlayerGameInput
  def jparam_type(:jm_removeKeyInputListener), do: PlayerGameInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :imageCache, nil)
    JR.put(this, :GD_LAYOUT_COLOR, nil)
    JR.put(this, :WAIT, 0)
    JR.put(this, :portion, 0)
    JR.put(this, :gdResources, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :stringBuilder, nil)
    JR.put(this, :specialAnimation, nil)
    JR.put(this, :tileLayerPaintable, nil)
    JR.put(this, :gdGameInputProcessor, nil)
    JR.put(this, :downKeyEventHandler, nil)
    JR.put(this, :upKeyEventHandler, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :musicManager, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :initGameProcessor, nil)
    JR.put(this, :gamePerformanceInitUpdatePaintable, nil)
    JR.put(this, :gyroOrientationSensor, nil)
    JR.put(this, :accelerometerOrientationSensor, nil)
    JR.put(this, :playerTimeDelayHelper, nil)
    JR.put(this, :primaryPlayerQueue_pGDGameTitleCanvas, nil)
    JR.put(this, :secondaryPlayerQueue_pGDGameTitleCanvas, nil)
    JR.put(this, :features, nil)
    JR.put(this, :soundGameFeature, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :imageCache, ImageCacheFactory.jm_getInstance())
        JR.rput(this, :GD_LAYOUT_COLOR, "GDLayout2Color")
        JR.put(this, :WAIT, JR.call(GameSpeed.jm_getInstance(), :jm_getDelay, []))
        JR.put(this, :portion, 4)
        JR.rput(this, :gdResources, GDResources.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :stringBuilder, StringMaker.jnew())
        JR.rput(this, :specialAnimation, SpecialAnimation.jm_getInstance())
        JR.rput(this, :tileLayerPaintable, NullPaintable.jm_getInstance())
        JR.rput(this, :gdGameInputProcessor, GDGameInputProcessor.jnew())
        JR.rput(this, :downKeyEventHandler, DownKeyEventHandler.jm_getInstance())
        JR.rput(this, :upKeyEventHandler, UpKeyEventHandler.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        
        
        JR.rput(this, :initGameProcessor, InitGameProcessor.jnew(this))
        JR.rput(this, :gamePerformanceInitUpdatePaintable, GamePerformanceInitUpdatePaintable.jnew())
        JR.rput(this, :gyroOrientationSensor, GyroSensorFactory.jm_getInstance())
        JR.rput(this, :accelerometerOrientationSensor, AccelerometerSensorFactory.jm_getInstance())
        JR.rput(this, :playerTimeDelayHelper, TimeDelayHelper.jnew(2000))
        JR.rput(this, :primaryPlayerQueue_pGDGameTitleCanvas, PrimaryPlayerQueueFactory.jm_getInstance())
        JR.rput(this, :secondaryPlayerQueue_pGDGameTitleCanvas, SecondaryPlayerQueueFactory.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
        JR.rput(this, :soundGameFeature, JR.get(GameFeatureFactory.jm_getInstance(), :SOUND))
    nil
  end


  def jnew(p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager)
    this
  end

  def jinit(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CombatGameCanvas.jinit(this, p_commandListener, p_allBinaryGameLayerManager, NoHighScoresFactory.jm_getInstance(), GDGameStaticInitializerFactory.jnew(), false)
        GDGameTitleCanvas.jinitfields(this)
        JR.call(JR.get(this, :imageCache), :jm_initProgress, [])
        l_resourceStringArray = JR.get(JR.get(this, :gdResources), :resourceStringArray)
        JR.put(JR.get(this, :gdResources), :currentLayoutRequiredTotal, JR.alength(l_resourceStringArray))
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :musicManager, MusicManagerFactory.jm_createMusicManager(JR.get(GD1GameMusicFactory.jm_getInstance(), :soundList)))
        JR.call(this, :jm_cleanupGame, [])
        JR.call(LayerManagerEventHandler.jm_getInstance(), :jm_addListener, [GroupLayerManagerListener.jm_getInstance()])
        l_backgroundBasicColor = JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 209, 209, 209])])
        l_foregroundBasicColor = JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, (255 - JR.get(l_backgroundBasicColor, :red)), (255 - JR.get(l_backgroundBasicColor, :green)), (255 - JR.get(l_backgroundBasicColor, :blue))])])
        JR.call(JR.get(this, :gameLayerManager), :jm_setBackgroundBasicColor, [l_backgroundBasicColor])
        JR.call(JR.get(this, :gameLayerManager), :jm_setForegroundBasicColor, [l_foregroundBasicColor])
    end)
  end


  def jm_getInGameMenuBehavior(this) do
    _ = this
    BaseMenuBehavior.jm_getInstance()
  end


  def jm_setProcessGameProcessorInit(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_isInGame, []) do
            JR.call(this, :jm_setProcessGameProcessor, [GameProcessor.jnew(this)])
            if (JR.call(this, :jm_getMainStateProcessor, []) == JR.get(this, :initGameProcessor)) do
                if (JR.call(this, :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
                    JR.call(this, :jm_setMainStateProcessor, [JR.call(this, :jm_getProcessGameProcessor, [])])
                end
            end
        else
            JR.call(this, :jm_setProcessGameProcessor, [JR.get(this, :initGameProcessor)])
        end
    end)
  end


  def jm_setPlayingGameState(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_setWait, [JR.get(this, :WAIT)])
        JR.call(this, :jm_setGameSpecificPaintableP, [GDGameTitleCanvas_Anon_setPlayingGameState_1.jnew()])
    end)
  end


  def jm_open(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_open, [this])
        JR.call(JR.get(this, :specialAnimation), :jm_open, [])
    end)
  end


  def jm_close(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_close, [this])
        JR.call(JR.get(this, :specialAnimation), :jm_close, [])
    end)
  end


  def jm_initSpecialPaint(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_initSpecialPaint, [this])
        JR.rput(GameNotificationEventHandler.jm_getInstance(), :enabled, false)
        JR.call(this, :jm_setStartIntermissionPaintable, [NullInitUpdatePaintable.jm_getInstance()])
    end)
  end


  def jm_mediaInit(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "mediaInit"])
        AllBinaryMediaManager.jm_init(GDGameSoundsFactory.jm_getInstance())
    end)
  end


  def jm_updateTouch(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gameInfo = JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, [])
    end)
  end


  def jm_initConfigurable(this, p_abeClientInformation) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChanged, []) do
                JR.scall(CombatGameCanvas, :jm_initConfigurable, [this, p_abeClientInformation])
                AllBinaryVibration.jm_init()
                JR.scall(CombatGameCanvas, :jm_initConfigurablePortion, [this, JR.get(this, :portion)])
                JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_setChanged, [false])
                if !JR.call(this, :jm_isRunning, []) do
                    throw({:jreturn, nil})
                end
            else
                JR.call(l_progressCanvas, :jm_addNormalPortion, [4, "Skipping Configurable"])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "initConfigurable", JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_threadInit(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_portion = 60
            JR.scall(CombatGameCanvas, :jm_initApp, [this, JR.get(this, :abeClientInformation)])
            if !JR.call(this, :jm_isRunning, []) do
                throw({:jreturn, nil})
            end
            if !JR.call(this, :jm_isInitialized, []) do
                if !JR.call(this, :jm_isRunning, []) do
                    throw({:jreturn, nil})
                end
                l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
                JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Main Processors"])
                JR.call(this, :jm_setWait, [JR.get(this, :WAIT)])
                JR.call(this, :jm_loadState, [])
                l_list = BasicArrayListD.jnew()
                l_features = Features.jm_getInstance()
                l_gameFeatureFactory = GameFeatureFactory.jm_getInstance()
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :ARTIFICIAL_INTELLEGENCE_PROCESSOR)]) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    JR.call(l_list, :jm_add, [OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew()])
                end
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :GAME_INPUT_LAYER_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedGameInputLayerProcessorForCollidableLayer.jnew()])
                end
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :TICKABLE_LAYER_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedTickableLayerProcessor.jnew()])
                end
                JR.call(JR.get(this, :gameLayerManager), :jm_setLayerProcessorList, [l_list])
                JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Initializing Game"])
            end
            JR.call(this, :jm_addPlayerGameInput, [JR.call(JR.get(this, :gdGameInputProcessor), :jm_getPlayerGameInput, [])])
            JR.call(this, :jm_buildGame, [false])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "_init", JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_buildGame(this, p_isProgress) when is_boolean(p_isProgress) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :specialAnimation, GD1SpecialAnimation.jm_getInstance(this, JR.get(this, :gameLayerManager)))
        JR.call(this, :jm_setPlayingGameState, [])
        JR.call(this, :jm_loadResources, [JR.call(JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, []), :jm_getCurrentLevel, [])])
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.lset(f, :portion, 30)
        if (p_isProgress &amp;&amp; JR.call(this, :jm_isMainCanvas, [])) do
            JR.call(l_progressCanvas, :jm_start, [])
            JR.call(JR.call(this, :jm_getCustomCommandListener, []), :jm_commandAction, [JR.get(MyCommandsFactory.jm_getInstance(), :SET_DISPLAYABLE), l_progressCanvas])
            JR.lset(f, :portion, 4)
        end
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_clear, [])
        JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_clear, [])
        if !JR.call(this, :jm_isRunning, []) do
            throw({:jreturn, nil})
        end
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Building Game Level"])
        l_layerManager = JR.call(this, :jm_getLayerManager, [])
        JR.call(GDGameTitleLevelBuilder.jnew(l_layerManager), :jm_build, [])
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Set Background"])
        if !JR.call(this, :jm_isRunning, []) do
            throw({:jreturn, nil})
        end
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Ending Custom Build"])
        if (JR.call(JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, []), :jm_getGameType, []) != JR.get(GameTypeFactory.jm_getInstance(), :BOT)) do
            nil
        end
        JR.scall(CombatGameCanvas, :jm_buildGame, [this, JR.get(this, :portion)])
        JR.call(JR.call(this, :jm_getStartIntermissionInterface, []), :jm_setEnabled, [true])
        JR.call(JR.call(this, :jm_getEndLevelIntermissionInterface, []), :jm_setEnabled, [false])
        JR.call(this, :jm_setGameState, [JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)])
    end)
  end

  def jm_buildGame(this, a1), do: JR.scall(CombatGameCanvas, :jm_buildGame, [this, a1])


  def jm_setGameState(this, p_gameState) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_setGameState, [this, p_gameState])
        l_intermissionFactory = IntermissionFactory.jm_getInstance()
        if (JR.call(this, :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
            JR.call(this, :jm_setMainStateProcessor, [JR.call(this, :jm_getProcessGameProcessor, [])])
        else
            if (((JR.call(this, :jm_getGameState, []) == JR.get(l_intermissionFactory, :WAIT_LEVEL_INTERMISSION_GAME_STATE)) || (JR.call(this, :jm_getGameState, []) == JR.get(l_intermissionFactory, :SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) || (JR.call(this, :jm_getGameState, []) == JR.get(l_intermissionFactory, :SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) do
            nil
        else
            JR.call(this, :jm_setMainStateProcessor, [JR.call(this, :jm_getProcessGameProcessor, [])])
        end
        end
    end)
  end


  def jm_draw(this, p_graphics) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_clear, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(JR.get(this, :gameLayerManager), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :tileLayerPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :gameLayerManager), :jm_paint, [p_graphics, 0, 0])
        JR.call(JR.get(this, :nonBotPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :gameSpecificPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :touchPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :screenCapture), :jm_saveFrame, [])
        JR.call(JR.call(this, :jm_getTouchPaintableP, []), :jm_paint, [p_graphics])
    end)
  end


  def jm_processGame(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if JR.call(JR.get(this, :playerTimeDelayHelper), :jm_isTimeTNT, []) do
            if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(this, :soundGameFeature)]) do
                nil
            end
        end
        JR.scall(CombatGameCanvas, :jm_processGame, [this])
        JR.call(JR.get(this, :gamePerformanceInitUpdatePaintable), :jm_update, [])
    end)
  end


  def jm_processPlayingGame(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_reset, [])
        JR.call(JR.get(this, :musicManager), :jm_process, [])
        JR.call(JR.get(this, :gdGameInputProcessor), :jm_process, [JR.get(this, :gameLayerManager), JR.get(this, :specialAnimation)])
        JR.scall(CombatGameCanvas, :jm_processPlayingGame, [this])
        JR.call(JR.get(this, :specialAnimation), :jm_process, [])
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_log, [JR.get(this, :stringBuilder), this])
    end)
  end


  def jm_nextSong(this, p_nextSongSound, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :musicManager), :jm_nextSong, [p_nextSongSound, p_leftVolume, p_rightVolume])
    end)
  end

  def jm_nextSong(this, a1, a2, a3), do: JR.scall(CombatGameCanvas, :jm_nextSong, [this, a1, a2, a3])


  def jm_endGameThread(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_endGameThread, [this])
        JR.call(JR.get(this, :musicManager), :jm_stop, [])
    end)
  end


  def jm_addCommands(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdGameCommandFactory = GDGameCommandFactory.jm_getInstance()
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        l_myCommandsFactory = MyCommandsFactory.jm_getInstance()
        if (DebugFactory.jm_getInstance() != NoDebug.jm_getInstance()) do
            JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :START_TRACE)])
        end
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :RESTART_COMMAND)])
        JR.call(this, :jm_addCommand, [JR.get(l_myCommandsFactory, :PAUSE_COMMAND)])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :QUIT_COMMAND)])
    end)
  end


  def jm_handleRawKey(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_handleRawKey(this, a1, a2, a3), do: JR.scall(CombatGameCanvas, :jm_handleRawKey, [this, a1, a2, a3])


  def jm_addKeyInputListener(this, p_playerGameInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_addKeyInputListener, [this, p_playerGameInput])
        JR.call(JR.call(JR.get(this, :downKeyEventHandler), :jm_getInstanceForPlayer, [JR.call(p_playerGameInput, :jm_getPlayerInputId, [])]), :jm_addListenerSingleThreaded, [p_playerGameInput])
        JR.call(JR.call(JR.get(this, :upKeyEventHandler), :jm_getInstanceForPlayer, [JR.call(p_playerGameInput, :jm_getPlayerInputId, [])]), :jm_addListenerSingleThreaded, [p_playerGameInput])
    end)
  end


  def jm_removeKeyInputListener(this, p_playerGameInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(CombatGameCanvas, :jm_removeKeyInputListener, [this, p_playerGameInput])
        JR.call(JR.get(this, :downKeyEventHandler), :jm_removeListener, [p_playerGameInput])
        JR.call(JR.get(this, :upKeyEventHandler), :jm_removeListener, [p_playerGameInput])
    end)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(CombatGameCanvas, :jm_setRunning, [this, p_running])
        try do
            l_features = Features.jm_getInstance()
            if (((JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) || J2MEUtil.jm_isHTML())) &amp;&amp; !p_running) do
                l_currentDisplayableFactory = CurrentDisplayableFactory.jm_getInstance()
                JR.call(l_currentDisplayableFactory, :jm_clearRunnable, [])
                JR.call(this, :jm_end, [])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, CombatGameCanvas.jstatic_SET_RUNNING(), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setRunning(this, a1), do: JR.scall(CombatGameCanvas, :jm_setRunning, [this, a1])


  def jm_end2(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_end(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>      _ = f
        try do
            JR.scall(CombatGameCanvas, :jm_end, [this])
            JR.call(JR.get(this, :musicManager), :jm_stop, [])
            JR.call(this, :jm_cleanupManager, [])
            JR.call(JR.get(this, :specialAnimation), :jm_reset, [])
            JR.call(GDGameGlobals.jm_getInstance(), :jm_reset, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :END)])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :END), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end



#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDGameTitleCanvas

defmodule GDGameTitleCanvas_Anon_setPlayingGameState_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :specialAnimation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        Paintable.jinit(this)
        GDGameTitleCanvas_Anon_setPlayingGameState_1.jinitfields(this)
        JR.rput(this, :specialAnimation, GD1SpecialAnimation.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :specialAnimation), :jm_paintXY, [p_graphics, 0, 0])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :specialAnimation), :jm_paintThreedXYZ, [p_graphics, 0, 0, 0])
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
