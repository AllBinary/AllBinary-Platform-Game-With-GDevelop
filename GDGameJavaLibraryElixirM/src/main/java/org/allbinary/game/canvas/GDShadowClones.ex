# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Per-emitter history in update frames, independent of render frequency. 
defmodule GDShadowClones do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_scale, 5), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :owner, nil)
    JR.put(this, :clones, nil)
    JR.put(this, :history, nil)
    JR.put(this, :head, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :clones, J.ArrayList.jnew())
        JR.rput(this, :history, J.ArrayList.jnew())
        
    nil
  end


  def jnew(p_owner) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_owner)
    this
  end

  def jinit(this, p_owner) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :owner, p_owner)
    end)
  end


  def jm_trim(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> (JR.call(JR.get(this, :clones), :jm_size, []) > p_count) end, fn ->
            l_clone = JR.call(JR.get(this, :clones), :jm_remove, [JR.int32(JR.call(JR.get(this, :clones), :jm_size, []) - 1)])
            JR.call(JR.get(JR.get(this, :owner), :linkedGDGameLayerList), :jm_remove, [l_clone])
            JR.call(JR.get(l_clone, :linkedGDGameLayerList), :jm_remove, [JR.get(this, :owner)])
            if !JR.call(l_clone, :jm_isDestroyed, []) do
                JR.call(l_clone, :jm_setDestroyed, [true])
            end
        end)
    end)
  end


  def jm_expired(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :owner), :jm_isDestroyed, []) do
            throw({:jreturn, false})
        end
        __MODULE__.jm_trim(this, 0)
        throw({:jreturn, true})
    end)
  end


  def jm_scale(p_value, p_end, p_ratio, p_copyScale, p_copyFlip) when is_number(p_value) and is_number(p_end) and is_number(p_ratio) and is_boolean(p_copyScale) and is_boolean(p_copyFlip) do
    p_value = JR.f32(p_value)
    p_end = p_end * 1.0
    p_ratio = p_ratio * 1.0
    JR.method(fn ->
      _ = nil
        l_magnitude = (if (p_end != 1.0), do: JR.add((abs(p_value) * ((1.0 - p_ratio))), (p_end * p_ratio)), else: (if p_copyScale, do: abs(p_value), else: 1))
        throw({:jreturn, JR.f32(((if (p_copyFlip && (p_value < 0.0)), do: -l_magnitude, else: l_magnitude)))})
    end)
  end


  def jm_animate(this, p_state, p_factory, p_count, p_gap, p_start, p_end, p_targetScale, p_scaleX, p_scaleY, p_angle, p_animation, p_frame, p_horizontal, p_vertical) when is_integer(p_count) and is_integer(p_gap) and is_number(p_start) and is_number(p_end) and is_number(p_targetScale) and is_boolean(p_scaleX) and is_boolean(p_scaleY) and is_boolean(p_angle) and is_boolean(p_animation) and is_boolean(p_frame) and is_boolean(p_horizontal) and is_boolean(p_vertical) do
    p_start = p_start * 1.0
    p_end = p_end * 1.0
    p_targetScale = p_targetScale * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (((p_count < 0) || (p_gap < 0)) || ((p_count * max(p_gap, 1)) >= J.Integer.jstatic_MAX_VALUE())) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Invalid shadow history size")})
        end
        l_source = JR.get(JR.get(this, :owner), :gdObject)
        l_size = JR.int32(JR.int32(p_count * p_gap) + 1)
        if (JR.call(JR.get(this, :history), :jm_size, []) != l_size) do
            JR.call(JR.get(this, :history), :jm_clear, [])
            JR.put(this, :head, 0)
            (jloop_n80193 = fn jloop_n80193, l_i ->
              if (l_i < l_size) do
                l_initial = Pose.jnew()
                JR.call(l_initial, :jm_read, [JR.get(this, :owner)])
                JR.call(JR.get(this, :history), :jm_add, [l_initial])
                jloop_n80193.(jloop_n80193, JR.int32(l_i + 1))
              end
            end
            jloop_n80193.(jloop_n80193, 0))
        end
        JR.call(JR.call(JR.get(this, :history), :jm_get, [JR.get(this, :head)]), :jm_read, [JR.get(this, :owner)])
        __MODULE__.jm_trim(this, p_count)
        l_lastOpacity = max(p_end, JR.fdiv(((p_start - p_end)), ((JR.int32(p_count + 1)) * 1.0)))
        l_lastScale = max(p_targetScale, JR.fdiv(1.0, ((JR.int32(p_count + 1)) * 1.0)))
        (jloop_n80664 = fn jloop_n80664, l_i ->
          if (l_i < p_count) do
            l_pose = JR.call(JR.get(this, :history), :jm_get, [rem((JR.int32(JR.int32(JR.get(this, :head) + l_size) - JR.int32((JR.int32(l_i + 1)) * p_gap))), l_size)])
            if ((JR.call(JR.get(this, :clones), :jm_size, []) == l_i) || JR.call(JR.call(JR.get(this, :clones), :jm_get, [l_i]), :jm_isDestroyed, [])) do
                l_next = JR.call(p_factory, :jm_create, [p_state, JR.get(l_pose, :x), JR.get(l_pose, :y), JR.get(l_source, :gdLayerName)])
                if (JR.call(JR.get(this, :clones), :jm_size, []) == l_i) do
                    JR.call(JR.get(this, :clones), :jm_add, [l_next])
                else
                    JR.call(JR.get(JR.get(this, :owner), :linkedGDGameLayerList), :jm_remove, [JR.call(JR.get(this, :clones), :jm_set, [l_i, l_next])])
                end
                JR.call(JR.get(JR.get(this, :owner), :linkedGDGameLayerList), :jm_add, [l_next])
                JR.call(JR.get(l_next, :linkedGDGameLayerList), :jm_add, [JR.get(this, :owner)])
                JR.put(JR.get(l_next, :gdObject), :zOrder, JR.int32(JR.get(l_source, :zOrder) - 1))
                JR.call(l_next, :jm_moveDXYZ, [0, 0, (JR.get(JR.get(l_next, :gdObject), :zOrder) - JR.call(l_next, :jm_getZP, []))])
                JR.call(p_state, :jm_updateDepth, [l_next])
            end
            l_clone = JR.call(JR.get(this, :clones), :jm_get, [l_i])
            l_anyType = JR.get(l_clone, :gdObject)
            l_ratio = JR.fdiv((((l_i * 1.0) + 1.0)), (p_count * 1.0))
            JR.call(l_clone, :jm_setPosition, [JR.get(l_pose, :x), JR.get(l_pose, :y), JR.get(l_anyType, :zOrder)])
            JR.put(l_anyType, :opacity, JR.f32((((JR.get(l_source, :opacity) * 1.0) * (((p_start * ((1.0 - l_ratio))) + (l_lastOpacity * l_ratio)))))))
            JR.put(l_anyType, :scaleX, GDShadowClones.jm_scale(JR.get(l_pose, :scaleX), l_lastScale, l_ratio, p_scaleX, p_horizontal))
            JR.put(l_anyType, :scaleY, GDShadowClones.jm_scale(JR.get(l_pose, :scaleY), l_lastScale, l_ratio, p_scaleY, p_vertical))
            if p_angle do
                JR.call(l_anyType, :jm_setAngle, [JR.get(l_pose, :angle), l_clone])
            end
            if (p_animation && JR.call(l_anyType, :jm_setAnimationByIndex, [JR.get(l_pose, :animation)])) do
                JR.call(l_clone, :jm_resetAnimation, [])
            end
            if p_frame do
                JR.call(l_clone, :jm_pauseAnimation, [])
                JR.call(l_clone, :jm_changeFrame, [JR.get(l_pose, :frame)])
            end
            JR.call(l_clone, :jm_updateGDObject, [0])
            jloop_n80664.(jloop_n80664, JR.int32(l_i + 1))
          end
        end
        jloop_n80664.(jloop_n80664, 0))
        JR.put(this, :head, rem((JR.int32(JR.get(this, :head) + 1)), l_size))
    end)
  end
end


