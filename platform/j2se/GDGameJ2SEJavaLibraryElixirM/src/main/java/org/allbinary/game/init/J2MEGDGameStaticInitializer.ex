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


  def jm_initFeatureResources(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_add, [GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_IMAGE_ANIMATIONS())])
    end)
  end
end


