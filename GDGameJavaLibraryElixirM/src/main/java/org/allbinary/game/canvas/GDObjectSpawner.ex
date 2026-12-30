# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
defmodule GDObjectSpawner do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :children, nil)
    JR.put(this, :maximum, 0)
    JR.put(this, :offsetX, 0)
    JR.put(this, :offsetY, 0)
    JR.put(this, :last, 0)
    JR.put(this, :full, false)
    JR.put(this, :unlimited, false)
    JR.put(this, :capacity, 0)
    JR.put(this, :period, 0.0)
    JR.put(this, :spawned, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :children, J.ArrayList.jnew())
        
        
        
        
        
        
        
        
        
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


  def jm_configure(this, p_period, p_capacity, p_maximum, p_offsetX, p_offsetY, p_unlimited) when is_number(p_period) and is_integer(p_capacity) and is_integer(p_maximum) and is_integer(p_offsetX) and is_integer(p_offsetY) and is_boolean(p_unlimited) do
    p_period = p_period * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :period, p_period)
        JR.put(this, :capacity, p_capacity)
        JR.put(this, :maximum, p_maximum)
        JR.put(this, :offsetX, p_offsetX)
        JR.put(this, :offsetY, p_offsetY)
        JR.put(this, :unlimited, p_unlimited)
    end)
  end


  def jm_capacity(this) do
    _ = this
    JR.get(this, :capacity)
  end


  def jm_period(this) do
    _ = this
    JR.get(this, :period)
  end


  def jm_active(this) do
    _ = this
    JR.call(JR.get(this, :children), :jm_size, [])
  end


  def jm_spawn(this, p_state, p_owner, p_target) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :spawned, false)
        l_now = JR.call(p_state, :jm_sceneTime, [])
        (jloop_n79047 = fn jloop_n79047, l_i ->
          if (l_i >= 0) do
            JR.lset(f, :child, JR.call(JR.get(this, :children), :jm_get, [l_i]))
            if (JR.call(JR.lget(f, :child), :jm_isDestroyed, []) || !JR.call(JR.get(p_target, :instances), :jm_contains, [JR.lget(f, :child)])) do
                JR.call(JR.get(this, :children), :jm_remove, [l_i])
            end
            jloop_n79047.(jloop_n79047, JR.int32(l_i - 1))
          end
        end
        jloop_n79047.(jloop_n79047, JR.int32(JR.call(JR.get(this, :children), :jm_size, []) - 1)))
        if ((JR.get(this, :maximum) > 0) && (JR.call(JR.get(this, :children), :jm_size, []) >= JR.get(this, :maximum))) do
            JR.put(this, :full, true)
            throw({:jreturn, nil})
        end
        if (JR.get(this, :full) || (l_now < JR.get(this, :last))) do
            JR.put(this, :last, l_now)
            JR.put(this, :full, false)
        end
        if (((!JR.get(this, :unlimited) && (JR.get(this, :capacity) <= 0))) || ((JR.int64(l_now - JR.get(this, :last)) * 1.0) <= (1000.0 * JR.get(this, :period)))) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :child, JR.call(p_target, :jm_create, [p_state, JR.int32(JR.call(JR.get(p_owner, :gdObject), :jm_BoundingBoxCenterX, []) + JR.get(this, :offsetX)), JR.int32(JR.call(JR.get(p_owner, :gdObject), :jm_BoundingBoxCenterY, []) + JR.get(this, :offsetY)), JR.get(JR.get(p_owner, :gdObject), :gdLayerName)]))
        JR.call(JR.get(JR.lget(f, :child), :linkedGDGameLayerList), :jm_add, [p_owner])
        JR.call(JR.get(p_owner, :linkedGDGameLayerList), :jm_add, [JR.lget(f, :child)])
        JR.call(JR.get(this, :children), :jm_add, [JR.lget(f, :child)])
        if !JR.get(this, :unlimited) do
            JR.postinc(this, :capacity, -1, :int32)
        end
        JR.put(this, :last, l_now)
        JR.put(this, :spawned, true)
    end)
  end
end


