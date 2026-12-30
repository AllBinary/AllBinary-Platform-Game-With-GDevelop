# Generated Code Do Not Modify
# package org.allbinary.game.init.GDSwtRichText

defmodule Span do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_color, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_apply), do: String
  def jparam_type(:jm_attribute), do: AttributedString
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :begin, 0)
    JR.put(this, :end, 0)
    JR.put(this, :style, 0)
    JR.put(this, :size, 0)
    JR.put(this, :color, 0)
    JR.put(this, :outline, 0)
    JR.put(this, :shadow, 0)
    JR.put(this, :spacing, 0.0)
    JR.put(this, :family, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_base) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_base)
    this
  end

  def jinit(this, p_base) do
    cond do
      JR.instance_of(p_base, GDRichText) -> jctor_N73490(this, p_base)
      true -> jctor_N73779(this, p_base)
    end
  end
  def jctors_1(), do: [{:jctor_N73490, [GDRichText]}, {:jctor_N73779, [Span]}]


  def jctor_N73490(this, p_base) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :size, JR.get(p_base, :size))
        JR.put(this, :color, JR.get(p_base, :color))
        JR.put(this, :outline, (if (JR.get(p_base, :outlineWidth) > 0), do: JR.get(p_base, :outline), else: -1))
        JR.put(this, :shadow, (if JR.get(p_base, :shadow), do: JR.get(p_base, :shadowColor), else: -1))
        JR.rput(this, :family, JR.get(p_base, :family))
    end)
  end

  def jctor_N73779(this, p_source) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :style, JR.get(p_source, :style))
        JR.put(this, :size, JR.get(p_source, :size))
        JR.rput(this, :family, JR.get(p_source, :family))
        JR.put(this, :color, JR.get(p_source, :color))
        JR.put(this, :spacing, JR.get(p_source, :spacing))
        JR.put(this, :outline, JR.get(p_source, :outline))
        JR.put(this, :shadow, JR.get(p_source, :shadow))
    end)
  end



  def jm_color(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = nil
        jswitch = String.downcase(p_value)
        cond do
            jswitch == "red" ->
                throw({:jreturn, JR.int32(0xff0000)})
            jswitch == "blue" ->
                throw({:jreturn, JR.int32(0x0000ff)})
            jswitch == "green" ->
                throw({:jreturn, JR.int32(0x008000)})
            jswitch == "yellow" ->
                throw({:jreturn, JR.int32(0xffff00)})
            jswitch == "white" ->
                throw({:jreturn, JR.int32(0xffffff)})
            jswitch == "black" ->
                throw({:jreturn, 0})
            true ->
                throw({:jreturn, GDRichText.jm_rgb(p_value)})
        end
    end)
  end


  def jm_apply(this, p_tag) when (is_binary(p_tag) or is_nil(p_tag)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_equal = JR.index_of(p_tag, ?=)
        l_token = (if (l_equal < 0), do: p_tag, else: JR.substring(p_tag, 0, l_equal))
        l_value = JR.substring(p_tag, JR.int32(l_equal + 1))
        try do
            jswitch = l_token
            cond do
                jswitch == "b" ->
                    JR.put(this, :style, Bitwise.bor(JR.get(this, :style), Font.jstatic_BOLD()))
                    nil
                jswitch == "i" ->
                    JR.put(this, :style, Bitwise.bor(JR.get(this, :style), Font.jstatic_ITALIC()))
                    nil
                jswitch == "color" ->
                    JR.put(this, :color, Span.jm_color(l_value))
                    nil
                jswitch == "outline" ->
                    JR.put(this, :outline, Span.jm_color(l_value))
                    nil
                jswitch == "shadow" ->
                    JR.put(this, :shadow, Span.jm_color(l_value))
                    nil
                jswitch == "font" ->
                    JR.rput(this, :family, (if JR.call("times", :jm_equalsIgnoreCase, [l_value]), do: "Serif", else: l_value))
                    nil
                jswitch == "size" ->
                    JR.put(this, :size, min(512, max(1, JR.parse_integer(l_value, 10, 32))))
                    nil
                jswitch == "spacing" ->
                    JR.put(this, :spacing, JR.f32(JR.divide(String.to_float(String.trim(l_value)), max(1, JR.get(this, :size)))))
                    nil
                true ->
                    throw({:jreturn, false})
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IllegalArgumentException", J.IllegalArgumentException) ->
                        JR.lset(f, :invalid, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_attribute(this, p_text) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = Font.jnew(JR.get(this, :family), JR.get(this, :style), JR.get(this, :size))
        JR.call(p_text, :jm_addAttribute, [TextAttribute.jstatic_FAMILY(), JR.call(l_font, :jm_getFamily, []), JR.get(this, :begin), JR.get(this, :end)])
        JR.call(p_text, :jm_addAttribute, [TextAttribute.jstatic_SIZE(), JR.i2f(JR.get(this, :size)), JR.get(this, :begin), JR.get(this, :end)])
        JR.call(p_text, :jm_addAttribute, [TextAttribute.jstatic_FOREGROUND(), Color.jnew(JR.get(this, :color)), JR.get(this, :begin), JR.get(this, :end)])
        if JR.call(l_font, :jm_isBold, []) do
            JR.call(p_text, :jm_addAttribute, [TextAttribute.jstatic_WEIGHT(), TextAttribute.jstatic_WEIGHT_BOLD(), JR.get(this, :begin), JR.get(this, :end)])
        end
        if JR.call(l_font, :jm_isItalic, []) do
            JR.call(p_text, :jm_addAttribute, [TextAttribute.jstatic_POSTURE(), TextAttribute.jstatic_POSTURE_OBLIQUE(), JR.get(this, :begin), JR.get(this, :end)])
        end
        if (JR.get(this, :spacing) != 0.0) do
            JR.call(p_text, :jm_addAttribute, [TextAttribute.jstatic_TRACKING(), JR.get(this, :spacing), JR.get(this, :begin), JR.get(this, :end)])
        end
    end)
  end
end


