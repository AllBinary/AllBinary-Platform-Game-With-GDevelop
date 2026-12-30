# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDRecolorizer

defmodule Rule do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_clamp, 1), do: true
  def jstatic_method?(:jm_wrap, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_matches), do: Hsl
  def jparam_type(:jm_rgb), do: Hsl
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :from, nil)
    JR.put(this, :to, nil)
    JR.put(this, :hueScope, 0.0)
    JR.put(this, :saturationScope, 0.0)
    JR.put(this, :lightnessScope, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_from, p_to, p_hue, p_saturation, p_lightness) when is_integer(p_from) and is_integer(p_to) and is_number(p_hue) and is_number(p_saturation) and is_number(p_lightness) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_from, p_to, p_hue, p_saturation, p_lightness)
    this
  end

  def jinit(this, p_from, p_to, p_hue, p_saturation, p_lightness) when is_integer(p_from) and is_integer(p_to) and is_number(p_hue) and is_number(p_saturation) and is_number(p_lightness) do
    p_hue = p_hue * 1.0
    p_saturation = p_saturation * 1.0
    p_lightness = p_lightness * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :from, Hsl.jnew(p_from))
        JR.rput(this, :to, Hsl.jnew(p_to))
        JR.put(this, :hueScope, max(0, (p_hue / 360.0)))
        JR.put(this, :saturationScope, max(0, (p_saturation / 100.0)))
        JR.put(this, :lightnessScope, max(0, (p_lightness / 100.0)))
    end)
  end


  def jm_clamp(p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    max(0, min(1, p_value))
  end


  def jm_wrap(p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    (p_value - :math.floor(p_value))
  end


  def jm_matches(this, p_pixel) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_difference = (Rule.jm_wrap(((JR.get(p_pixel, :hue) - JR.get(JR.get(this, :from), :hue)) + 0.5)) - 0.5)
        throw({:jreturn, (((((JR.get(this, :hueScope) >= 0.5) || (abs(l_difference) <= JR.get(this, :hueScope)))) && (abs((JR.get(p_pixel, :saturation) - JR.get(JR.get(this, :from), :saturation))) <= JR.get(this, :saturationScope))) && (abs((JR.get(p_pixel, :lightness) - JR.get(JR.get(this, :from), :lightness))) <= JR.get(this, :lightnessScope)))})
    end)
  end


  def jm_rgb(this, p_pixel) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hue = (360 * ((if (JR.get(p_pixel, :saturation) == 0.0), do: JR.get(JR.get(this, :to), :hue), else: Rule.jm_wrap(((JR.get(p_pixel, :hue) - JR.get(JR.get(this, :from), :hue)) + JR.get(JR.get(this, :to), :hue))))))
        l_saturation = (if (JR.get(p_pixel, :lightness) > 0.999), do: JR.get(JR.get(this, :to), :saturation), else: Rule.jm_clamp(((JR.get(p_pixel, :saturation) + JR.get(JR.get(this, :to), :saturation)) - JR.get(JR.get(this, :from), :saturation))))
        l_lightness = Rule.jm_clamp(((JR.get(p_pixel, :lightness) + JR.get(JR.get(this, :to), :lightness)) - JR.get(JR.get(this, :from), :lightness)))
        throw({:jreturn, Bitwise.bor(Bitwise.bor(JR.int32(Bitwise.bsl(GDInstructionOperands.jm_channel(l_hue, l_saturation, l_lightness, 0), 16)), JR.int32(Bitwise.bsl(GDInstructionOperands.jm_channel(l_hue, l_saturation, l_lightness, 8), 8))), GDInstructionOperands.jm_channel(l_hue, l_saturation, l_lightness, 4))})
    end)
  end
end


