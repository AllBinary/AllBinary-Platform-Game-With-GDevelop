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

defmodule Stroke do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :x1, 0)
    JR.put(this, :y1, 0)
    JR.put(this, :x2, 0)
    JR.put(this, :y2, 0)
    JR.put(this, :size, 0)
    JR.put(this, :fill, 0)
    JR.put(this, :outline, 0)
    JR.put(this, :thickness, 0)
    JR.put(this, :opacity, 0)
    JR.put(this, :circle, false)
    JR.put(this, :rectangle, false)
    JR.put(this, :outlineAlpha, 0)
    JR.put(this, :pixels, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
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


  def jm_paintWithOutline(this, p_graphics, p_ax, p_ay, p_bx, p_by) when is_integer(p_ax) and is_integer(p_ay) and is_integer(p_bx) and is_integer(p_by) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_sizeRadius = (if JR.get(this, :rectangle), do: 0, else: ((if JR.get(this, :circle), do: (JR.get(this, :size) * 1.0), else: ((JR.get(this, :size) * 1.0) * 0.5))))
        l_extent = JR.int32(JR.int32(JR.d2i(:math.ceil(l_sizeRadius))) + JR.get(this, :thickness))
        l_minX = min(p_ax, p_bx)
        l_minY = min(p_ay, p_by)
        l_maxX = max(p_ax, p_bx)
        l_maxY = max(p_ay, p_by)
        l_left = max(JR.call(p_graphics, :jm_getClipX, []), JR.int32(l_minX - l_extent))
        l_top = max(JR.call(p_graphics, :jm_getClipY, []), JR.int32(l_minY - l_extent))
        l_right = min(JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, [])), JR.int32(JR.int32(l_maxX + l_extent) + 1))
        l_bottom = min(JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, [])), JR.int32(JR.int32(l_maxY + l_extent) + 1))
        l_width = JR.int32(l_right - l_left)
        l_height = JR.int32(l_bottom - l_top)
        if ((l_width <= 0) || (l_height <= 0)) do
            throw({:jreturn, nil})
        end
        if (JR.alength(JR.get(this, :pixels)) < JR.int32(l_width * l_height)) do
            JR.rput(this, :pixels, JR.anew(JR.int32(l_width * l_height), 0, "I"))
        end
        l_inside = (if (JR.get(this, :fill) < 0), do: 0, else: Bitwise.bor((JR.int32(Bitwise.bsl(JR.get(this, :opacity), 24))), (Bitwise.band(JR.get(this, :fill), JR.int32(0xffffff)))))
        l_outside = (if (JR.get(this, :outline) < 0), do: 0, else: Bitwise.bor((JR.int32(Bitwise.bsl(JR.get(this, :outlineAlpha), 24))), (Bitwise.band(JR.get(this, :outline), JR.int32(0xffffff)))))
        l_dx = (JR.int32(p_bx - p_ax) * 1.0)
        l_dy = (JR.int32(p_by - p_ay) * 1.0)
        l_length = ((l_dx * l_dx) + (l_dy * l_dy))
        l_edge = (l_sizeRadius + (JR.get(this, :thickness) * 1.0))
        JR.lset(f, :index, 0)
        (jloop_n68008 = fn jloop_n68008, l_row ->
          if (l_row < l_bottom) do
            (jloop_n68016 = fn jloop_n68016, l_col ->
              if (l_col < l_right) do
                if JR.get(this, :rectangle) do
                    l_distance = max(max(JR.int32(l_minX - l_col), JR.int32(JR.int32(l_col - l_maxX) + 1)), max(JR.int32(l_minY - l_row), JR.int32(JR.int32(l_row - l_maxY) + 1)))
                    JR.aset(JR.get(this, :pixels), JR.lpostinc(f, :index, 1, :int32), (if (l_distance <= 0), do: l_inside, else: (if (l_distance <= JR.get(this, :thickness)), do: l_outside, else: 0)))
                else
                    l_s = (if (l_length == 0.0), do: 0, else: min(1, max(0, JR.fdiv((((((JR.int32(l_col - p_ax)) * 1.0) * l_dx) + (((JR.int32(l_row - p_ay)) * 1.0) * l_dy))), l_length))))
                    l_x = ((JR.int32(l_col - p_ax) * 1.0) - (l_s * l_dx))
                    l_y = ((JR.int32(l_row - p_ay) * 1.0) - (l_s * l_dy))
                    l_square = ((l_x * l_x) + (l_y * l_y))
                    JR.aset(JR.get(this, :pixels), JR.lpostinc(f, :index, 1, :int32), (if (l_square <= (l_sizeRadius * l_sizeRadius)), do: l_inside, else: (if (l_square <= (l_edge * l_edge)), do: l_outside, else: 0)))
                end
                jloop_n68016.(jloop_n68016, JR.int32(l_col + 1))
              end
            end
            jloop_n68016.(jloop_n68016, l_left))
            jloop_n68008.(jloop_n68008, JR.int32(l_row + 1))
          end
        end
        jloop_n68008.(jloop_n68008, l_top))
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, l_width, l_left, l_top, l_width, l_height, true])
    end)
  end

  def jm_paintWithOutline(this, a1, a2, a3, a4, a5), do: JR.scall(Animation, :jm_paintWithOutline, [this, a1, a2, a3, a4, a5])


  def jm_paintFill(this, p_graphics, p_ax, p_ay, p_bx, p_by) when is_integer(p_ax) and is_integer(p_ay) and is_integer(p_bx) and is_integer(p_by) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :opacity) == 0) || (JR.get(this, :fill) < 0)) do
            throw({:jreturn, nil})
        end
        l_radius = (if JR.get(this, :circle), do: JR.get(this, :size), else: div((JR.int32(JR.get(this, :size) + 1)), 2))
        l_left = max(JR.call(p_graphics, :jm_getClipX, []), (min(p_ax, p_bx) - l_radius))
        l_top = max(JR.call(p_graphics, :jm_getClipY, []), (min(p_ay, p_by) - l_radius))
        l_right = min(JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, [])), JR.add(JR.add(max(p_ax, p_bx), l_radius), 1))
        l_bottom = min(JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, [])), JR.add(JR.add(max(p_ay, p_by), l_radius), 1))
        l_width = JR.int32(l_right - l_left)
        l_height = JR.int32(l_bottom - l_top)
        if ((l_width <= 0) || (l_height <= 0)) do
            throw({:jreturn, nil})
        end
        if (JR.alength(JR.get(this, :pixels)) < JR.int32(l_width * l_height)) do
            JR.rput(this, :pixels, JR.anew(JR.int32(l_width * l_height), 0, "I"))
        end
        Arrays.jm_fill(JR.get(this, :pixels), 0, JR.int32(l_width * l_height), 0)
        __MODULE__.jm_raster(this, JR.get(this, :pixels), l_left, l_top, l_width, l_height, JR.int32(p_ax - JR.get(this, :x1)), JR.int32(p_ay - JR.get(this, :y1)))
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, l_width, l_left, l_top, l_width, l_height, true])
    end)
  end

  def jm_paintFill(this, a1, a2, a3, a4, a5), do: JR.scall(Animation, :jm_paintFill, [this, a1, a2, a3, a4, a5])


  def jm_raster(this, p_buffer, p_minX, p_minY, p_width, p_height, p_originX, p_originY) when is_integer(p_minX) and is_integer(p_minY) and is_integer(p_width) and is_integer(p_height) and is_integer(p_originX) and is_integer(p_originY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :opacity) == 0) || (JR.get(this, :fill) < 0)) do
            throw({:jreturn, nil})
        end
        l_ax = JR.int32(p_originX + JR.get(this, :x1))
        l_ay = JR.int32(p_originY + JR.get(this, :y1))
        l_bx = (if JR.get(this, :circle), do: l_ax, else: JR.int32(p_originX + JR.get(this, :x2)))
        l_by = (if JR.get(this, :circle), do: l_ay, else: JR.int32(p_originY + JR.get(this, :y2)))
        l_radius = (if JR.get(this, :circle), do: JR.get(this, :size), else: div((JR.int32(JR.get(this, :size) + 1)), 2))
        l_left = max(p_minX, (min(l_ax, l_bx) - l_radius))
        l_top = max(p_minY, (min(l_ay, l_by) - l_radius))
        l_right = min(JR.int32(p_minX + p_width), JR.add(JR.add(max(l_ax, l_bx), l_radius), 1))
        l_bottom = min(JR.int32(p_minY + p_height), JR.add(JR.add(max(l_ay, l_by), l_radius), 1))
        l_color = Bitwise.bor((JR.int32(Bitwise.bsl(JR.get(this, :opacity), 24))), (Bitwise.band(JR.get(this, :fill), JR.int32(0xffffff))))
        l_dx = (JR.int32(l_bx - l_ax) * 1.0)
        l_dy = (JR.int32(l_by - l_ay) * 1.0)
        l_length = ((l_dx * l_dx) + (l_dy * l_dy))
        l_extent = (if JR.get(this, :circle), do: (JR.get(this, :size) * 1.0), else: ((JR.get(this, :size) * 1.0) * 0.5))
        (jloop_n71840 = fn jloop_n71840, l_row ->
          if (l_row < l_bottom) do
            JR.lset(f, :index, JR.int32(JR.int32(JR.int32((JR.int32(l_row - p_minY)) * p_width) + l_left) - p_minX))
            (jloop_n71935 = fn jloop_n71935, l_col ->
              if (l_col < l_right) do
                l_t = (if (l_length == 0.0), do: 0, else: max(0, min(1, JR.fdiv((((((JR.int32(l_col - l_ax)) * 1.0) * l_dx) + (((JR.int32(l_row - l_ay)) * 1.0) * l_dy))), l_length))))
                l_x = ((JR.int32(l_col - l_ax) * 1.0) - (l_t * l_dx))
                l_y = ((JR.int32(l_row - l_ay) * 1.0) - (l_t * l_dy))
                if (((l_x * l_x) + (l_y * l_y)) <= (l_extent * l_extent)) do
                    JR.aset(p_buffer, JR.lget(f, :index), GDPrimitiveDrawing.jm_over(l_color, JR.aget(p_buffer, JR.lget(f, :index))))
                end
                JR.lpostinc(f, :index, 1, :int32)
                jloop_n71935.(jloop_n71935, JR.int32(l_col + 1))
              end
            end
            jloop_n71935.(jloop_n71935, l_left))
            jloop_n71840.(jloop_n71840, JR.int32(l_row + 1))
          end
        end
        jloop_n71840.(jloop_n71840, l_top))
    end)
  end

  def jm_raster(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(Animation, :jm_raster, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_ax = JR.int32(p_x + JR.get(this, :x1))
        l_ay = JR.int32(p_y + JR.get(this, :y1))
        if (JR.get(this, :rectangle) || (JR.get(this, :outlineAlpha) < 255)) do
            __MODULE__.jm_paintWithOutline(this, p_graphics, l_ax, l_ay, (if JR.get(this, :circle), do: l_ax, else: JR.int32(p_x + JR.get(this, :x2))), (if JR.get(this, :circle), do: l_ay, else: JR.int32(p_y + JR.get(this, :y2))))
            throw({:jreturn, nil})
        end
        if (JR.get(this, :opacity) < 255) do
            __MODULE__.jm_paintFill(this, p_graphics, l_ax, l_ay, (if JR.get(this, :circle), do: l_ax, else: JR.int32(p_x + JR.get(this, :x2))), (if JR.get(this, :circle), do: l_ay, else: JR.int32(p_y + JR.get(this, :y2))))
        end
        if JR.get(this, :circle) do
            if ((JR.get(this, :fill) >= 0) && (JR.get(this, :opacity) == 255)) do
                JR.call(p_graphics, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), JR.get(this, :fill))])
                JR.call(p_graphics, :jm_fillArc, [JR.int32(l_ax - JR.get(this, :size)), JR.int32(l_ay - JR.get(this, :size)), JR.int32(2 * JR.get(this, :size)), JR.int32(2 * JR.get(this, :size)), 0, 360])
            end
            if (JR.get(this, :outline) >= 0) do
                JR.call(p_graphics, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), JR.get(this, :outline))])
                (jloop_n73555 = fn jloop_n73555, l_i ->
                  if (l_i < JR.get(this, :thickness)) do
                    l_radius = JR.int32(JR.get(this, :size) + l_i)
                    JR.call(p_graphics, :jm_drawArc, [JR.int32(l_ax - l_radius), JR.int32(l_ay - l_radius), JR.int32(2 * l_radius), JR.int32(2 * l_radius), 0, 360])
                    jloop_n73555.(jloop_n73555, JR.int32(l_i + 1))
                  end
                end
                jloop_n73555.(jloop_n73555, 0))
            end
            throw({:jreturn, nil})
        end
        l_bx = JR.int32(p_x + JR.get(this, :x2))
        l_by = JR.int32(p_y + JR.get(this, :y2))
        l_horizontal = (JR.jabs(JR.int32(l_bx - l_ax)) >= JR.jabs(JR.int32(l_by - l_ay)))
        l_first = JR.int32(-(div(JR.get(this, :size), 2)))
        JR.lset(f, :index, JR.int32(-JR.get(this, :thickness)))
        JR.jfor(fn -> (JR.lget(f, :index) < JR.int32(JR.get(this, :size) + JR.get(this, :thickness))) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            if (((JR.lget(f, :index) >= 0) && (JR.lget(f, :index) < JR.get(this, :size))) && (JR.get(this, :opacity) < 255)) do
                throw(:jcontinue)
            end
            l_color = (if ((JR.lget(f, :index) < 0) || (JR.lget(f, :index) >= JR.get(this, :size))), do: JR.get(this, :outline), else: JR.get(this, :fill))
            if (l_color < 0) do
                throw(:jcontinue)
            end
            JR.call(p_graphics, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), l_color)])
            l_dx = (if l_horizontal, do: 0, else: JR.int32(l_first + JR.lget(f, :index)))
            l_dy = (if l_horizontal, do: JR.int32(l_first + JR.lget(f, :index)), else: 0)
            JR.call(p_graphics, :jm_drawLine, [JR.int32(l_ax + l_dx), JR.int32(l_ay + l_dy), JR.int32(l_bx + l_dx), JR.int32(l_by + l_dy)])
        end)
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])
end


