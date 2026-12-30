# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Translate panel slider limits and steps to the native 0..100 thumb position. 
defmodule GDPanelControls do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :values, nil)
    JR.put(this, :pending, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :values, WeakHashMap.jnew())
        JR.rput(this, :pending, WeakHashMap.jnew())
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


  def jm_update(this, p_state, p_sliders, p_min, p_max, p_step, p_initial) when is_number(p_min) and is_number(p_max) and is_number(p_step) and is_number(p_initial) do
    p_min = p_min * 1.0
    p_max = p_max * 1.0
    p_step = p_step * 1.0
    p_initial = p_initial * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_sliders, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_slider = JR.call(p_sliders, :jm_get, [JR.lget(f, :i)])
            if !JR.call(JR.get(this, :values), :jm_containsKey, [l_slider]) do
                JR.lset(f, :range, GDPanelControls_Range.jnew(p_min, p_max, p_step))
                JR.call(JR.get(this, :values), :jm_put, [l_slider, JR.lget(f, :range)])
                JR.call(JR.lget(f, :range), :jm_assign, [l_slider, (if JR.call(JR.get(this, :pending), :jm_containsKey, [l_slider]), do: JR.call(JR.get(this, :pending), :jm_remove, [l_slider]), else: p_initial)])
            end
            JR.lset(f, :range, JR.call(JR.get(this, :values), :jm_get, [l_slider]))
            if !JR.call(p_state, :jm_enabled, [l_slider, "PanelSpriteSlider"]) do
                if (JR.call(l_slider, :jm_Value, []) != JR.get(JR.lget(f, :range), :percent)) do
                    JR.call(l_slider, :jm_setValue, [JR.get(JR.lget(f, :range), :percent)])
                end
                throw(:jcontinue)
            end
            if JR.call(p_state, :jm_pressing, [l_slider]) do
                l_x = JR.call(p_state, :jm_pressingX, [l_slider])
                l_width = max(1, (JR.call(l_slider, :jm_getX2, []) - JR.call(l_slider, :jm_getXP, [])))
                JR.call(JR.lget(f, :range), :jm_assign, [l_slider, JR.add(p_min, JR.divide((((p_max - p_min)) * ((l_x - JR.call(l_slider, :jm_getXP, [])))), l_width))])
            else
                if (JR.call(l_slider, :jm_Value, []) != JR.get(JR.lget(f, :range), :percent)) do
                JR.call(JR.lget(f, :range), :jm_assign, [l_slider, (p_min + ((((p_max - p_min)) * (JR.call(l_slider, :jm_Value, []) * 1.0)) / 100.0))])
            end
            end
        end)
    end)
  end


  def jm_set(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :values), :jm_containsKey, [p_layer]) do
            JR.call(JR.call(JR.get(this, :values), :jm_get, [p_layer]), :jm_assign, [p_layer, p_value])
        else
            JR.call(JR.get(this, :pending), :jm_put, [p_layer, p_value])
        end
    end)
  end


  def jm_get(this, p_layer) do
    _ = this
    (if JR.call(JR.get(this, :values), :jm_containsKey, [p_layer]), do: JR.get(JR.call(JR.get(this, :values), :jm_get, [p_layer]), :value), else: (JR.call(p_layer, :jm_Value, []) * 1.0))
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :values), :jm_clear, [])
        JR.call(JR.get(this, :pending), :jm_clear, [])
    end)
  end
end


