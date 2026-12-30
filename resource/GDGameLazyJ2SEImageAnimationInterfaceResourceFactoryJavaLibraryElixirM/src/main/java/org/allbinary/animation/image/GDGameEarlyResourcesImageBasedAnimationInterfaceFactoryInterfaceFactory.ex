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

defmodule GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseResourceAnimationInterfaceFactoryInterfaceFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS(), do: "Early Image Animations"
  def jstatic_set_DEFAULT_EARLY_IMAGE_ANIMATIONS(value), do: JR.static_put(__MODULE__, :DEFAULT_EARLY_IMAGE_ANIMATIONS, value)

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


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit(this, p_name, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinitfields(this)
    end)
  end


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_initImageCache, [ImageCacheFactory.jm_getInstance(), p_level])
    end)
  end

  def jm_init(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, a1])


  def jm_initImageCache(this, p_imageCache, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isInitialized, []) do
            throw({:jreturn, nil})
        end
        JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, p_level])
    end)
  end

  def jm_initImageCache(this, a1, a2), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_initImageCache, [this, a1, a2])


  def jm_isFeature(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if ((JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_GRAPHICS)]) && JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_TO_ARRAY_GRAPHICS)])) && !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_level == JR.call(JR.get(ResourceLoadingLevelFactory.jm_getInstance(), :LOAD_EARLY), :jm_getLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, p_level])})
        end
    end)
  end

  def jm_isLoadingLevel(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, a1])


  def jm_addRectangles(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


