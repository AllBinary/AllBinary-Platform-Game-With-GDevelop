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

defmodule GDPrimitiveDrawing do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(:jm_over, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addFillColor), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :animationListArray, nil)
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :colorAnimationInUseList, nil)
    JR.put(this, :colorAnimationCacheList, nil)
    JR.put(this, :aRetangleFilledAnimationInUseList, nil)
    JR.put(this, :aRetangleFilledAnimationCacheList, nil)
    JR.put(this, :animationList, nil)
    JR.put(this, :composite, nil)
    JR.put(this, :fill, 0)
    JR.put(this, :outline, 0)
    JR.put(this, :clearBetweenFrames, false)
    JR.put(this, :strokes, nil)
    JR.put(this, :strokeIndex, 0)
    JR.put(this, :nextStroke, 0)
    JR.put(this, :absolute, false)
    JR.put(this, :filled, false)
    JR.put(this, :fillOpacity, 0)
    JR.put(this, :outlineSize, 0)
    JR.put(this, :outlineOpacity, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :animationListArray, JR.afrom([BasicArrayListD.jnew(), BasicArrayListD.jnew(), BasicArrayListD.jnew(), BasicArrayListD.jnew(), BasicArrayListD.jnew(), BasicArrayListD.jnew(), BasicArrayListD.jnew(), BasicArrayListD.jnew(), BasicArrayListD.jnew()]))
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.alength(JR.get(this, :animationListArray))))
        JR.rput(this, :colorAnimationInUseList, BasicArrayListD.jnew())
        JR.rput(this, :colorAnimationCacheList, BasicArrayListD.jnew())
        JR.rput(this, :aRetangleFilledAnimationInUseList, BasicArrayListD.jnew())
        JR.rput(this, :aRetangleFilledAnimationCacheList, BasicArrayListD.jnew())
        JR.rput(this, :animationList, JR.aget(JR.get(this, :animationListArray), JR.int32(JR.alength(JR.get(this, :animationListArray)) - 1)))
        JR.rput(this, :composite, JR.anew(0, 0, "I"))
        JR.put(this, :fill, JR.int32(0xffffff))
        
        JR.put(this, :clearBetweenFrames, true)
        JR.rput(this, :strokes, J.ArrayList.jnew())
        
        
        
        JR.put(this, :filled, true)
        JR.put(this, :fillOpacity, 255)
        JR.put(this, :outlineSize, 1)
        JR.put(this, :outlineOpacity, 255)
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


  def jm_over(p_foreground, p_background) when is_integer(p_foreground) and is_integer(p_background) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_front = JR.ushr(p_foreground, 24)
        l_back = div(JR.int32((JR.ushr(p_background, 24)) * (JR.int32(255 - l_front))), 255)
        if (l_back == 0) do
            throw({:jreturn, p_foreground})
        end
        l_alpha = JR.int32(l_front + l_back)
        JR.lset(f, :result, JR.int32(Bitwise.bsl(l_alpha, 24)))
        JR.lset(f, :shift, 0)
        JR.jfor(fn -> (JR.lget(f, :shift) <= 16) end, fn -> JR.lset(f, :shift, JR.int32(JR.lget(f, :shift) + 8)) end, fn ->
            l_channel = JR.idiv((JR.int32(JR.int32((Bitwise.band(Bitwise.bsr(p_foreground, Bitwise.band(JR.lget(f, :shift), 31)), 255)) * l_front) + JR.int32((Bitwise.band(Bitwise.bsr(p_background, Bitwise.band(JR.lget(f, :shift), 31)), 255)) * l_back))), l_alpha)
            JR.lset(f, :result, Bitwise.bor(JR.lget(f, :result), JR.int32(Bitwise.bsl(l_channel, Bitwise.band(JR.lget(f, :shift), 31)))))
        end)
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_over(a1, a2), do: JR.scall(Animation, :jm_over, [a1, a2])


  def jm_paintStrokes(this, p_graphics, p_list, p_start, p_x, p_y) when is_integer(p_start) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :end, p_start)
        JR.lset(f, :left, J.Integer.jstatic_MAX_VALUE())
        JR.lset(f, :top, J.Integer.jstatic_MAX_VALUE())
        JR.lset(f, :right, J.Integer.jstatic_MIN_VALUE())
        JR.lset(f, :bottom, J.Integer.jstatic_MIN_VALUE())
        JR.jwhile(fn -> ((JR.lget(f, :end) < JR.call(p_list, :jm_size, [])) && JR.instance_of(JR.call(p_list, :jm_get, [JR.lget(f, :end)]), Stroke)) end, fn ->
            JR.lset(f, :stroke, JR.call(p_list, :jm_get, [JR.lget(f, :end)]))
            if ((((JR.get(JR.lget(f, :stroke), :rectangle) || (JR.get(JR.lget(f, :stroke), :outlineAlpha) < 255)) || (((JR.get(JR.lget(f, :stroke), :opacity) == 255) && JR.get(this, :clearBetweenFrames)))) || (JR.get(JR.lget(f, :stroke), :thickness) > 0)) || (JR.get(JR.lget(f, :stroke), :fill) < 0)) do
                throw(:jbreak)
            end
            l_radius = (if JR.get(JR.lget(f, :stroke), :circle), do: JR.get(JR.lget(f, :stroke), :size), else: div((JR.int32(JR.get(JR.lget(f, :stroke), :size) + 1)), 2))
            l_bx = (if JR.get(JR.lget(f, :stroke), :circle), do: JR.get(JR.lget(f, :stroke), :x1), else: JR.get(JR.lget(f, :stroke), :x2))
            l_by = (if JR.get(JR.lget(f, :stroke), :circle), do: JR.get(JR.lget(f, :stroke), :y1), else: JR.get(JR.lget(f, :stroke), :y2))
            JR.lset(f, :left, min(JR.lget(f, :left), (JR.add(p_x, min(JR.get(JR.lget(f, :stroke), :x1), l_bx)) - l_radius)))
            JR.lset(f, :right, max(JR.lget(f, :right), JR.add(JR.add(JR.add(p_x, max(JR.get(JR.lget(f, :stroke), :x1), l_bx)), l_radius), 1)))
            JR.lset(f, :top, min(JR.lget(f, :top), (JR.add(p_y, min(JR.get(JR.lget(f, :stroke), :y1), l_by)) - l_radius)))
            JR.lset(f, :bottom, max(JR.lget(f, :bottom), JR.add(JR.add(JR.add(p_y, max(JR.get(JR.lget(f, :stroke), :y1), l_by)), l_radius), 1)))
            JR.lpostinc(f, :end, 1, :int32)
        end)
        if (JR.lget(f, :end) <= JR.int32(p_start + 1)) do
            throw({:jreturn, p_start})
        end
        JR.lset(f, :left, max(JR.lget(f, :left), JR.call(p_graphics, :jm_getClipX, [])))
        JR.lset(f, :top, max(JR.lget(f, :top), JR.call(p_graphics, :jm_getClipY, [])))
        JR.lset(f, :right, min(JR.lget(f, :right), JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, []))))
        JR.lset(f, :bottom, min(JR.lget(f, :bottom), JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, []))))
        l_width = JR.int32(JR.lget(f, :right) - JR.lget(f, :left))
        l_height = JR.int32(JR.lget(f, :bottom) - JR.lget(f, :top))
        if ((l_width <= 0) || (l_height <= 0)) do
            throw({:jreturn, JR.lget(f, :end)})
        end
        if (JR.alength(JR.get(this, :composite)) < JR.int32(l_width * l_height)) do
            JR.rput(this, :composite, JR.anew(JR.int32(l_width * l_height), 0, "I"))
        end
        Arrays.jm_fill(JR.get(this, :composite), 0, JR.int32(l_width * l_height), 0)
        (jloop_n69401 = fn jloop_n69401, l_i ->
          if (l_i < JR.lget(f, :end)) do
            JR.lset(f, :stroke, JR.call(p_list, :jm_get, [l_i]))
            JR.call(JR.lget(f, :stroke), :jm_raster, [JR.get(this, :composite), JR.lget(f, :left), JR.lget(f, :top), l_width, l_height, p_x, p_y])
            jloop_n69401.(jloop_n69401, JR.int32(l_i + 1))
          end
        end
        jloop_n69401.(jloop_n69401, p_start))
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :composite), 0, l_width, JR.lget(f, :left), JR.lget(f, :top), l_width, l_height, true])
        throw({:jreturn, JR.lget(f, :end)})
    end)
  end

  def jm_paintStrokes(this, a1, a2, a3, a4, a5), do: JR.scall(Animation, :jm_paintStrokes, [this, a1, a2, a3, a4, a5])


  def jm_drawBand(this, p_x, p_upper, p_lower) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((JR.alength(p_x) < 2) || (JR.alength(p_x) != JR.alength(p_upper))) || (JR.alength(p_x) != JR.alength(p_lower))) do
            throw({:jreturn, nil})
        end
        JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_add, [Band.jnew(p_x, p_upper, p_lower, this)])
    end)
  end


  def jm_clearShapes(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_clear, [])
        JR.put(this, :strokeIndex, JR.get(this, :nextStroke))
    end)
  end


  def jm_rectangle(this, p_x, p_y, p_x2, p_y2) when is_integer(p_x) and is_integer(p_y) and is_integer(p_x2) and is_integer(p_y2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_draw, [false, p_x, p_y, p_x2, p_y2, 1])
        JR.rput(JR.call(JR.get(this, :strokes), :jm_get, [JR.int32(JR.get(this, :strokeIndex) - 2)]), :rectangle, true)
    end)
  end

  def jm_rectangle(this, a1, a2, a3, a4), do: JR.scall(Animation, :jm_rectangle, [this, a1, a2, a3, a4])


  def jm_color(this, p_changeFill, p_value) when is_boolean(p_changeFill) and is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_changeFill do
            JR.put(this, :fill, p_value)
        else
            JR.put(this, :outline, p_value)
        end
    end)
  end

  def jm_color(this, a1, a2), do: JR.scall(Animation, :jm_color, [this, a1, a2])


  def jm_draw(this, p_circle, p_x, p_y, p_endX, p_endY, p_size) when is_boolean(p_circle) and is_integer(p_x) and is_integer(p_y) and is_integer(p_endX) and is_integer(p_endY) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> (JR.call(JR.get(this, :strokes), :jm_size, []) <= JR.get(this, :strokeIndex)) end, fn ->
            JR.call(JR.get(this, :strokes), :jm_add, [Stroke.jnew()])
        end)
        l_stroke = JR.call(JR.get(this, :strokes), :jm_get, [JR.get(this, :strokeIndex)])
        JR.put(this, :strokeIndex, JR.int32(JR.get(this, :strokeIndex) + 2))
        JR.put(l_stroke, :circle, p_circle)
        JR.rput(l_stroke, :rectangle, false)
        JR.put(l_stroke, :outlineAlpha, JR.get(this, :outlineOpacity))
        JR.put(l_stroke, :x1, p_x)
        JR.put(l_stroke, :y1, p_y)
        JR.put(l_stroke, :x2, p_endX)
        JR.put(l_stroke, :y2, p_endY)
        JR.put(l_stroke, :size, max(1, p_size))
        JR.put(l_stroke, :fill, (if JR.get(this, :filled), do: JR.get(this, :fill), else: -1))
        JR.put(l_stroke, :opacity, JR.get(this, :fillOpacity))
        JR.put(l_stroke, :outline, JR.get(this, :outline))
        JR.put(l_stroke, :thickness, JR.get(this, :outlineSize))
        JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_add, [l_stroke])
    end)
  end

  def jm_draw(this, a1, a2, a3, a4, a5, a6), do: JR.scall(Animation, :jm_draw, [this, a1, a2, a3, a4, a5, a6])


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :clearBetweenFrames) do
            JR.rput(this, :animationList, JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])))
            throw({:jreturn, nil})
        end
        JR.put(this, :nextStroke, Bitwise.bxor(JR.get(this, :nextStroke), 1))
        JR.put(this, :strokeIndex, JR.get(this, :nextStroke))
        JR.rput(this, :animationList, JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])))
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
        JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_clear, [])
        JR.call(JR.get(this, :colorAnimationCacheList), :jm_addAllList, [JR.get(this, :colorAnimationInUseList)])
        JR.call(JR.get(this, :colorAnimationInUseList), :jm_clear, [])
        JR.call(JR.get(this, :aRetangleFilledAnimationCacheList), :jm_addAllList, [JR.get(this, :aRetangleFilledAnimationInUseList)])
        JR.call(JR.get(this, :aRetangleFilledAnimationInUseList), :jm_clear, [])
    end)
  end


  def jm_addFillColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(JR.get(this, :colorAnimationCacheList), :jm_size, []) == 0) do
            JR.lset(f, :colorAnimation, Animation.jnew())
            JR.call(JR.lget(f, :colorAnimation), :jm_setBasicColorP, [p_basicColor])
            JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_add, [JR.lget(f, :colorAnimation)])
            JR.call(JR.get(this, :colorAnimationInUseList), :jm_add, [JR.lget(f, :colorAnimation)])
        else
            JR.lset(f, :colorAnimation, JR.call(JR.get(this, :colorAnimationCacheList), :jm_removeAt, [JR.int32(JR.call(JR.get(this, :colorAnimationCacheList), :jm_size, []) - 1)]))
            JR.call(JR.lget(f, :colorAnimation), :jm_setBasicColorP, [p_basicColor])
            JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_add, [JR.lget(f, :colorAnimation)])
            JR.call(JR.get(this, :colorAnimationInUseList), :jm_add, [JR.lget(f, :colorAnimation)])
        end
    end)
  end


  def jm_addFillRectangle(this, p_x, p_y, p_x2, p_y2) when is_integer(p_x) and is_integer(p_y) and is_integer(p_x2) and is_integer(p_y2) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(JR.get(this, :aRetangleFilledAnimationCacheList), :jm_size, []) == 0) do
            JR.lset(f, :rectangleFilledAnimation, ARectangleFilledAnimation.jnew())
            JR.rput(JR.lget(f, :rectangleFilledAnimation), :x, p_x)
            JR.rput(JR.lget(f, :rectangleFilledAnimation), :y, p_y)
            JR.call(JR.lget(f, :rectangleFilledAnimation), :jm_setWidth, [JR.int32(p_x2 - p_x)])
            JR.call(JR.lget(f, :rectangleFilledAnimation), :jm_setHeight, [JR.int32(p_y2 - p_y)])
            JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_add, [JR.lget(f, :rectangleFilledAnimation)])
            JR.call(JR.get(this, :aRetangleFilledAnimationInUseList), :jm_add, [JR.lget(f, :rectangleFilledAnimation)])
        else
            JR.lset(f, :rectangleFilledAnimation, JR.call(JR.get(this, :aRetangleFilledAnimationCacheList), :jm_removeAt, [JR.int32(JR.call(JR.get(this, :aRetangleFilledAnimationCacheList), :jm_size, []) - 1)]))
            JR.rput(JR.lget(f, :rectangleFilledAnimation), :x, p_x)
            JR.rput(JR.lget(f, :rectangleFilledAnimation), :y, p_y)
            JR.call(JR.lget(f, :rectangleFilledAnimation), :jm_setWidth, [JR.int32(p_x2 - p_x)])
            JR.call(JR.lget(f, :rectangleFilledAnimation), :jm_setHeight, [JR.int32(p_y2 - p_y)])
            JR.call(JR.aget(JR.get(this, :animationListArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_add, [JR.lget(f, :rectangleFilledAnimation)])
            JR.call(JR.get(this, :aRetangleFilledAnimationInUseList), :jm_add, [JR.lget(f, :rectangleFilledAnimation)])
        end
    end)
  end

  def jm_addFillRectangle(this, a1, a2, a3, a4), do: JR.scall(Animation, :jm_addFillRectangle, [this, a1, a2, a3, a4])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_animationList = JR.get(this, :animationList)
        l_size = JR.call(l_animationList, :jm_size, [])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            if JR.instance_of(JR.call(l_animationList, :jm_get, [JR.lget(f, :index)]), Stroke) do
                l_end = __MODULE__.jm_paintStrokes(this, p_graphics, l_animationList, JR.lget(f, :index), p_x, p_y)
                if (l_end > JR.lget(f, :index)) do
                    JR.lset(f, :index, JR.int32(l_end - 1))
                    throw(:jcontinue)
                end
            end
            JR.call((JR.call(l_animationList, :jm_get, [JR.lget(f, :index)])), :jm_paintXY, [p_graphics, p_x, p_y])
        end)
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_animationList = JR.get(this, :animationList)
        l_size = JR.call(l_animationList, :jm_size, [])
        JR.lset(f, :animation, nil)
        (jloop_n74208 = fn jloop_n74208, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :animation, JR.call(l_animationList, :jm_get, [l_index]))
            JR.call(JR.lget(f, :animation), :jm_paintThreedXYZ, [p_graphics, p_x, p_y, p_z])
            jloop_n74208.(jloop_n74208, JR.int32(l_index + 1))
          end
        end
        jloop_n74208.(jloop_n74208, 0))
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(Animation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])
end


