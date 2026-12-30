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
# package org.allbinary.game.layer.GDPrimitiveDrawing

# A filled strip between two sampled curves sharing ascending horizontal coordinates. 
defmodule Band do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :x, nil)
    JR.put(this, :upper, nil)
    JR.put(this, :lower, nil)
    JR.put(this, :fill, 0)
    JR.put(this, :outline, 0)
    JR.put(this, :thickness, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_x, p_upper, p_lower, p_painter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_x, p_upper, p_lower, p_painter)
    this
  end

  def jinit(this, p_x, p_upper, p_lower, p_painter) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Animation.jinit(this)
      jinitfields(this)
        JR.rput(this, :x, p_x)
        JR.rput(this, :upper, p_upper)
        JR.rput(this, :lower, p_lower)
        JR.put(this, :fill, (if (JR.get(p_painter, :filled) && (JR.get(p_painter, :fillOpacity) > 0)), do: JR.get(p_painter, :fill), else: -1))
        JR.put(this, :outline, (if (JR.get(p_painter, :outlineOpacity) > 0), do: JR.get(p_painter, :outline), else: -1))
        JR.put(this, :thickness, JR.get(p_painter, :outlineSize))
    end)
  end


  def jm_paintXY(this, p_graphics, p_left, p_top) when is_integer(p_left) and is_integer(p_top) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :fill) >= 0) do
            JR.call(p_graphics, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), JR.get(this, :fill))])
            l_min = (JR.call(p_graphics, :jm_getClipX, []) - p_left)
            l_max = JR.add(l_min, JR.call(p_graphics, :jm_getClipWidth, []))
            (jloop_n66931 = fn jloop_n66931, l_i ->
              if (l_i < JR.alength(JR.get(this, :x))) do
                l_start = JR.aget(JR.get(this, :x), JR.int32(l_i - 1))
                l_width = JR.int32(JR.aget(JR.get(this, :x), l_i) - l_start)
                l_end = min(l_max, JR.aget(JR.get(this, :x), l_i))
                (jloop_n67147 = fn jloop_n67147, l_column ->
                  if (l_column < l_end) do
                    l_fraction = JR.fdiv(((JR.int32(l_column - l_start)) * 1.0), (l_width * 1.0))
                    l_a = JR.int32(JR.aget(JR.get(this, :upper), JR.int32(l_i - 1)) + JR.int32(JR.jround((l_fraction * ((JR.int32(JR.aget(JR.get(this, :upper), l_i) - JR.aget(JR.get(this, :upper), JR.int32(l_i - 1)))) * 1.0)))))
                    l_b = JR.int32(JR.aget(JR.get(this, :lower), JR.int32(l_i - 1)) + JR.int32(JR.jround((l_fraction * ((JR.int32(JR.aget(JR.get(this, :lower), l_i) - JR.aget(JR.get(this, :lower), JR.int32(l_i - 1)))) * 1.0)))))
                    JR.call(p_graphics, :jm_drawLine, [JR.int32(p_left + l_column), JR.int32(p_top + l_a), JR.int32(p_left + l_column), JR.int32(p_top + l_b)])
                    jloop_n67147.(jloop_n67147, JR.int32(l_column + 1))
                  end
                end
                jloop_n67147.(jloop_n67147, max(l_min, l_start)))
                jloop_n66931.(jloop_n66931, JR.int32(l_i + 1))
              end
            end
            jloop_n66931.(jloop_n66931, 1))
        end
        if (JR.get(this, :outline) < 0) do
            throw({:jreturn, nil})
        end
        JR.call(p_graphics, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), JR.get(this, :outline))])
        (jloop_n67934 = fn jloop_n67934, l_offset ->
          if (l_offset < JR.get(this, :thickness)) do
            (jloop_n67942 = fn jloop_n67942, l_i ->
              if (l_i < JR.alength(JR.get(this, :x))) do
                JR.call(p_graphics, :jm_drawLine, [JR.int32(p_left + JR.aget(JR.get(this, :x), JR.int32(l_i - 1))), JR.int32(JR.int32(p_top + JR.aget(JR.get(this, :upper), JR.int32(l_i - 1))) - l_offset), JR.int32(p_left + JR.aget(JR.get(this, :x), l_i)), JR.int32(JR.int32(p_top + JR.aget(JR.get(this, :upper), l_i)) - l_offset)])
                JR.call(p_graphics, :jm_drawLine, [JR.int32(p_left + JR.aget(JR.get(this, :x), JR.int32(l_i - 1))), JR.int32(JR.int32(p_top + JR.aget(JR.get(this, :lower), JR.int32(l_i - 1))) + l_offset), JR.int32(p_left + JR.aget(JR.get(this, :x), l_i)), JR.int32(JR.int32(p_top + JR.aget(JR.get(this, :lower), l_i)) + l_offset)])
                jloop_n67942.(jloop_n67942, JR.int32(l_i + 1))
              end
            end
            jloop_n67942.(jloop_n67942, 1))
            l_last = JR.int32(JR.alength(JR.get(this, :x)) - 1)
            JR.call(p_graphics, :jm_drawLine, [JR.int32(JR.int32(p_left + JR.aget(JR.get(this, :x), l_last)) + l_offset), JR.int32(p_top + JR.aget(JR.get(this, :upper), l_last)), JR.int32(JR.int32(p_left + JR.aget(JR.get(this, :x), l_last)) + l_offset), JR.int32(p_top + JR.aget(JR.get(this, :lower), l_last))])
            jloop_n67934.(jloop_n67934, JR.int32(l_offset + 1))
          end
        end
        jloop_n67934.(jloop_n67934, 0))
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])
end


