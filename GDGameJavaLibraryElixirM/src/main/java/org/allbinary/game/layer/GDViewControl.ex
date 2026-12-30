# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Screen controls and outline for a primitive drawing object. 
defmodule GDViewControl do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_parseColor), do: String
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDViewControl.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :width, 0)
    JR.put(this, :size, 0)
    JR.put(this, :color, 0)
    JR.put(this, :trackHeight, 0)
    JR.put(this, :low, 0.0)
    JR.put(this, :high, 0.0)
    JR.put(this, :spacing, 0.0)
    JR.put(this, :value, 0.0)
    JR.put(this, :checkbox, false)
    JR.put(this, :checked, false)
    JR.put(this, :readOnly, false)
    JR.put(this, :topAligned, false)
    JR.put(this, :border, false)
    JR.put(this, :left, 0)
    JR.put(this, :top, 0)
    JR.put(this, :right, 0)
    JR.put(this, :bottom, 0)
    JR.put(this, :outline, 0)
    JR.put(this, :thickness, 0)
    JR.put(this, :drawBorder, false)
    JR.put(this, :pixels, nil)
    JR.put(this, :lineColor, 0)
    JR.put(this, :filledWidth, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :thickness, 1)
        
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        
        JR.put(this, :filledWidth, -1)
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


  def jm_meter(this, p_width, p_height, p_maximum, p_value) when is_integer(p_width) and is_integer(p_height) and is_number(p_maximum) and is_number(p_value) do
    p_maximum = p_maximum * 1.0
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (((((p_width < 1) || (p_height < 1)) || (p_width > 4096)) || (p_height > 4096)) || (JR.int32(p_width * p_height) > 4194304)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Invalid continuous bar dimensions")})
        end
        __MODULE__.jm_slider(this, p_width, p_height, 1, JR.int32(0x1877d3), 0, p_maximum, 0, p_value)
        JR.put(this, :readOnly, true)
        JR.put(this, :topAligned, true)
    end)
  end


  def jm_maximum(this) do
    _ = this
    JR.get(this, :high)
  end


  def jm_isMeter(this) do
    _ = this
    JR.get(this, :topAligned)
  end


  def jm_parseColor(this, p_tint) when (is_binary(p_tint) or is_nil(p_tint)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, GDRichText.jm_rgb(JR.call(p_tint, :jm_replace, [" ", ""]))})
    end)
  end


  def jm_slider(this, p_length, p_height, p_thumb, p_tint, p_minimum, p_maximum, p_interval, p_initial) when is_integer(p_length) and is_integer(p_height) and is_integer(p_thumb) and is_integer(p_tint) and is_number(p_minimum) and is_number(p_maximum) and is_number(p_interval) and is_number(p_initial) do
    p_minimum = p_minimum * 1.0
    p_maximum = p_maximum * 1.0
    p_interval = p_interval * 1.0
    p_initial = p_initial * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :width, max(1, p_length))
        JR.put(this, :trackHeight, max(1, p_height))
        JR.put(this, :size, max(1, p_thumb))
        JR.put(this, :color, p_tint)
        JR.put(this, :low, p_minimum)
        JR.put(this, :high, p_maximum)
        JR.put(this, :spacing, p_interval)
        __MODULE__.jm_setValue(this, p_initial)
    end)
  end


  def jm_checkbox(this, p_side, p_tint, p_initial) when is_integer(p_side) and is_integer(p_tint) and is_boolean(p_initial) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :checkbox, true)
        JR.put(this, :color, p_tint)
        JR.put(this, :size, p_side)
        JR.put(this, :checked, p_initial)
    end)
  end


  def jm_setChecked(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :checked, p_value)
    end)
  end


  def jm_setReadOnly(this, p_readOnly) when is_boolean(p_readOnly) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :readOnly, p_readOnly)
    end)
  end


  def jm_checked(this) do
    _ = this
    JR.get(this, :checked)
  end


  def jm_setValue(this, p_next) when is_number(p_next) do
    p_next = p_next * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :value, min(JR.get(this, :high), max(JR.get(this, :low), p_next)))
    end)
  end


  def jm_setMaximum(this, p_maximum) when is_number(p_maximum) do
    p_maximum = p_maximum * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :high, max(JR.get(this, :low), p_maximum))
        __MODULE__.jm_setValue(this, JR.get(this, :value))
    end)
  end


  def jm_value(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_contains(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :readOnly) do
            throw({:jreturn, false})
        end
        if JR.get(this, :checkbox) do
            throw({:jreturn, ((((p_x >= 0) && (p_y >= 0)) && (p_x < JR.get(this, :size))) && (p_y < JR.get(this, :size)))})
        end
        throw({:jreturn, (((!JR.get(this, :border) && (p_x >= div(JR.int32(-JR.get(this, :size)), 2))) && (p_x <= JR.int32(JR.get(this, :width) + div(JR.get(this, :size), 2)))) && (JR.jabs(p_y) <= JR.get(this, :size)))})
    end)
  end


  def jm_input(this, p_x, p_press) when is_integer(p_x) and is_boolean(p_press) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :readOnly) do
            throw({:jreturn, nil})
        end
        if JR.get(this, :checkbox) do
            if p_press do
                JR.put(this, :checked, !JR.get(this, :checked))
            end
            throw({:jreturn, nil})
        end
        l_offset = JR.fdiv(((p_x * 1.0) * ((JR.get(this, :high) - JR.get(this, :low)))), (JR.get(this, :width) * 1.0))
        if (JR.get(this, :spacing) > 0.0) do
            l_ticks = JR.jround(JR.fdiv(l_offset, JR.get(this, :spacing)))
            l_inverse = JR.fdiv(1.0, JR.get(this, :spacing))
            __MODULE__.jm_setValue(this, (JR.get(this, :low) + ((if (l_inverse == JR.rint(l_inverse)), do: JR.fdiv((l_ticks * 1.0), l_inverse), else: ((l_ticks * 1.0) * JR.get(this, :spacing))))))
        else
            __MODULE__.jm_setValue(this, (JR.get(this, :low) + l_offset))
        end
    end)
  end


  def jm_rectangle(this, p_x1, p_y1, p_x2, p_y2, p_tint) when is_integer(p_x1) and is_integer(p_y1) and is_integer(p_x2) and is_integer(p_y2) and is_integer(p_tint) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :border, true)
        JR.put(this, :drawBorder, true)
        JR.put(this, :left, p_x1)
        JR.put(this, :top, p_y1)
        JR.put(this, :right, p_x2)
        JR.put(this, :bottom, p_y2)
        JR.put(this, :color, p_tint)
    end)
  end


  def jm_beginFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :drawBorder, false)
    end)
  end


  def jm_paintMeter(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_filled = (if (JR.get(this, :high) > JR.get(this, :low)), do: JR.int32(JR.jround(JR.fdiv(((JR.get(this, :width) * 1.0) * ((JR.get(this, :value) - JR.get(this, :low)))), ((JR.get(this, :high) - JR.get(this, :low)))))), else: 0)
        l_length = JR.int32(JR.get(this, :width) * JR.get(this, :trackHeight))
        if (((l_length != JR.alength(JR.get(this, :pixels))) || (l_filled != JR.get(this, :filledWidth))) || (JR.get(this, :lineColor) != JR.get(this, :color))) do
            if (JR.alength(JR.get(this, :pixels)) != l_length) do
                JR.rput(this, :pixels, JR.anew(l_length, 0, "I"))
            end
            JR.put(this, :lineColor, JR.get(this, :color))
            JR.put(this, :filledWidth, l_filled)
            l_paint = Bitwise.bor(JR.int32(0xff000000), JR.get(this, :color))
            (jloop_n70361 = fn jloop_n70361, l_column ->
              if (l_column < JR.get(this, :width)) do
                JR.aset(JR.get(this, :pixels), l_column, (if (l_column < l_filled), do: l_paint, else: JR.int32(0x609ba9b8)))
                jloop_n70361.(jloop_n70361, JR.int32(l_column + 1))
              end
            end
            jloop_n70361.(jloop_n70361, 0))
            JR.lset(f, :offset, JR.get(this, :width))
            JR.jfor(fn -> (JR.lget(f, :offset) < l_length) end, fn -> JR.lset(f, :offset, JR.int32(JR.lget(f, :offset) + JR.get(this, :width))) end, fn ->
                JR.arraycopy(JR.get(this, :pixels), 0, JR.get(this, :pixels), JR.lget(f, :offset), JR.get(this, :width))
            end)
        end
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, JR.get(this, :width), p_x, (if JR.get(this, :topAligned), do: p_y, else: JR.int32(p_y - div(JR.get(this, :trackHeight), 2))), JR.get(this, :width), JR.get(this, :trackHeight), true])
    end)
  end


  def jm_edge(this, p_graphics, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_left = max(p_x, JR.call(p_graphics, :jm_getClipX, []))
        l_top = max(p_y, JR.call(p_graphics, :jm_getClipY, []))
        l_right = min(JR.int32(p_x + p_width), JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, [])))
        l_bottom = min(JR.int32(p_y + p_height), JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, [])))
        if ((l_left >= l_right) || (l_top >= l_bottom)) do
            throw({:jreturn, nil})
        end
        l_length = JR.int32((JR.int32(l_right - l_left)) * (JR.int32(l_bottom - l_top)))
        if ((l_length > JR.alength(JR.get(this, :pixels))) || (JR.get(this, :lineColor) != JR.get(this, :color))) do
            JR.rput(this, :pixels, JR.anew(l_length, 0, "I"))
            JR.put(this, :lineColor, JR.get(this, :color))
            Arrays.jm_fill(JR.get(this, :pixels), Bitwise.bor(JR.int32(0xff000000), JR.get(this, :color)))
        end
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, JR.int32(l_right - l_left), l_left, l_top, JR.int32(l_right - l_left), JR.int32(l_bottom - l_top), true])
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.get(this, :border) do
            if JR.get(this, :drawBorder) do
                JR.lset(f, :width, JR.int32(JR.get(this, :right) - JR.get(this, :left)))
                l_height = JR.int32(JR.get(this, :bottom) - JR.get(this, :top))
                __MODULE__.jm_edge(this, p_graphics, JR.int32(p_x + JR.get(this, :left)), JR.int32(p_y + JR.get(this, :top)), JR.lget(f, :width), JR.get(this, :thickness))
                __MODULE__.jm_edge(this, p_graphics, JR.int32(p_x + JR.get(this, :left)), JR.int32(JR.int32(p_y + JR.get(this, :bottom)) - JR.get(this, :thickness)), JR.lget(f, :width), JR.get(this, :thickness))
                __MODULE__.jm_edge(this, p_graphics, JR.int32(p_x + JR.get(this, :left)), JR.int32(p_y + JR.get(this, :top)), JR.get(this, :thickness), l_height)
                __MODULE__.jm_edge(this, p_graphics, JR.int32(JR.int32(p_x + JR.get(this, :right)) - JR.get(this, :thickness)), JR.int32(p_y + JR.get(this, :top)), JR.get(this, :thickness), l_height)
            end
            throw({:jreturn, nil})
        end
        if ((JR.get(this, :readOnly) && !JR.get(this, :checkbox)) && ((JR.get(this, :topAligned) || (JR.get(this, :trackHeight) >= JR.get(this, :size))))) do
            __MODULE__.jm_paintMeter(this, p_graphics, p_x, p_y)
            throw({:jreturn, nil})
        end
        l_radius = div(JR.get(this, :size), 2)
        JR.lset(f, :width, (if JR.get(this, :checkbox), do: JR.get(this, :size), else: JR.int32(JR.get(this, :width) + JR.get(this, :size))))
        if ((JR.lget(f, :width) <= 0) || (JR.get(this, :size) <= 0)) do
            throw({:jreturn, nil})
        end
        if (JR.alength(JR.get(this, :pixels)) != JR.int32(JR.lget(f, :width) * JR.get(this, :size))) do
            JR.rput(this, :pixels, JR.anew(JR.int32(JR.lget(f, :width) * JR.get(this, :size)), 0, "I"))
        end
        l_thumb = JR.int32(l_radius + ((if (JR.get(this, :high) > JR.get(this, :low)), do: JR.int32(JR.jround(JR.fdiv(((JR.get(this, :width) * 1.0) * ((JR.get(this, :value) - JR.get(this, :low)))), ((JR.get(this, :high) - JR.get(this, :low)))))), else: 0)))
        l_ink = Bitwise.bor(JR.int32(0xff000000), JR.get(this, :color))
        (jloop_n73117 = fn jloop_n73117, l_row ->
          if (l_row < JR.get(this, :size)) do
            (jloop_n73125 = fn jloop_n73125, l_column ->
              if (l_column < JR.lget(f, :width)) do
                JR.lset(f, :pixel, 0)
                if JR.get(this, :checkbox) do
                    l_edge = ((((l_row < 2) || (l_column < 2)) || (l_row >= JR.int32(JR.get(this, :size) - 2))) || (l_column >= JR.int32(JR.get(this, :size) - 2)))
                    l_tick = (((JR.jabs((JR.add(l_row, JR.jabs(JR.int32(l_column - div(JR.get(this, :size), 3)))) - div(JR.int32(JR.get(this, :size) * 2), 3))) <= 1) && (l_column >= div(JR.get(this, :size), 6))) && (l_column < div(JR.int32(JR.get(this, :size) * 5), 6)))
                    JR.lset(f, :pixel, (if (l_edge || ((JR.get(this, :checked) && !l_tick))), do: l_ink, else: JR.int32(0xffffffff)))
                else
                    l_dx = JR.int32(l_column - l_thumb)
                    l_dy = JR.int32(l_row - l_radius)
                    if (JR.int32(JR.int32(l_dx * l_dx) + JR.int32(l_dy * l_dy)) <= JR.int32(l_radius * l_radius)) do
                        JR.lset(f, :pixel, l_ink)
                    else
                        if ((((l_column >= l_radius) && (l_column < JR.int32(JR.lget(f, :width) - l_radius))) && (l_row >= JR.int32(l_radius - div(JR.get(this, :trackHeight), 2)))) && (l_row < JR.int32(JR.int32(l_radius - div(JR.get(this, :trackHeight), 2)) + JR.get(this, :trackHeight)))) do
                        JR.lset(f, :pixel, (if (l_column < l_thumb), do: l_ink, else: JR.int32(0xff9ba9b8)))
                    end
                    end
                end
                JR.aset(JR.get(this, :pixels), JR.int32(JR.int32(l_row * JR.lget(f, :width)) + l_column), JR.lget(f, :pixel))
                jloop_n73125.(jloop_n73125, JR.int32(l_column + 1))
              end
            end
            jloop_n73125.(jloop_n73125, 0))
            jloop_n73117.(jloop_n73117, JR.int32(l_row + 1))
          end
        end
        jloop_n73117.(jloop_n73117, 0))
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, JR.lget(f, :width), (if JR.get(this, :checkbox), do: p_x, else: JR.int32(p_x - l_radius)), (if JR.get(this, :checkbox), do: p_y, else: JR.int32(p_y - l_radius)), JR.lget(f, :width), JR.get(this, :size), true])
    end)
  end
end


