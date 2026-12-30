# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
defmodule GDBitmapText do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setText), do: String
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDBitmapText.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :glyphs, nil)
    JR.put(this, :lineHeight, 0)
    JR.put(this, :wrap, 0)
    JR.put(this, :atlasWidth, 0)
    JR.put(this, :scale, 0.0)
    JR.put(this, :atlas, nil)
    JR.put(this, :pixels, nil)
    JR.put(this, :mask, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :tint, 0)
    JR.put(this, :text, nil)
    JR.put(this, :recolor, false)
    JR.put(this, :outlined, nil)
    JR.put(this, :buttonThickness, 0)
    JR.put(this, :buttonColor, 0)
    JR.put(this, :buttonPixels, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :glyphs, J.HashMap.jnew())
        
        
        
        
        JR.rput(this, :atlas, JR.anew(0, 0, "I"))
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        JR.rput(this, :mask, JR.anew(0, 0, "I"))
        
        
        
        JR.rput(this, :text, "")
        JR.put(this, :recolor, true)
        JR.rput(this, :outlined, "")
        
        
        JR.rput(this, :buttonPixels, JR.anew(0, 0, "I"))
    nil
  end


  def jm_buttonOutline(this, p_thickness, p_color) when is_integer(p_thickness) and (is_binary(p_color) or is_nil(p_color)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (this == GDBitmapText.jstatic_EMPTY()) do
            throw({:jreturn, nil})
        end
        l_edge = (if ((p_thickness > 0) && !(p_color == "")), do: GDRichText.jm_rgb(p_color), else: 0)
        if ((JR.get(this, :buttonThickness) == p_thickness) && (JR.get(this, :buttonColor) == l_edge)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :buttonThickness, p_thickness)
        JR.put(this, :buttonColor, l_edge)
        JR.put(this, :recolor, true)
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jnew(p_asset, p_metrics, p_scale, p_wrap, p_tint, p_initial) when (is_binary(p_asset) or is_nil(p_asset)) and (is_binary(p_metrics) or is_nil(p_metrics)) and is_number(p_scale) and is_integer(p_wrap) and is_integer(p_tint) and (is_binary(p_initial) or is_nil(p_initial)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_asset, p_metrics, p_scale, p_wrap, p_tint, p_initial)
    this
  end

  def jinit(this, p_asset, p_metrics, p_scale, p_wrap, p_tint, p_initial) when (is_binary(p_asset) or is_nil(p_asset)) and (is_binary(p_metrics) or is_nil(p_metrics)) and is_number(p_scale) and is_integer(p_wrap) and is_integer(p_tint) and (is_binary(p_initial) or is_nil(p_initial)) do
    p_scale = p_scale * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_image = GDWorldImage.jm_load(p_asset)
        JR.put(this, :atlasWidth, JR.call(l_image, :jm_getWidth, []))
        JR.rput(this, :atlas, JR.anew((JR.get(this, :atlasWidth) * JR.call(l_image, :jm_getHeight, [])), 0, "I"))
        JR.call(l_image, :jm_getRGB, [JR.get(this, :atlas), 0, JR.get(this, :atlasWidth), 0, 0, JR.get(this, :atlasWidth), JR.call(l_image, :jm_getHeight, [])])
        JR.put(this, :scale, p_scale)
        JR.put(this, :wrap, p_wrap)
        JR.put(this, :tint, p_tint)
        l_fields = JR.call(p_metrics, :jm_split, [","])
        JR.put(this, :lineHeight, JR.parse_integer(JR.aget(l_fields, 0), 10, 32))
        JR.lset(f, :i, 1)
        JR.jfor(fn -> (JR.int32(JR.lget(f, :i) + 7) < JR.alength(l_fields)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 8)) end, fn ->
            l_glyph = JR.anew(7, 0, "I")
            (jloop_n67799 = fn jloop_n67799, l_k ->
              if (l_k < 7) do
                JR.aset(l_glyph, l_k, JR.parse_integer(JR.aget(l_fields, JR.int32(JR.int32(JR.lget(f, :i) + l_k) + 1)), 10, 32))
                jloop_n67799.(jloop_n67799, JR.int32(l_k + 1))
              end
            end
            jloop_n67799.(jloop_n67799, 0))
            JR.call(JR.get(this, :glyphs), :jm_put, [JR.parse_integer(JR.aget(l_fields, JR.lget(f, :i)), 10, 32), l_glyph])
        end)
        l_value = StringBuilder.jnew()
        if !(p_initial == "") do
            JR.jforeach(JR.call(p_initial, :jm_split, [","]), fn jitem -> JR.lset(f, :code, jitem) end, fn ->
                StringBuffer.jm_appendChar(l_value, JR.char16(JR.parse_integer(JR.lget(f, :code), 10, 32)))
            end)
        end
        __MODULE__.jm_setText(this, JR.call(l_value, :jm_toString, []))
    end)
  end


  def jm_text(this) do
    _ = this
    JR.get(this, :text)
  end


  def jm_tint(this) do
    _ = this
    JR.get(this, :tint)
  end


  def jm_width(this) do
    _ = this
    JR.get(this, :width)
  end


  def jm_height(this) do
    _ = this
    JR.get(this, :height)
  end


  def jm_setTint(this, p_color) when is_integer(p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((this != GDBitmapText.jstatic_EMPTY()) && (JR.get(this, :tint) != p_color)) do
            JR.put(this, :tint, p_color)
            JR.put(this, :recolor, true)
        end
    end)
  end


  def jm_wordWidth(this, p_start) when is_integer(p_start) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :length, 0)
        (jloop_n68880 = fn jloop_n68880, l_i ->
          if ((l_i < JR.string_length(JR.get(this, :text))) && !J.Character.jm_isWhitespace(JR.char_at(JR.get(this, :text), l_i))) do
            l_glyph = JR.call(JR.get(this, :glyphs), :jm_get, [JR.int32(JR.char_at(JR.get(this, :text), l_i))])
            if (l_glyph != nil) do
                JR.lset(f, :length, JR.int32(JR.lget(f, :length) + JR.aget(l_glyph, 6)))
            end
            jloop_n68880.(jloop_n68880, JR.int32(l_i + 1))
          end
        end
        jloop_n68880.(jloop_n68880, p_start))
        throw({:jreturn, JR.lget(f, :length)})
    end)
  end


  def jm_colorGlyphs(this, p_symbols, p_rgb) when (is_binary(p_symbols) or is_nil(p_symbols)) and is_integer(p_rgb) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :outlined, (if ((Bitwise.band(p_rgb, JR.int32(0xffffff))) == JR.int32(0xffffff)), do: p_symbols, else: ""))
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.string_length(p_symbols)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_glyph = JR.call(JR.get(this, :glyphs), :jm_get, [JR.int32(JR.char_at(p_symbols, JR.lget(f, :i)))])
            if (l_glyph == nil) do
                throw(:jcontinue)
            end
            (jloop_n69444 = fn jloop_n69444, l_y ->
              if (l_y < JR.aget(l_glyph, 3)) do
                l_start = JR.int32(JR.int32((JR.int32(JR.aget(l_glyph, 1) + l_y)) * JR.get(this, :atlasWidth)) + JR.aget(l_glyph, 0))
                (jloop_n69552 = fn jloop_n69552, l_x ->
                  if (l_x < JR.aget(l_glyph, 2)) do
                    JR.aset(JR.get(this, :atlas), JR.int32(l_start + l_x), Bitwise.bor((Bitwise.band(JR.aget(JR.get(this, :atlas), JR.int32(l_start + l_x)), JR.int32(0xff000000))), (Bitwise.band(p_rgb, JR.int32(0xffffff)))))
                    jloop_n69552.(jloop_n69552, JR.int32(l_x + 1))
                  end
                end
                jloop_n69552.(jloop_n69552, 0))
                jloop_n69444.(jloop_n69444, JR.int32(l_y + 1))
              end
            end
            jloop_n69444.(jloop_n69444, 0))
        end)
    end)
  end


  def jm_setText(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((this == GDBitmapText.jstatic_EMPTY()) || (JR.get(this, :text) == p_value)) do
            throw({:jreturn, nil})
        end
        JR.rput(this, :text, p_value)
        JR.lset(f, :maxWidth, 0)
        JR.lset(f, :pass, 0)
        JR.jfor(fn -> (JR.lget(f, :pass) < 2) end, fn -> JR.lpostinc(f, :pass, 1, :int32) end, fn ->
            JR.lset(f, :x, 0)
            JR.lset(f, :y, 0)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.string_length(p_value)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_letter = JR.char_at(p_value, JR.lget(f, :i))
                if (l_letter == ?\n) do
                    JR.lset(f, :x, 0)
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.get(this, :lineHeight)))
                    throw(:jcontinue)
                end
                l_glyph = JR.call(JR.get(this, :glyphs), :jm_get, [JR.int32(l_letter)])
                if (l_glyph == nil) do
                    throw(:jcontinue)
                end
                if (((((JR.get(this, :wrap) > 0) && (JR.lget(f, :x) > 0)) && (JR.lget(f, :i) > 0)) && J.Character.jm_isWhitespace(JR.char_at(p_value, JR.int32(JR.lget(f, :i) - 1)))) && ((((JR.int32(JR.lget(f, :x) + __MODULE__.jm_wordWidth(this, JR.lget(f, :i)))) * 1.0) * JR.get(this, :scale)) > (JR.get(this, :wrap) * 1.0))) do
                    JR.lset(f, :x, 0)
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.get(this, :lineHeight)))
                end
                if (JR.lget(f, :pass) == 1) do
                    if (JR.index_of(JR.get(this, :outlined), l_letter) >= 0) do
                        __MODULE__.jm_outline(this, l_glyph, JR.int32(JR.lget(f, :x) + JR.aget(l_glyph, 4)), JR.int32(JR.lget(f, :y) + JR.aget(l_glyph, 5)))
                    end
                    __MODULE__.jm_drawGlyph(this, l_glyph, JR.int32(JR.lget(f, :x) + JR.aget(l_glyph, 4)), JR.int32(JR.lget(f, :y) + JR.aget(l_glyph, 5)))
                end
                JR.lset(f, :maxWidth, max(JR.lget(f, :maxWidth), JR.int32(JR.int32(JR.lget(f, :x) + JR.aget(l_glyph, 4)) + JR.aget(l_glyph, 2))))
                JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.aget(l_glyph, 6)))
            end)
            if (JR.lget(f, :pass) == 0) do
                JR.put(this, :width, max(1, JR.int32(JR.d2i(:math.ceil(((JR.lget(f, :maxWidth) * 1.0) * JR.get(this, :scale)))))))
                JR.put(this, :height, max(1, JR.int32(JR.d2i(:math.ceil((((JR.int32(JR.lget(f, :y) + JR.get(this, :lineHeight))) * 1.0) * JR.get(this, :scale)))))))
                JR.rput(this, :mask, JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I"))
                JR.rput(this, :pixels, JR.anew(JR.alength(JR.get(this, :mask)), 0, "I"))
            end
        end)
        JR.put(this, :recolor, true)
    end)
  end


  def jm_drawGlyph(this, p_glyph, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_left = JR.int32(JR.jround(((p_dx * 1.0) * JR.get(this, :scale))))
        l_top = JR.int32(JR.jround(((p_dy * 1.0) * JR.get(this, :scale))))
        JR.lset(f, :y, 0)
        JR.jfor(fn -> (((JR.lget(f, :y) * 1.0) < ((JR.aget(p_glyph, 3) * 1.0) * JR.get(this, :scale))) && (JR.int32(l_top + JR.lget(f, :y)) < JR.get(this, :height))) end, fn -> JR.lpostinc(f, :y, 1, :int32) end, fn ->
            if (JR.int32(l_top + JR.lget(f, :y)) < 0) do
                throw(:jcontinue)
            end
            JR.lset(f, :x, 0)
            JR.jfor(fn -> (((JR.lget(f, :x) * 1.0) < ((JR.aget(p_glyph, 2) * 1.0) * JR.get(this, :scale))) && (JR.int32(l_left + JR.lget(f, :x)) < JR.get(this, :width))) end, fn -> JR.lpostinc(f, :x, 1, :int32) end, fn ->
                if (JR.int32(l_left + JR.lget(f, :x)) < 0) do
                    throw(:jcontinue)
                end
                l_pixel = JR.aget(JR.get(this, :atlas), JR.int32(JR.int32(JR.int32((JR.int32(JR.aget(p_glyph, 1) + JR.int32(JR.d2i((JR.fdiv((JR.lget(f, :y) * 1.0), JR.get(this, :scale))))))) * JR.get(this, :atlasWidth)) + JR.aget(p_glyph, 0)) + JR.int32(JR.d2i((JR.fdiv((JR.lget(f, :x) * 1.0), JR.get(this, :scale)))))))
                if ((JR.ushr(l_pixel, 24)) != 0) do
                    JR.aset(JR.get(this, :mask), JR.int32(JR.int32(JR.int32((JR.int32(l_top + JR.lget(f, :y))) * JR.get(this, :width)) + l_left) + JR.lget(f, :x)), l_pixel)
                end
            end)
        end)
    end)
  end


  def jm_outline(this, p_glyph, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_left = JR.int32(JR.d2i((((p_dx * 1.0) * JR.get(this, :scale)))))
        l_top = JR.int32(JR.d2i((((p_dy * 1.0) * JR.get(this, :scale)))))
        JR.lset(f, :y, 0)
        JR.jfor(fn -> ((JR.lget(f, :y) * 1.0) < ((JR.aget(p_glyph, 3) * 1.0) * JR.get(this, :scale))) end, fn -> JR.lpostinc(f, :y, 1, :int32) end, fn ->
            JR.lset(f, :x, 0)
            JR.jfor(fn -> ((JR.lget(f, :x) * 1.0) < ((JR.aget(p_glyph, 2) * 1.0) * JR.get(this, :scale))) end, fn -> JR.lpostinc(f, :x, 1, :int32) end, fn ->
                l_pixel = JR.aget(JR.get(this, :atlas), JR.int32(JR.int32(JR.int32((JR.int32(JR.aget(p_glyph, 1) + JR.int32(JR.d2i((JR.fdiv((JR.lget(f, :y) * 1.0), JR.get(this, :scale))))))) * JR.get(this, :atlasWidth)) + JR.aget(p_glyph, 0)) + JR.int32(JR.d2i((JR.fdiv((JR.lget(f, :x) * 1.0), JR.get(this, :scale)))))))
                if ((JR.ushr(l_pixel, 24)) < 128) do
                    throw(:jcontinue)
                end
                (jloop_n72936 = fn jloop_n72936, l_row ->
                  if (l_row <= min(JR.int32(JR.get(this, :height) - 1), JR.int32(JR.int32(l_top + JR.lget(f, :y)) + 1))) do
                    (jloop_n72944 = fn jloop_n72944, l_col ->
                      if (l_col <= min(JR.int32(JR.get(this, :width) - 1), JR.int32(JR.int32(l_left + JR.lget(f, :x)) + 1))) do
                        l_index = JR.int32(JR.int32(l_row * JR.get(this, :width)) + l_col)
                        if (JR.aget(JR.get(this, :mask), l_index) == 0) do
                            JR.aset(JR.get(this, :mask), l_index, JR.int32(0xff202020))
                        end
                        jloop_n72944.(jloop_n72944, JR.int32(l_col + 1))
                      end
                    end
                    jloop_n72944.(jloop_n72944, max(0, JR.int32(JR.int32(l_left + JR.lget(f, :x)) - 1))))
                    jloop_n72936.(jloop_n72936, JR.int32(l_row + 1))
                  end
                end
                jloop_n72936.(jloop_n72936, max(0, JR.int32(JR.int32(l_top + JR.lget(f, :y)) - 1))))
            end)
        end)
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(JR.get(this, :pixels)) == 0) do
            throw({:jreturn, nil})
        end
        if JR.get(this, :recolor) do
            if ((JR.get(this, :buttonThickness) > 0) && (JR.alength(JR.get(this, :buttonPixels)) != JR.alength(JR.get(this, :mask)))) do
                JR.rput(this, :buttonPixels, JR.anew(JR.alength(JR.get(this, :mask)), 0, "I"))
            end
            (jloop_n73917 = fn jloop_n73917, l_i ->
              if (l_i < JR.alength(JR.get(this, :mask))) do
                l_pixel = JR.aget(JR.get(this, :mask), l_i)
                if (JR.get(this, :buttonThickness) > 0) do
                    JR.aset(JR.get(this, :buttonPixels), l_i, Bitwise.bor((Bitwise.band(l_pixel, JR.int32(0xff000000))), (Bitwise.band(JR.get(this, :buttonColor), JR.int32(0xffffff)))))
                end
                l_red = div(JR.int32((Bitwise.band((JR.ushr(l_pixel, 16)), 255)) * (Bitwise.band((JR.ushr(JR.get(this, :tint), 16)), 255))), 255)
                l_green = div(JR.int32((Bitwise.band((JR.ushr(l_pixel, 8)), 255)) * (Bitwise.band((JR.ushr(JR.get(this, :tint), 8)), 255))), 255)
                l_blue = div(JR.int32((Bitwise.band(l_pixel, 255)) * (Bitwise.band(JR.get(this, :tint), 255))), 255)
                JR.aset(JR.get(this, :pixels), l_i, Bitwise.bor(Bitwise.bor(Bitwise.bor((Bitwise.band(l_pixel, JR.int32(0xff000000))), (JR.int32(Bitwise.bsl(l_red, 16)))), (JR.int32(Bitwise.bsl(l_green, 8)))), l_blue))
                jloop_n73917.(jloop_n73917, JR.int32(l_i + 1))
              end
            end
            jloop_n73917.(jloop_n73917, 0))
            JR.put(this, :recolor, false)
        end
        if (JR.get(this, :buttonThickness) > 0) do
            (jloop_n74660 = fn jloop_n74660, l_step ->
              if (l_step < 16) do
                l_dx = JR.int32(JR.jround(((JR.get(this, :buttonThickness) * 1.0) * :math.cos((((l_step * 1.0) * J.Math.jstatic_PI()) / 8.0)))))
                l_dy = JR.int32(JR.jround(((JR.get(this, :buttonThickness) * 1.0) * :math.sin((((l_step * 1.0) * J.Math.jstatic_PI()) / 8.0)))))
                JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :buttonPixels), 0, JR.get(this, :width), JR.int32(p_x + l_dx), JR.int32(p_y + l_dy), JR.get(this, :width), JR.get(this, :height), true])
                jloop_n74660.(jloop_n74660, JR.int32(l_step + 1))
              end
            end
            jloop_n74660.(jloop_n74660, 0))
        end
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, JR.get(this, :width), p_x, p_y, JR.get(this, :width), JR.get(this, :height), true])
    end)
  end
end


