# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
defmodule GDFlashTransition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(JR.anew(0, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :clock, nil)
    JR.put(this, :start, 0)
    JR.put(this, :duration, 0)
    JR.put(this, :color, 0)
    JR.put(this, :opacity, 0)
    JR.put(this, :type, nil)
    JR.put(this, :direction, nil)
    JR.put(this, :row, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        JR.rput(this, :row, JR.anew(0, 0, "I"))
    nil
  end


  def jnew(p_clock, p_color, p_seconds, p_type, p_direction, p_opacity) when is_integer(p_color) and is_number(p_seconds) and (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_direction) or is_nil(p_direction)) and is_integer(p_opacity) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_clock, p_color, p_seconds, p_type, p_direction, p_opacity)
    this
  end

  def jinit(this, p_clock, p_color, p_seconds, p_type, p_direction, p_opacity) when is_integer(p_color) and is_number(p_seconds) and (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_direction) or is_nil(p_direction)) and is_integer(p_opacity) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :clock, p_clock)
        JR.put(this, :start, JR.call(p_clock, :jm_sceneTime, []))
        JR.put(this, :duration, max(0, JR.jround((p_seconds * 1000.0))))
        JR.put(this, :color, Bitwise.band(p_color, JR.int32(0xffffff)))
        JR.put(this, :opacity, (if (p_opacity <= 0), do: 255, else: min(255, p_opacity)))
        JR.rput(this, :type, (if (p_type == ""), do: "Flash", else: p_type))
        JR.rput(this, :direction, p_direction)
    end)
  end


  def jm_ended(this) do
    _ = this
    (JR.int64(JR.call(JR.get(this, :clock), :jm_sceneTime, []) - JR.get(this, :start)) >= JR.get(this, :duration))
  end


  def jm_progress(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_elapsed = max(0, JR.int64(JR.call(JR.get(this, :clock), :jm_sceneTime, []) - JR.get(this, :start)))
        l_t = (if (JR.get(this, :duration) == 0), do: 1, else: min(1.0, JR.fdiv((l_elapsed * 1.0), (JR.get(this, :duration) * 1.0))))
        if (JR.get(this, :direction) == "Backward") do
            throw({:jreturn, (1.0 - l_t)})
        end
        if (JR.get(this, :direction) == "Both") do
            throw({:jreturn, min((2.0 * l_t), (2.0 * ((1.0 - l_t))))})
        end
        throw({:jreturn, l_t})
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_progress = __MODULE__.jm_progress(this)
        if (l_progress <= 0.0) do
            throw({:jreturn, nil})
        end
        l_left = JR.call(p_graphics, :jm_getClipX, [])
        l_top = JR.call(p_graphics, :jm_getClipY, [])
        l_width = JR.call(p_graphics, :jm_getClipWidth, [])
        l_height = JR.call(p_graphics, :jm_getClipHeight, [])
        if ((l_width <= 0) || (l_height <= 0)) do
            throw({:jreturn, nil})
        end
        l_alpha = (if (JR.get(this, :type) == "Flash"), do: JR.int32(JR.jround((l_progress * (JR.get(this, :opacity) * 1.0)))), else: JR.get(this, :opacity))
        if (l_alpha == 0) do
            throw({:jreturn, nil})
        end
        l_w = (if (JR.get(this, :type) == "Horizontal"), do: JR.int32(JR.jround((l_progress * (l_width * 1.0)))), else: l_width)
        l_h = (if (JR.get(this, :type) == "Vertical"), do: JR.int32(JR.jround((l_progress * (l_height * 1.0)))), else: l_height)
        if ((l_w == 0) || (l_h == 0)) do
            throw({:jreturn, nil})
        end
        l_circle = ((JR.get(this, :type) == "Circular") && (l_progress < 1.0))
        l_radius = JR.int32(JR.d2i(:math.ceil(((((JR.hypot(l_width, l_height) * 0.5) + 1.0)) * l_progress))))
        if (l_alpha == 255) do
            l_original = JR.call(p_graphics, :jm_getColor, [])
            try do
                JR.call(p_graphics, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), JR.get(this, :color))])
                if l_circle do
                    JR.call(p_graphics, :jm_fillArc, [JR.int32(JR.int32(l_left + div(l_width, 2)) - l_radius), JR.int32(JR.int32(l_top + div(l_height, 2)) - l_radius), JR.int32(l_radius * 2), JR.int32(l_radius * 2), 0, 360])
                else
                    JR.call(p_graphics, :jm_fillRect, [l_left, l_top, l_w, l_h])
                end
            after
                JR.call(p_graphics, :jm_setColor, [l_original])
            end
            throw({:jreturn, nil})
        end
        if (JR.alength(JR.get(this, :row)) < l_w) do
            JR.rput(this, :row, JR.anew(l_w, 0, "I"))
        end
        Arrays.jm_fill(JR.get(this, :row), Bitwise.bor((JR.int32(Bitwise.bsl(l_alpha, 24))), JR.get(this, :color)))
        JR.lset(f, :y, 0)
        JR.jfor(fn -> (JR.lget(f, :y) < l_h) end, fn -> JR.lpostinc(f, :y, 1, :int32) end, fn ->
            JR.lset(f, :inset, 0)
            if l_circle do
                l_dy = JR.int32(JR.lget(f, :y) - div(l_height, 2))
                if (JR.jabs(l_dy) >= l_radius) do
                    throw(:jcontinue)
                end
                l_half = JR.int32(JR.d2i(:math.sqrt((((l_radius * 1.0) * (l_radius * 1.0)) - ((l_dy * 1.0) * (l_dy * 1.0))))))
                JR.lset(f, :inset, max(0, JR.int32(div(l_width, 2) - l_half)))
            end
            JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :row), 0, l_w, JR.int32(l_left + JR.lget(f, :inset)), JR.int32(l_top + JR.lget(f, :y)), JR.int32(l_w - JR.int32(2 * JR.lget(f, :inset))), 1, true])
        end)
    end)
  end
end


