# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule Orbit do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :quantity, 0.0)
    JR.put(this, :speed, 0.0)
    JR.put(this, :radiusX, 0.0)
    JR.put(this, :radiusY, 0.0)
    JR.put(this, :spin, 0.0)
    JR.put(this, :angle, 0.0)
    JR.put(this, :depth, 0)
    JR.put(this, :fillGap, false)
    JR.put(this, :offsets, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        JR.rput(this, :offsets, WeakHashMap.jnew())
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


  def jm_animate(this, p_state, p_center, p_factory, p_seconds) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_children = J.ArrayList.jnew()
        (jloop_n81192 = fn jloop_n81192, l_index ->
          if (l_index < JR.call(JR.get(p_factory, :instances), :jm_size, [])) do
            JR.lset(f, :child, JR.call(JR.get(p_factory, :instances), :jm_get, [l_index]))
            if (!JR.call(JR.lget(f, :child), :jm_isDestroyed, []) && JR.call(JR.get(p_center, :linkedGDGameLayerList), :jm_contains, [JR.lget(f, :child)])) do
                JR.call(l_children, :jm_add, [JR.lget(f, :child)])
            end
            jloop_n81192.(jloop_n81192, JR.int32(l_index + 1))
          end
        end
        jloop_n81192.(jloop_n81192, 0))
        l_count = max(0, JR.int32(JR.d2i(JR.get(this, :quantity))))
        l_changed = (l_count != JR.call(l_children, :jm_size, []))
        JR.jwhile(fn -> (JR.call(l_children, :jm_size, []) > l_count) end, fn ->
            l_removed = JR.call(l_children, :jm_remove, [JR.int32(JR.call(l_children, :jm_size, []) - 1)])
            JR.call(JR.get(p_center, :linkedGDGameLayerList), :jm_remove, [l_removed])
            JR.call(JR.get(l_removed, :linkedGDGameLayerList), :jm_remove, [p_center])
            JR.call(JR.get(this, :offsets), :jm_remove, [l_removed])
            JR.call(l_removed, :jm_setDestroyed, [true])
        end)
        JR.jwhile(fn -> (JR.call(l_children, :jm_size, []) < l_count) end, fn ->
            JR.lset(f, :child, JR.call(p_factory, :jm_create, [p_state, JR.call(p_center, :jm_getXP, []), JR.call(p_center, :jm_getYP, []), JR.get(JR.get(p_center, :gdObject), :gdLayerName)]))
            JR.call(JR.get(p_center, :linkedGDGameLayerList), :jm_add, [JR.lget(f, :child)])
            JR.call(JR.get(JR.lget(f, :child), :linkedGDGameLayerList), :jm_add, [p_center])
            JR.call(l_children, :jm_add, [JR.lget(f, :child)])
        end)
        JR.put(this, :angle, JR.jrem(((JR.get(this, :angle) + (JR.get(this, :speed) * p_seconds))), 360.0))
        (jloop_n82193 = fn jloop_n82193, l_index ->
          if (l_index < l_count) do
            JR.lset(f, :child, JR.call(l_children, :jm_get, [l_index]))
            if (!JR.call(JR.get(this, :offsets), :jm_containsKey, [JR.lget(f, :child)]) || ((l_changed && JR.get(this, :fillGap)))) do
                JR.call(JR.get(this, :offsets), :jm_put, [JR.lget(f, :child), JR.fdiv((360.0 * ((JR.int32(l_index + 1)) * 1.0)), (l_count * 1.0))])
            end
            l_radians = (((JR.get(this, :angle) + JR.call(JR.get(this, :offsets), :jm_get, [JR.lget(f, :child)]))) * (:math.pi() / 180.0))
            l_x = JR.add(JR.call(p_center, :jm_getXP, []), JR.int32(JR.jround(JR.add((((JR.get(JR.get(p_center, :gdObject), :width) - JR.get(JR.get(JR.lget(f, :child), :gdObject), :width))) * 0.5), (JR.get(this, :radiusX) * :math.cos(l_radians))))))
            l_y = JR.add(JR.call(p_center, :jm_getYP, []), JR.int32(JR.jround(JR.add((((JR.get(JR.get(p_center, :gdObject), :height) - JR.get(JR.get(JR.lget(f, :child), :gdObject), :height))) * 0.5), (JR.get(this, :radiusY) * :math.sin(l_radians))))))
            l_z = JR.add(JR.call(p_center, :jm_getZP, []), JR.get(this, :depth))
            l_reorder = (JR.call(JR.lget(f, :child), :jm_getZP, []) != l_z)
            JR.call(JR.lget(f, :child), :jm_setPosition, [l_x, l_y, l_z])
            JR.put(JR.get(JR.lget(f, :child), :gdObject), :zOrder, l_z)
            JR.call(JR.lget(f, :child), :jm_updateGDObject, [0])
            if l_reorder do
                JR.call(p_state, :jm_updateDepth, [JR.lget(f, :child)])
            end
            if (JR.get(this, :spin) != 0.0) do
                JR.call(JR.get(p_state, :eventForces), :jm_rotate, [JR.lget(f, :child), (JR.get(this, :spin) * p_seconds)])
            end
            jloop_n82193.(jloop_n82193, JR.int32(l_index + 1))
          end
        end
        jloop_n82193.(jloop_n82193, 0))
    end)
  end
end


