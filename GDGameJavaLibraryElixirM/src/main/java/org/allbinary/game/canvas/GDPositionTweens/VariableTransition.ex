# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPositionTweens

defmodule VariableTransition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Transition
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :variables, nil)
    JR.put(this, :path, nil)
    JR.put(this, :initial, 0.0)
    JR.put(this, :target, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_layer, p_name, p_path, p_variables, p_target, p_easing, p_start, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) and is_boolean(p_destroy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_name, p_path, p_variables, p_target, p_easing, p_start, p_duration, p_destroy)
    this
  end

  def jinit(this, p_layer, p_name, p_path, p_variables, p_target, p_easing, p_start, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_target = p_target * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Transition.jinit(this, p_layer, p_name, true, JR.call(p_layer, :jm_getXP, []), p_easing, p_start, p_duration, p_destroy)
        VariableTransition.jinitfields(this)
        JR.rput(this, :variables, p_variables)
        JR.rput(this, :path, p_path)
        JR.put(this, :target, p_target)
        l_value = JR.call(p_variables, :jm_get, [JR.get(this, :owner), p_path])
        JR.put(this, :initial, (if JR.instance_of(l_value, Number), do: JR.call((l_value), :jm_doubleValue, []), else: 0.0))
    end)
  end


  def jm_apply(this, p_progress) when is_number(p_progress) do
    p_progress = p_progress * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :owner), JR.get(this, :path), (if (p_progress == 1.0), do: JR.get(this, :target), else: (JR.get(this, :initial) + (((JR.get(this, :target) - JR.get(this, :initial))) * p_progress)))])
    end)
  end

  def jm_apply(this, a1), do: JR.scall(Transition, :jm_apply, [this, a1])
end


