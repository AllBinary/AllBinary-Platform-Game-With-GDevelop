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
# package org.allbinary.game.init

defmodule J2MEGDGameStaticInitializer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDGameStaticInitializer
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :platformGameInitialized, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_resourceInitializationArray, p_portion) when is_integer(p_portion) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resourceInitializationArray, p_portion)
    this
  end

  def jinit(this, p_resourceInitializationArray, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDGameStaticInitializer.jinit(this, p_resourceInitializationArray, p_portion)
        J2MEGDGameStaticInitializer.jinitfields(this)
    end)
  end


  def jm_initKey(this, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GDGameStaticInitializer, :jm_initKey, [this, p_portion])
    end)
  end

  def jm_initKey(this, a1), do: JR.scall(GDGameStaticInitializer, :jm_initKey, [this, a1])


  def jm_init(this, p_abeClientInformation, p_commandListener, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GDGameStaticInitializer, :jm_init, [this, p_abeClientInformation, p_commandListener, p_level])
        if JR.call(this, :jm_isPlatformGameInitialized, []) do
            throw({:jreturn, nil})
        end
        JR.call(this, :jm_setPlatformGameInitialized, [true])
        JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_addNormalPortion, [50, "Game Options"])
        JR.call(GDGameGameFeatures.jnew(), :jm_init, [])
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDGameStaticInitializer, :jm_init, [this, a1, a2, a3])


  def jm_setPlatformGameInitialized(this, p_platformGameInitialized) when is_boolean(p_platformGameInitialized) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :platformGameInitialized, p_platformGameInitialized)
    end)
  end

  def jm_setPlatformGameInitialized(this, a1), do: JR.scall(GDGameStaticInitializer, :jm_setPlatformGameInitialized, [this, a1])


  def jm_isPlatformGameInitialized(this) do
    _ = this
    JR.get(this, :platformGameInitialized)
  end
end


