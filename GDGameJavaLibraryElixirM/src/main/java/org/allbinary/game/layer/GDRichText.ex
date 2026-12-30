# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Text properties used by BBText and label-effect events. 
defmodule GDRichText do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_install, 1), do: true
  def jstatic_method?(:jm_rgb, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)
def jstatic_renderer(), do: JR.static_get(__MODULE__, :renderer, fn -> nil end)
  def jstatic_set_renderer(value), do: JR.static_put(__MODULE__, :renderer, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(GDRichText.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :renderer, fn -> jstatic_set_renderer(GDRichText_Renderer.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :markup, false)
    JR.put(this, :family, nil)
    JR.put(this, :align, nil)
    JR.put(this, :size, 0)
    JR.put(this, :fontScale, 0.0)
    JR.put(this, :fontPixels, 0.0)
    JR.put(this, :naturalWrap, 0.0)
    JR.put(this, :wrap, 0)
    JR.put(this, :color, 0)
    JR.put(this, :outline, 0)
    JR.put(this, :outlineWidth, 0)
    JR.put(this, :shadow, false)
    JR.put(this, :shadowColor, 0)
    JR.put(this, :distance, 0)
    JR.put(this, :direction, 0.0)
    JR.put(this, :drawnLines, 0)
    JR.put(this, :drawnStyles, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :family, "Arial")
        JR.rput(this, :align, "left")
        JR.put(this, :size, 24)
        JR.put(this, :fontScale, 1.0)
        JR.put(this, :fontPixels, 24.0)
        
        
        JR.put(this, :color, JR.int32(0xffffff))
        
        
        
        
        
        
        
        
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


  def jm_install(p_renderer) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDRichText.jstatic_set_renderer(p_renderer)
    end)
  end


  def jm_refreshDimensions(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :size, max(1, JR.int32(JR.jround((JR.get(this, :fontPixels) * JR.get(this, :fontScale))))))
        JR.put(this, :wrap, max(0, JR.int32(JR.jround((JR.get(this, :naturalWrap) * JR.get(this, :fontScale))))))
    end)
  end


  def jm_configure(this, p_font, p_alignment, p_fontSize, p_color, p_width) when (is_binary(p_font) or is_nil(p_font)) and (is_binary(p_alignment) or is_nil(p_alignment)) and is_integer(p_fontSize) and is_integer(p_color) and is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :markup, true)
        JR.rput(this, :family, p_font)
        JR.rput(this, :align, p_alignment)
        JR.put(this, :size, p_fontSize)
        JR.put(this, :fontPixels, (p_fontSize * 1.0))
        JR.put(this, :naturalWrap, (p_width * 1.0))
        JR.put(this, :color, p_color)
        JR.put(this, :wrap, p_width)
    end)
  end


  def jm_configureOutlined(this, p_alignment, p_fontSize, p_color, p_width, p_strokeColor, p_strokeWidth) when (is_binary(p_alignment) or is_nil(p_alignment)) and is_integer(p_fontSize) and is_integer(p_color) and is_integer(p_width) and (is_binary(p_strokeColor) or is_nil(p_strokeColor)) and is_integer(p_strokeWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_configure(this, JR.get(this, :family), p_alignment, p_fontSize, p_color, p_width)
        JR.put(this, :markup, false)
        JR.put(this, :outline, GDRichText.jm_rgb(p_strokeColor))
        JR.put(this, :outlineWidth, p_strokeWidth)
    end)
  end


  def jm_rgb(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if String.starts_with?(p_value, "\#") do
            throw({:jreturn, JR.parse_integer(JR.substring(p_value, 1), 16, 32)})
        end
        l_first = JR.index_of(p_value, ?;)
        l_last = JR.call(p_value, :jm_lastIndexOf, [?;])
        if ((l_first <= 0) || (l_first == l_last)) do
            throw({:jexception, JR.exception("IllegalArgumentException", p_value)})
        end
        throw({:jreturn, JR.bit_or(JR.bit_or((JR.int32(Bitwise.bsl(JR.parse_integer(JR.substring(p_value, 0, l_first), 10, 32), 16))), (JR.int32(Bitwise.bsl(JR.parse_integer(JR.substring(p_value, JR.int32(l_first + 1), l_last), 10, 32), 8)))), JR.parse_integer(JR.substring(p_value, JR.int32(l_last + 1)), 10, 32))})
    end)
  end


  def jm_paint(this, p_graphics, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    _ = this
    JR.call(GDRichText.jstatic_renderer(), :jm_paint, [this, p_graphics, p_layer, p_x, p_y])
  end
end


