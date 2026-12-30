# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPositionTweens

defmodule SceneTransition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :scene, nil)
    JR.put(this, :variables, nil)
    JR.put(this, :name, nil)
    JR.put(this, :path, nil)
    JR.put(this, :easing, nil)
    JR.put(this, :initial, 0.0)
    JR.put(this, :target, 0.0)
    JR.put(this, :start, 0)
    JR.put(this, :duration, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_scene, p_variables, p_name, p_path, p_target, p_easing, p_start, p_duration) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scene, p_variables, p_name, p_path, p_target, p_easing, p_start, p_duration)
    this
  end

  def jinit(this, p_scene, p_variables, p_name, p_path, p_target, p_easing, p_start, p_duration) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) do
    p_target = p_target * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :scene, p_scene)
        JR.rput(this, :variables, p_variables)
        JR.rput(this, :name, p_name)
        JR.rput(this, :path, p_path)
        JR.put(this, :target, p_target)
        JR.rput(this, :easing, p_easing)
        JR.put(this, :start, p_start)
        JR.put(this, :duration, p_duration)
        l_value = JR.call(p_variables, :jm_get, [p_scene, p_path])
        JR.put(this, :initial, (if JR.instance_of(l_value, Number), do: JR.call((l_value), :jm_doubleValue, []), else: 0))
    end)
  end


  def jm_update(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_t = (if (JR.get(this, :duration) <= 0), do: 1, else: min(1, max(0, JR.fdiv(((JR.int64(p_now - JR.get(this, :start))) * 1.0), (JR.get(this, :duration) * 1.0)))))
        l_value = (if (l_t >= 1.0), do: JR.get(this, :target), else: (JR.get(this, :initial) + (((JR.get(this, :target) - JR.get(this, :initial))) * GDPositionTweens.jm_eased(l_t, JR.get(this, :easing)))))
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), JR.get(this, :path), l_value])
        throw({:jreturn, (l_t >= 1.0)})
    end)
  end
end


