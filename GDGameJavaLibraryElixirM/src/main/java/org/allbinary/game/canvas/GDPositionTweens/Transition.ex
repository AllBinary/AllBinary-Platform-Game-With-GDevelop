# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPositionTweens

defmodule Transition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layer, nil)
    JR.put(this, :owner, nil)
    JR.put(this, :name, nil)
    JR.put(this, :horizontal, false)
    JR.put(this, :distance, 0.0)
    JR.put(this, :angular, false)
    JR.put(this, :resizing, false)
    JR.put(this, :scaling, false)
    JR.put(this, :initialScaleX, 0.0)
    JR.put(this, :initialScaleY, 0.0)
    JR.put(this, :initialSize, 0)
    JR.put(this, :alpha, false)
    JR.put(this, :initialOpacity, 0.0)
    JR.put(this, :initialAngle, 0)
    JR.put(this, :easing, nil)
    JR.put(this, :start, 0)
    JR.put(this, :duration, 0)
    JR.put(this, :destroy, false)
    JR.put(this, :advanced, 0)
    JR.put(this, :otherDistance, 0.0)
    JR.put(this, :otherAdvanced, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_layer, p_name, p_horizontal, p_target, p_easing, p_start, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_horizontal) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) and is_boolean(p_destroy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_name, p_horizontal, p_target, p_easing, p_start, p_duration, p_destroy)
    this
  end

  def jinit(this, p_layer, p_name, p_horizontal, p_target, p_easing, p_start, p_duration, p_destroy) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_horizontal) and is_number(p_target) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_start) and is_integer(p_duration) and is_boolean(p_destroy) do
    p_target = p_target * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layer, p_layer)
        JR.rput(this, :owner, JR.get(p_layer, :gdObject))
        JR.rput(this, :name, p_name)
        JR.put(this, :horizontal, p_horizontal)
        JR.put(this, :distance, (p_target - ((if p_horizontal, do: JR.call(p_layer, :jm_getXP, []), else: JR.call(p_layer, :jm_getYP, [])))))
        JR.rput(this, :easing, p_easing)
        JR.put(this, :start, p_start)
        JR.put(this, :duration, p_duration)
        JR.put(this, :destroy, p_destroy)
    end)
  end


  def jm_progress(this, p_now) when is_integer(p_now) do
    _ = this
    (if (JR.get(this, :duration) <= 0), do: 1.0, else: max(0, min(1, JR.fdiv(((JR.int64(p_now - JR.get(this, :start))) * 1.0), (JR.get(this, :duration) * 1.0)))))
  end


  def jm_update(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(JR.get(this, :layer), :gdObject) != JR.get(this, :owner)) || JR.call(JR.get(this, :layer), :jm_isDestroyed, [])) do
            throw({:jreturn, true})
        end
        l_t = JR.call(this, :jm_progress, [p_now])
        JR.call(this, :jm_apply, [GDPositionTweens.jm_eased(l_t, JR.get(this, :easing))])
        if ((l_t >= 1.0) && JR.get(this, :destroy)) do
            JR.call(JR.get(this, :layer), :jm_setDestroyed, [true])
        end
        throw({:jreturn, (l_t >= 1.0)})
    end)
  end


  def jm_apply(this, p_progress) when is_number(p_progress) do
    p_progress = p_progress * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_amount = JR.int32(JR.jround((JR.get(this, :distance) * p_progress)))
        l_delta = JR.int32(l_amount - JR.get(this, :advanced))
        JR.put(this, :advanced, l_amount)
        l_otherAmount = JR.int32(JR.jround((JR.get(this, :otherDistance) * p_progress)))
        l_otherDelta = JR.int32(l_otherAmount - JR.get(this, :otherAdvanced))
        JR.put(this, :otherAdvanced, l_otherAmount)
        if JR.get(this, :scaling) do
            JR.rput(JR.get(this, :owner), :scaleX, JR.f32((((JR.get(this, :initialScaleX) * 1.0) + (JR.get(this, :distance) * p_progress)))))
            JR.rput(JR.get(this, :owner), :scaleY, JR.f32((((JR.get(this, :initialScaleY) * 1.0) + (JR.get(this, :otherDistance) * p_progress)))))
            JR.call(JR.get(this, :layer), :jm_updateGDObject, [0])
        else
            if JR.get(this, :resizing) do
            l_dimension = max(0, JR.int32(JR.get(this, :initialSize) + l_amount))
            JR.call(JR.get(JR.get(this, :layer), :gdObject), :jm_updateSize, [(if JR.get(this, :horizontal), do: l_dimension, else: JR.get(JR.get(JR.get(this, :layer), :gdObject), :width)), (if JR.get(this, :horizontal), do: JR.get(JR.get(JR.get(this, :layer), :gdObject), :height), else: l_dimension)])
            JR.call(JR.get(this, :layer), :jm_updateSize, [])
        else
            if JR.get(this, :alpha) do
            JR.rput(JR.get(JR.get(this, :layer), :gdObject), :opacity, JR.f32((((JR.get(this, :initialOpacity) * 1.0) + (JR.get(this, :distance) * p_progress)))))
            JR.call(JR.get(this, :layer), :jm_updateGDObject, [0])
        else
            if JR.get(this, :angular) do
            if (l_delta != 0) do
                JR.call(JR.get(JR.get(this, :layer), :gdObject), :jm_setAngle, [JR.int16((JR.int32(JR.get(this, :initialAngle) + l_amount))), JR.get(this, :layer)])
            end
        else
            if ((l_delta != 0) || (l_otherDelta != 0)) do
            JR.call(JR.get(this, :layer), :jm_setPosition, [JR.add(JR.call(JR.get(this, :layer), :jm_getXP, []), ((if JR.get(this, :horizontal), do: l_delta, else: l_otherDelta))), JR.add(JR.call(JR.get(this, :layer), :jm_getYP, []), ((if JR.get(this, :horizontal), do: l_otherDelta, else: l_delta))), JR.call(JR.get(this, :layer), :jm_getZP, [])])
            JR.call(JR.get(this, :layer), :jm_updateGDObject, [0])
        end
        end
        end
        end
        end
    end)
  end
end


