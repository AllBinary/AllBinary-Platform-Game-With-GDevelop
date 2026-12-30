# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDLinkedGrid

defmodule GDLinkedGrid_Motion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :path, nil)
    JR.put(this, :next, 0)
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :speed, 0.0)
    JR.put(this, :atNode, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :path, J.ArrayList.jnew())
        
        
        
        
        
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


  def jm_moving(this) do
    _ = this
    (JR.get(this, :next) < JR.call(JR.get(this, :path), :jm_size, []))
  end


  def jm_arrived(this) do
    _ = this
    (JR.get(this, :atNode) && !__MODULE__.jm_moving(this))
  end


  def jm_route(this, p_data, p_actor, p_terrain, p_destinations, p_costClass) when (is_binary(p_costClass) or is_nil(p_costClass)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :path), :jm_clear, [])
        JR.put(this, :next, 0)
        JR.put(this, :atNode, false)
        JR.put(this, :speed, 0.0)
        JR.put(this, :x, (JR.call(JR.get(p_actor, :gdObject), :jm_X, []) * 1.0))
        JR.put(this, :y, (JR.call(JR.get(p_actor, :gdObject), :jm_Y, []) * 1.0))
        l_toward = IdentityHashMap.jnew()
        l_available = IdentityHashMap.jnew()
        JR.jforeach(p_terrain, fn jitem -> JR.lset(f, :cell, jitem) end, fn ->
            if !JR.call(JR.lget(f, :cell), :jm_isDestroyed, []) do
                JR.call(l_available, :jm_put, [JR.lget(f, :cell), true])
            end
        end)
        l_open = J.ArrayList.jnew()
        JR.jforeach(p_destinations, fn jitem -> JR.lset(f, :destination, jitem) end, fn ->
            if !JR.call(JR.lget(f, :destination), :jm_isDestroyed, []) do
                JR.call(l_open, :jm_add, [GDLinkedGrid_Node.jnew(JR.lget(f, :destination), 0, 0)])
                JR.call(l_available, :jm_remove, [JR.lget(f, :destination)])
            end
        end)
        l_field = "linktools_Cost." <> JR.str(p_costClass)
        JR.jwhile(fn -> (!JR.call(l_open, :jm_isEmpty, []) && !JR.call(l_toward, :jm_containsKey, [p_actor])) end, fn ->
            l_current = JR.call(l_open, :jm_remove, [JR.int32(JR.call(l_open, :jm_size, []) - 1)])
            l_linked = JR.get(JR.get(l_current, :layer), :linkedGDGameLayerList)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(l_linked, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_adjacent = JR.call(l_linked, :jm_get, [JR.lget(f, :i)])
                if (l_adjacent == p_actor) do
                    JR.call(l_toward, :jm_put, [p_actor, JR.get(l_current, :layer)])
                    throw(:jbreak)
                end
                if (JR.call(l_available, :jm_remove, [l_adjacent]) == nil) do
                    throw(:jcontinue)
                end
                if (!(p_costClass == "") && !JR.call(JR.get(p_data, :variables), :jm_has, [JR.get(l_adjacent, :gdObject), l_field])) do
                    throw(:jcontinue)
                end
                l_weight = (if (p_costClass == ""), do: (1 * 1.0), else: JR.call(p_data, :jm_numericVariable, [JR.get(l_adjacent, :gdObject), l_field]))
                JR.call(l_toward, :jm_put, [l_adjacent, JR.get(l_current, :layer)])
                GDLinkedGrid.jm_enqueue(l_open, GDLinkedGrid_Node.jnew(l_adjacent, JR.add(JR.get(l_current, :cost), l_weight), JR.int32(JR.get(l_current, :depth) + 1)))
            end)
        end)
        JR.lset(f, :step, p_actor)
        JR.jwhile(fn -> JR.call(l_toward, :jm_containsKey, [JR.lget(f, :step)]) end, fn ->
            JR.lset(f, :destination, JR.call(l_toward, :jm_get, [JR.lget(f, :step)]))
            if ((JR.call(JR.get(JR.lget(f, :destination), :gdObject), :jm_X, []) != JR.call(JR.get(JR.lget(f, :step), :gdObject), :jm_X, [])) || (JR.call(JR.get(JR.lget(f, :destination), :gdObject), :jm_Y, []) != JR.call(JR.get(JR.lget(f, :step), :gdObject), :jm_Y, []))) do
                JR.call(JR.get(this, :path), :jm_add, [JR.afrom([JR.call(JR.get(JR.lget(f, :destination), :gdObject), :jm_X, []), JR.call(JR.get(JR.lget(f, :destination), :gdObject), :jm_Y, [])])])
            end
            JR.lset(f, :step, JR.lget(f, :destination))
        end)
        throw({:jreturn, __MODULE__.jm_moving(this)})
    end)
  end


  def jm_step(this, p_actor, p_millis, p_acceleration, p_maximum, p_rotate, p_rotationSpeed, p_offset) when is_integer(p_millis) and is_number(p_acceleration) and is_number(p_maximum) and is_boolean(p_rotate) and is_number(p_rotationSpeed) and is_number(p_offset) do
    p_acceleration = p_acceleration * 1.0
    p_maximum = p_maximum * 1.0
    p_rotationSpeed = p_rotationSpeed * 1.0
    p_offset = p_offset * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_moving(this) do
            throw({:jreturn, nil})
        end
        l_dt = ((p_millis * 1.0) / 1000.0)
        JR.put(this, :speed, min(p_maximum, (JR.get(this, :speed) + (p_acceleration * l_dt))))
        l_target = JR.call(JR.get(this, :path), :jm_get, [JR.get(this, :next)])
        l_dx = ((JR.aget(l_target, 0) * 1.0) - JR.get(this, :x))
        l_dy = ((JR.aget(l_target, 1) * 1.0) - JR.get(this, :y))
        l_remaining = JR.hypot(l_dx, l_dy)
        l_travel = (JR.get(this, :speed) * l_dt)
        JR.put(this, :atNode, (l_remaining <= l_travel))
        if JR.get(this, :atNode) do
            JR.put(this, :x, (JR.aget(l_target, 0) * 1.0))
            JR.put(this, :y, (JR.aget(l_target, 1) * 1.0))
            JR.postinc(this, :next, 1, :int32)
            if !__MODULE__.jm_moving(this) do
                JR.put(this, :speed, 0.0)
            end
        else
            JR.put(this, :x, (JR.get(this, :x) + JR.fdiv((l_dx * l_travel), l_remaining)))
            JR.put(this, :y, (JR.get(this, :y) + JR.fdiv((l_dy * l_travel), l_remaining)))
        end
        if p_rotate do
            l_heading = (((:math.atan2(l_dy, l_dx)) * (180.0 / :math.pi())) + p_offset)
            l_angle = (JR.call(JR.get(p_actor, :gdObject), :jm_Angle, []) * 1.0)
            l_turn = JR.ieee_remainder((l_heading - l_angle), 360)
            l_maxTurn = (p_rotationSpeed * l_dt)
            JR.call(JR.get(p_actor, :gdObject), :jm_setAngle, [JR.int16(JR.jround(JR.add(l_angle, max(-l_maxTurn, min(l_maxTurn, l_turn))))), p_actor])
        end
        JR.call(p_actor, :jm_setPosition, [JR.int32(JR.jround(JR.get(this, :x))), JR.int32(JR.jround(JR.get(this, :y))), JR.call(p_actor, :jm_getZP, [])])
        JR.call(p_actor, :jm_updateGDObject, [0])
    end)
  end
end


