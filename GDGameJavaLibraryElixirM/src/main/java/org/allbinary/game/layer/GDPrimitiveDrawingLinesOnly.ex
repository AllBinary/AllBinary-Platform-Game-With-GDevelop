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

defmodule GDPrimitiveDrawingLinesOnly do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addFillColor), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :NULL_ALLBINARY_LAYER, nil)
    JR.put(this, :colorAnimation, nil)
    JR.put(this, :linePathAnimation, nil)
    JR.put(this, :pointList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :NULL_ALLBINARY_LAYER, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        JR.rput(this, :colorAnimation, Animation.jnew())
        JR.rput(this, :linePathAnimation, LinePathAnimation.jnew())
        JR.rput(this, :pointList, BasicArrayListD.jnew())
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


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pointList), :jm_clear, [])
    end)
  end


  def jm_addFillColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :colorAnimation), :jm_setBasicColorP, [p_basicColor])
    end)
  end


  def jm_addLineV2(this, p_x, p_y, p_x2, p_y2, p_thickness) when is_integer(p_x) and is_integer(p_y) and is_integer(p_x2) and is_integer(p_y2) and is_integer(p_thickness) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pointList), :jm_add, [JR.call(JR.get(this, :pointFactory), :jm_createXY, [p_x, p_y])])
        JR.call(JR.get(this, :pointList), :jm_add, [JR.call(JR.get(this, :pointFactory), :jm_createXY, [p_x2, p_y2])])
    end)
  end

  def jm_addLineV2(this, a1, a2, a3, a4, a5), do: JR.scall(Animation, :jm_addLineV2, [this, a1, a2, a3, a4, a5])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :colorAnimation), :jm_paintXY, [p_graphics, p_x, p_y])
        l_size = JR.call(JR.get(this, :pointList), :jm_size, [])
        JR.lset(f, :point, nil)
        JR.lset(f, :nextPoint, nil)
        JR.lset(f, :index, 1)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lset(f, :index, JR.int32(JR.lget(f, :index) + 2)) end, fn ->
            JR.lset(f, :point, JR.call(JR.get(this, :pointList), :jm_get, [JR.int32(JR.lget(f, :index) - 1)]))
            JR.lset(f, :nextPoint, JR.call(JR.get(this, :pointList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.get(this, :linePathAnimation), :jm_paint, [p_graphics, JR.lget(f, :point), JR.lget(f, :nextPoint), JR.get(this, :NULL_ALLBINARY_LAYER)])
        end)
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


