# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Scene-local 2D simplex noise for procedural terrain expressions. 
defmodule GDNoise2D do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SKEW(), do: JR.static_get(__MODULE__, :SKEW, fn -> 0.0 end)
  def jstatic_set_SKEW(value), do: JR.static_put(__MODULE__, :SKEW, value)
def jstatic_UNSKEW(), do: JR.static_get(__MODULE__, :UNSKEW, fn -> 0.0 end)
  def jstatic_set_UNSKEW(value), do: JR.static_put(__MODULE__, :UNSKEW, value)
def jstatic_X(), do: JR.static_get(__MODULE__, :X, fn -> nil end)
  def jstatic_set_X(value), do: JR.static_put(__MODULE__, :X, value)
def jstatic_Y(), do: JR.static_get(__MODULE__, :Y, fn -> nil end)
  def jstatic_set_Y(value), do: JR.static_put(__MODULE__, :Y, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SKEW, fn -> jstatic_set_SKEW((((:math.sqrt(3) - 1.0)) / 2.0)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :UNSKEW, fn -> jstatic_set_UNSKEW((((3.0 - :math.sqrt(3))) / 6.0)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :X, fn -> jstatic_set_X(JR.afrom([1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :Y, fn -> jstatic_set_Y(JR.afrom([1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :permutation, nil)
    JR.put(this, :seed, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :permutation, JR.anew(256, 0, "I"))
        
    nil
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
        __MODULE__.jm_setSeed(this, 0)
    end)
  end


  def jm_seed(this) do
    _ = this
    JR.get(this, :seed)
  end


  def jm_setSeed(this, p_seed) when is_integer(p_seed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :seed, p_seed)
        l_random = J.Random.jnew(p_seed)
        (jloop_n66314 = fn jloop_n66314, l_i ->
          if (l_i < JR.alength(JR.get(this, :permutation))) do
            l_j = JR.call(l_random, :jm_nextInt, [JR.int32(l_i + 1)])
            JR.aset(JR.get(this, :permutation), l_i, JR.aget(JR.get(this, :permutation), l_j))
            JR.aset(JR.get(this, :permutation), l_j, l_i)
            jloop_n66314.(jloop_n66314, JR.int32(l_i + 1))
          end
        end
        jloop_n66314.(jloop_n66314, 0))
    end)
  end


  def jm_contribution(this, p_i, p_j, p_x, p_y) when is_integer(p_i) and is_integer(p_j) and is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_weight = ((0.5 - (p_x * p_x)) - (p_y * p_y))
        if (l_weight <= 0.0) do
            throw({:jreturn, 0.0})
        end
        l_gradient = rem(JR.aget(JR.get(this, :permutation), Bitwise.band((JR.int32(p_i + JR.aget(JR.get(this, :permutation), Bitwise.band(p_j, 255)))), 255)), JR.alength(GDNoise2D.jstatic_X()))
        l_square = (l_weight * l_weight)
        throw({:jreturn, ((l_square * l_square) * (JR.add((p_x * JR.aget(GDNoise2D.jstatic_X(), l_gradient)), (p_y * JR.aget(GDNoise2D.jstatic_Y(), l_gradient)))))})
    end)
  end


  def jm_value(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_skew = (((p_x + p_y)) * GDNoise2D.jstatic_SKEW())
        l_i = JR.int32(JR.d2i(:math.floor((p_x + l_skew))))
        l_j = JR.int32(JR.d2i(:math.floor((p_y + l_skew))))
        l_unskew = (((JR.int32(l_i + l_j)) * 1.0) * GDNoise2D.jstatic_UNSKEW())
        l_a = ((p_x - (l_i * 1.0)) + l_unskew)
        l_b = ((p_y - (l_j * 1.0)) + l_unskew)
        l_stepX = (if (l_a > l_b), do: 1, else: 0)
        l_stepY = JR.int32(1 - l_stepX)
        l_far = ((2.0 * GDNoise2D.jstatic_UNSKEW()) - 1.0)
        l_total = ((__MODULE__.jm_contribution(this, l_i, l_j, l_a, l_b) + __MODULE__.jm_contribution(this, JR.int32(l_i + l_stepX), JR.int32(l_j + l_stepY), ((l_a - (l_stepX * 1.0)) + GDNoise2D.jstatic_UNSKEW()), ((l_b - (l_stepY * 1.0)) + GDNoise2D.jstatic_UNSKEW()))) + __MODULE__.jm_contribution(this, JR.int32(l_i + 1), JR.int32(l_j + 1), (l_a + l_far), (l_b + l_far)))
        throw({:jreturn, max(-1.0, min(1.0, (70.0 * l_total)))})
    end)
  end
end


