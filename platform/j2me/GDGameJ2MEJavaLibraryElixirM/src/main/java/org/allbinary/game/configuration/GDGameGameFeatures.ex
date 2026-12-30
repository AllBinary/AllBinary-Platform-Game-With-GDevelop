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
# package org.allbinary.game.configuration

defmodule GDGameGameFeatures do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [InitInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :GRAPHICS_OPTIONS, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :GRAPHICS_OPTIONS, "Graphics Options")
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_sensorFeatureFactory = SensorFeatureFactory.jm_getInstance()
        l_gameFeatureFactory = GameFeatureFactory.jm_getInstance()
        l_gameConfigurationSingleton = GameConfigurationSingleton.jm_getInstance()
        l_gameConfigurationCentral = GameConfigurationCentral.jm_getInstance()
        JR.call(l_gameConfigurationSingleton, :jm_add, [JR.get(l_gameConfigurationCentral, :VIBRATION)])
        JR.call(l_gameConfigurationSingleton, :jm_add, [JR.get(l_gameConfigurationCentral, :ORIENTATION)])
        JR.call(l_gameConfigurationSingleton, :jm_add, [JR.get(l_gameConfigurationCentral, :SPEED)])
        l_multipleList = BasicArrayListD.jnew()
        JR.call(l_multipleList, :jm_add, [JR.get(l_gameFeatureFactory, :SOUND)])
        JR.call(l_multipleList, :jm_add, [JR.get(l_gameFeatureFactory, :SCREEN_SHAKE)])
        JR.call(GameFeatureChoiceGroups.jm_getMultipleInstance(), :jm_add, [JR.get(this, :GRAPHICS_OPTIONS), l_multipleList])
    end)
  end
end


