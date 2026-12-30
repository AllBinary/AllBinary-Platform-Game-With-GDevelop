# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDHedgehogMotion

defmodule Profile do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :edges, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :edges, J.ArrayList.jnew())
    nil
  end


  def jnew(p_encoded) when (is_binary(p_encoded) or is_nil(p_encoded)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_encoded)
    this
  end

  def jinit(this, p_encoded) when (is_binary(p_encoded) or is_nil(p_encoded)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.string_length(p_encoded)) end, fn ->
            l_edge = JR.anew(4, 0, "I")
            (jloop_n73718 = fn jloop_n73718, l_i ->
              if (l_i < JR.alength(l_edge)) do
                l_end = JR.index_of(p_encoded, ?,)
                JR.aset(l_edge, l_i, JR.parse_integer(JR.substring(p_encoded, JR.lget(f, :index), l_end), 10, 32))
                JR.lset(f, :index, JR.int32(l_end + 1))
                jloop_n73718.(jloop_n73718, JR.int32(l_i + 1))
              end
            end
            jloop_n73718.(jloop_n73718, 0))
            JR.call(JR.get(this, :edges), :jm_add, [l_edge])
        end)
    end)
  end


  def jm_support(this, p_x, p_bottom, p_above, p_below) when is_number(p_x) and is_number(p_bottom) and is_number(p_above) and is_number(p_below) do
    p_x = p_x * 1.0
    p_bottom = p_bottom * 1.0
    p_above = p_above * 1.0
    p_below = p_below * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :nearest, J.Double.jstatic_POSITIVE_INFINITY())
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.get(this, :edges), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_edge = JR.call(JR.get(this, :edges), :jm_get, [JR.lget(f, :i)])
            if ((p_x < (JR.aget(l_edge, 0) * 1.0)) || (p_x >= (JR.aget(l_edge, 2) * 1.0))) do
                throw(:jcontinue)
            end
            l_y = ((JR.aget(l_edge, 1) * 1.0) + JR.fdiv((((p_x - (JR.aget(l_edge, 0) * 1.0))) * ((JR.int32(JR.aget(l_edge, 3) - JR.aget(l_edge, 1))) * 1.0)), ((JR.int32(JR.aget(l_edge, 2) - JR.aget(l_edge, 0))) * 1.0)))
            if (((p_bottom - p_above) <= l_y) && (l_y <= (p_bottom + p_below))) do
                JR.lset(f, :nearest, min(JR.lget(f, :nearest), l_y))
            end
        end)
        throw({:jreturn, JR.lget(f, :nearest)})
    end)
  end
end


