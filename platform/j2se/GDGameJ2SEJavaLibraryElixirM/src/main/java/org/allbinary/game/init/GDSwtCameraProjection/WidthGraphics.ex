# Generated Code Do Not Modify
# package org.allbinary.game.init.GDSwtCameraProjection

defmodule WidthGraphics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SwtDisplayGraphics
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :scale, 0.0)
    JR.put(this, :origin, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_graphics, p_scale, p_origin) when is_number(p_scale) and is_integer(p_origin) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_graphics, p_scale, p_origin)
    this
  end

  def jinit(this, p_graphics, p_scale, p_origin) when is_number(p_scale) and is_integer(p_origin) do
    p_scale = JR.f32(p_scale)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        SwtDisplayGraphics.jinit(this, JR.get(p_graphics, :g), JR.call(p_graphics, :jm_getImage, []))
        WidthGraphics.jinitfields(this)
        JR.put(this, :scale, p_scale)
        JR.put(this, :origin, p_origin)
    end)
  end


  def jm_drawImage(this, p_image, p_x, p_y, p_anchor) when is_integer(p_x) and is_integer(p_y) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_sourceWidth = JR.call(p_image, :jm_getWidth, [])
        l_height = JR.call(p_image, :jm_getHeight, [])
        l_width = JR.jroundf((JR.i2f(l_sourceWidth) * JR.get(this, :scale)))
        if (l_width <= 0) do
            throw({:jreturn, nil})
        end
        l_left = JR.add(JR.get(this, :origin), JR.jroundf((JR.i2f((JR.int32(p_x - JR.get(this, :origin)))) * JR.get(this, :scale))))
        l_dx = (if ((JR.bit_and(p_anchor, Graphics.jstatic_RIGHT())) != 0), do: l_width, else: (if ((JR.bit_and(p_anchor, Graphics.jstatic_HCENTER())) != 0), do: div(l_width, 2), else: 0))
        l_dy = (if ((JR.bit_and(p_anchor, Graphics.jstatic_BOTTOM())) != 0), do: l_height, else: (if ((JR.bit_and(p_anchor, Graphics.jstatic_VCENTER())) != 0), do: div(l_height, 2), else: 0))
        JR.call(JR.get(this, :g), :jm_drawImage, [JR.call(p_image, :jm_getImage, []), 0, 0, l_sourceWidth, l_height, JR.int32(l_left - l_dx), JR.int32(p_y - l_dy), l_width, l_height])
    end)
  end

  def jm_drawImage(this, a1, a2, a3, a4), do: JR.scall(SwtDisplayGraphics, :jm_drawImage, [this, a1, a2, a3, a4])
end


