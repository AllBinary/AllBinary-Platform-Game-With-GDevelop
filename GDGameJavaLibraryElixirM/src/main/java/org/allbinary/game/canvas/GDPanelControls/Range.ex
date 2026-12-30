# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPanelControls

defmodule GDPanelControls_Range do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :min, 0.0)
    JR.put(this, :max, 0.0)
    JR.put(this, :step, 0.0)
    JR.put(this, :value, 0.0)
    JR.put(this, :percent, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_min, p_max, p_step) when is_number(p_min) and is_number(p_max) and is_number(p_step) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_min, p_max, p_step)
    this
  end

  def jinit(this, p_min, p_max, p_step) when is_number(p_min) and is_number(p_max) and is_number(p_step) do
    p_min = p_min * 1.0
    p_max = p_max * 1.0
    p_step = p_step * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :min, p_min)
        JR.put(this, :max, p_max)
        JR.put(this, :step, p_step)
    end)
  end


  def jm_assign(this, p_layer, p_input) when is_number(p_input) do
    p_input = p_input * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_normalized = (if (JR.get(this, :step) > 0.0), do: JR.add(JR.get(this, :min), (JR.jround(JR.fdiv(((p_input - JR.get(this, :min))), JR.get(this, :step))) * JR.get(this, :step))), else: p_input)
        JR.put(this, :value, max(JR.get(this, :min), min(JR.get(this, :max), l_normalized)))
        JR.put(this, :percent, (if (JR.get(this, :max) > JR.get(this, :min)), do: JR.int32(JR.jround(JR.fdiv((((JR.get(this, :value) - JR.get(this, :min))) * 100.0), ((JR.get(this, :max) - JR.get(this, :min)))))), else: 0))
        JR.call(p_layer, :jm_setValue, [JR.get(this, :percent)])
    end)
  end
end


