# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

defmodule GDPrimitiveDrawingAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceAnimation), do: Animation
  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :clearBetweenFrames, false)
    JR.put(this, :absolute, false)
    JR.put(this, :filled, false)
    JR.put(this, :outlineSize, 0)
    JR.put(this, :outlineColor, 0)
    JR.put(this, :fillColor, 0)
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
        GDPrimitiveDrawingAnimationFactory.jinit(this, false, true, 1, 0, JR.int32(0xffffff))
    end)
  end


  def jnew(p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor) when is_boolean(p_absolute) and is_boolean(p_filled) and is_integer(p_outlineSize) and is_integer(p_outlineColor) and is_integer(p_fillColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor)
    this
  end

  def jinit(this, p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor) when is_boolean(p_absolute) and is_boolean(p_filled) and is_integer(p_outlineSize) and is_integer(p_outlineColor) and is_integer(p_fillColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDPrimitiveDrawingAnimationFactory.jinit(this, p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor, true)
    end)
  end


  def jnew(p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor, p_clearBetweenFrames) when is_boolean(p_absolute) and is_boolean(p_filled) and is_integer(p_outlineSize) and is_integer(p_outlineColor) and is_integer(p_fillColor) and is_boolean(p_clearBetweenFrames) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor, p_clearBetweenFrames)
    this
  end

  def jinit(this, p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor, p_clearBetweenFrames) when is_boolean(p_absolute) and is_boolean(p_filled) and is_integer(p_outlineSize) and is_integer(p_outlineColor) and is_integer(p_fillColor) and is_boolean(p_clearBetweenFrames) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :clearBetweenFrames, p_clearBetweenFrames)
        JR.put(this, :absolute, p_absolute)
        JR.put(this, :filled, p_filled)
        JR.put(this, :outlineSize, max(0, p_outlineSize))
        JR.put(this, :outlineColor, p_outlineColor)
        JR.put(this, :fillColor, p_fillColor)
    end)
  end


  def jm_drawing(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_drawing = GDPrimitiveDrawing.jnew()
        JR.put(l_drawing, :clearBetweenFrames, JR.get(this, :clearBetweenFrames))
        JR.put(l_drawing, :absolute, JR.get(this, :absolute))
        JR.put(l_drawing, :filled, JR.get(this, :filled))
        JR.put(l_drawing, :outlineSize, JR.get(this, :outlineSize))
        JR.call(l_drawing, :jm_color, [false, JR.get(this, :outlineColor)])
        JR.call(l_drawing, :jm_color, [true, JR.get(this, :fillColor)])
        throw({:jreturn, l_drawing})
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    _ = this
    __MODULE__.jm_drawing(this)
  end


  def jm_getInstanceAnimation(this, p_animationInterface) do
    _ = this
    __MODULE__.jm_drawing(this)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


