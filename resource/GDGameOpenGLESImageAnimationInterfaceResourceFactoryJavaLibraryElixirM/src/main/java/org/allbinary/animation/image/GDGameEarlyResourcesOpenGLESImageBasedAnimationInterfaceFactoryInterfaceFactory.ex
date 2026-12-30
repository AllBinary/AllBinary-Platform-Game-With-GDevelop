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
# package org.allbinary.animation.image

defmodule GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit(this, "Early OpenGL Image Animations")
        GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jinitfields(this)
    end)
  end


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, :jm_initImageCache, [this, OpenGLImageCacheFactory.jm_getInstance(), p_level])
    end)
  end

  def jm_init(this, a1), do: JR.scall(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, a1])


  def jm_isFeature(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if ((JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_GRAPHICS)]) && JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_TO_ARRAY_GRAPHICS)])) && JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


