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

defmodule GDRectOnlyPrimitiveDrawing do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addFillColor), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :rectangleFilledAnimation, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :rectangleFilledAnimation, ARectangleFilledAnimation.jnew())
        
        
    nil
  end

  def jinit(this) do
    Animation.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addFillColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rectangleFilledAnimation), :jm_setBasicColorP, [p_basicColor])
    end)
  end


  def jm_addFillRectangle(this, p_x, p_y, p_x2, p_y2) when is_integer(p_x) and is_integer(p_y) and is_integer(p_x2) and is_integer(p_y2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(JR.get(this, :rectangleFilledAnimation), :x, p_x)
        JR.rput(JR.get(this, :rectangleFilledAnimation), :y, p_y)
        JR.call(JR.get(this, :rectangleFilledAnimation), :jm_setWidth, [JR.int32(p_x2 - p_x)])
        JR.call(JR.get(this, :rectangleFilledAnimation), :jm_setHeight, [JR.int32(p_y2 - p_y)])
    end)
  end

  def jm_addFillRectangle(this, a1, a2, a3, a4), do: JR.scall(Animation, :jm_addFillRectangle, [this, a1, a2, a3, a4])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rectangleFilledAnimation), :jm_paintXY, [p_graphics, JR.get(this, :x), JR.get(this, :y)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(Animation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])
end


