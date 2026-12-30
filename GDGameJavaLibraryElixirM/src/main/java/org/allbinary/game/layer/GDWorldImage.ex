# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Unscaled single-frame scene images, projected around the sprite center. 
defmodule GDWorldImage do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_install, 1), do: true
  def jstatic_method?(:jm_load, 1), do: true
  def jstatic_method?(:jm_panelCoordinate, 6), do: true
  def jstatic_method?(:jm_tint, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_loader(), do: JR.static_get(__MODULE__, :loader, fn -> nil end)
  def jstatic_set_loader(value), do: JR.static_put(__MODULE__, :loader, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :loader, fn -> jstatic_set_loader(Source.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :source, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :original, nil)
    JR.put(this, :suppliedFrame, false)
    JR.put(this, :rotated, nil)
    JR.put(this, :lastWidth, 0)
    JR.put(this, :lastHeight, 0)
    JR.put(this, :lastAngle, 0)
    JR.put(this, :panelPixels, nil)
    JR.put(this, :panelWidth, 0)
    JR.put(this, :panelHeight, 0)
    JR.put(this, :panelBorders, nil)
    JR.put(this, :tiledPanel, false)
    JR.put(this, :lastAlpha, 0)
    JR.put(this, :translucent, nil)
    JR.put(this, :repeated, nil)
    JR.put(this, :lastTint, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :original, JR.anew(0, 0, "I"))
        
        JR.rput(this, :rotated, JR.anew(0, 0, "I"))
        
        
        JR.put(this, :lastAngle, -1)
        JR.rput(this, :panelPixels, JR.anew(0, 0, "I"))
        
        
        JR.rput(this, :panelBorders, JR.anew(0, 0, "I"))
        
        JR.put(this, :lastAlpha, 255)
        JR.rput(this, :translucent, JR.anew(0, nil))
        JR.rput(this, :repeated, JR.anew(0, nil))
        JR.put(this, :lastTint, JR.int32(0xffffffff))
    nil
  end


  def jm_setFrame(this, p_pixels) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(p_pixels) != JR.int32(JR.get(this, :width) * JR.get(this, :height))) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Incorrect frame dimensions")})
        end
        if (JR.alength(JR.get(this, :original)) != JR.alength(p_pixels)) do
            JR.rput(this, :original, JR.anew(JR.alength(p_pixels), 0, "I"))
        end
        JR.arraycopy(p_pixels, 0, JR.get(this, :original), 0, JR.alength(p_pixels))
        JR.put(this, :suppliedFrame, true)
        JR.put(this, :lastAngle, -1)
    end)
  end


  def jm_install(p_loader) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDWorldImage.jstatic_set_loader(p_loader)
    end)
  end


  def jm_load(p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.class_init(__MODULE__)
    JR.call(GDWorldImage.jstatic_loader(), :jm_load, [p_resource])
  end


  def jnew(p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resource)
    this
  end

  def jnew(p_image) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image)
    this
  end

  def jinit(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, GDWorldImage.jm_load(p_resource))
        JR.put(this, :width, JR.call(JR.get(this, :source), :jm_getWidth, []))
        JR.put(this, :height, JR.call(JR.get(this, :source), :jm_getHeight, []))
    end)
  end

  def jinit(this, p_image) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, p_image)
        JR.put(this, :width, JR.call(p_image, :jm_getWidth, []))
        JR.put(this, :height, JR.call(p_image, :jm_getHeight, []))
    end)
  end
  def jctors_1(), do: [{:jctor_N66785, [String]}, {:jctor_N67016, [MidpImage]}]


  def jctor_N66785(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, GDWorldImage.jm_load(p_resource))
        JR.put(this, :width, JR.call(JR.get(this, :source), :jm_getWidth, []))
        JR.put(this, :height, JR.call(JR.get(this, :source), :jm_getHeight, []))
    end)
  end

  def jctor_N67016(this, p_image) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, p_image)
        JR.put(this, :width, JR.call(p_image, :jm_getWidth, []))
        JR.put(this, :height, JR.call(p_image, :jm_getHeight, []))
    end)
  end


  def jm_getSource(this) do
    _ = this
    JR.get(this, :source)
  end



  def jm_filter(this, p_type, p_amount, p_color) when (is_binary(p_type) or is_nil(p_type)) and is_integer(p_amount) and is_integer(p_color) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_pixels = JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I")
        l_result = JR.anew(JR.alength(l_pixels), 0, "I")
        JR.call(JR.get(this, :source), :jm_getRGB, [l_pixels, 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height)])
        l_size = max(1, min(p_amount, max(JR.get(this, :width), JR.get(this, :height))))
        l_pixelate = (p_type == "Pixelate")
        JR.lset(f, :y, 0)
        JR.jfor(fn -> (JR.lget(f, :y) < JR.get(this, :height)) end, fn -> JR.lpostinc(f, :y, 1, :int32) end, fn ->
            JR.lset(f, :x, 0)
            JR.jfor(fn -> (JR.lget(f, :x) < JR.get(this, :width)) end, fn -> JR.lpostinc(f, :x, 1, :int32) end, fn ->
                l_index = JR.int32(JR.int32(JR.lget(f, :y) * JR.get(this, :width)) + JR.lget(f, :x))
                if l_pixelate do
                    l_sx = min(JR.int32(JR.get(this, :width) - 1), JR.int32(JR.int32(JR.idiv(JR.lget(f, :x), l_size) * l_size) + div(l_size, 2)))
                    l_sy = min(JR.int32(JR.get(this, :height) - 1), JR.int32(JR.int32(JR.idiv(JR.lget(f, :y), l_size) * l_size) + div(l_size, 2)))
                    JR.aset(l_result, l_index, JR.aget(l_pixels, JR.int32(JR.int32(l_sy * JR.get(this, :width)) + l_sx)))
                else
                    JR.aset(l_result, l_index, JR.aget(l_pixels, l_index))
                    if ((JR.ushr(JR.aget(l_pixels, l_index), 24)) > 0) do
                        throw(:jcontinue)
                    end
                    JR.lset(f, :row, max(0, JR.int32(JR.lget(f, :y) - l_size)))
                    JR.jfor(fn -> (JR.lget(f, :row) <= min(JR.int32(JR.get(this, :height) - 1), JR.int32(JR.lget(f, :y) + l_size))) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
                        JR.lset(f, :col, max(0, JR.int32(JR.lget(f, :x) - l_size)))
                        JR.jfor(fn -> (JR.lget(f, :col) <= min(JR.int32(JR.get(this, :width) - 1), JR.int32(JR.lget(f, :x) + l_size))) end, fn -> JR.lpostinc(f, :col, 1, :int32) end, fn ->
                            if ((JR.int32(JR.int32((JR.int32(JR.lget(f, :col) - JR.lget(f, :x))) * (JR.int32(JR.lget(f, :col) - JR.lget(f, :x)))) + JR.int32((JR.int32(JR.lget(f, :row) - JR.lget(f, :y))) * (JR.int32(JR.lget(f, :row) - JR.lget(f, :y))))) <= JR.int32(l_size * l_size)) && ((JR.ushr(JR.aget(l_pixels, JR.int32(JR.int32(JR.lget(f, :row) * JR.get(this, :width)) + JR.lget(f, :col))), 24)) > 0)) do
                                JR.aset(l_result, l_index, p_color)
                                throw(:jbreak)
                            end
                        end)
                        if (JR.aget(l_result, l_index) == p_color) do
                            throw(:jbreak)
                        end
                    end)
                end
            end)
        end)
        throw({:jreturn, GDWorldImage.jnew(MidpImage.jm_createRGBImage(l_result, JR.get(this, :width), JR.get(this, :height), true))})
    end)
  end


  def jm_panelCoordinate(p_position, p_span, p_sourceSpan, p_start, p_end, p_tiled) when is_integer(p_position) and is_integer(p_span) and is_integer(p_sourceSpan) and is_integer(p_start) and is_integer(p_end) and is_boolean(p_tiled) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_first = max(0, min(p_start, min(p_sourceSpan, p_span)))
        l_last = max(0, min(p_end, (min(p_sourceSpan, p_span) - l_first)))
        if (p_position < l_first) do
            throw({:jreturn, p_position})
        end
        if (p_position >= JR.int32(p_span - l_last)) do
            throw({:jreturn, JR.int32(p_sourceSpan - (JR.int32(p_span - p_position)))})
        end
        l_center = JR.int32(JR.int32(p_sourceSpan - l_first) - l_last)
        if (l_center <= 0) do
            throw({:jreturn, min(l_first, JR.int32(p_sourceSpan - 1))})
        end
        throw({:jreturn, JR.int32(l_first + ((if p_tiled, do: rem((JR.int32(p_position - l_first)), l_center), else: JR.idiv(JR.int32((JR.int32(p_position - l_first)) * l_center), (JR.int32(JR.int32(p_span - l_first) - l_last))))))})
    end)
  end


  def jm_panel(this, p_graphics, p_x, p_y, p_w, p_h, p_borders, p_tiled) when is_integer(p_x) and is_integer(p_y) and is_integer(p_w) and is_integer(p_h) and is_boolean(p_tiled) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((p_w <= 0) || (p_h <= 0)) || (JR.int64(p_w * p_h) > 4194304)) do
            throw({:jreturn, nil})
        end
        if ((((JR.get(this, :panelWidth) != p_w) || (JR.get(this, :panelHeight) != p_h)) || (JR.get(this, :panelBorders) != p_borders)) || (JR.get(this, :tiledPanel) != p_tiled)) do
            if (JR.alength(JR.get(this, :original)) == 0) do
                JR.rput(this, :original, JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I"))
                JR.call(JR.get(this, :source), :jm_getRGB, [JR.get(this, :original), 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height)])
            end
            if (JR.alength(JR.get(this, :panelPixels)) != JR.int32(p_w * p_h)) do
                JR.rput(this, :panelPixels, JR.anew(JR.int32(p_w * p_h), 0, "I"))
            end
            (jloop_n70574 = fn jloop_n70574, l_row ->
              if (l_row < p_h) do
                l_sy = GDWorldImage.jm_panelCoordinate(l_row, p_h, JR.get(this, :height), JR.aget(p_borders, 1), JR.aget(p_borders, 3), p_tiled)
                (jloop_n70698 = fn jloop_n70698, l_col ->
                  if (l_col < p_w) do
                    l_sx = GDWorldImage.jm_panelCoordinate(l_col, p_w, JR.get(this, :width), JR.aget(p_borders, 0), JR.aget(p_borders, 2), p_tiled)
                    JR.aset(JR.get(this, :panelPixels), JR.int32(JR.int32(l_row * p_w) + l_col), JR.aget(JR.get(this, :original), JR.int32(JR.int32(l_sy * JR.get(this, :width)) + l_sx)))
                    jloop_n70698.(jloop_n70698, JR.int32(l_col + 1))
                  end
                end
                jloop_n70698.(jloop_n70698, 0))
                jloop_n70574.(jloop_n70574, JR.int32(l_row + 1))
              end
            end
            jloop_n70574.(jloop_n70574, 0))
            JR.put(this, :panelWidth, p_w)
            JR.put(this, :panelHeight, p_h)
            JR.rput(this, :panelBorders, p_borders)
            JR.put(this, :tiledPanel, p_tiled)
        end
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :panelPixels), 0, p_w, p_x, p_y, p_w, p_h, true])
    end)
  end


  def jm_tileImage(this, p_opacity) when is_integer(p_opacity) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_opacity >= 255) do
            throw({:jreturn, JR.get(this, :source)})
        end
        if (JR.get(this, :lastAlpha) != p_opacity) do
            l_tinted = JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I")
            JR.call(JR.get(this, :source), :jm_getRGB, [l_tinted, 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height)])
            (jloop_n71759 = fn jloop_n71759, l_i ->
              if (l_i < JR.alength(l_tinted)) do
                l_alpha = div(JR.int32((JR.ushr(JR.aget(l_tinted, l_i), 24)) * p_opacity), 255)
                JR.aset(l_tinted, l_i, Bitwise.bor((Bitwise.band(JR.aget(l_tinted, l_i), JR.int32(0xffffff))), (JR.int32(Bitwise.bsl(l_alpha, 24)))))
                jloop_n71759.(jloop_n71759, JR.int32(l_i + 1))
              end
            end
            jloop_n71759.(jloop_n71759, 0))
            JR.rput(this, :translucent, JR.afrom([MidpImage.jm_createRGBImage(l_tinted, JR.get(this, :width), JR.get(this, :height), true)]))
            JR.put(this, :lastAlpha, p_opacity)
        end
        throw({:jreturn, JR.aget(JR.get(this, :translucent), 0)})
    end)
  end


  def jm_repeatedTile(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.alength(JR.get(this, :repeated)) == 0) do
            l_width = JR.int32(JR.idiv(256, JR.get(this, :width)) * JR.get(this, :width))
            l_height = JR.int32(JR.idiv(256, JR.get(this, :height)) * JR.get(this, :height))
            l_sourcePixels = JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I")
            JR.call(JR.get(this, :source), :jm_getRGB, [l_sourcePixels, 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height)])
            l_pixels = JR.anew(JR.int32(l_width * l_height), 0, "I")
            (jloop_n72681 = fn jloop_n72681, l_y ->
              if (l_y < l_height) do
                JR.lset(f, :x, 0)
                JR.jfor(fn -> (JR.lget(f, :x) < l_width) end, fn -> JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.get(this, :width))) end, fn ->
                    JR.arraycopy(l_sourcePixels, JR.int32((rem(l_y, JR.get(this, :height))) * JR.get(this, :width)), l_pixels, JR.int32(JR.int32(l_y * l_width) + JR.lget(f, :x)), JR.get(this, :width))
                end)
                jloop_n72681.(jloop_n72681, JR.int32(l_y + 1))
              end
            end
            jloop_n72681.(jloop_n72681, 0))
            JR.rput(this, :repeated, JR.afrom([MidpImage.jm_createRGBImage(l_pixels, l_width, l_height, true)]))
        end
        throw({:jreturn, JR.aget(JR.get(this, :repeated), 0)})
    end)
  end


  def jm_tile(this, p_graphics, p_x, p_y, p_w, p_h, p_offsetX, p_offsetY, p_opacity) when is_integer(p_x) and is_integer(p_y) and is_integer(p_w) and is_integer(p_h) and is_integer(p_offsetX) and is_integer(p_offsetY) and is_integer(p_opacity) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_opacity <= 0) do
            throw({:jreturn, nil})
        end
        l_repeat = ((((((!JR.get(this, :suppliedFrame) && (p_opacity >= 255)) && (JR.get(this, :width) > 0)) && (JR.get(this, :height) > 0)) && (JR.get(this, :width) <= 128)) && (JR.get(this, :height) <= 128)) && (JR.int64(p_w * p_h) > JR.int64(256 * 256)))
        l_tile = (if JR.get(this, :suppliedFrame), do: JR.get(this, :source), else: (if l_repeat, do: __MODULE__.jm_repeatedTile(this), else: __MODULE__.jm_tileImage(this, p_opacity)))
        l_tileWidth = JR.call(l_tile, :jm_getWidth, [])
        l_tileHeight = JR.call(l_tile, :jm_getHeight, [])
        l_left = max(p_x, JR.call(p_graphics, :jm_getClipX, []))
        l_top = max(p_y, JR.call(p_graphics, :jm_getClipY, []))
        l_right = min(JR.int32(p_x + p_w), JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, [])))
        l_bottom = min(JR.int32(p_y + p_h), JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, [])))
        JR.lset(f, :row, l_top)
        JR.jfor(fn -> (JR.lget(f, :row) < l_bottom) end, fn -> nil end, fn ->
            l_sy = Integer.mod(JR.int32(JR.int32(JR.lget(f, :row) - p_y) + p_offsetY), l_tileHeight)
            l_rows = min(JR.int32(l_tileHeight - l_sy), JR.int32(l_bottom - JR.lget(f, :row)))
            JR.lset(f, :col, l_left)
            JR.jfor(fn -> (JR.lget(f, :col) < l_right) end, fn -> nil end, fn ->
                l_sx = Integer.mod(JR.int32(JR.int32(JR.lget(f, :col) - p_x) + p_offsetX), l_tileWidth)
                l_columns = min(JR.int32(l_tileWidth - l_sx), JR.int32(l_right - JR.lget(f, :col)))
                if JR.get(this, :suppliedFrame) do
                    JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :original), JR.int32(JR.int32(l_sy * l_tileWidth) + l_sx), l_tileWidth, JR.lget(f, :col), JR.lget(f, :row), l_columns, l_rows, true])
                else
                    JR.call(p_graphics, :jm_drawRegion, [l_tile, l_sx, l_sy, l_columns, l_rows, 0, JR.lget(f, :col), JR.lget(f, :row), JR.bit_or(Graphics.jstatic_LEFT(), Graphics.jstatic_TOP())])
                end
                JR.lset(f, :col, JR.int32(JR.lget(f, :col) + l_columns))
            end)
            JR.lset(f, :row, JR.int32(JR.lget(f, :row) + l_rows))
        end)
    end)
  end


  def jm_region(this, p_graphics, p_x, p_y, p_maskX, p_maskY, p_maskWidth, p_maskHeight) when is_integer(p_x) and is_integer(p_y) and is_integer(p_maskX) and is_integer(p_maskY) and is_integer(p_maskWidth) and is_integer(p_maskHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_left = max(p_x, p_maskX)
        l_top = max(p_y, p_maskY)
        l_right = min(JR.int32(p_x + JR.get(this, :width)), JR.int32(p_maskX + p_maskWidth))
        l_bottom = min(JR.int32(p_y + JR.get(this, :height)), JR.int32(p_maskY + p_maskHeight))
        if ((l_left < l_right) && (l_top < l_bottom)) do
            JR.call(p_graphics, :jm_drawRegion, [JR.get(this, :source), JR.int32(l_left - p_x), JR.int32(l_top - p_y), JR.int32(l_right - l_left), JR.int32(l_bottom - l_top), 0, l_left, l_top, JR.bit_or(Graphics.jstatic_LEFT(), Graphics.jstatic_TOP())])
        end
    end)
  end


  def jm_tint(p_pixel, p_tint) when is_integer(p_pixel) and is_integer(p_tint) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (p_tint == JR.int32(0xffffffff)) do
            throw({:jreturn, p_pixel})
        end
        l_alpha = div(JR.int32((JR.ushr(p_pixel, 24)) * (JR.ushr(p_tint, 24))), 255)
        l_red = div(JR.int32((Bitwise.band(Bitwise.bsr(p_pixel, 16), 255)) * (Bitwise.band(Bitwise.bsr(p_tint, 16), 255))), 255)
        l_green = div(JR.int32((Bitwise.band(Bitwise.bsr(p_pixel, 8), 255)) * (Bitwise.band(Bitwise.bsr(p_tint, 8), 255))), 255)
        l_blue = div(JR.int32((Bitwise.band(p_pixel, 255)) * (Bitwise.band(p_tint, 255))), 255)
        throw({:jreturn, Bitwise.bor(Bitwise.bor(Bitwise.bor(JR.int32(Bitwise.bsl(l_alpha, 24)), JR.int32(Bitwise.bsl(l_red, 16))), JR.int32(Bitwise.bsl(l_green, 8))), l_blue)})
    end)
  end


  def jm_draw(this, p_graphics, p_x, p_y, p_angle, p_w, p_h) when is_integer(p_x) and is_integer(p_y) and is_integer(p_angle) and is_integer(p_w) and is_integer(p_h) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_draw(this, p_graphics, p_x, p_y, p_angle, p_w, p_h, JR.int32(0xffffffff))
    end)
  end


  def jm_draw(this, p_graphics, p_x, p_y, p_angle, p_w, p_h, p_tint) when is_integer(p_x) and is_integer(p_y) and is_integer(p_angle) and is_integer(p_w) and is_integer(p_h) and is_integer(p_tint) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_w <= 0) || (p_h <= 0)) do
            throw({:jreturn, nil})
        end
        l_heading = Integer.mod(p_angle, 360)
        if ((((JR.get(this, :suppliedFrame) && (l_heading == 0)) && (p_w == JR.get(this, :width))) && (p_h == JR.get(this, :height))) && (p_tint == JR.int32(0xffffffff))) do
            JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :original), 0, p_w, p_x, p_y, p_w, p_h, true])
            throw({:jreturn, nil})
        end
        if (!JR.get(this, :suppliedFrame) && (((((((p_tint == JR.int32(0xffffffff)) && (l_heading == 0)) && (p_w == JR.get(this, :width))) && (p_h == JR.get(this, :height)))) || (JR.int64(p_w * p_h) > 1048576)))) do
            l_left = max(p_x, JR.call(p_graphics, :jm_getClipX, []))
            l_top = max(p_y, JR.call(p_graphics, :jm_getClipY, []))
            l_right = min(JR.int32(p_x + JR.get(this, :width)), JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, [])))
            l_bottom = min(JR.int32(p_y + JR.get(this, :height)), JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, [])))
            if ((l_left < l_right) && (l_top < l_bottom)) do
                JR.call(p_graphics, :jm_drawRegion, [JR.get(this, :source), JR.int32(l_left - p_x), JR.int32(l_top - p_y), JR.int32(l_right - l_left), JR.int32(l_bottom - l_top), 0, l_left, l_top, JR.bit_or(Graphics.jstatic_LEFT(), Graphics.jstatic_TOP())])
            end
            throw({:jreturn, nil})
        end
        l_columns = (if (l_heading == 0), do: p_w, else: JR.int32(JR.d2i(:math.ceil(JR.hypot(p_w, p_h)))))
        l_rows = (if (l_heading == 0), do: p_h, else: l_columns)
        l_drawX = JR.int32(p_x + div((JR.int32(p_w - l_columns)), 2))
        l_drawY = JR.int32(p_y + div((JR.int32(p_h - l_rows)), 2))
        if ((((JR.int32(l_drawX + l_columns) <= JR.call(p_graphics, :jm_getClipX, [])) || (JR.int32(l_drawY + l_rows) <= JR.call(p_graphics, :jm_getClipY, []))) || (l_drawX >= JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, [])))) || (l_drawY >= JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, [])))) do
            throw({:jreturn, nil})
        end
        if (JR.alength(JR.get(this, :original)) == 0) do
            JR.rput(this, :original, JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I"))
            JR.call(JR.get(this, :source), :jm_getRGB, [JR.get(this, :original), 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height)])
        end
        if (JR.alength(JR.get(this, :rotated)) != JR.int32(l_columns * l_rows)) do
            JR.rput(this, :rotated, JR.anew(JR.int32(l_columns * l_rows), 0, "I"))
        end
        if ((((JR.get(this, :lastAngle) != l_heading) || (JR.get(this, :lastWidth) != p_w)) || (JR.get(this, :lastHeight) != p_h)) || (JR.get(this, :lastTint) != p_tint)) do
            l_cos = :math.cos(((l_heading) * (:math.pi() / 180.0)))
            l_sin = :math.sin(((l_heading) * (:math.pi() / 180.0)))
            (jloop_n78691 = fn jloop_n78691, l_row ->
              if (l_row < l_rows) do
                l_dy = (((l_row * 1.0) + 0.5) - ((l_rows * 1.0) * 0.5))
                (jloop_n78768 = fn jloop_n78768, l_col ->
                  if (l_col < l_columns) do
                    l_dx = (((l_col * 1.0) + 0.5) - ((l_columns * 1.0) * 0.5))
                    l_sx = JR.int32(JR.d2i(:math.floor((((JR.get(this, :width) * 1.0) * 0.5) + JR.fdiv(((((l_cos * l_dx) + (l_sin * l_dy))) * (JR.get(this, :width) * 1.0)), (p_w * 1.0))))))
                    l_sy = JR.int32(JR.d2i(:math.floor((((JR.get(this, :height) * 1.0) * 0.5) + JR.fdiv(((((-l_sin * l_dx) + (l_cos * l_dy))) * (JR.get(this, :height) * 1.0)), (p_h * 1.0))))))
                    JR.aset(JR.get(this, :rotated), JR.int32(JR.int32(l_row * l_columns) + l_col), (if ((((l_sx < 0) || (l_sy < 0)) || (l_sx >= JR.get(this, :width))) || (l_sy >= JR.get(this, :height))), do: 0, else: GDWorldImage.jm_tint(JR.aget(JR.get(this, :original), JR.int32(JR.int32(l_sy * JR.get(this, :width)) + l_sx)), p_tint)))
                    jloop_n78768.(jloop_n78768, JR.int32(l_col + 1))
                  end
                end
                jloop_n78768.(jloop_n78768, 0))
                jloop_n78691.(jloop_n78691, JR.int32(l_row + 1))
              end
            end
            jloop_n78691.(jloop_n78691, 0))
            JR.put(this, :lastWidth, p_w)
            JR.put(this, :lastHeight, p_h)
            JR.put(this, :lastAngle, l_heading)
            JR.put(this, :lastTint, p_tint)
        end
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :rotated), 0, l_columns, l_drawX, l_drawY, l_columns, l_rows, true])
    end)
  end
end


