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
# package org.allbinary.animation.compound

#Similar to ScollBar
defmodule SliderAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterfaceArray, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :dx, 0)
    JR.put(this, :value, 0)
    JR.put(this, :hasFocus, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_animationInterfaceArray, p_width, p_height, p_animationBehavior) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterfaceArray, p_width, p_height, p_animationBehavior)
    this
  end

  def jinit(this, p_animationInterfaceArray, p_width, p_height, p_animationBehavior) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        SliderAnimation.jinitfields(this)
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
        JR.put(this, :dx, JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 3), :jm_getDx, []))
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        l_animation = JR.aget(JR.get(this, :animationInterfaceArray), 4)
        if SWTUtil.jstatic_isSWT() do
            JR.lset(f, :h, __MODULE__.jm_dxhack(this))
            JR.call(l_animation, :jm_setDy, [JR.int32(div(JR.int32(-JR.lget(f, :h)), 3) * 2)])
        else
            JR.lset(f, :h, __MODULE__.jm_dxhack(this))
            JR.call(l_animation, :jm_setDy, [JR.int32(JR.int32(-JR.lget(f, :h)) + (div(JR.lget(f, :h), 10)))])
        end
    end)
  end


  def jm_dxhack(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if J2MEUtil.jm_isHTML() do
            throw({:jreturn, div(JR.int32(JR.get(this, :height) * 2), 3)})
        else
            throw({:jreturn, JR.get(this, :height)})
        end
    end)
  end


  def jm_setFrame(this, p_frameIndex) when is_integer(p_frameIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.lget(f, :index)), :jm_setFrame, [p_frameIndex])
        end)
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(IndexedAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 0), :jm_getFrame, [])
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 0), :jm_getSize, [])
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.lget(f, :index)), :jm_previousFrame, [])
        end)
    end)
  end


  def jm_setSequence(this, p_sequence) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSequence(this) do
    _ = this
    PrimitiveIntUtil.jm_getArrayInstance()
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.lget(f, :index)), :jm_nextFrame, [])
        end)
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :animationInterfaceArray))
        (jloop_n67590 = fn jloop_n67590, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_paintXY, [p_graphics, p_x, p_y])
            jloop_n67590.(jloop_n67590, JR.int32(l_index + 1))
          end
        end
        jloop_n67590.(jloop_n67590, 0))
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :animationInterfaceArray))
        (jloop_n67871 = fn jloop_n67871, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_paintThreedXYZ, [p_graphics, p_x, p_y, p_z])
            jloop_n67871.(jloop_n67871, JR.int32(l_index + 1))
          end
        end
        jloop_n67871.(jloop_n67871, 0))
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(IndexedAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])


  def jm_getAnimationInterfaceArray(this) do
    _ = this
    JR.get(this, :animationInterfaceArray)
  end


  def jm_setAnimationInterfaceArray(this, p_animationInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
    end)
  end


  def jm_setValue(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_value >= 0) && (p_value < 101)) do
            JR.put(this, :value, p_value)
            l_newDx = JR.int32(JR.get(this, :dx) + (div(JR.int32(p_value * JR.get(this, :width)), 100)))
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 3), :jm_setDx, [l_newDx])
            l_customTextAnimation = (JR.aget(JR.get(this, :animationInterfaceArray), 4))
            JR.call(l_customTextAnimation, :jm_setText, [JR.str(JR.get(this, :value))])
            JR.call(l_customTextAnimation, :jm_setDx, [(JR.int32(l_newDx + (div(JR.call(this, :jm_getThumbWidth, []), 2))) - (JR.divide(JR.call(l_customTextAnimation, :jm_getWidth, []), 2)))])
        end
    end)
  end

  def jm_setValue(this, a1), do: JR.scall(IndexedAnimation, :jm_setValue, [this, a1])


  def jm_setValue2(this, p_thumbX) when is_integer(p_thumbX) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :usedThumbX, p_thumbX)
        l_maxX = JR.get(this, :width)
        if ((p_thumbX >= JR.get(this, :dx)) && (p_thumbX < JR.int32(JR.get(this, :dx) + JR.get(this, :width)))) do
            nil
        else
            if (p_thumbX < 0) do
            JR.lset(f, :usedThumbX, 0)
        else
            if (p_thumbX > l_maxX) do
            JR.lset(f, :usedThumbX, l_maxX)
        end
        end
        end
        JR.lset(f, :value, (JR.idiv(JR.int32(100 * JR.lget(f, :usedThumbX)), JR.get(this, :width))))
        if (JR.lget(f, :value) > 100) do
            JR.lset(f, :value, 100)
        end
        JR.call(this, :jm_setValue, [JR.lget(f, :value)])
    end)
  end

  def jm_setValue2(this, a1), do: JR.scall(IndexedAnimation, :jm_setValue2, [this, a1])


  def jm_getThumbDx(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 3), :jm_getDx, [])
  end


  def jm_getThumbWidth(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 3), :jm_getWidth, [])
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_setFocus(this, p_hasFocus) when is_boolean(p_hasFocus) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hasFocus, p_hasFocus)
    end)
  end

  def jm_setFocus(this, a1), do: JR.scall(IndexedAnimation, :jm_setFocus, [this, a1])
end


