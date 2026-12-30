# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# One running flash per behavior and object, advanced in layer time. 
defmodule GDFlash do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :kind, nil)
    JR.put(this, :halfPeriod, 0.0)
    JR.put(this, :elapsed, 0)
    JR.put(this, :duration, 0)
    JR.put(this, :running, false)
    JR.put(this, :original, false)
    JR.put(this, :opacity, 0.0)
    JR.put(this, :target, 0.0)
    JR.put(this, :color, nil)
    JR.put(this, :tint, nil)
    JR.put(this, :effect, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :effect, "")
    nil
  end


  def jnew(p_kind, p_period) when (is_binary(p_kind) or is_nil(p_kind)) and is_number(p_period) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_kind, p_period)
    this
  end

  def jinit(this, p_kind, p_period) when (is_binary(p_kind) or is_nil(p_kind)) and is_number(p_period) do
    p_period = p_period * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :kind, p_kind)
        JR.put(this, :halfPeriod, p_period)
    end)
  end


  def jm_running(this) do
    _ = this
    JR.get(this, :running)
  end


  def jm_period(this) do
    _ = this
    JR.get(this, :halfPeriod)
  end


  def jm_period(this, p_seconds) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :halfPeriod, max(0.001, p_seconds))
    end)
  end


  def jm_start(this, p_layer, p_state, p_seconds, p_tint, p_target, p_effect) when is_number(p_seconds) and is_number(p_target) and (is_binary(p_effect) or is_nil(p_effect)) do
    p_seconds = p_seconds * 1.0
    p_target = p_target * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :running) && !(JR.get(this, :effect) == p_effect)) do
            __MODULE__.jm_stop(this, p_layer, p_state)
        end
        if !JR.get(this, :running) do
            JR.rput(this, :color, JR.get(JR.get(p_layer, :gdObject), :basicColor))
            JR.put(this, :opacity, JR.get(JR.get(p_layer, :gdObject), :opacity))
            JR.put(this, :original, (if (JR.get(this, :kind) == "FlashEffect"), do: (JR.call(JR.call(p_state, :jm_effects, [p_layer]), :jm_getOrDefault, [p_effect, "false"]) == "true"), else: JR.call(p_layer, :jm_isVisible, [])))
            JR.put(this, :running, true)
            JR.put(this, :elapsed, 0)
        end
        JR.rput(this, :tint, p_tint)
        JR.rput(this, :effect, p_effect)
        JR.put(this, :target, max(0, min(255, p_target)))
        JR.put(this, :duration, (if (p_seconds > 0.0), do: JR.add(JR.get(this, :elapsed), max(1, JR.jround((p_seconds * 1000.0)))), else: 0))
        __MODULE__.jm_step(this, p_layer, p_state, 0)
    end)
  end


  def jm_stop(this, p_layer, p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :running) do
            JR.put(this, :running, false)
            __MODULE__.jm_apply(this, p_layer, p_state, false, 0)
        end
    end)
  end


  def jm_step(this, p_layer, p_state, p_delta) when is_integer(p_delta) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :running) do
            throw({:jreturn, nil})
        end
        JR.put(this, :elapsed, JR.int64(JR.get(this, :elapsed) + p_delta))
        if ((JR.get(this, :duration) > 0) && (JR.get(this, :elapsed) >= JR.get(this, :duration))) do
            __MODULE__.jm_stop(this, p_layer, p_state)
            throw({:jreturn, nil})
        end
        l_phase = JR.jrem(JR.divide(JR.get(this, :elapsed), max(1.0, (1000.0 * JR.get(this, :halfPeriod)))), 2)
        l_t = (if (l_phase <= 1.0), do: l_phase, else: (2.0 - l_phase))
        l_ease = (if (l_t < 0.5), do: (((4.0 * l_t) * l_t) * l_t), else: (1.0 - (((4.0 * ((1.0 - l_t))) * ((1.0 - l_t))) * ((1.0 - l_t)))))
        __MODULE__.jm_apply(this, p_layer, p_state, (l_phase < 1.0), l_ease)
    end)
  end


  def jm_apply(this, p_layer, p_state, p_on, p_ease) when is_boolean(p_on) and is_number(p_ease) do
    p_ease = p_ease * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        jswitch = JR.get(this, :kind)
        cond do
            jswitch == "Flash" ->
                JR.call(p_layer, :jm_setVisible, [(p_on != JR.get(this, :original))])
                nil
            jswitch == "FlashColor" ->
                JR.rput(JR.get(p_layer, :gdObject), :basicColor, (if p_on, do: JR.get(this, :tint), else: JR.get(this, :color)))
                JR.call(p_layer, :jm_setBasicColor, [JR.get(JR.get(p_layer, :gdObject), :basicColor)])
                nil
            jswitch == "FlashOpacity" ->
                JR.rput(JR.get(p_layer, :gdObject), :opacity, JR.f32((((JR.get(this, :opacity) * 1.0) + (((JR.get(this, :target) - (JR.get(this, :opacity) * 1.0))) * p_ease)))))
                JR.call(p_layer, :jm_updateGDObject, [0])
                nil
            jswitch == "FlashEffect" ->
                JR.call(JR.call(p_state, :jm_effects, [p_layer]), :jm_put, [JR.get(this, :effect), JR.str((p_on != JR.get(this, :original)))])
                nil
            true -> nil
        end
    end)
  end
end


