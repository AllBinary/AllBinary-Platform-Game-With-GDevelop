# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Integrates one flock per object collection. All steering uses the same pre-step positions. 
defmodule GDFlock do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_settingMask, 1), do: true
  def jstatic_method?(:jm_apply, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_bird), do: GDGameLayer
  def jparam_type(:jm_needsConfiguration), do: GDGameLayer
  def jparam_type(:jm_remove), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :flock, nil)
    JR.put(this, :stepped, nil)
    JR.put(this, :birds, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :flock, WeakHashMap.jnew())
        JR.rput(this, :stepped, IdentityHashMap.jnew())
        JR.rput(this, :birds, JR.anew(0, nil))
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


  def jm_bird(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :flock), :jm_containsKey, [p_layer]) do
            l_bird = Bird.jnew()
            JR.put(l_bird, :x, JR.call(p_layer, :jm_getXP, []))
            JR.put(l_bird, :y, JR.call(p_layer, :jm_getYP, []))
            JR.call(JR.get(this, :flock), :jm_put, [p_layer, l_bird])
        end
        throw({:jreturn, JR.call(JR.get(this, :flock), :jm_get, [p_layer])})
    end)
  end


  def jm_set(this, p_layer, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_bird = __MODULE__.jm_bird(this, p_layer)
        JR.put(l_bird, :changed, Bitwise.bor(JR.get(l_bird, :changed), GDFlock.jm_settingMask(p_key)))
        GDFlock.jm_apply(l_bird, p_key, p_value)
    end)
  end


  def jm_settingMask(p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = nil
        jswitch = p_key
        cond do
            jswitch == "MaxSpeed" ->
                throw({:jreturn, 1})
            jswitch == "MaxAcceleration" ->
                throw({:jreturn, 2})
            jswitch == "AlignmentWeight" ->
                throw({:jreturn, 4})
            jswitch == "SeparationWeight" ->
                throw({:jreturn, 8})
            jswitch == "CohesionWeight" ->
                throw({:jreturn, 16})
            jswitch == "AlignmentRadius" ->
                throw({:jreturn, 32})
            jswitch == "SeparationRadius" ->
                throw({:jreturn, 64})
            jswitch == "CohesionRadius" ->
                throw({:jreturn, 128})
            true ->
                throw({:jreturn, 0})
        end
    end)
  end


  def jm_needsConfiguration(this, p_layer) do
    _ = this
    !JR.get(__MODULE__.jm_bird(this, p_layer), :configured)
  end


  def jm_initial(this, p_layer, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_bird = __MODULE__.jm_bird(this, p_layer)
        if ((JR.bit_and(JR.get(l_bird, :changed), GDFlock.jm_settingMask(p_key))) == 0) do
            GDFlock.jm_apply(l_bird, p_key, p_value)
        end
    end)
  end


  def jm_apply(p_bird, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = nil
        jswitch = p_key
        cond do
            jswitch == "MaxSpeed" ->
                JR.put(p_bird, :speed, max(0, p_value))
                nil
            jswitch == "MaxAcceleration" ->
                JR.put(p_bird, :acceleration, max(0, p_value))
                nil
            jswitch == "AlignmentWeight" ->
                JR.put(p_bird, :alignment, p_value)
                nil
            jswitch == "SeparationWeight" ->
                JR.put(p_bird, :separation, p_value)
                nil
            jswitch == "CohesionWeight" ->
                JR.put(p_bird, :cohesion, p_value)
                nil
            jswitch == "AlignmentRadius" ->
                JR.put(p_bird, :alignmentRadius, max(0, p_value))
                nil
            jswitch == "SeparationRadius" ->
                JR.put(p_bird, :separationRadius, max(0, p_value))
                nil
            jswitch == "CohesionRadius" ->
                JR.put(p_bird, :cohesionRadius, max(0, p_value))
                nil
            true -> nil
        end
    end)
  end


  def jm_seek(this, p_layer, p_target, p_weight) when is_number(p_weight) do
    p_weight = p_weight * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_seek(this, p_layer, JR.call(JR.get(p_target, :gdObject), :jm_CenterX, []), JR.call(JR.get(p_target, :gdObject), :jm_CenterY, []), p_weight)
    end)
  end


  def jm_seek(this, p_layer, p_x, p_y, p_weight) when is_number(p_x) and is_number(p_y) and is_number(p_weight) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_weight = p_weight * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_bird(this, p_layer), :jm_point, [(p_x - (JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, []) * 1.0)), (p_y - (JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, []) * 1.0)), p_weight])
    end)
  end


  def jm_avoid(this, p_layer, p_x, p_y, p_radius, p_weight) when is_number(p_x) and is_number(p_y) and is_number(p_radius) and is_number(p_weight) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_radius = p_radius * 1.0
    p_weight = p_weight * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_bird = __MODULE__.jm_bird(this, p_layer)
        l_speed = JR.hypot(JR.get(l_bird, :vx), JR.get(l_bird, :vy))
        if ((l_speed == 0.0) || (p_radius <= 0.0)) do
            throw({:jreturn, nil})
        end
        l_dx = (p_x - (JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, []) * 1.0))
        l_dy = (p_y - (JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, []) * 1.0))
        l_distance = JR.fdiv((((JR.get(l_bird, :vy) * l_dx) - (JR.get(l_bird, :vx) * l_dy))), l_speed)
        if ((l_distance > 0.0) && (l_distance < p_radius)) do
            JR.call(l_bird, :jm_point, [-l_dy, l_dx, p_weight])
        else
            if ((l_distance < 0.0) && (l_distance > -p_radius)) do
            JR.call(l_bird, :jm_point, [l_dy, -l_dx, p_weight])
        end
        end
    end)
  end


  def jm_step(this, p_layers, p_frame, p_elapsed, p_rotate) when is_integer(p_frame) and is_integer(p_elapsed) and is_boolean(p_rotate) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :stepped), :jm_containsKey, [p_layers]) && (JR.call(JR.get(this, :stepped), :jm_get, [p_layers]) == p_frame)) do
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :stepped), :jm_put, [p_layers, p_frame])
        l_size = JR.call(p_layers, :jm_size, [])
        if (JR.alength(JR.get(this, :birds)) < l_size) do
            JR.rput(this, :birds, JR.anew(l_size, nil))
        end
        (jloop_n76928 = fn jloop_n76928, l_i ->
          if (l_i < l_size) do
            l_layer = JR.call(p_layers, :jm_get, [l_i])
            l_bird = __MODULE__.jm_bird(this, l_layer)
            if (JR.call(l_layer, :jm_getXP, []) != JR.jround(JR.get(l_bird, :x))) do
                JR.put(l_bird, :x, JR.call(l_layer, :jm_getXP, []))
            end
            if (JR.call(l_layer, :jm_getYP, []) != JR.jround(JR.get(l_bird, :y))) do
                JR.put(l_bird, :y, JR.call(l_layer, :jm_getYP, []))
            end
            JR.put(l_bird, :rotate, p_rotate)
            JR.put(l_bird, :configured, true)
            JR.aset(JR.get(this, :birds), l_i, l_bird)
            jloop_n76928.(jloop_n76928, JR.int32(l_i + 1))
          end
        end
        jloop_n76928.(jloop_n76928, 0))
        (jloop_n77449 = fn jloop_n77449, l_i ->
          if (l_i < l_size) do
            JR.call(JR.aget(JR.get(this, :birds), l_i), :jm_steer, [JR.get(this, :birds), l_size])
            jloop_n77449.(jloop_n77449, JR.int32(l_i + 1))
          end
        end
        jloop_n77449.(jloop_n77449, 0))
        l_seconds = (max(0, p_elapsed) * 0.001)
        (jloop_n77650 = fn jloop_n77650, l_i ->
          if (l_i < l_size) do
            JR.call(JR.aget(JR.get(this, :birds), l_i), :jm_move, [JR.call(p_layers, :jm_get, [l_i]), l_seconds])
            jloop_n77650.(jloop_n77650, JR.int32(l_i + 1))
          end
        end
        jloop_n77650.(jloop_n77650, 0))
    end)
  end


  def jm_remove(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :flock), :jm_remove, [p_layer])
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :flock), :jm_clear, [])
        JR.call(JR.get(this, :stepped), :jm_clear, [])
        JR.rput(this, :birds, JR.anew(0, nil))
    end)
  end
end


