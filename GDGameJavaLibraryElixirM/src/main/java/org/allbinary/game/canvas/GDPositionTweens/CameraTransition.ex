# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPositionTweens

defmodule CameraTransition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :state, nil)
    JR.put(this, :name, nil)
    JR.put(this, :layer, nil)
    JR.put(this, :easing, nil)
    JR.put(this, :fromX, 0)
    JR.put(this, :fromY, 0)
    JR.put(this, :toX, 0.0)
    JR.put(this, :toY, 0.0)
    JR.put(this, :start, 0)
    JR.put(this, :duration, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_state, p_name, p_layer, p_x, p_y, p_easing, p_duration) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_layer) or is_nil(p_layer)) and is_number(p_x) and is_number(p_y) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_duration) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_state, p_name, p_layer, p_x, p_y, p_easing, p_duration)
    this
  end

  def jinit(this, p_state, p_name, p_layer, p_x, p_y, p_easing, p_duration) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_layer) or is_nil(p_layer)) and is_number(p_x) and is_number(p_y) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_duration) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :state, p_state)
        JR.rput(this, :name, p_name)
        JR.rput(this, :layer, p_layer)
        JR.rput(this, :easing, p_easing)
        JR.put(this, :fromX, JR.call(p_state, :jm_cameraLeft, [p_layer]))
        JR.put(this, :fromY, JR.call(p_state, :jm_cameraTop, [p_layer]))
        JR.put(this, :toX, p_x)
        JR.put(this, :toY, p_y)
        JR.put(this, :start, JR.call(p_state, :jm_sceneTime, []))
        JR.put(this, :duration, p_duration)
    end)
  end


  def jm_update(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_t = (if (JR.get(this, :duration) <= 0), do: 1, else: max(0, min(1, JR.fdiv(((JR.int64(p_now - JR.get(this, :start))) * 1.0), (JR.get(this, :duration) * 1.0)))))
        l_progress = (if (l_t >= 1.0), do: (1 * 1.0), else: GDPositionTweens.jm_eased(l_t, JR.get(this, :easing)))
        JR.call(JR.get(this, :state), :jm_centerWorldView, [JR.get(this, :layer), JR.int32(JR.jround(((JR.get(this, :fromX) * 1.0) + (((JR.get(this, :toX) - (JR.get(this, :fromX) * 1.0))) * l_progress)))), JR.int32(JR.jround(((JR.get(this, :fromY) * 1.0) + (((JR.get(this, :toY) - (JR.get(this, :fromY) * 1.0))) * l_progress))))])
        throw({:jreturn, (l_t >= 1.0)})
    end)
  end
end


