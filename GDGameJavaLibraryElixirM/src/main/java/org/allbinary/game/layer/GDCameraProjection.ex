# Generated Code Do Not Modify
# package org.allbinary.game.layer

defmodule GDCameraProjection do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_install, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_prepareSprite), do: IndexedAnimation
  def jparam_type(:jm_labelButtons), do: BasicArrayList
  def jparam_type(:jm_beginLighting), do: Graphics
  def jparam_type(:jm_publishFrame), do: Graphics
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDCameraProjection.jnew()) end)
    end)
    nil
  end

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
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDCameraProjection.jstatic_instance()
  end


  def jm_install(p_projection) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDCameraProjection.jstatic_set_instance(p_projection)
    end)
  end


  def jm_prepareSprite(this, p_animation) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_beginOpacity(this, p_graphics, p_fraction) when is_number(p_fraction) do
    p_fraction = JR.f32(p_fraction)
    _ = this
    1.0
  end


  def jm_endOpacity(this, p_graphics, p_previous) when is_number(p_previous) do
    p_previous = JR.f32(p_previous)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_textBackdrop(this, p_layer, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_labelButtons(this, p_buttons) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_beginLighting(this, p_graphics) do
    _ = this
    p_graphics
  end


  def jm_finishLighting(this, p_screen, p_scene) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_publishFrame(this, p_scene) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_readFrame(this, p_graphics, p_pixels, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    _ = this
    false
  end


  def jm_clipViewport(this, p_graphics, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_clipRect, [p_x, p_y, p_width, p_height])
        throw({:jreturn, 0})
    end)
  end


  def jm_restoreViewport(this, p_graphics, p_saved, p_x, p_y, p_width, p_height) when is_integer(p_saved) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_setClip, [p_x, p_y, p_width, p_height])
    end)
  end


  def jm_viewport(this, p_graphics, p_x, p_y, p_scaleX, p_scaleY) when is_integer(p_x) and is_integer(p_y) and is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    _ = this
    false
  end


  def jm_supportsSliderRotation(this) do
    _ = this
    false
  end


  def jm_rotateSlider(this, p_graphics, p_zoom, p_angle, p_centerX, p_centerY) when is_number(p_zoom) and is_integer(p_angle) and is_integer(p_centerX) and is_integer(p_centerY) do
    p_zoom = p_zoom * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_supportsWidthScale(this) do
    _ = this
    false
  end


  def jm_scaleWidth(this, p_graphics, p_widthScale, p_originX) when is_number(p_widthScale) and is_integer(p_originX) do
    p_widthScale = JR.f32(p_widthScale)
    _ = this
    p_graphics
  end


  def jm_reflect(this, p_graphics, p_zoom, p_y, p_height) when is_number(p_zoom) and is_integer(p_y) and is_integer(p_height) do
    p_zoom = p_zoom * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_transform, [p_graphics, p_zoom])
    end)
  end


  def jm_transform(this, p_graphics, p_zoom) when is_number(p_zoom) do
    p_zoom = p_zoom * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


