# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDRecolorizer

defmodule Hsl do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :hue, 0.0)
    JR.put(this, :saturation, 0.0)
    JR.put(this, :lightness, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_color) when is_integer(p_color) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_color)
    this
  end

  def jinit(this, p_color) when is_integer(p_color) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_set(this, p_color)
    end)
  end


  def jm_set(this, p_color) when is_integer(p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_r = (((Bitwise.band(Bitwise.bsr(p_color, 16), 255)) * 1.0) / 255.0)
        l_g = (((Bitwise.band(Bitwise.bsr(p_color, 8), 255)) * 1.0) / 255.0)
        l_b = (((Bitwise.band(p_color, 255)) * 1.0) / 255.0)
        l_high = max(l_r, max(l_g, l_b))
        l_low = min(l_r, min(l_g, l_b))
        l_range = (l_high - l_low)
        JR.put(this, :lightness, (((l_high + l_low)) / 2.0))
        if (l_range == 0.0) do
            JR.put(this, :hue, 0.0)
            JR.put(this, :saturation, 0.0)
        else
            JR.put(this, :saturation, JR.fdiv(l_range, ((if (JR.get(this, :lightness) > 0.5), do: ((2.0 - l_high) - l_low), else: (l_high + l_low)))))
            if (l_high == l_r) do
                JR.put(this, :hue, (JR.fdiv(((l_g - l_b)), l_range) + (((if (l_g < l_b), do: 6, else: 0)) * 1.0)))
            else
                if (l_high == l_g) do
                JR.put(this, :hue, (JR.fdiv(((l_b - l_r)), l_range) + 2.0))
            else
                JR.put(this, :hue, (JR.fdiv(((l_r - l_g)), l_range) + 4.0))
            end
            end
            JR.put(this, :hue, JR.fdiv(JR.get(this, :hue), 6.0))
        end
    end)
  end
end


