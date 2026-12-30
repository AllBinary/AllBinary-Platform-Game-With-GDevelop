# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Projects live layer positions into a fixed map or a player-relative radar. 
defmodule GDMinimap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_focus), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(GDMinimap.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :dots, nil)
    JR.put(this, :pixels, nil)
    JR.put(this, :used, 0)
    JR.put(this, :count, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :shiftX, 0)
    JR.put(this, :shiftY, 0)
    JR.put(this, :follow, false)
    JR.put(this, :round, false)
    JR.put(this, :rotate, false)
    JR.put(this, :sweep, 0.0)
    JR.put(this, :speed, 0.0)
    JR.put(this, :focusX, 0.0)
    JR.put(this, :focusY, 0.0)
    JR.put(this, :angle, 0.0)
    JR.put(this, :radiusX, 0.0)
    JR.put(this, :radiusY, 0.0)
    JR.put(this, :scaleX, 0.0)
    JR.put(this, :scaleY, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :dots, J.ArrayList.jnew())
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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


  def jm_begin(this, p_map, p_follow, p_round, p_rotate, p_padding, p_range, p_speed, p_left, p_top, p_areaWidth, p_areaHeight, p_shiftX, p_shiftY, p_elapsed) when is_boolean(p_follow) and is_boolean(p_round) and is_boolean(p_rotate) and is_number(p_padding) and is_number(p_range) and is_number(p_speed) and is_number(p_left) and is_number(p_top) and is_number(p_areaWidth) and is_number(p_areaHeight) and is_integer(p_shiftX) and is_integer(p_shiftY) and is_integer(p_elapsed) do
    p_padding = p_padding * 1.0
    p_range = p_range * 1.0
    p_speed = p_speed * 1.0
    p_left = p_left * 1.0
    p_top = p_top * 1.0
    p_areaWidth = p_areaWidth * 1.0
    p_areaHeight = p_areaHeight * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :used, 0)
        JR.put(this, :width, JR.get(JR.get(p_map, :gdObject), :width))
        JR.put(this, :height, JR.get(JR.get(p_map, :gdObject), :height))
        JR.put(this, :shiftX, p_shiftX)
        JR.put(this, :shiftY, p_shiftY)
        JR.put(this, :follow, p_follow)
        JR.put(this, :round, p_round)
        JR.put(this, :rotate, p_rotate)
        JR.put(this, :speed, p_speed)
        JR.put(this, :sweep, JR.jrem(((JR.get(this, :sweep) + (((p_elapsed * 1.0) * p_speed) * 0.001))), 360.0))
        JR.put(this, :focusX, (p_left + (p_areaWidth / 2.0)))
        JR.put(this, :focusY, (p_top + (p_areaHeight / 2.0)))
        JR.put(this, :angle, 0.0)
        JR.put(this, :radiusX, max(1, (((JR.get(this, :width) * 1.0) / 2.0) - p_padding)))
        JR.put(this, :radiusY, max(1, (((JR.get(this, :height) * 1.0) / 2.0) - p_padding)))
        JR.put(this, :scaleX, JR.fdiv(JR.get(this, :radiusX), max(1, (if p_follow, do: p_range, else: (p_areaWidth / 2.0)))))
        JR.put(this, :scaleY, JR.fdiv(JR.get(this, :radiusY), max(1, (if p_follow, do: p_range, else: (p_areaHeight / 2.0)))))
    end)
  end


  def jm_focus(this, p_candidates) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :follow) || (JR.call(p_candidates, :jm_size, []) == 0)) do
            throw({:jreturn, nil})
        end
        l_target = JR.call(p_candidates, :jm_get, [0])
        JR.put(this, :focusX, (JR.int32(JR.int32(JR.call(JR.get(l_target, :gdObject), :jm_CenterX, []) + JR.get(this, :shiftX)) - JR.get(l_target, :viewOriginX)) * 1.0))
        JR.put(this, :focusY, (JR.int32(JR.int32(JR.call(JR.get(l_target, :gdObject), :jm_CenterY, []) + JR.get(this, :shiftY)) - JR.get(l_target, :viewOriginY)) * 1.0))
        if JR.get(this, :rotate) do
            JR.put(this, :angle, (JR.int32(-JR.call(JR.get(l_target, :gdObject), :jm_Angle, [])) * 1.0))
        end
    end)
  end


  def jm_mark(this, p_layers, p_color, p_shape, p_size, p_edge, p_rotateMarker) when (is_binary(p_color) or is_nil(p_color)) and (is_binary(p_shape) or is_nil(p_shape)) and is_number(p_size) and is_boolean(p_edge) and is_boolean(p_rotateMarker) do
    p_size = p_size * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_rgb = GDRichText.jm_rgb(p_color)
        l_cos = :math.cos(((JR.get(this, :angle)) * (:math.pi() / 180.0)))
        l_sin = :math.sin(((JR.get(this, :angle)) * (:math.pi() / 180.0)))
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(p_layers, :jm_get, [JR.lget(f, :i)])
            if JR.call(l_layer, :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_dx = ((JR.int32(JR.int32(JR.call(JR.get(l_layer, :gdObject), :jm_CenterX, []) + JR.get(this, :shiftX)) - JR.get(l_layer, :viewOriginX)) * 1.0) - JR.get(this, :focusX))
            l_dy = ((JR.int32(JR.int32(JR.call(JR.get(l_layer, :gdObject), :jm_CenterY, []) + JR.get(this, :shiftY)) - JR.get(l_layer, :viewOriginY)) * 1.0) - JR.get(this, :focusY))
            JR.lset(f, :x, ((((l_dx * l_cos) - (l_dy * l_sin))) * JR.get(this, :scaleX)))
            JR.lset(f, :y, ((((l_dy * l_cos) + (l_dx * l_sin))) * JR.get(this, :scaleY)))
            l_distance = (if JR.get(this, :round), do: JR.hypot(JR.fdiv(JR.lget(f, :x), JR.get(this, :radiusX)), JR.fdiv(JR.lget(f, :y), JR.get(this, :radiusY))), else: max(abs(JR.fdiv(JR.lget(f, :x), JR.get(this, :radiusX))), abs(JR.fdiv(JR.lget(f, :y), JR.get(this, :radiusY)))))
            if (l_distance > 1.0) do
                if !p_edge do
                    throw(:jcontinue)
                end
                JR.lset(f, :x, JR.fdiv(JR.lget(f, :x), l_distance))
                JR.lset(f, :y, JR.fdiv(JR.lget(f, :y), l_distance))
            end
            if (JR.get(this, :used) == JR.call(JR.get(this, :dots), :jm_size, [])) do
                JR.call(JR.get(this, :dots), :jm_add, [JR.anew(6, 0, "I")])
            end
            l_dot = JR.call(JR.get(this, :dots), :jm_get, [JR.postinc(this, :used, 1, :int32)])
            JR.aset(l_dot, 0, JR.int32(JR.jround(JR.lget(f, :x))))
            JR.aset(l_dot, 1, JR.int32(JR.jround(JR.lget(f, :y))))
            JR.aset(l_dot, 2, l_rgb)
            JR.aset(l_dot, 3, max(1, JR.int32(JR.jround((p_size / 2.0)))))
            JR.aset(l_dot, 4, (if ("Square" == p_shape), do: 4, else: (if ("Triangle" == p_shape), do: 3, else: (if ("Star" == p_shape), do: 10, else: (if ("Diamond" == p_shape), do: 8, else: 0)))))
            JR.aset(l_dot, 5, JR.add(JR.int32(JR.d2i(JR.get(this, :angle))), ((if p_rotateMarker, do: JR.call(JR.get(l_layer, :gdObject), :jm_Angle, []), else: 0))))
        end)
    end)
  end


  def jm_finish(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :count, JR.get(this, :used))
    end)
  end


  def jm_line(this, p_x1, p_y1, p_x2, p_y2, p_rgb) when is_integer(p_x1) and is_integer(p_y1) and is_integer(p_x2) and is_integer(p_y2) and is_integer(p_rgb) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_length = max(1, max(JR.jabs(JR.int32(p_x2 - p_x1)), JR.jabs(JR.int32(p_y2 - p_y1))))
        (jloop_n77187 = fn jloop_n77187, l_i ->
          if (l_i <= l_length) do
            l_x = JR.add(p_x1, JR.jroundf(JR.fdiv((JR.i2f((JR.int32(p_x2 - p_x1))) * JR.i2f(l_i)), JR.i2f(l_length))))
            l_y = JR.add(p_y1, JR.jroundf(JR.fdiv((JR.i2f((JR.int32(p_y2 - p_y1))) * JR.i2f(l_i)), JR.i2f(l_length))))
            if ((((l_x >= 0) && (l_x < JR.get(this, :width))) && (l_y >= 0)) && (l_y < JR.get(this, :height))) do
                JR.aset(JR.get(this, :pixels), JR.int32(JR.int32(l_y * JR.get(this, :width)) + l_x), Bitwise.bor(JR.int32(0xff000000), p_rgb))
            end
            jloop_n77187.(jloop_n77187, JR.int32(l_i + 1))
          end
        end
        jloop_n77187.(jloop_n77187, 0))
    end)
  end


  def jm_paint(this, p_graphics, p_left, p_top) when is_integer(p_left) and is_integer(p_top) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :width) <= 0) || (JR.get(this, :height) <= 0)) do
            throw({:jreturn, nil})
        end
        if (JR.alength(JR.get(this, :pixels)) != JR.int32(JR.get(this, :width) * JR.get(this, :height))) do
            JR.rput(this, :pixels, JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I"))
        else
            Arrays.jm_fill(JR.get(this, :pixels), 0)
        end
        l_cx = div(JR.get(this, :width), 2)
        l_cy = div(JR.get(this, :height), 2)
        if (JR.get(this, :speed) != 0.0) do
            __MODULE__.jm_line(this, l_cx, l_cy, JR.int32(l_cx + JR.int32(JR.d2i(((JR.get(this, :radiusX) * :math.cos(((JR.get(this, :sweep)) * (:math.pi() / 180.0)))))))), JR.int32(l_cy + JR.int32(JR.d2i(((JR.get(this, :radiusY) * :math.sin(((JR.get(this, :sweep)) * (:math.pi() / 180.0)))))))), JR.int32(0x55bb99))
        end
        (jloop_n78394 = fn jloop_n78394, l_i ->
          if (l_i < JR.get(this, :count)) do
            l_dot = JR.call(JR.get(this, :dots), :jm_get, [l_i])
            l_x = JR.int32(l_cx + JR.aget(l_dot, 0))
            l_y = JR.int32(l_cy + JR.aget(l_dot, 1))
            l_r = JR.aget(l_dot, 3)
            if ((JR.aget(l_dot, 4) == 0) || (JR.aget(l_dot, 4) == 4)) do
                (jloop_n79487 = fn jloop_n79487, l_row ->
                  if (l_row <= l_r) do
                    l_extent = (if (JR.aget(l_dot, 4) == 4), do: l_r, else: JR.int32(JR.d2i(:math.sqrt(JR.int32(JR.int32(l_r * l_r) - JR.int32(l_row * l_row))))))
                    __MODULE__.jm_line(this, JR.int32(l_x - l_extent), JR.int32(l_y + l_row), JR.int32(l_x + l_extent), JR.int32(l_y + l_row), JR.aget(l_dot, 2))
                    jloop_n79487.(jloop_n79487, JR.int32(l_row + 1))
                  end
                end
                jloop_n79487.(jloop_n79487, JR.int32(-l_r)))
            else
                l_sides = (if (JR.aget(l_dot, 4) == 8), do: 4, else: JR.aget(l_dot, 4))
                JR.lset(f, :previousX, l_x)
                JR.lset(f, :previousY, l_y)
                (jloop_n78835 = fn jloop_n78835, l_point ->
                  if (l_point <= l_sides) do
                    l_angle = ((((JR.aget(l_dot, 5) * 1.0) + JR.fdiv(((l_point * 1.0) * 360.0), (l_sides * 1.0)))) * (:math.pi() / 180.0))
                    l_radius = (if ((l_sides == 10) && (rem(l_point, 2) == 1)), do: div(l_r, 2), else: l_r)
                    l_nextX = JR.int32(l_x + JR.int32(JR.jround(((l_radius * 1.0) * :math.cos(l_angle)))))
                    l_nextY = JR.int32(l_y + JR.int32(JR.jround(((l_radius * 1.0) * :math.sin(l_angle)))))
                    if (l_point > 0) do
                        __MODULE__.jm_line(this, JR.lget(f, :previousX), JR.lget(f, :previousY), l_nextX, l_nextY, JR.aget(l_dot, 2))
                    end
                    JR.lset(f, :previousX, l_nextX)
                    JR.lset(f, :previousY, l_nextY)
                    jloop_n78835.(jloop_n78835, JR.int32(l_point + 1))
                  end
                end
                jloop_n78835.(jloop_n78835, 0))
            end
            jloop_n78394.(jloop_n78394, JR.int32(l_i + 1))
          end
        end
        jloop_n78394.(jloop_n78394, 0))
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, JR.get(this, :width), p_left, p_top, JR.get(this, :width), JR.get(this, :height), true])
    end)
  end
end


