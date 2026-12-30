# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Screen-space speech bubble with a multiline label and optional name tag. 
defmodule GDChatBubble do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_nameLayer), do: GDGameLayer
  def jparam_type(:jm_fallback), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(GDChatBubble.jnew("255;255;255", "")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :background, 0)
    JR.put(this, :tag, 0)
    JR.put(this, :message, nil)
    JR.put(this, :title, nil)
    JR.put(this, :lines, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :style, nil)
    JR.put(this, :nameStyle, nil)
    JR.put(this, :nameLayers, nil)
    JR.put(this, :pixels, nil)
    JR.put(this, :heading, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :message, "")
        JR.rput(this, :title, "")
        JR.rput(this, :lines, JR.anew(0, nil))
        
        
        
        
        JR.rput(this, :style, GDRichText.jnew())
        JR.rput(this, :nameStyle, GDRichText.jnew())
        JR.rput(this, :nameLayers, JR.anew(0, nil))
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        JR.rput(this, :heading, JR.anew(0, 0, "I"))
    nil
  end


  def jnew(p_background, p_tag) when (is_binary(p_background) or is_nil(p_background)) and (is_binary(p_tag) or is_nil(p_tag)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_background, p_tag)
    this
  end

  def jinit(this, p_background, p_tag) when (is_binary(p_background) or is_nil(p_background)) and (is_binary(p_tag) or is_nil(p_tag)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :background, GDRichText.jm_rgb(p_background))
        JR.put(this, :tag, (if (p_tag == ""), do: JR.get(this, :background), else: GDRichText.jm_rgb(p_tag)))
    end)
  end


  def jm_update(this, p_x, p_y, p_message, p_title) when is_integer(p_x) and is_integer(p_y) and (is_binary(p_message) or is_nil(p_message)) and (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :x, p_x)
        JR.put(this, :y, p_y)
        JR.rput(this, :title, p_title)
        if !(JR.get(this, :message) == p_message) do
            JR.rput(this, :message, p_message)
            JR.rput(this, :lines, JR.call(p_message, :jm_split, ["\n", -1]))
        end
    end)
  end


  def jm_nameLayer(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.alength(JR.get(this, :nameLayers)) == 0) || (JR.aget(JR.get(this, :nameLayers), 0) != p_layer)) do
            JR.rput(this, :nameLayers, JR.afrom([p_layer]))
        end
    end)
  end


  def jm_paint(this, p_graphics, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :style), :size, (if (JR.alength(JR.get(this, :lines)) > 4), do: 16, else: 20))
        JR.put(JR.get(this, :style), :color, 0)
        l_w = max(100, JR.add(JR.get(JR.get(p_layer, :gdObject), :width), 48))
        l_h = max(60, JR.add(JR.get(JR.get(p_layer, :gdObject), :height), 36))
        l_px = JR.int32(JR.get(this, :x) - 32)
        l_py = JR.int32(JR.int32(JR.get(this, :y) - 24) - l_h)
        if ((l_w != JR.get(this, :width)) || (l_h != JR.get(this, :height))) do
            JR.put(this, :width, l_w)
            JR.put(this, :height, l_h)
            JR.rput(this, :pixels, JR.anew(JR.int32(l_w * (JR.int32(l_h + 24))), 0, "I"))
            (jloop_n74701 = fn jloop_n74701, l_row ->
              if (l_row < JR.int32(l_h + 24)) do
                l_radius = max(0, (10 - min(l_row, JR.int32(JR.int32(l_h - 1) - l_row))))
                l_inset = (if (l_row < l_h), do: JR.int32(10 - JR.int32(JR.d2i(:math.sqrt(JR.int32(100 - JR.int32(l_radius * l_radius)))))), else: 0)
                l_start = (if (l_row < l_h), do: l_inset, else: 32)
                l_end = (if (l_row < l_h), do: JR.int32(l_w - l_inset), else: JR.int32(JR.int32(JR.int32(32 + l_h) + 24) - l_row))
                (jloop_n75135 = fn jloop_n75135, l_col ->
                  if (l_col < l_end) do
                    JR.aset(JR.get(this, :pixels), JR.int32(JR.int32(l_row * l_w) + l_col), Bitwise.bor(JR.int32(0xff000000), JR.get(this, :background)))
                    jloop_n75135.(jloop_n75135, JR.int32(l_col + 1))
                  end
                end
                jloop_n75135.(jloop_n75135, l_start))
                jloop_n74701.(jloop_n74701, JR.int32(l_row + 1))
              end
            end
            jloop_n74701.(jloop_n74701, 0))
        end
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, l_w, l_px, l_py, l_w, JR.int32(l_h + 24), true])
        if !(JR.get(this, :title) == "") do
            l_labelWidth = JR.int32(15 + JR.int32(JR.string_length(JR.get(this, :title)) * 10))
            if (JR.alength(JR.get(this, :heading)) != JR.int32(l_labelWidth * 24)) do
                JR.rput(this, :heading, JR.anew(JR.int32(l_labelWidth * 24), 0, "I"))
                (jloop_n75660 = fn jloop_n75660, l_i ->
                  if (l_i < JR.alength(JR.get(this, :heading))) do
                    JR.aset(JR.get(this, :heading), l_i, Bitwise.bor(JR.int32(0xff000000), JR.get(this, :tag)))
                    jloop_n75660.(jloop_n75660, JR.int32(l_i + 1))
                  end
                end
                jloop_n75660.(jloop_n75660, 0))
            end
            JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :heading), 0, l_labelWidth, JR.int32(l_px - 3), JR.int32(l_py - 15), l_labelWidth, 24, true])
            if (JR.alength(JR.get(this, :nameLayers)) != 0) do
                JR.put(JR.get(this, :nameStyle), :size, 15)
                JR.put(JR.get(this, :nameStyle), :color, JR.int32(0xffffff))
                JR.call(JR.get(this, :nameStyle), :jm_paint, [p_graphics, JR.aget(JR.get(this, :nameLayers), 0), JR.int32(l_px + 4), JR.int32(l_py - 12)])
            end
        end
        if !JR.call(JR.get(this, :style), :jm_paint, [p_graphics, p_layer, JR.int32(l_px + 24), JR.int32(l_py + 18)]) do
            __MODULE__.jm_fallback(this, p_graphics)
        end
    end)
  end


  def jm_fallback(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_font = JR.call(p_graphics, :jm_getFont, [])
        l_row = JR.call(l_font, :jm_getHeight, [])
        JR.lset(f, :longest, JR.call(l_font, :jm_stringWidth, [JR.get(this, :title)]))
        JR.jforeach(JR.get(this, :lines), fn jitem -> JR.lset(f, :line, jitem) end, fn ->
            JR.lset(f, :longest, max(JR.lget(f, :longest), JR.call(l_font, :jm_stringWidth, [JR.lget(f, :line)])))
        end)
        l_left = JR.int32(JR.get(this, :x) - 32)
        l_top = JR.int32(JR.int32(JR.get(this, :y) - 24) - JR.get(this, :height))
        l_previous = JR.call(p_graphics, :jm_getColor, [])
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :background)])
        JR.call(p_graphics, :jm_fillRoundRect, [l_left, l_top, JR.int32(JR.lget(f, :longest) + 48), JR.int32(JR.int32(l_row * JR.alength(JR.get(this, :lines))) + 36), 20, 20])
        (jloop_n76846 = fn jloop_n76846, l_index ->
          if (l_index < 25) do
            JR.call(p_graphics, :jm_drawLine, [JR.get(this, :x), JR.int32(JR.get(this, :y) - l_index), JR.int32(JR.get(this, :x) + l_index), JR.int32(JR.get(this, :y) - l_index)])
            jloop_n76846.(jloop_n76846, JR.int32(l_index + 1))
          end
        end
        jloop_n76846.(jloop_n76846, 0))
        JR.call(p_graphics, :jm_setColor, [0])
        (jloop_n77049 = fn jloop_n77049, l_index ->
          if (l_index < JR.alength(JR.get(this, :lines))) do
            JR.call(p_graphics, :jm_drawString, [JR.aget(JR.get(this, :lines), l_index), JR.int32(l_left + 24), JR.int32(JR.int32(l_top + 18) + JR.int32(l_index * l_row)), JR.bit_or(Graphics.jstatic_LEFT(), Graphics.jstatic_TOP())])
            jloop_n77049.(jloop_n77049, JR.int32(l_index + 1))
          end
        end
        jloop_n77049.(jloop_n77049, 0))
        if !(JR.get(this, :title) == "") do
            JR.call(p_graphics, :jm_setColor, [JR.get(this, :tag)])
            JR.call(p_graphics, :jm_fillRoundRect, [JR.int32(l_left - 3), JR.int32(l_top - div(l_row, 2)), JR.add(JR.call(l_font, :jm_stringWidth, [JR.get(this, :title)]), 16), JR.int32(l_row + 6), 10, 10])
            JR.call(p_graphics, :jm_setColor, [JR.int32(0xffffff)])
            JR.call(p_graphics, :jm_drawString, [JR.get(this, :title), JR.int32(l_left + 4), JR.int32(JR.int32(l_top - div(l_row, 2)) + 3), JR.bit_or(Graphics.jstatic_LEFT(), Graphics.jstatic_TOP())])
        end
        JR.call(p_graphics, :jm_setColor, [l_previous])
    end)
  end
end


