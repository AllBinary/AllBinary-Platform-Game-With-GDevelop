# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Native implementation of the supplied Absorbus event functions. 
defmodule GDAbsorbus do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_selected, 4), do: true
  def jstatic_method?(:jm_execute, 5), do: true
  def jstatic_method?(:jm_center, 3), do: true
  def jstatic_method?(:jm_resize, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_REFERENCE_DIAMETER(), do: 124.0
  def jstatic_set_REFERENCE_DIAMETER(value), do: JR.static_put(__MODULE__, :REFERENCE_DIAMETER, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
        nil
    end)
  end


  def jm_selected(p_candidates, p_picked, p_slot, p_newest) when is_integer(p_slot) and is_boolean(p_newest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        if (((p_slot >= 0) && (p_slot < JR.alength(p_picked))) && JR.call(p_candidates, :jm_contains, [JR.aget(p_picked, p_slot)])) do
            throw({:jreturn, JR.aget(p_picked, p_slot)})
        end
        JR.jforeach(p_picked, fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
            if ((JR.lget(f, :candidate) != nil) && JR.call(p_candidates, :jm_contains, [JR.lget(f, :candidate)])) do
                throw({:jreturn, JR.lget(f, :candidate)})
            end
        end)
        throw({:jreturn, JR.call(p_candidates, :jm_get, [(if p_newest, do: JR.int32(JR.call(p_candidates, :jm_size, []) - 1), else: 0)])})
    end)
  end


  def jm_execute(p_data, p_action, p_picked, p_sourceSlot, p_targetSlot) when (is_binary(p_action) or is_nil(p_action)) and is_integer(p_sourceSlot) and is_integer(p_targetSlot) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_place = (p_action == "Absorbus::PlaceImage")
        l_remove = (p_action == "Absorbus::RemoveWithImage")
        l_sources = J.ArrayList.jnew()
        l_targets = J.ArrayList.jnew()
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [1]), l_sources])
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [(if (l_place || l_remove), do: 2, else: 3)]), l_targets])
        if (JR.call(l_sources, :jm_isEmpty, []) || JR.call(l_targets, :jm_isEmpty, [])) do
            throw({:jreturn, false})
        end
        l_first = GDAbsorbus.jm_selected(l_sources, p_picked, p_sourceSlot, l_place)
        if JR.call(l_first, :jm_isDestroyed, []) do
            throw({:jreturn, false})
        end
        if l_remove do
            JR.lset(f, :attached, false)
            JR.jforeach(l_targets, fn jitem -> JR.lset(f, :image, jitem) end, fn ->
                if (!JR.call(JR.lget(f, :image), :jm_isDestroyed, []) && JR.call(JR.get(p_data, :state), :jm_attached, [JR.lget(f, :image), l_first])) do
                    JR.call(JR.lget(f, :image), :jm_setDestroyed, [true])
                    JR.lset(f, :attached, true)
                end
            end)
            if JR.lget(f, :attached) do
                JR.call(l_first, :jm_setDestroyed, [true])
            end
            throw({:jreturn, JR.lget(f, :attached)})
        end
        l_second = GDAbsorbus.jm_selected(l_targets, p_picked, p_targetSlot, l_place)
        if ((l_second == l_first) || JR.call(l_second, :jm_isDestroyed, [])) do
            throw({:jreturn, false})
        end
        if l_place do
            l_scale = JR.f32(JR.fdiv(JR.get(JR.get(l_first, :gdObject), :width), GDAbsorbus.jstatic_REFERENCE_DIAMETER()))
            JR.rput(JR.get(l_second, :gdObject), :scaleX, l_scale)
            JR.rput(JR.get(l_second, :gdObject), :scaleY, l_scale)
            JR.call(l_second, :jm_setScalable, [])
            GDAbsorbus.jm_center(l_second, JR.call(JR.get(l_first, :gdObject), :jm_CenterX, []), JR.call(JR.get(l_first, :gdObject), :jm_CenterY, []))
            throw({:jreturn, true})
        end
        l_physics = JR.call(JR.get(p_data, :state), :jm_physics, [])
        if !JR.call(l_physics, :jm_ready, []) do
            throw({:jreturn, false})
        end
        l_dx = (JR.int32(JR.call(JR.get(l_second, :gdObject), :jm_CenterX, []) - JR.call(JR.get(l_first, :gdObject), :jm_CenterX, [])) * 1.0)
        l_dy = (JR.int32(JR.call(JR.get(l_second, :gdObject), :jm_CenterY, []) - JR.call(JR.get(l_first, :gdObject), :jm_CenterY, [])) * 1.0)
        l_vx = JR.call(l_physics, :jm_velocity, [l_first, true])
        l_vy = JR.call(l_physics, :jm_velocity, [l_first, false])
        l_otherX = JR.call(l_physics, :jm_velocity, [l_second, true])
        l_otherY = JR.call(l_physics, :jm_velocity, [l_second, false])
        if (p_action == "Absorbus::AreGoingNearer") do
            throw({:jreturn, (((l_dx * ((l_vx - l_otherX))) + (l_dy * ((l_vy - l_otherY)))) > 0.0)})
        end
        l_diameter = JR.get(JR.get(l_first, :gdObject), :width)
        l_other = JR.get(JR.get(l_second, :gdObject), :width)
        l_reduced = max(0, ((2.0 * JR.hypot(l_dx, l_dy)) - l_diameter))
        if ((l_reduced >= l_other) || (l_diameter <= 0.0)) do
            throw({:jreturn, false})
        end
        l_original = (l_diameter * l_diameter)
        l_transferred = ((l_other * l_other) - (l_reduced * l_reduced))
        l_total = (l_original + l_transferred)
        GDAbsorbus.jm_resize(l_physics, l_first, JR.int32(JR.jround(:math.sqrt(l_total))))
        GDAbsorbus.jm_resize(l_physics, l_second, JR.int32(JR.jround(l_reduced)))
        JR.call(l_physics, :jm_velocity, [l_first, JR.fdiv((((l_vx * l_original) + (l_otherX * l_transferred))), l_total), JR.fdiv((((l_vy * l_original) + (l_otherY * l_transferred))), l_total)])
        throw({:jreturn, true})
    end)
  end


  def jm_center(p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = nil
        JR.call(p_layer, :jm_setPosition, [(JR.add(JR.call(p_layer, :jm_getXP, []), p_x) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, [])), (JR.add(JR.call(p_layer, :jm_getYP, []), p_y) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, [])), JR.call(p_layer, :jm_getZP, [])])
        JR.call(p_layer, :jm_updateGDObject, [0])
    end)
  end


  def jm_resize(p_physics, p_layer, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = nil
        l_anyType = JR.get(p_layer, :gdObject)
        l_x = JR.call(l_anyType, :jm_CenterX, [])
        l_y = JR.call(l_anyType, :jm_CenterY, [])
        JR.put(l_anyType, :scaleX, JR.f32((JR.get(l_anyType, :scaleX) * JR.fdiv(JR.i2f(p_size), max(1, JR.get(l_anyType, :width))))))
        JR.put(l_anyType, :scaleY, JR.f32((JR.get(l_anyType, :scaleY) * JR.fdiv(JR.i2f(p_size), max(1, JR.get(l_anyType, :height))))))
        JR.call(l_anyType, :jm_updateSize, [p_size, p_size])
        JR.call(p_layer, :jm_updateSize, [])
        JR.call(p_layer, :jm_setScalable, [])
        GDAbsorbus.jm_center(p_layer, l_x, l_y)
        JR.call(p_physics, :jm_resizeCircle, [p_layer, p_size])
    end)
  end
end


