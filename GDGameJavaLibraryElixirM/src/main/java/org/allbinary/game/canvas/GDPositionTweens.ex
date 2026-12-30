# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Updates position relative to the layer's current position, including camera scrolling. 
defmodule GDPositionTweens do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_eased, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_complete), do: Transition
  def jparam_type(:jm_schedule), do: Transition
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :active, nil)
    JR.put(this, :sceneTransitions, nil)
    JR.put(this, :cameraTransitions, nil)
    JR.put(this, :completed, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, JObject.jnew())
        JR.rput(this, :active, J.ArrayList.jnew())
        JR.rput(this, :sceneTransitions, J.ArrayList.jnew())
        JR.rput(this, :cameraTransitions, J.ArrayList.jnew())
        JR.rput(this, :completed, WeakHashMap.jnew())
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


  def jm_eased(p_t, p_easing) when is_number(p_t) and (is_binary(p_easing) or is_nil(p_easing)) do
    p_t = p_t * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :progress, 0.0)
        if (("swingFrom" == p_easing) || ("easeInBack" == p_easing)) do
            JR.lset(f, :progress, ((p_t * p_t) * (((2.70158 * p_t) - 1.70158))))
        else
            if (("swingTo" == p_easing) || ("easeOutBack" == p_easing)) do
            l_u = (p_t - 1.0)
            JR.lset(f, :progress, (((l_u * l_u) * (((2.70158 * l_u) + 1.70158))) + 1.0))
        else
            if ("bouncePast" == p_easing) do
            l_center = (if (p_t < (1.0 / 2.75)), do: (0 * 1.0), else: (if (p_t < (2.0 / 2.75)), do: 1.5, else: (if (p_t < (2.5 / 2.75)), do: 2.25, else: 2.625)))
            l_distance = ((2.75 * p_t) - l_center)
            JR.lset(f, :progress, (if (l_center == 0.0), do: (l_distance * l_distance), else: (((if (l_center == 1.5), do: 1.25, else: (if (l_center == 2.25), do: 1.0625, else: 1.015625))) - (l_distance * l_distance))))
        else
            if ("easeOutQuad" == p_easing) do
            JR.lset(f, :progress, (p_t * ((2.0 - p_t))))
        else
            if ("easeInOutQuad" == p_easing) do
            JR.lset(f, :progress, (if (p_t < 0.5), do: ((2.0 * p_t) * p_t), else: (1.0 - ((2.0 * ((1.0 - p_t))) * ((1.0 - p_t))))))
        else
            if ("easeInOutCubic" == p_easing) do
            JR.lset(f, :progress, (if (p_t < 0.5), do: (((4.0 * p_t) * p_t) * p_t), else: (1.0 - (((4.0 * ((1.0 - p_t))) * ((1.0 - p_t))) * ((1.0 - p_t))))))
        else
            if ("easeInOutSine" == p_easing) do
            JR.lset(f, :progress, (((1.0 - :math.cos((p_t * J.Math.jstatic_PI())))) / 2.0))
        else
            if ("easeOutSine" == p_easing) do
            JR.lset(f, :progress, :math.sin(((p_t * J.Math.jstatic_PI()) / 2.0)))
        else
            if ("easeOutExpo" == p_easing) do
            JR.lset(f, :progress, (if (p_t >= 1.0), do: (1 * 1.0), else: (1.0 - :math.pow(2, ((-10 * 1.0) * p_t)))))
        else
            if ("easeOutCubic" == p_easing) do
            l_inverse = (1.0 - p_t)
            JR.lset(f, :progress, (1.0 - ((l_inverse * l_inverse) * l_inverse)))
        else
            if ("easeInCirc" == p_easing) do
            JR.lset(f, :progress, (1.0 - :math.sqrt(max(0, (1.0 - (p_t * p_t))))))
        else
            if ("easeInCubic" == p_easing) do
            JR.lset(f, :progress, ((p_t * p_t) * p_t))
        else
            JR.lset(f, :progress, p_t)
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        throw({:jreturn, JR.lget(f, :progress)})
    end)
  end


  def jm_startCamera(this, p_state, p_name, p_layer, p_x, p_y, p_easing, p_duration) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_layer) or is_nil(p_layer)) and is_number(p_x) and is_number(p_y) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_duration) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            (jloop_n81221 = fn jloop_n81221, l_i ->
              if (l_i >= 0) do
                l_prior = JR.call(JR.get(this, :cameraTransitions), :jm_get, [l_i])
                if (JR.call(JR.get(l_prior, :name), :jm_equals, [p_name]) || JR.call(JR.get(l_prior, :layer), :jm_equals, [p_layer])) do
                    JR.call(JR.get(this, :cameraTransitions), :jm_remove, [l_i])
                end
                jloop_n81221.(jloop_n81221, JR.int32(l_i - 1))
              end
            end
            jloop_n81221.(jloop_n81221, JR.int32(JR.call(JR.get(this, :cameraTransitions), :jm_size, []) - 1)))
            l_camera = CameraTransition.jnew(p_state, p_name, p_layer, p_x, p_y, p_easing, p_duration)
            if !JR.call(l_camera, :jm_update, [JR.get(l_camera, :start)]) do
                JR.call(JR.get(this, :cameraTransitions), :jm_add, [l_camera])
            end
        end)
    end)
  end


  def jm_startSceneVariable(this, p_scene, p_variables, p_name, p_path, p_target, p_easing, p_start, p_duration) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) do
    p_target = p_target * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            (jloop_n81888 = fn jloop_n81888, l_index ->
              if (l_index >= 0) do
                if JR.call(JR.get(JR.call(JR.get(this, :sceneTransitions), :jm_get, [l_index]), :name), :jm_equals, [p_name]) do
                    JR.call(JR.get(this, :sceneTransitions), :jm_remove, [l_index])
                end
                jloop_n81888.(jloop_n81888, JR.int32(l_index - 1))
              end
            end
            jloop_n81888.(jloop_n81888, JR.int32(JR.call(JR.get(this, :sceneTransitions), :jm_size, []) - 1)))
            l_transition = SceneTransition.jnew(p_scene, p_variables, p_name, p_path, p_target, p_easing, p_start, p_duration)
            if !JR.call(l_transition, :jm_update, [p_start]) do
                JR.call(JR.get(this, :sceneTransitions), :jm_add, [l_transition])
            end
        end)
    end)
  end


  def jm_startVariable(this, p_layer, p_name, p_path, p_variables, p_target, p_easing, p_start, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_target = p_target * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_schedule(this, VariableTransition.jnew(p_layer, p_name, p_path, p_variables, p_target, p_easing, p_start, p_duration, p_destroy))
    end)
  end


  def jm_stop(this, p_layer, p_name, p_finish) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_finish) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            (jloop_n82845 = fn jloop_n82845, l_index ->
              if (l_index >= 0) do
                l_item = JR.call(JR.get(this, :active), :jm_get, [l_index])
                if ((JR.get(l_item, :layer) == p_layer) && JR.call(JR.get(l_item, :name), :jm_equals, [p_name])) do
                    JR.call(JR.get(this, :active), :jm_remove, [l_index])
                    if (p_finish && JR.call(l_item, :jm_update, [JR.add(JR.get(l_item, :start), JR.get(l_item, :duration))])) do
                        __MODULE__.jm_complete(this, l_item)
                    end
                end
                jloop_n82845.(jloop_n82845, JR.int32(l_index - 1))
              end
            end
            jloop_n82845.(jloop_n82845, JR.int32(JR.call(JR.get(this, :active), :jm_size, []) - 1)))
        end)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :active), :jm_clear, [])
            JR.call(JR.get(this, :sceneTransitions), :jm_clear, [])
            JR.call(JR.get(this, :cameraTransitions), :jm_clear, [])
            JR.call(JR.get(this, :completed), :jm_clear, [])
        end)
    end)
  end


  def jm_finished(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, (JR.call(JR.get(this, :completed), :jm_containsKey, [JR.get(p_layer, :gdObject)]) && JR.call(JR.call(JR.get(this, :completed), :jm_get, [JR.get(p_layer, :gdObject)]), :jm_contains, [p_name]))})
        end)
    end)
  end


  def jm_complete(this, p_transition) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(JR.get(p_transition, :layer), :gdObject) != JR.get(p_transition, :owner)) || JR.call(JR.get(p_transition, :layer), :jm_isDestroyed, [])) do
            JR.call(JR.get(this, :completed), :jm_remove, [JR.get(p_transition, :owner)])
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(this, :completed), :jm_containsKey, [JR.get(JR.get(p_transition, :layer), :gdObject)]) do
            JR.call(JR.get(this, :completed), :jm_put, [JR.get(JR.get(p_transition, :layer), :gdObject), J.HashSet.jnew()])
        end
        JR.call(JR.call(JR.get(this, :completed), :jm_get, [JR.get(JR.get(p_transition, :layer), :gdObject)]), :jm_add, [JR.get(p_transition, :name)])
    end)
  end


  def jm_progress(this, p_layer, p_name, p_now) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_now) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.jforeach(JR.get(this, :active), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
                if (((JR.get(JR.lget(f, :item), :layer) == p_layer) && (JR.get(JR.lget(f, :item), :owner) == JR.get(p_layer, :gdObject))) && JR.call(JR.get(JR.lget(f, :item), :name), :jm_equals, [p_name])) do
                    throw({:jreturn, JR.call(JR.lget(f, :item), :jm_progress, [p_now])})
                end
            end)
            throw({:jreturn, (if __MODULE__.jm_finished(this, p_layer, p_name), do: 1.0, else: 0.0)})
        end)
    end)
  end


  def jm_playing(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.jforeach(JR.get(this, :active), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
                if (((JR.get(JR.lget(f, :item), :layer) == p_layer) && (JR.get(JR.lget(f, :item), :owner) == JR.get(p_layer, :gdObject))) && JR.call(JR.get(JR.lget(f, :item), :name), :jm_equals, [p_name])) do
                    throw({:jreturn, true})
                end
            end)
            throw({:jreturn, false})
        end)
    end)
  end


  def jm_start(this, p_layer, p_name, p_horizontal, p_target, p_easing, p_now, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_horizontal) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_now) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_target = p_target * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_schedule(this, Transition.jnew(p_layer, p_name, p_horizontal, p_target, p_easing, p_now, p_duration, p_destroy))
    end)
  end


  def jm_startSize(this, p_layer, p_name, p_width, p_target, p_easing, p_now, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_width) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_now) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_target = p_target * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_item = Transition.jnew(p_layer, p_name, p_width, p_target, p_easing, p_now, p_duration, p_destroy)
        JR.put(l_item, :resizing, true)
        JR.put(l_item, :initialSize, (if p_width, do: JR.get(JR.get(p_layer, :gdObject), :width), else: JR.get(JR.get(p_layer, :gdObject), :height)))
        JR.put(l_item, :distance, (p_target - (JR.get(l_item, :initialSize) * 1.0)))
        __MODULE__.jm_schedule(this, l_item)
    end)
  end


  def jm_startOpacity(this, p_layer, p_name, p_target, p_easing, p_now, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_now) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_target = p_target * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_transition = Transition.jnew(p_layer, p_name, true, JR.call(p_layer, :jm_getXP, []), p_easing, p_now, p_duration, p_destroy)
        JR.put(l_transition, :alpha, true)
        JR.put(l_transition, :initialOpacity, JR.get(JR.get(p_layer, :gdObject), :opacity))
        JR.put(l_transition, :distance, (max(0, min(255, p_target)) - JR.get(l_transition, :initialOpacity)))
        __MODULE__.jm_schedule(this, l_transition)
    end)
  end


  def jm_startScale(this, p_layer, p_name, p_x, p_y, p_easing, p_now, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_x) and is_number(p_y) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_now) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_transition = Transition.jnew(p_layer, p_name, true, JR.call(p_layer, :jm_getXP, []), p_easing, p_now, p_duration, p_destroy)
        JR.put(l_transition, :scaling, true)
        JR.put(l_transition, :initialScaleX, JR.get(JR.get(p_layer, :gdObject), :scaleX))
        JR.put(l_transition, :initialScaleY, JR.get(JR.get(p_layer, :gdObject), :scaleY))
        JR.put(l_transition, :distance, (p_x - (JR.get(l_transition, :initialScaleX) * 1.0)))
        JR.put(l_transition, :otherDistance, (p_y - (JR.get(l_transition, :initialScaleY) * 1.0)))
        JR.call(p_layer, :jm_setScalable, [])
        __MODULE__.jm_schedule(this, l_transition)
    end)
  end


  def jm_startAngle(this, p_layer, p_name, p_target, p_easing, p_now, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_now) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_target = p_target * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_transition = Transition.jnew(p_layer, p_name, true, JR.call(p_layer, :jm_getXP, []), p_easing, p_now, p_duration, p_destroy)
        JR.put(l_transition, :angular, true)
        JR.put(l_transition, :initialAngle, JR.int32(JR.call(JR.get(p_layer, :gdObject), :jm_Angle, [])))
        JR.put(l_transition, :distance, (p_target - (JR.get(l_transition, :initialAngle) * 1.0)))
        __MODULE__.jm_schedule(this, l_transition)
    end)
  end


  def jm_startPosition(this, p_layer, p_name, p_x, p_y, p_easing, p_now, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_x) and is_number(p_y) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_now) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_transition = Transition.jnew(p_layer, p_name, true, p_x, p_easing, p_now, p_duration, p_destroy)
        JR.put(l_transition, :otherDistance, (p_y - JR.call(p_layer, :jm_getYP, [])))
        __MODULE__.jm_schedule(this, l_transition)
    end)
  end


  def jm_schedule(this, p_next) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            (jloop_n87563 = fn jloop_n87563, l_index ->
              if (l_index >= 0) do
                l_item = JR.call(JR.get(this, :active), :jm_get, [l_index])
                if ((JR.get(l_item, :layer) == JR.get(p_next, :layer)) && JR.call(JR.get(l_item, :name), :jm_equals, [JR.get(p_next, :name)])) do
                    JR.call(JR.get(this, :active), :jm_remove, [l_index])
                end
                jloop_n87563.(jloop_n87563, JR.int32(l_index - 1))
              end
            end
            jloop_n87563.(jloop_n87563, JR.int32(JR.call(JR.get(this, :active), :jm_size, []) - 1)))
            if JR.call(JR.get(this, :completed), :jm_containsKey, [JR.get(JR.get(p_next, :layer), :gdObject)]) do
                JR.call(JR.call(JR.get(this, :completed), :jm_get, [JR.get(JR.get(p_next, :layer), :gdObject)]), :jm_remove, [JR.get(p_next, :name)])
            end
            if JR.call(p_next, :jm_update, [JR.get(p_next, :start)]) do
                __MODULE__.jm_complete(this, p_next)
            else
                JR.call(JR.get(this, :active), :jm_add, [p_next])
            end
        end)
    end)
  end


  def jm_update(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            (jloop_n88183 = fn jloop_n88183, l_index ->
              if (l_index >= 0) do
                if JR.call(JR.call(JR.get(this, :cameraTransitions), :jm_get, [l_index]), :jm_update, [p_now]) do
                    JR.call(JR.get(this, :cameraTransitions), :jm_remove, [l_index])
                end
                jloop_n88183.(jloop_n88183, JR.int32(l_index - 1))
              end
            end
            jloop_n88183.(jloop_n88183, JR.int32(JR.call(JR.get(this, :cameraTransitions), :jm_size, []) - 1)))
            (jloop_n88371 = fn jloop_n88371, l_index ->
              if (l_index >= 0) do
                if JR.call(JR.call(JR.get(this, :sceneTransitions), :jm_get, [l_index]), :jm_update, [p_now]) do
                    JR.call(JR.get(this, :sceneTransitions), :jm_remove, [l_index])
                end
                jloop_n88371.(jloop_n88371, JR.int32(l_index - 1))
              end
            end
            jloop_n88371.(jloop_n88371, JR.int32(JR.call(JR.get(this, :sceneTransitions), :jm_size, []) - 1)))
            (jloop_n88559 = fn jloop_n88559, l_index ->
              if (l_index >= 0) do
                l_transition = JR.call(JR.get(this, :active), :jm_get, [l_index])
                if JR.call(l_transition, :jm_update, [p_now]) do
                    JR.call(JR.get(this, :active), :jm_remove, [l_index])
                    __MODULE__.jm_complete(this, l_transition)
                end
                jloop_n88559.(jloop_n88559, JR.int32(l_index - 1))
              end
            end
            jloop_n88559.(jloop_n88559, JR.int32(JR.call(JR.get(this, :active), :jm_size, []) - 1)))
        end)
    end)
  end
end


