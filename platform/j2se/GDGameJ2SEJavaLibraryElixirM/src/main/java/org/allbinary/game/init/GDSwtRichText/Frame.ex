# Generated Code Do Not Modify
# package org.allbinary.game.init.GDSwtRichText

defmodule GDSwtRichText_Frame do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :source, nil)
    JR.put(this, :signature, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :pixels, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_style, p_source, p_signature) when (is_binary(p_source) or is_nil(p_source)) and is_integer(p_signature) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_style, p_source, p_signature)
    this
  end

  def jinit(this, p_style, p_source, p_signature) when (is_binary(p_source) or is_nil(p_source)) and is_integer(p_signature) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, p_source)
        JR.put(this, :signature, p_signature)
        l_spans = J.ArrayList.jnew()
        l_plain = GDSwtRichText.jm_parse(p_source, p_style, l_spans)
        JR.put(p_style, :drawnStyles, JR.call(l_spans, :jm_size, []))
        l_text = AttributedString.jnew((if (l_plain == ""), do: " ", else: l_plain))
        JR.jforeach(l_spans, fn jitem -> JR.lset(f, :span, jitem) end, fn ->
            JR.call(JR.lget(f, :span), :jm_attribute, [l_text])
        end)
        if (l_plain == "") do
            JR.call(l_text, :jm_addAttribute, [TextAttribute.jstatic_FONT(), Font.jnew(JR.get(p_style, :family), Font.jstatic_PLAIN(), JR.get(p_style, :size))])
        end
        l_lines = J.ArrayList.jnew()
        l_measure = LineBreakMeasurer.jnew(JR.call(l_text, :jm_getIterator, []), GDSwtRichText.jstatic_CONTEXT())
        JR.lset(f, :top, 2)
        JR.lset(f, :widest, 1)
        l_widthLimit = (if (JR.get(p_style, :wrap) > 0), do: min(JR.get(p_style, :wrap), 4096), else: 4096)
        JR.jwhile(fn -> ((JR.call(l_measure, :jm_getPosition, []) < JR.string_length(l_plain)) && (JR.lget(f, :top) < 4096)) end, fn ->
            l_first = JR.call(l_measure, :jm_getPosition, [])
            if (JR.char_at(l_plain, l_first) == ?\n) do
                JR.call(l_measure, :jm_setPosition, [JR.int32(l_first + 1)])
                JR.lset(f, :top, JR.int32(JR.lget(f, :top) + JR.get(p_style, :size)))
                throw(:jcontinue)
            end
            l_next = JR.index_of(l_plain, ?\n)
            JR.lset(f, :layout, JR.call(l_measure, :jm_nextLayout, [l_widthLimit, (if (l_next < 0), do: JR.string_length(l_plain), else: l_next), false]))
            JR.lset(f, :top, JR.int32(JR.lget(f, :top) + JR.int32(JR.d2i(:math.ceil(JR.call(JR.lget(f, :layout), :jm_getAscent, []))))))
            JR.call(l_lines, :jm_add, [GDSwtRichText_Line.jnew(JR.lget(f, :layout), l_first, JR.lget(f, :top))])
            JR.lset(f, :widest, max(JR.lget(f, :widest), JR.int32(JR.d2i(:math.ceil(JR.call(JR.lget(f, :layout), :jm_getAdvance, []))))))
            JR.lset(f, :top, JR.int32(JR.lget(f, :top) + JR.int32(JR.d2i(:math.ceil(JR.add(JR.call(JR.lget(f, :layout), :jm_getDescent, []), JR.call(JR.lget(f, :layout), :jm_getLeading, [])))))))
            if (l_next == JR.call(l_measure, :jm_getPosition, [])) do
                JR.call(l_measure, :jm_setPosition, [JR.int32(l_next + 1)])
            end
        end)
        JR.put(p_style, :drawnLines, JR.call(l_lines, :jm_size, []))
        JR.put(this, :width, min(4104, JR.int32(((if (JR.get(p_style, :wrap) > 0), do: l_widthLimit, else: JR.lget(f, :widest))) + 8)))
        JR.put(this, :height, min(4104, JR.int32(JR.lget(f, :top) + 6)))
        l_image = BufferedImage.jnew(JR.get(this, :width), JR.get(this, :height), BufferedImage.jstatic_TYPE_INT_ARGB())
        l_g = JR.call(l_image, :jm_createGraphics, [])
        try do
            JR.call(l_g, :jm_setRenderingHint, [RenderingHints.jstatic_KEY_ANTIALIASING(), RenderingHints.jstatic_VALUE_ANTIALIAS_ON()])
            JR.call(l_g, :jm_setRenderingHint, [RenderingHints.jstatic_KEY_TEXT_ANTIALIASING(), RenderingHints.jstatic_VALUE_TEXT_ANTIALIAS_ON()])
            JR.jforeach(l_lines, fn jitem -> JR.lset(f, :line, jitem) end, fn ->
                JR.lset(f, :layout, JR.get(JR.lget(f, :line), :layout))
                l_spare = JR.f32((JR.int32(JR.get(this, :width) - 8) - JR.call(JR.lget(f, :layout), :jm_getAdvance, [])))
                l_x = JR.f32(JR.add(2, ((if ("center" == JR.get(p_style, :align)), do: (l_spare / 2.0), else: (if ("right" == JR.get(p_style, :align)), do: l_spare, else: (0 * 1.0))))))
                l_position = AffineTransform.jm_getTranslateInstance(l_x, JR.get(JR.lget(f, :line), :baseline))
                JR.jforeach(l_spans, fn jitem -> JR.lset(f, :span, jitem) end, fn ->
                    if ((JR.get(JR.lget(f, :span), :shadow) < 0) && (JR.get(JR.lget(f, :span), :outline) < 0)) do
                        throw(:jcontinue)
                    end
                    l_start = max(0, (JR.get(JR.lget(f, :span), :begin) - JR.get(JR.lget(f, :line), :start)))
                    l_end = min(JR.call(JR.lget(f, :layout), :jm_getCharacterCount, []), (JR.get(JR.lget(f, :span), :end) - JR.get(JR.lget(f, :line), :start)))
                    if (l_start >= l_end) do
                        throw(:jcontinue)
                    end
                    l_glyphs = JR.call(JR.lget(f, :layout), :jm_getOutline, [l_position])
                    l_selection = JR.call(l_position, :jm_createTransformedShape, [JR.call(JR.lget(f, :layout), :jm_getLogicalHighlightShape, [l_start, l_end])])
                    JR.call(l_g, :jm_setClip, [l_selection])
                    if (JR.get(JR.lget(f, :span), :shadow) >= 0) do
                        l_distance = (if JR.get(p_style, :markup), do: 2, else: JR.get(p_style, :distance))
                        l_angle = (if JR.get(p_style, :markup), do: (J.Math.jstatic_PI() / 4.0), else: ((JR.get(p_style, :direction)) * (:math.pi() / 180.0)))
                        l_shadow = AffineTransform.jm_getTranslateInstance(((l_distance * 1.0) * :math.cos(l_angle)), ((l_distance * 1.0) * :math.sin(l_angle)))
                        JR.call(l_g, :jm_setColor, [Color.jnew(JR.get(JR.lget(f, :span), :shadow))])
                        JR.call(l_g, :jm_fill, [JR.call(l_shadow, :jm_createTransformedShape, [l_glyphs])])
                    end
                    if (JR.get(JR.lget(f, :span), :outline) >= 0) do
                        JR.call(l_g, :jm_setColor, [Color.jnew(JR.get(JR.lget(f, :span), :outline))])
                        JR.call(l_g, :jm_setStroke, [BasicStroke.jnew((max(1, JR.get(p_style, :outlineWidth)) * 2.0))])
                        JR.call(l_g, :jm_draw, [l_glyphs])
                    end
                    JR.call(l_g, :jm_setClip, [nil])
                end)
                JR.call(JR.lget(f, :layout), :jm_draw, [l_g, l_x, JR.get(JR.lget(f, :line), :baseline)])
            end)
        after
            JR.call(l_g, :jm_dispose, [])
        end
        JR.rput(this, :pixels, JR.call((JR.call(JR.call(l_image, :jm_getRaster, []), :jm_getDataBuffer, [])), :jm_getData, []))
    end)
  end
end


