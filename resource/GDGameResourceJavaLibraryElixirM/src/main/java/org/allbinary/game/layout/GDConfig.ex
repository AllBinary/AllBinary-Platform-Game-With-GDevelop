# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.game.layout

defmodule GDConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDConfig.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :fingerControls, false)
    JR.put(this, :exactText, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDConfig.jstatic_instance()
  end


  def jm_getScale(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if AndroidUtil.jm_isAndroid() do
            throw({:jreturn, 0.75})
        else
            throw({:jreturn, 1.0})
        end
    end)
  end


  def jm_getScale2(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if AndroidUtil.jm_isAndroid() do
            throw({:jreturn, 0.75})
        else
            throw({:jreturn, 2.0})
        end
    end)
  end


  def jm_getInverseScale(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if AndroidUtil.jm_isAndroid() do
            throw({:jreturn, 1.0})
        else
            throw({:jreturn, 0.75})
        end
    end)
  end


  def jm_getScaleHack(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (SWTUtil.jstatic_isSWT() || AndroidUtil.jm_isAndroid()) do
            throw({:jreturn, 2})
        else
            throw({:jreturn, 3})
        end
    end)
  end


  def jm_getFontScale(this, p_fontSize) when is_number(p_fontSize) do
    p_fontSize = JR.f32(p_fontSize)
    JR.method(fn ->
      _ = this
      _ = nil
        if AndroidUtil.jm_isAndroid() do
            throw({:jreturn, p_fontSize})
        else
            throw({:jreturn, JR.f32((p_fontSize / 2.0))})
        end
    end)
  end


  def jm_getGameScale(this, p_androidScale, p_htmlScale, p_j2seScale) when is_number(p_androidScale) and is_number(p_htmlScale) and is_number(p_j2seScale) do
    p_androidScale = JR.f32(p_androidScale)
    p_htmlScale = JR.f32(p_htmlScale)
    p_j2seScale = JR.f32(p_j2seScale)
    JR.method(fn ->
      _ = this
      _ = nil
        if AndroidUtil.jm_isAndroid() do
            throw({:jreturn, p_androidScale})
        else
            if J2MEUtil.jm_isHTML() do
                throw({:jreturn, p_htmlScale})
            else
                throw({:jreturn, p_j2seScale})
            end
        end
    end)
  end


  def jm_setFingerControls(this, p_fingerControls) when is_boolean(p_fingerControls) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :fingerControls, p_fingerControls)
    end)
  end


  def jm_isFingerControls(this) do
    _ = this
    JR.get(this, :fingerControls)
  end


  def jm_setExactText(this, p_exactText) when is_boolean(p_exactText) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :exactText, p_exactText)
    end)
  end


  def jm_getTextScale(this, p_layoutScale) when is_number(p_layoutScale) do
    p_layoutScale = JR.f32(p_layoutScale)
    _ = this
    JR.f32((if JR.get(this, :exactText), do: 1.0, else: JR.call(this, :jm_getScaleThreed, [p_layoutScale])))
  end


  def jm_getScaleThreed(this, p_layoutScale) when is_number(p_layoutScale) do
    p_layoutScale = JR.f32(p_layoutScale)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        JR.lset(f, :isThreed, false)
        if (JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])) do
            JR.lset(f, :isThreed, true)
        end
        if (AndroidUtil.jm_isAndroid() && JR.lget(f, :isThreed)) do
            throw({:jreturn, p_layoutScale})
        else
            throw({:jreturn, 1.0})
        end
    end)
  end
end


