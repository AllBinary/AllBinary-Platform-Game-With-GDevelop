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

defmodule GDGameStartCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DemoCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :WAIT, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :WAIT, (Bitwise.bsr(((JR.call(GameSpeed.jm_getInstance(), :jm_getDelay, []) * 3)), 1)))
    nil
  end


  def jnew(p_abeClientInformation, p_commandListener) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_commandListener)
    this
  end

  def jinit(this, p_abeClientInformation, p_commandListener) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DemoCanvas.jinit(this, p_abeClientInformation, p_commandListener, BasicHighScoresFactory.jnew(p_abeClientInformation, GDGameSoftwareInfo.jm_getInstance()), NullPaintable.jm_getInstance(), NullInitUpdatePaintable.jm_getInstance(), GDGameStaticInitializerFactory.jnew(), false)
        GDGameStartCanvas.jinitfields(this)
        JR.call(this, :jm_setWait, [JR.get(this, :WAIT)])
        GD0SpecialAnimation.jm_getInstance(this, AllBinaryGameLayerManager.jm_getNullInstance())
    end)
  end


  def jm_initPostPaint(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setBasicGameDemoPaintable, [GDGameMenuPaintable.jnew(FormPaintable.jnew(JR.call(this, :jm_getMenuForm, [])))])
        JR.call(this, :jm_setSpecialAnimationInterface, [GD0SpecialAnimation.jm_getInstance()])
        JR.call(this, :jm_setDefaultPaintableInterface, [JR.call(ColorFillPaintableFactory.jm_getInstance(), :jm_getInstance, [JR.get(BasicColorFactory.jm_getInstance(), :RED), false])])
    end)
  end


  def jm_getNextRandom(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        PreLogUtil.jm_put("******************Demo Next Random Is Always 1", this, "getNextRandom")
        throw({:jreturn, 1})
    end)
  end


  def jm_createGameLayerManager(this, p_randomValue) when is_integer(p_randomValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameInfo = GameInfo.jnew(JR.get(GameTypeFactory.jm_getInstance(), :BOT), GameMode.jstatic_SERVER(), JR.get(PlayerTypesFactory.jm_getInstance(), :PLAYER_TYPE_ONE), GDGameLayerManager.jstatic_MAX_LEVEL(), p_randomValue)
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        throw({:jreturn, GDGameLayerManager.jnew(JR.get(l_basicColorFactory, :NULL_COLOR), JR.get(l_basicColorFactory, :NULL_COLOR), l_gameInfo)})
    end)
  end

  def jm_createGameLayerManager(this, a1), do: JR.scall(DemoCanvas, :jm_createGameLayerManager, [this, a1])


  def jm_createRunnable(this, p_randomValue) when is_integer(p_randomValue) do
    _ = this
    GDGameGameCanvas.jnew(JR.get(this, :abeClientInformation), NullCommandListener.jstatic_NULL_COMMAND_LISTENER(), JR.call(this, :jm_createGameLayerManager, [JR.call(this, :jm_getNextRandom, [])]))
  end

  def jm_createRunnable(this, a1), do: JR.scall(DemoCanvas, :jm_createRunnable, [this, a1])
end


