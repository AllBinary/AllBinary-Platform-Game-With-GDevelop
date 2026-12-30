# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# State for the RoomBasedCameraMovement extension in one scene. 
defmodule GDRoomCamera do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_target, 5), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :active, nil)
    JR.put(this, :centerX, 0.0)
    JR.put(this, :centerY, 0.0)
    JR.put(this, :changed, false)
    JR.put(this, :moving, false)
    JR.put(this, :zooming, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :active, J.ArrayList.jnew())
        
        
        
        
        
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


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :active), :jm_clear, [])
        JR.put(this, :changed, false)
        JR.put(this, :moving, false)
        JR.put(this, :zooming, false)
    end)
  end


  def jm_target(p_position, p_start, p_size, p_view, p_margin) when is_number(p_position) and is_integer(p_start) and is_integer(p_size) and is_integer(p_view) and is_number(p_margin) do
    p_position = p_position * 1.0
    p_margin = p_margin * 1.0
    JR.method(fn ->
      _ = nil
        if (((p_size * 1.0) + (2.0 * p_margin)) <= (p_view * 1.0)) do
            throw({:jreturn, ((p_start * 1.0) + ((p_size * 1.0) * 0.5))})
        end
        throw({:jreturn, max((((p_start * 1.0) - p_margin) + ((p_view * 1.0) * 0.5)), min(p_position, (((JR.int32(p_start + p_size) * 1.0) + p_margin) - ((p_view * 1.0) * 0.5))))})
    end)
  end


  def jm_follow(this, p_state, p_rooms, p_trigger, p_camera, p_speed, p_maxZoom, p_minZoom, p_margin, p_width, p_height) when (is_binary(p_camera) or is_nil(p_camera)) and is_number(p_speed) and is_number(p_maxZoom) and is_number(p_minZoom) and is_number(p_margin) and is_integer(p_width) and is_integer(p_height) do
    p_speed = p_speed * 1.0
    p_maxZoom = p_maxZoom * 1.0
    p_minZoom = p_minZoom * 1.0
    p_margin = p_margin * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :changed, false)
        JR.put(this, :moving, false)
        JR.put(this, :zooming, false)
        l_x = JR.call(p_trigger, :jm_CenterX, [])
        l_y = JR.call(p_trigger, :jm_CenterY, [])
        JR.jforeach(p_rooms, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            l_room = JR.get(JR.lget(f, :layer), :gdObject)
            if ((((JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) || (l_x < JR.call(l_room, :jm_X, []))) || (l_x >= JR.int32(JR.call(l_room, :jm_X, []) + JR.get(l_room, :width)))) || (l_y < JR.call(l_room, :jm_Y, []))) || (l_y >= JR.int32(JR.call(l_room, :jm_Y, []) + JR.get(l_room, :height)))) do
                throw(:jcontinue)
            end
            if JR.call(JR.get(this, :active), :jm_isEmpty, []) do
                JR.put(this, :centerX, ((JR.call(p_state, :jm_cameraLeft, [p_camera]) * 1.0) + ((p_width * 1.0) * 0.5)))
                JR.put(this, :centerY, ((JR.call(p_state, :jm_cameraTop, [p_camera]) * 1.0) + ((p_height * 1.0) * 0.5)))
            else
                if (JR.call(JR.get(this, :active), :jm_get, [0]) != JR.lget(f, :layer)) do
                JR.put(this, :changed, true)
            end
            end
            JR.call(JR.get(this, :active), :jm_clear, [])
            JR.call(JR.get(this, :active), :jm_add, [JR.lget(f, :layer)])
            l_goalX = GDRoomCamera.jm_target(l_x, JR.call(l_room, :jm_X, []), JR.get(l_room, :width), p_width, p_margin)
            l_goalY = GDRoomCamera.jm_target(l_y, JR.call(l_room, :jm_Y, []), JR.get(l_room, :height), p_height, p_margin)
            l_fit = min(JR.fdiv((p_width * 1.0), (((JR.get(l_room, :width) * 1.0) + (2.0 * p_margin)))), JR.fdiv((p_height * 1.0), (((JR.get(l_room, :height) * 1.0) + (2.0 * p_margin)))))
            l_goalZoom = max(p_minZoom, min((if (p_maxZoom > 0.0), do: p_maxZoom, else: (1 * 1.0)), l_fit))
            l_ratio = (if (p_speed > 0.0), do: p_speed, else: 0.1)
            l_zoom = JR.call(p_state, :jm_cameraZoom, [p_camera])
            l_nextZoom = (:math.ceil((((l_zoom + (((l_goalZoom - l_zoom)) * l_ratio))) * 1000.0)) / 1000.0)
            l_nextX = (:math.ceil((((JR.get(this, :centerX) + (((l_goalX - JR.get(this, :centerX))) * l_ratio))) * 100.0)) / 100.0)
            l_nextY = (:math.ceil((((JR.get(this, :centerY) + (((l_goalY - JR.get(this, :centerY))) * l_ratio))) * 100.0)) / 100.0)
            JR.put(this, :moving, ((l_nextX != JR.get(this, :centerX)) || (l_nextY != JR.get(this, :centerY))))
            JR.put(this, :zooming, (l_nextZoom != l_zoom))
            JR.put(this, :centerX, l_nextX)
            JR.put(this, :centerY, l_nextY)
            JR.call(p_state, :jm_easeView, [p_camera, (l_nextX - ((p_width * 1.0) * 0.5)), (l_nextY - ((p_height * 1.0) * 0.5)), l_nextZoom, 1])
            throw({:jreturn, nil})
        end)
    end)
  end
end


