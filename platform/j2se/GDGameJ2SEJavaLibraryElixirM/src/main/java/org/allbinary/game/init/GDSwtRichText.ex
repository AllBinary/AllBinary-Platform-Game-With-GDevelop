# Generated Code Do Not Modify
# package org.allbinary.game.init

# Lay out styled labels into transparent pixels for the existing game graphics surface. 
defmodule GDSwtRichText do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDRichText_Renderer
  def jstatic_method?(:jm_parse, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_CONTEXT(), do: JR.static_get(__MODULE__, :CONTEXT, fn -> nil end)
  def jstatic_set_CONTEXT(value), do: JR.static_put(__MODULE__, :CONTEXT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CONTEXT, fn -> jstatic_set_CONTEXT(FontRenderContext.jnew(AffineTransform.jnew(), true, true)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :cache, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :cache, WeakHashMap.jnew())
    nil
  end

  def jinit(this) do
    GDRichText_Renderer.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_parse(p_source, p_base, p_spans) when (is_binary(p_source) or is_nil(p_source)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_stack = J.ArrayList.jnew()
        l_plain = StringBuilder.jnew()
        JR.lset(f, :current, Span.jnew(p_base))
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.string_length(p_source)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_ch = JR.char_at(p_source, JR.lget(f, :i))
            if (JR.get(p_base, :markup) && (l_ch == ?[)) do
                l_end = JR.index_of(p_source, ?])
                if (l_end > JR.lget(f, :i)) do
                    l_tag = JR.substring(p_source, JR.int32(JR.lget(f, :i) + 1), l_end)
                    l_close = (String.starts_with?(l_tag, "/") && !JR.call(l_stack, :jm_isEmpty, []))
                    l_next = (if l_close, do: Span.jnew(JR.call(l_stack, :jm_get, [JR.int32(JR.call(l_stack, :jm_size, []) - 1)])), else: Span.jnew(JR.lget(f, :current)))
                    if (l_close || JR.call(l_next, :jm_apply, [l_tag])) do
                        JR.put(JR.lget(f, :current), :end, JR.call(l_plain, :jm_length, []))
                        if (JR.get(JR.lget(f, :current), :end) > JR.get(JR.lget(f, :current), :begin)) do
                            JR.call(p_spans, :jm_add, [JR.lget(f, :current)])
                        end
                        if l_close do
                            JR.call(l_stack, :jm_remove, [JR.int32(JR.call(l_stack, :jm_size, []) - 1)])
                        else
                            JR.call(l_stack, :jm_add, [JR.lget(f, :current)])
                        end
                        JR.lset(f, :current, l_next)
                        JR.put(JR.lget(f, :current), :begin, JR.call(l_plain, :jm_length, []))
                        JR.lset(f, :i, l_end)
                        throw(:jcontinue)
                    end
                end
            end
            if (l_ch != ?\r) do
                StringBuffer.jm_appendChar(l_plain, l_ch)
            end
        end)
        JR.put(JR.lget(f, :current), :end, JR.call(l_plain, :jm_length, []))
        if (JR.get(JR.lget(f, :current), :end) > JR.get(JR.lget(f, :current), :begin)) do
            JR.call(p_spans, :jm_add, [JR.lget(f, :current)])
        end
        throw({:jreturn, JR.call(l_plain, :jm_toString, [])})
    end)
  end

  def jm_parse(a1, a2, a3), do: JR.scall(GDRichText_Renderer, :jm_parse, [a1, a2, a3])


  def jm_paint(this, p_style, p_graphics, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_content = JR.call(p_layer, :jm_Text, [])
        l_signature = Objects.jm_hash(JR.get(p_style, :family), JR.get(p_style, :align), JR.get(p_style, :size), JR.get(p_style, :color), JR.get(p_style, :wrap), JR.get(p_style, :shadow), JR.get(p_style, :shadowColor), JR.get(p_style, :outline), JR.get(p_style, :outlineWidth), JR.get(p_style, :distance), JR.get(p_style, :direction))
        JR.lset(f, :frame, JR.call(JR.get(this, :cache), :jm_get, [p_style]))
        if (((JR.lget(f, :frame) == nil) || (JR.get(JR.lget(f, :frame), :signature) != l_signature)) || !JR.call(JR.get(JR.lget(f, :frame), :source), :jm_equals, [l_content])) do
            JR.lset(f, :frame, GDSwtRichText_Frame.jnew(p_style, l_content, l_signature))
            JR.call(JR.get(this, :cache), :jm_put, [p_style, JR.lget(f, :frame)])
            JR.call(p_layer, :jm_setTextGeometry, [JR.get(JR.lget(f, :frame), :width), JR.get(JR.lget(f, :frame), :height)])
        end
        l_alpha = min(255, max(0, JR.int32(JR.get(JR.get(p_layer, :gdObject), :opacity))))
        if (l_alpha > 0) do
            JR.lset(f, :pixels, nil)
            if (l_alpha == 255) do
                JR.lset(f, :pixels, JR.get(JR.lget(f, :frame), :pixels))
            else
                JR.lset(f, :pixels, JR.anew(JR.alength(JR.get(JR.lget(f, :frame), :pixels)), 0, "I"))
                (jloop_n75779 = fn jloop_n75779, l_i ->
                  if (l_i < JR.alength(JR.lget(f, :pixels))) do
                    l_rgba = JR.aget(JR.get(JR.lget(f, :frame), :pixels), l_i)
                    JR.aset(JR.lget(f, :pixels), l_i, Bitwise.bor((JR.int32(Bitwise.bsl((div((JR.int32((JR.ushr(l_rgba, 24)) * l_alpha)), 255)), 24))), (Bitwise.band(l_rgba, JR.int32(0xffffff)))))
                    jloop_n75779.(jloop_n75779, JR.int32(l_i + 1))
                  end
                end
                jloop_n75779.(jloop_n75779, 0))
            end
            JR.call(p_graphics, :jm_drawRGB, [JR.lget(f, :pixels), 0, JR.get(JR.lget(f, :frame), :width), p_x, p_y, JR.get(JR.lget(f, :frame), :width), JR.get(JR.lget(f, :frame), :height), true])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_paint(this, a1, a2, a3, a4, a5), do: JR.scall(GDRichText_Renderer, :jm_paint, [this, a1, a2, a3, a4, a5])
end


