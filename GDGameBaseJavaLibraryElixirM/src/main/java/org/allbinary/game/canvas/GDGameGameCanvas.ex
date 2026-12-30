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
# package org.allbinary.game.canvas

defmodule GDGameGameCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryGameCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initConfigurable), do: AbeClientInformationInterface
  def jparam_type(:jm_setGameState), do: GameState
  def jparam_type(:jm_draw), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :WAIT, 0)
    JR.put(this, :portion, 0)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :gamePerformanceInitUpdatePaintable, nil)
    JR.put(this, :gyroOrientationSensor, nil)
    JR.put(this, :accelerometerOrientationSensor, nil)
    JR.put(this, :playerTimeDelayHelper, nil)
    JR.put(this, :primaryPlayerQueue_pGDGameGameCanvas, nil)
    JR.put(this, :secondaryPlayerQueue_pGDGameGameCanvas, nil)
    JR.put(this, :features, nil)
    JR.put(this, :soundGameFeature, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :WAIT, JR.call(GameSpeed.jm_getInstance(), :jm_getDelay, []))
        JR.put(this, :portion, 4)
        
        JR.rput(this, :gamePerformanceInitUpdatePaintable, GamePerformanceInitUpdatePaintable.jnew())
        JR.rput(this, :gyroOrientationSensor, GyroSensorFactory.jm_getInstance())
        JR.rput(this, :accelerometerOrientationSensor, AccelerometerSensorFactory.jm_getInstance())
        JR.rput(this, :playerTimeDelayHelper, TimeDelayHelper.jnew(2000))
        JR.rput(this, :primaryPlayerQueue_pGDGameGameCanvas, PrimaryPlayerQueueFactory.jm_getInstance())
        JR.rput(this, :secondaryPlayerQueue_pGDGameGameCanvas, SecondaryPlayerQueueFactory.jm_getInstance())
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryGameCanvas.jinit(this, p_commandListener, p_allBinaryGameLayerManager, BasicHighScoresFactory.jnew(p_abeClientInformation, GDGameSoftwareInfo.jm_getInstance()), GDGameStaticInitializerFactory.jnew(), false)
        GDGameGameCanvas.jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
    end)
  end


  def jm_initSpecialPaint(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AllBinaryGameCanvas, :jm_initSpecialPaint, [this])
        JR.call(this, :jm_setStartIntermissionPaintable, [GDStartIntermissionPaintable.jnew(this, this)])
    end)
  end


  def jm_mediaInit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "mediaInit"])
        AllBinaryMediaManager.jm_init(GDGameSoundsFactory.jm_getInstance())
    end)
  end


  def jm_updateTouch(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gameInfo = JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, [])
        if (JR.call(l_gameInfo, :jm_getGameType, []) != JR.get(GameTypeFactory.jm_getInstance(), :BOT)) do
            JR.lset(f, :nextTouchInputFactory, GDGameTouchButtonsBuilder.jm_getInstance(JR.call(this, :jm_getSensorGameUpdateProcessor, [])))
            if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(TouchFeatureFactory.jm_getInstance(), :AUTO_HIDE_SHOW_SCREEN_BUTTONS)]) do
                if ((JR.call(l_gameInfo, :jm_getCurrentLevel, []) - JR.call(this, :jm_getStartLevel, [])) >= 1) do
                    JR.lset(f, :nextTouchInputFactory, GDGameNeededTouchButtonsBuilder.jm_getInstance(JR.call(this, :jm_getSensorGameUpdateProcessor, [])))
                end
            end
            JR.call(this, :jm_updateCurrentTouchInputFactory, [JR.lget(f, :nextTouchInputFactory)])
        end
    end)
  end


  def jm_initConfigurable(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChanged, []) do
                JR.scall(AllBinaryGameCanvas, :jm_initConfigurable, [this, p_abeClientInformation])
                JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Group Manager"])
                JR.call(GroupLayerManagerListener.jm_getInstance(), :jm_init, [3])
                AllBinaryVibration.jm_init()
                JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_setChanged, [false])
                if !JR.call(this, :jm_isRunning, []) do
                    throw({:jreturn, nil})
                end
            else
                JR.call(l_progressCanvas, :jm_addNormalPortion, [4, "Skipping Configurable"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "initConfigurable", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_threadInit(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_portion = 60
            JR.scall(AllBinaryGameCanvas, :jm_initApp, [this, JR.get(this, :abeClientInformation)])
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
                end
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :GAME_INPUT_LAYER_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedGameInputLayerProcessorForCollidableLayer.jnew()])
                end
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :COLLIDABLE_INTERFACE_LAYER_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jnew()])
                end
                if JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :TICKABLE_LAYER_PROCESSOR)]) do
                    JR.call(l_list, :jm_add, [OptimizedTickableLayerProcessor.jnew()])
                end
                JR.call(JR.get(this, :gameLayerManager), :jm_setLayerProcessorList, [l_list])
                JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Initializing Game"])
            end
            JR.call(this, :jm_buildGameInit, [false])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "_init", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_buildGameInit(this, p_isProgress) when is_boolean(p_isProgress) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_loadResources, [JR.call(JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, []), :jm_getCurrentLevel, [])])
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.lset(f, :portion, 30)
        if (p_isProgress && JR.call(this, :jm_isMainCanvas, [])) do
            JR.call(l_progressCanvas, :jm_start, [])
            JR.call(JR.call(this, :jm_getCustomCommandListener, []), :jm_commandAction, [JR.get(MyCommandsFactory.jm_getInstance(), :SET_DISPLAYABLE), l_progressCanvas])
            JR.lset(f, :portion, 4)
        end
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_clear, [])
        JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_clear, [])
        JR.call(JR.get(this, :gameLayerManager), :jm_cleanup, [])
        if !JR.call(this, :jm_isRunning, []) do
            throw({:jreturn, nil})
        end
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Building Game Level"])
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Set Background"])
        if !JR.call(this, :jm_isRunning, []) do
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :gameLayerManager), :jm_append, [PlayerGameInputGameLayer.jnew(0)])
        JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.get(this, :portion), "Ending Custom Build"])
        if (JR.call(JR.call(JR.get(this, :gameLayerManager), :jm_getGameInfo, []), :jm_getGameType, []) != JR.get(GameTypeFactory.jm_getInstance(), :BOT)) do
            nil
        end
        JR.scall(AllBinaryGameCanvas, :jm_buildGame, [this, JR.get(this, :portion)])
        JR.call(JR.call(this, :jm_getStartIntermissionInterface, []), :jm_setEnabled, [true])
        JR.call(JR.call(this, :jm_getEndLevelIntermissionInterface, []), :jm_setEnabled, [false])
        JR.call(this, :jm_setGameState, [JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)])
    end)
  end

  def jm_buildGameInit(this, a1), do: JR.scall(AllBinaryGameCanvas, :jm_buildGameInit, [this, a1])


  def jm_setGameState(this, p_gameState) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AllBinaryGameCanvas, :jm_setGameState, [this, p_gameState])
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
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_clear, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(JR.get(this, :gameLayerManager), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :gameLayerManager), :jm_paint, [p_graphics, 0, 0])
        JR.call(JR.get(this, :nonBotPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :gameSpecificPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :gamePerformanceInitUpdatePaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :touchPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :screenCapture), :jm_saveFrame, [])
        l_halfHeight = JR.call(GameTickDisplayInfoSingleton.jm_getInstance(), :jm_getLastHalfHeight, [])
        JR.call(p_graphics, :jm_drawString, [JR.call(JR.get(this, :gyroOrientationSensor), :jm_toString, []), 0, JR.int32(JR.int32(l_halfHeight + 30) + 60), 0])
        JR.call(p_graphics, :jm_drawString, [JR.call(JR.get(this, :accelerometerOrientationSensor), :jm_toString, []), 0, JR.int32(JR.int32(l_halfHeight + 30) + 75), 0])
        JR.call(JR.call(this, :jm_getTouchPaintableP, []), :jm_paint, [p_graphics])
    end)
  end


  def jm_processGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :playerTimeDelayHelper), :jm_isTimeTNT, []) do
            if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(this, :soundGameFeature)]) do
                nil
            end
        end
        JR.scall(AllBinaryGameCanvas, :jm_processGame, [this])
        JR.call(JR.get(this, :gamePerformanceInitUpdatePaintable), :jm_update, [])
    end)
  end
end


