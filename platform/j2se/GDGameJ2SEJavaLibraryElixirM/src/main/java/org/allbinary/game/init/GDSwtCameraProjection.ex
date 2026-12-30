# Generated Code Do Not Modify
# package org.allbinary.game.init

defmodule GDSwtCameraProjection do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCameraProjection
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    GDCameraProjection.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_readFrame(this, p_graphics, p_pixels, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(p_graphics, SwtDisplayGraphics)) do
            throw({:jreturn, false})
        end
        l_display = p_graphics
        if !(JR.instance_of(JR.call(l_display, :jm_getImage, []), SwtMutableImage)) do
            throw({:jreturn, false})
        end
        l_image = JR.call(l_display, :jm_getImage, [])
        if ((JR.call(l_image, :jm_getWidth, []) < p_width) || (JR.call(l_image, :jm_getHeight, []) < p_height)) do
            throw({:jreturn, false})
        end
        l_data = JR.call((JR.call(l_image, :jm_getImage, [])), :jm_getImageData, [])
        if !JR.get(JR.get(l_data, :palette), :isDirect) do
            throw({:jreturn, false})
        end
        (jloop_n67475 = fn jloop_n67475, l_y ->
          if (l_y < p_height) do
            JR.call(l_data, :jm_getPixels, [0, l_y, p_width, p_pixels, JR.int32(l_y * p_width)])
            jloop_n67475.(jloop_n67475, JR.int32(l_y + 1))
          end
        end
        jloop_n67475.(jloop_n67475, 0))
        l_red = JR.get(JR.get(l_data, :palette), :redMask)
        l_green = JR.get(JR.get(l_data, :palette), :greenMask)
        l_blue = JR.get(JR.get(l_data, :palette), :blueMask)
        if (((l_red != JR.int32(0xff0000)) || (l_green != JR.int32(0xff00))) || (l_blue != JR.int32(0xff))) do
            l_r = J.Integer.jm_numberOfTrailingZeros(l_red)
            l_g = J.Integer.jm_numberOfTrailingZeros(l_green)
            l_b = J.Integer.jm_numberOfTrailingZeros(l_blue)
            (jloop_n68023 = fn jloop_n68023, l_i ->
              if (l_i < JR.int32(p_width * p_height)) do
                l_pixel = JR.aget(p_pixels, l_i)
                JR.aset(p_pixels, l_i, Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl((JR.ushr((Bitwise.band(l_pixel, l_red)), Bitwise.band(l_r, 31))), 16))), (JR.int32(Bitwise.bsl((JR.ushr((Bitwise.band(l_pixel, l_green)), Bitwise.band(l_g, 31))), 8)))), (JR.ushr((Bitwise.band(l_pixel, l_blue)), Bitwise.band(l_b, 31)))))
                jloop_n68023.(jloop_n68023, JR.int32(l_i + 1))
              end
            end
            jloop_n68023.(jloop_n68023, 0))
        end
        throw({:jreturn, true})
    end)
  end

  def jm_readFrame(this, a1, a2, a3, a4), do: JR.scall(GDCameraProjection, :jm_readFrame, [this, a1, a2, a3, a4])


  def jm_viewport(this, p_graphics, p_x, p_y, p_scaleX, p_scaleY) when is_integer(p_x) and is_integer(p_y) and is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(p_graphics, SwtDisplayGraphics)) do
            throw({:jreturn, false})
        end
        l_transform = Transform.jnew(Display.jm_getDefault())
        try do
            JR.call(l_transform, :jm_setElements, [p_scaleX, 0, 0, p_scaleY, p_x, p_y])
            JR.call(JR.get((p_graphics), :g), :jm_setTransform, [l_transform])
        after
            JR.call(l_transform, :jm_dispose, [])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_viewport(this, a1, a2, a3, a4, a5), do: JR.scall(GDCameraProjection, :jm_viewport, [this, a1, a2, a3, a4, a5])


  def jm_supportsSliderRotation(this) do
    _ = this
    true
  end


  def jm_rotateSlider(this, p_graphics, p_zoom, p_angle, p_centerX, p_centerY) when is_number(p_zoom) and is_integer(p_angle) and is_integer(p_centerX) and is_integer(p_centerY) do
    p_zoom = p_zoom * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(p_graphics, SwtDisplayGraphics)) do
            throw({:jreturn, nil})
        end
        l_matrix = Transform.jnew(Display.jm_getDefault())
        try do
            l_swt = p_graphics
            l_util = GDUtil.jm_getInstance()
            l_scale = JR.f32(p_zoom)
            JR.call(l_matrix, :jm_setElements, [l_scale, 0, 0, l_scale, ((JR.i2f(JR.call(l_util, :jm_SceneWindowWidth, [])) * ((1.0 - l_scale))) / 2.0), ((JR.i2f(JR.call(l_util, :jm_SceneWindowHeight, [])) * ((1.0 - l_scale))) / 2.0)])
            JR.call(l_matrix, :jm_translate, [p_centerX, p_centerY])
            JR.call(l_matrix, :jm_rotate, [p_angle])
            JR.call(l_matrix, :jm_translate, [JR.int32(-p_centerX), JR.int32(-p_centerY)])
            JR.call(JR.get(l_swt, :g), :jm_setTransform, [l_matrix])
        after
            JR.call(l_matrix, :jm_dispose, [])
        end
    end)
  end

  def jm_rotateSlider(this, a1, a2, a3, a4, a5), do: JR.scall(GDCameraProjection, :jm_rotateSlider, [this, a1, a2, a3, a4, a5])


  def jm_supportsWidthScale(this) do
    _ = this
    true
  end


  def jm_scaleWidth(this, p_graphics, p_widthScale, p_originX) when is_number(p_widthScale) and is_integer(p_originX) do
    p_widthScale = JR.f32(p_widthScale)
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(p_graphics, SwtDisplayGraphics)) do
            throw({:jreturn, p_graphics})
        end
        throw({:jreturn, WidthGraphics.jnew(p_graphics, p_widthScale, p_originX)})
    end)
  end

  def jm_scaleWidth(this, a1, a2, a3), do: JR.scall(GDCameraProjection, :jm_scaleWidth, [this, a1, a2, a3])


  def jm_reflect(this, p_graphics, p_zoom, p_y, p_height) when is_number(p_zoom) and is_integer(p_y) and is_integer(p_height) do
    p_zoom = p_zoom * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(p_graphics, SwtDisplayGraphics)) do
            throw({:jreturn, nil})
        end
        l_matrix = Transform.jnew(Display.jm_getDefault())
        try do
            l_util = GDUtil.jm_getInstance()
            l_scale = JR.f32(p_zoom)
            JR.call(l_matrix, :jm_setElements, [l_scale, 0, 0, -l_scale, ((JR.i2f(JR.call(l_util, :jm_SceneWindowWidth, [])) * ((1.0 - l_scale))) / 2.0), (((JR.i2f(JR.call(l_util, :jm_SceneWindowHeight, [])) * ((1.0 - l_scale))) / 2.0) + (JR.i2f((JR.int32(JR.int32(2 * p_y) + p_height))) * l_scale))])
            JR.call(JR.get((p_graphics), :g), :jm_setTransform, [l_matrix])
        after
            JR.call(l_matrix, :jm_dispose, [])
        end
    end)
  end

  def jm_reflect(this, a1, a2, a3, a4), do: JR.scall(GDCameraProjection, :jm_reflect, [this, a1, a2, a3, a4])


  def jm_transform(this, p_graphics, p_zoom) when is_number(p_zoom) do
    p_zoom = p_zoom * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(p_graphics, SwtDisplayGraphics)) do
            throw({:jreturn, nil})
        end
        l_matrix = Transform.jnew(Display.jm_getDefault())
        try do
            l_util = GDUtil.jm_getInstance()
            l_scale = JR.f32(p_zoom)
            JR.call(l_matrix, :jm_setElements, [l_scale, 0, 0, l_scale, ((JR.i2f(JR.call(l_util, :jm_SceneWindowWidth, [])) * ((1.0 - l_scale))) / 2.0), ((JR.i2f(JR.call(l_util, :jm_SceneWindowHeight, [])) * ((1.0 - l_scale))) / 2.0)])
            JR.call(JR.get((p_graphics), :g), :jm_setTransform, [l_matrix])
        after
            JR.call(l_matrix, :jm_dispose, [])
        end
    end)
  end

  def jm_transform(this, a1, a2), do: JR.scall(GDCameraProjection, :jm_transform, [this, a1, a2])
end


