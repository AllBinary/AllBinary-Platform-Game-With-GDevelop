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
# package org.allbinary.game.gd.input

defmodule GDGameGameInputMappingFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(GDGameGameInputMappingFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gameInputMappingArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameInputMappingArray, JR.anew(7, nil))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDGameGameInputMappingFactory.jstatic_SINGLETON()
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
        l_gameKeyFactory = GameKeyFactory.jm_getInstance()
        JR.aset(JR.get(this, :gameInputMappingArray), 0, GameInputMapping.jnew("Fire", JR.get(l_gameKeyFactory, :KEY_NUM1)))
        JR.aset(JR.get(this, :gameInputMappingArray), 1, GameInputMapping.jnew("Up", JR.get(l_gameKeyFactory, :UP)))
        JR.aset(JR.get(this, :gameInputMappingArray), 2, GameInputMapping.jnew("Left", JR.get(l_gameKeyFactory, :LEFT)))
        JR.aset(JR.get(this, :gameInputMappingArray), 3, GameInputMapping.jnew("Right", JR.get(l_gameKeyFactory, :RIGHT)))
        JR.aset(JR.get(this, :gameInputMappingArray), 4, GameInputMapping.jnew("Down", JR.get(l_gameKeyFactory, :DOWN)))
        JR.aset(JR.get(this, :gameInputMappingArray), 5, GameInputMapping.jnew("Zoom Out", JR.get(l_gameKeyFactory, :KEY_NUM3)))
        JR.aset(JR.get(this, :gameInputMappingArray), 6, GameInputMapping.jnew("Zoom In", JR.get(l_gameKeyFactory, :KEY_NUM0)))
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :gameInputMappingArray)
  end
end


