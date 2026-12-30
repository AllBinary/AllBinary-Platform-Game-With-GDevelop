# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDCurvePath

defmodule Track do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_parse), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :points, nil)
    JR.put(this, :length, 0.0)
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :cx, 0.0)
    JR.put(this, :cy, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :points, J.ArrayList.jnew())
        
        
        
        
        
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


  def jm_add(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :points), :jm_isEmpty, []) do
            JR.put(this, :length, JR.int32(JR.d2i(((JR.get(this, :length) * 1.0) + JR.hypot((p_x - JR.get(this, :x)), (p_y - JR.get(this, :y)))))))
        end
        JR.put(this, :x, p_x)
        JR.put(this, :y, p_y)
        JR.call(JR.get(this, :points), :jm_add, [JR.afloats([p_x, p_y, (JR.get(this, :length) * 1.0)])])
    end)
  end


  def jm_cubic(this, p_a, p_b, p_c, p_d, p_e, p_f) when is_number(p_a) and is_number(p_b) and is_number(p_c) and is_number(p_d) and is_number(p_e) and is_number(p_f) do
    p_a = p_a * 1.0
    p_b = p_b * 1.0
    p_c = p_c * 1.0
    p_d = p_d * 1.0
    p_e = p_e * 1.0
    p_f = p_f * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_startX = JR.get(this, :x)
        l_startY = JR.get(this, :y)
        (jloop_n73485 = fn jloop_n73485, l_i ->
          if (l_i <= 48) do
            l_t = ((l_i * 1.0) / 48.0)
            l_u = (1.0 - l_t)
            __MODULE__.jm_add(this, ((((((l_u * l_u) * l_u) * l_startX) + ((((3.0 * l_u) * l_u) * l_t) * p_a)) + ((((3.0 * l_u) * l_t) * l_t) * p_c)) + (((l_t * l_t) * l_t) * p_e)), ((((((l_u * l_u) * l_u) * l_startY) + ((((3.0 * l_u) * l_u) * l_t) * p_b)) + ((((3.0 * l_u) * l_t) * l_t) * p_d)) + (((l_t * l_t) * l_t) * p_f)))
            jloop_n73485.(jloop_n73485, JR.int32(l_i + 1))
          end
        end
        jloop_n73485.(jloop_n73485, 1))
        JR.put(this, :cx, p_c)
        JR.put(this, :cy, p_d)
    end)
  end


  def jm_parse(this, p_svg) when (is_binary(p_svg) or is_nil(p_svg)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        JR.lset(f, :mode, ?M)
        l_values = JR.anew(6, 0.0, "D")
        JR.lset(f, :count, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.string_length(p_svg)) end, fn ->
            l_first = JR.char_at(p_svg, JR.lget(f, :index))
            if (J.Character.jm_isWhitespace(l_first) || (l_first == ?,)) do
                JR.lpostinc(f, :index, 1, :int32)
                throw(:jcontinue)
            end
            if J.Character.jm_isLetter(l_first) do
                JR.lset(f, :mode, l_first)
                JR.lpostinc(f, :index, 1, :int32)
                if ((JR.lget(f, :mode) == ?z) || (JR.lget(f, :mode) == ?Z)) do
                    __MODULE__.jm_add(this, JR.aget(JR.call(JR.get(this, :points), :jm_get, [0]), 0), JR.aget(JR.call(JR.get(this, :points), :jm_get, [0]), 1))
                end
                throw(:jcontinue)
            end
            l_start = JR.lget(f, :index)
            if ((l_first == ?-) || (l_first == ?+)) do
                JR.lpostinc(f, :index, 1, :int32)
            end
            JR.jwhile(fn -> ((JR.lget(f, :index) < JR.string_length(p_svg)) && J.Character.jm_isDigit(JR.char_at(p_svg, JR.lget(f, :index)))) end, fn ->
                JR.lpostinc(f, :index, 1, :int32)
            end)
            if ((JR.lget(f, :index) < JR.string_length(p_svg)) && (JR.char_at(p_svg, JR.lget(f, :index)) == ?.)) do
                JR.lpostinc(f, :index, 1, :int32)
                JR.jwhile(fn -> ((JR.lget(f, :index) < JR.string_length(p_svg)) && J.Character.jm_isDigit(JR.char_at(p_svg, JR.lget(f, :index)))) end, fn ->
                    JR.lpostinc(f, :index, 1, :int32)
                end)
            end
            l_base = (if J.Character.jm_isLowerCase(JR.lget(f, :mode)), do: ((if (rem(JR.lget(f, :count), 2) == 0), do: JR.get(this, :x), else: JR.get(this, :y))), else: (0 * 1.0))
            JR.aset(l_values, JR.lpostinc(f, :count, 1, :int32), JR.add(l_base, String.to_float(String.trim(JR.substring(p_svg, l_start, JR.lget(f, :index))))))
            jswitch = J.Character.jm_toUpperCase(JR.lget(f, :mode))
            cond do
                jswitch == ?M or jswitch == ?L ->
                    if (JR.lget(f, :count) == 2) do
                        __MODULE__.jm_add(this, JR.aget(l_values, 0), JR.aget(l_values, 1))
                        JR.lset(f, :count, 0)
                    end
                    nil
                jswitch == ?C ->
                    if (JR.lget(f, :count) == 6) do
                        __MODULE__.jm_cubic(this, JR.aget(l_values, 0), JR.aget(l_values, 1), JR.aget(l_values, 2), JR.aget(l_values, 3), JR.aget(l_values, 4), JR.aget(l_values, 5))
                        JR.lset(f, :count, 0)
                    end
                    nil
                jswitch == ?S ->
                    if (JR.lget(f, :count) == 4) do
                        __MODULE__.jm_cubic(this, ((2.0 * JR.get(this, :x)) - JR.get(this, :cx)), ((2.0 * JR.get(this, :y)) - JR.get(this, :cy)), JR.aget(l_values, 0), JR.aget(l_values, 1), JR.aget(l_values, 2), JR.aget(l_values, 3))
                        JR.lset(f, :count, 0)
                    end
                    nil
                true ->
                    throw({:jexception, JR.exception("IllegalArgumentException", "Unsupported SVG command " <> JR.char_str(JR.lget(f, :mode)))})
            end
        end)
        if ((JR.lget(f, :count) != 0) || (JR.get(this, :length) == 0)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Incomplete SVG path")})
        end
    end)
  end
end


