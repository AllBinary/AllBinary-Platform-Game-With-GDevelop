# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Top-down controls integrated in seconds, retaining subpixel motion between frames. 
defmodule GDTopDownMotion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_stoppingCell, 5), do: true
  def jstatic_method?(:jm_arrivalVelocity, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_usesGrid), do: GDGameLayer
  def jparam_type(:jm_angle), do: GDGameLayer
  def jparam_type(:jm_usePixelIsometry), do: GDGameLayer
  def jparam_type(:jm_motion), do: GDGameLayer
  def jparam_type(:jm_moving), do: GDGameLayer
  def jparam_type(:jm_useNavigationCollision), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :motions, nil)
    JR.put(this, :bounds, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :motions, WeakHashMap.jnew())
        JR.rput(this, :bounds, J.HashMap.jnew())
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
        JR.call(JR.get(this, :motions), :jm_clear, [])
        JR.call(JR.get(this, :bounds), :jm_clear, [])
    end)
  end


  def jm_grid(this, p_layer, p_cellSize, p_offsetX, p_offsetY) when is_integer(p_cellSize) and is_integer(p_offsetX) and is_integer(p_offsetY) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_motion = __MODULE__.jm_motion(this, p_layer)
        JR.put(l_motion, :cellSize, p_cellSize)
        JR.rput(l_motion, :offsetX, p_offsetX)
        JR.rput(l_motion, :offsetY, p_offsetY)
    end)
  end


  def jm_usesGrid(this, p_layer) do
    _ = this
    (JR.call(JR.get(this, :motions), :jm_containsKey, [p_layer]) && (JR.get(JR.call(JR.get(this, :motions), :jm_get, [p_layer]), :cellSize) > 0))
  end


  def jm_velocity(this, p_layer, p_horizontal) when is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_motion = __MODULE__.jm_motion(this, p_layer)
        throw({:jreturn, (if p_horizontal, do: JR.get(l_motion, :vx), else: JR.get(l_motion, :vy))})
    end)
  end


  def jm_angle(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_motion(this, p_layer), :movementAngle)
  end


  def jm_stoppingCell(p_position, p_speed, p_deceleration, p_cellSize, p_offset) when is_integer(p_position) and is_number(p_speed) and is_number(p_deceleration) and is_integer(p_cellSize) and is_integer(p_offset) do
    p_speed = p_speed * 1.0
    p_deceleration = p_deceleration * 1.0
    JR.method(fn ->
      _ = nil
        l_distance = (if (p_deceleration > 0.0), do: JR.fdiv((p_speed * abs(p_speed)), ((2.0 * p_deceleration))), else: 0)
        l_index = JR.fdiv((((JR.int32(p_position - p_offset) * 1.0) + l_distance)), (p_cellSize * 1.0))
        throw({:jreturn, JR.int32(p_offset + JR.int32(p_cellSize * JR.int32(JR.d2i(((if (p_speed < 0.0), do: :math.floor(l_index), else: :math.ceil(l_index)))))))})
    end)
  end


  def jm_arrivalVelocity(p_distance, p_limit, p_deceleration, p_dt) when is_integer(p_distance) and is_number(p_limit) and is_number(p_deceleration) and is_number(p_dt) do
    p_limit = p_limit * 1.0
    p_deceleration = p_deceleration * 1.0
    p_dt = p_dt * 1.0
    JR.method(fn ->
      _ = nil
        if (p_dt <= 0.0) do
            throw({:jreturn, 0.0})
        end
        l_speed = (if (p_deceleration > 0.0), do: min(p_limit, :math.sqrt(((2.0 * p_deceleration) * JR.jabs(p_distance)))), else: p_limit)
        throw({:jreturn, JR.copy_sign(min(l_speed, JR.fdiv(JR.jabs(p_distance), p_dt)), p_distance)})
    end)
  end


  def jm_animateDirection(this, p_layer, p_prefix, p_directions, p_offset) when (is_binary(p_prefix) or is_nil(p_prefix)) and is_integer(p_directions) and is_number(p_offset) do
    p_offset = p_offset * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_motion(this, p_layer)
        if ((p_directions < 1) || !__MODULE__.jm_moving(this, p_layer)) do
            throw({:jreturn, nil})
        end
        l_degrees = (((:math.atan2(JR.get(l_body, :vy), JR.get(l_body, :vx))) * (180.0 / :math.pi())) - p_offset)
        l_heading = Integer.mod(JR.int32(JR.jround(((l_degrees * (p_directions * 1.0)) / 360.0))), p_directions)
        l_animation = JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, [JR.str(p_prefix) <> JR.str(l_heading)])
        if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [l_animation]) do
            JR.call(p_layer, :jm_resetAnimation, [])
        end
    end)
  end


  def jm_active(this, p_layer, p_state, p_behavior) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_state, :jm_enabled, [p_layer, p_behavior]) do
            throw({:jreturn, true})
        end
        l_body = __MODULE__.jm_motion(this, p_layer)
        JR.rput(l_body, :controls, 0)
        JR.put(l_body, :vx, 0.0)
        JR.put(l_body, :vy, 0.0)
        JR.put(l_body, :remainderX, 0.0)
        JR.put(l_body, :remainderY, 0.0)
        JR.put(l_body, :brakingX, false)
        JR.put(l_body, :brakingY, false)
        JR.call(JR.get(l_body, :barriers), :jm_clear, [])
        throw({:jreturn, false})
    end)
  end


  def jm_usePixelIsometry(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_motion(this, p_layer), :pixelIsometric, true)
    end)
  end


  def jm_needsBounds(this) do
    _ = this
    JR.call(JR.get(this, :bounds), :jm_isEmpty, [])
  end


  def jm_registerBounds(this, p_name, p_animation, p_originX, p_originY, p_polygons) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_animation) and is_number(p_originX) and is_number(p_originY) do
    p_originX = p_originX * 1.0
    p_originY = p_originY * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_rectangles = J.ArrayList.jnew()
        JR.jforeach(p_polygons, fn jitem -> JR.lset(f, :points, jitem) end, fn ->
            if (JR.alength(JR.lget(f, :points)) < 6) do
                throw(:jcontinue)
            end
            JR.lset(f, :left, JR.aget(JR.lget(f, :points), 0))
            JR.lset(f, :right, JR.lget(f, :left))
            JR.lset(f, :top, JR.aget(JR.lget(f, :points), 1))
            JR.lset(f, :bottom, JR.lget(f, :top))
            JR.lset(f, :i, 2)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.lget(f, :points))) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
                JR.lset(f, :left, min(JR.lget(f, :left), JR.aget(JR.lget(f, :points), JR.lget(f, :i))))
                JR.lset(f, :right, max(JR.lget(f, :right), JR.aget(JR.lget(f, :points), JR.lget(f, :i))))
                JR.lset(f, :top, min(JR.lget(f, :top), JR.aget(JR.lget(f, :points), JR.int32(JR.lget(f, :i) + 1))))
                JR.lset(f, :bottom, max(JR.lget(f, :bottom), JR.aget(JR.lget(f, :points), JR.int32(JR.lget(f, :i) + 1))))
            end)
            if ((JR.lget(f, :right) > JR.lget(f, :left)) && (JR.lget(f, :bottom) > JR.lget(f, :top))) do
                JR.call(l_rectangles, :jm_add, [JR.afrom([JR.int32(JR.d2i(:math.floor((JR.lget(f, :left) - p_originX)))), JR.int32(JR.d2i(:math.floor((JR.lget(f, :top) - p_originY)))), JR.int32(JR.d2i(:math.ceil((JR.lget(f, :right) - p_originX)))), JR.int32(JR.d2i(:math.ceil((JR.lget(f, :bottom) - p_originY))))])])
            end
        end)
        JR.call(JR.get(this, :bounds), :jm_put, [JR.str(p_name) <> "/" <> JR.str(p_animation), JR.call(l_rectangles, :jm_toArray, [JR.anew(0, nil)])])
    end)
  end


  def jm_motion(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :motions), :jm_put, [p_layer, GDTopDownMotion_Motion.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :motions), :jm_get, [p_layer])})
    end)
  end


  def jm_movingAround(this, p_layer, p_center, p_tolerance) when is_number(p_center) and is_number(p_tolerance) do
    p_center = p_center * 1.0
    p_tolerance = p_tolerance * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_moving(this, p_layer) do
            throw({:jreturn, false})
        end
        l_body = __MODULE__.jm_motion(this, p_layer)
        l_delta = (((:math.atan2(JR.get(l_body, :vy), JR.get(l_body, :vx))) * (180.0 / :math.pi())) - p_center)
        throw({:jreturn, (JR.jabs(JR.ieee_remainder(l_delta, 360.0)) <= p_tolerance)})
    end)
  end


  def jm_moving(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = JR.call(JR.get(this, :motions), :jm_get, [p_layer])
        throw({:jreturn, ((l_body != nil) && (((JR.get(l_body, :vx) != 0.0) || (JR.get(l_body, :vy) != 0.0))))})
    end)
  end


  def jm_remappedControls(this, p_layer, p_state, p_behavior, p_up, p_left, p_down, p_right) when (is_binary(p_behavior) or is_nil(p_behavior)) and (is_binary(p_up) or is_nil(p_up)) and (is_binary(p_left) or is_nil(p_left)) and (is_binary(p_down) or is_nil(p_down)) and (is_binary(p_right) or is_nil(p_right)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(p_state, :jm_enabled, [p_layer, p_behavior]) do
            throw({:jreturn, nil})
        end
        if (!(p_up == "") && JR.call(p_state, :jm_held, [p_up])) do
            __MODULE__.jm_control(this, p_layer, "Up")
        end
        if (!(p_left == "") && JR.call(p_state, :jm_held, [p_left])) do
            __MODULE__.jm_control(this, p_layer, "Left")
        end
        if (!(p_down == "") && JR.call(p_state, :jm_held, [p_down])) do
            __MODULE__.jm_control(this, p_layer, "Down")
        end
        if (!(p_right == "") && JR.call(p_state, :jm_held, [p_right])) do
            __MODULE__.jm_control(this, p_layer, "Right")
        end
    end)
  end


  def jm_control(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_motion(this, p_layer)
        if JR.call("Left", :jm_equalsIgnoreCase, [p_name]) do
            JR.rput(l_body, :controls, JR.like(JR.get(l_body, :controls), JR.bit_or(JR.get(l_body, :controls), 1)))
        end
        if JR.call("Right", :jm_equalsIgnoreCase, [p_name]) do
            JR.rput(l_body, :controls, JR.like(JR.get(l_body, :controls), JR.bit_or(JR.get(l_body, :controls), 2)))
        end
        if JR.call("Up", :jm_equalsIgnoreCase, [p_name]) do
            JR.rput(l_body, :controls, JR.like(JR.get(l_body, :controls), JR.bit_or(JR.get(l_body, :controls), 4)))
        end
        if JR.call("Down", :jm_equalsIgnoreCase, [p_name]) do
            JR.rput(l_body, :controls, JR.like(JR.get(l_body, :controls), JR.bit_or(JR.get(l_body, :controls), 8)))
        end
    end)
  end


  def jm_useNavigationCollision(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_motion(this, p_layer), :navigationCollision, true)
    end)
  end


  def jm_separate(this, p_layer, p_obstacle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_motion(this, p_layer)
        if !JR.call(JR.get(l_body, :barriers), :jm_contains, [p_obstacle]) do
            JR.call(JR.get(l_body, :barriers), :jm_add, [p_obstacle])
        end
        __MODULE__.jm_pushOut(this, p_layer, p_obstacle, l_body)
    end)
  end


  def jm_pushOut(this, p_layer, p_obstacle, p_body) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_surfaces = JR.get(p_obstacle, :tileSurfaces)
        if (l_surfaces != GDGameLayer.jstatic_NO_TILE_SURFACES()) do
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(l_surfaces)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 4)) end, fn ->
                __MODULE__.jm_separateRectangle(this, p_layer, p_body, JR.add(JR.call(p_obstacle, :jm_getXP, []), JR.aget(l_surfaces, JR.lget(f, :i))), JR.add(JR.call(p_obstacle, :jm_getYP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 1))), JR.add(JR.call(p_obstacle, :jm_getXP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 2))), JR.add(JR.call(p_obstacle, :jm_getYP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 3))))
            end)
            throw({:jreturn, nil})
        end
        l_key = JR.str(JR.get(JR.get(p_obstacle, :gdObject), :name)) <> "/" <> JR.str(JR.get(JR.get(p_obstacle, :gdObject), :animation))
        if JR.call(JR.get(this, :bounds), :jm_containsKey, [l_key]) do
            JR.jforeach(JR.call(JR.get(this, :bounds), :jm_get, [l_key]), fn jitem -> JR.lset(f, :rectangle, jitem) end, fn ->
                __MODULE__.jm_separateRectangle(this, p_layer, p_body, JR.add(JR.call(p_obstacle, :jm_getXP, []), JR.aget(JR.lget(f, :rectangle), 0)), JR.add(JR.call(p_obstacle, :jm_getYP, []), JR.aget(JR.lget(f, :rectangle), 1)), JR.add(JR.call(p_obstacle, :jm_getXP, []), JR.aget(JR.lget(f, :rectangle), 2)), JR.add(JR.call(p_obstacle, :jm_getYP, []), JR.aget(JR.lget(f, :rectangle), 3)))
            end)
        else
            __MODULE__.jm_separateRectangle(this, p_layer, p_body, JR.call(p_obstacle, :jm_getXP, []), JR.call(p_obstacle, :jm_getYP, []), JR.add(JR.call(p_obstacle, :jm_getXP, []), JR.get(JR.get(p_obstacle, :gdObject), :width)), JR.add(JR.call(p_obstacle, :jm_getYP, []), JR.get(JR.get(p_obstacle, :gdObject), :height)))
        end
    end)
  end


  def jm_separateRectangle(this, p_layer, p_body, p_minX, p_minY, p_maxX, p_maxY) when is_integer(p_minX) and is_integer(p_minY) and is_integer(p_maxX) and is_integer(p_maxY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_x = JR.call(p_layer, :jm_getXP, [])
        l_y = JR.call(p_layer, :jm_getYP, [])
        l_key = JR.str(JR.get(JR.get(p_layer, :gdObject), :name)) <> "/" <> JR.str(JR.get(JR.get(p_layer, :gdObject), :animation))
        l_shapes = JR.call(JR.get(this, :bounds), :jm_get, [l_key])
        if (l_shapes != nil) do
            JR.jforeach(l_shapes, fn jitem -> JR.lset(f, :shape, jitem) end, fn ->
                __MODULE__.jm_resolveOverlap(this, p_layer, p_body, (JR.add(JR.call(p_layer, :jm_getXP, []), JR.aget(JR.lget(f, :shape), 2)) - p_minX), ((p_maxX - JR.call(p_layer, :jm_getXP, [])) - JR.aget(JR.lget(f, :shape), 0)), (JR.add(JR.call(p_layer, :jm_getYP, []), JR.aget(JR.lget(f, :shape), 3)) - p_minY), ((p_maxY - JR.call(p_layer, :jm_getYP, [])) - JR.aget(JR.lget(f, :shape), 1)))
            end)
        else
            __MODULE__.jm_resolveOverlap(this, p_layer, p_body, (JR.add(l_x, JR.get(JR.get(p_layer, :gdObject), :width)) - p_minX), JR.int32(p_maxX - l_x), (JR.add(l_y, JR.get(JR.get(p_layer, :gdObject), :height)) - p_minY), JR.int32(p_maxY - l_y))
        end
    end)
  end


  def jm_resolveOverlap(this, p_layer, p_body, p_left, p_right, p_top, p_bottom) when is_integer(p_left) and is_integer(p_right) and is_integer(p_top) and is_integer(p_bottom) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.call(p_layer, :jm_getXP, [])
        l_y = JR.call(p_layer, :jm_getYP, [])
        if ((((p_left <= 0) || (p_right <= 0)) || (p_top <= 0)) || (p_bottom <= 0)) do
            throw({:jreturn, nil})
        end
        if (min(p_left, p_right) < min(p_top, p_bottom)) do
            JR.call(p_layer, :jm_setPosition, [JR.int32(l_x + ((if (p_left < p_right), do: JR.int32(-p_left), else: p_right))), l_y, JR.call(p_layer, :jm_getZP, [])])
            JR.put(p_body, :vx, 0.0)
            JR.put(p_body, :remainderX, 0.0)
        else
            JR.call(p_layer, :jm_setPosition, [l_x, JR.int32(l_y + ((if (p_top < p_bottom), do: JR.int32(-p_top), else: p_bottom))), JR.call(p_layer, :jm_getZP, [])])
            JR.put(p_body, :vy, 0.0)
            JR.put(p_body, :remainderY, 0.0)
        end
        JR.call(p_layer, :jm_updateGDObject, [0])
    end)
  end


  def jm_ignoreDefaultControls(this, p_layer, p_ignore) when is_boolean(p_ignore) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_motion(this, p_layer), :defaultControls, (if p_ignore, do: 0, else: 1))
    end)
  end


  def jm_setting(this, p_layer, p_speed, p_initial) when is_boolean(p_speed) and is_number(p_initial) do
    p_initial = p_initial * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_motion = __MODULE__.jm_motion(this, p_layer)
        l_setting = (if p_speed, do: JR.get(l_motion, :speedSetting), else: JR.get(l_motion, :decelerationSetting))
        throw({:jreturn, (if (l_setting < 0.0), do: p_initial, else: l_setting)})
    end)
  end


  def jm_configure(this, p_layer, p_speed, p_value) when is_boolean(p_speed) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if p_speed do
            JR.put(__MODULE__.jm_motion(this, p_layer), :speedSetting, max(0, p_value))
        else
            JR.put(__MODULE__.jm_motion(this, p_layer), :decelerationSetting, max(0, p_value))
        end
    end)
  end


  def jm_step(this, p_layer, p_state, p_elapsed, p_initialControls, p_diagonals, p_defaultSpeed, p_acceleration, p_defaultDeceleration, p_rotate, p_turnRate, p_offset, p_movementOffset) when is_integer(p_elapsed) and is_boolean(p_initialControls) and is_boolean(p_diagonals) and is_number(p_defaultSpeed) and is_number(p_acceleration) and is_number(p_defaultDeceleration) and is_boolean(p_rotate) and is_number(p_turnRate) and is_number(p_offset) and is_number(p_movementOffset) do
    p_defaultSpeed = p_defaultSpeed * 1.0
    p_acceleration = p_acceleration * 1.0
    p_defaultDeceleration = p_defaultDeceleration * 1.0
    p_turnRate = p_turnRate * 1.0
    p_offset = p_offset * 1.0
    p_movementOffset = p_movementOffset * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_body = __MODULE__.jm_motion(this, p_layer)
        l_speed = (if (JR.get(l_body, :speedSetting) < 0.0), do: p_defaultSpeed, else: JR.get(l_body, :speedSetting))
        l_defaults = (if (JR.get(l_body, :defaultControls) < 0), do: p_initialControls, else: (JR.get(l_body, :defaultControls) == 1))
        l_deceleration = (if (JR.get(l_body, :decelerationSetting) < 0.0), do: p_defaultDeceleration, else: JR.get(l_body, :decelerationSetting))
        l_dt = (max(0, p_elapsed) * 0.001)
        l_keys = JR.get(l_body, :controls)
        JR.rput(l_body, :controls, 0)
        l_x = JR.int32(((if (((Bitwise.band(l_keys, 2)) != 0) || (l_defaults && JR.call(p_state, :jm_held, ["Right"]))), do: 1, else: 0)) - ((if (((Bitwise.band(l_keys, 1)) != 0) || (l_defaults && JR.call(p_state, :jm_held, ["Left"]))), do: 1, else: 0)))
        l_y = (if (!p_diagonals && (l_x != 0)), do: 0, else: JR.int32(((if (((Bitwise.band(l_keys, 8)) != 0) || (l_defaults && JR.call(p_state, :jm_held, ["Down"]))), do: 1, else: 0)) - ((if (((Bitwise.band(l_keys, 4)) != 0) || (l_defaults && JR.call(p_state, :jm_held, ["Up"]))), do: 1, else: 0))))
        l_grid = ((JR.get(l_body, :cellSize) > 0) && (p_movementOffset == 0.0))
        l_brakeX = ((l_grid && (l_x == 0)) && (abs(JR.get(l_body, :vx)) > 0.00001))
        l_brakeY = ((l_grid && (l_y == 0)) && (abs(JR.get(l_body, :vy)) > 0.00001))
        if (l_brakeX && !JR.get(l_body, :brakingX)) do
            JR.put(l_body, :targetX, GDTopDownMotion.jm_stoppingCell(JR.call(p_layer, :jm_getXP, []), JR.get(l_body, :vx), l_deceleration, JR.get(l_body, :cellSize), JR.get(l_body, :offsetX)))
        end
        if (l_brakeY && !JR.get(l_body, :brakingY)) do
            JR.put(l_body, :targetY, GDTopDownMotion.jm_stoppingCell(JR.call(p_layer, :jm_getYP, []), JR.get(l_body, :vy), l_deceleration, JR.get(l_body, :cellSize), JR.get(l_body, :offsetY)))
        end
        JR.put(l_body, :brakingX, l_brakeX)
        JR.put(l_body, :brakingY, l_brakeY)
        l_active = ((l_x != 0) || (l_y != 0))
        l_heading = (:math.atan2(l_y, l_x) + ((p_movementOffset) * (:math.pi() / 180.0)))
        l_goalX = (if l_active, do: (l_speed * :math.cos(l_heading)), else: (0 * 1.0))
        l_goalY = (if l_active, do: (l_speed * :math.sin(l_heading)), else: (0 * 1.0))
        l_difference = JR.hypot((l_goalX - JR.get(l_body, :vx)), (l_goalY - JR.get(l_body, :vy)))
        l_limit = (l_dt * ((if l_active, do: p_acceleration, else: l_deceleration)))
        if (l_difference <= l_limit) do
            JR.put(l_body, :vx, l_goalX)
            JR.put(l_body, :vy, l_goalY)
        else
            JR.put(l_body, :vx, (JR.get(l_body, :vx) + JR.fdiv((((l_goalX - JR.get(l_body, :vx))) * l_limit), l_difference)))
            JR.put(l_body, :vy, (JR.get(l_body, :vy) + JR.fdiv((((l_goalY - JR.get(l_body, :vy))) * l_limit), l_difference)))
        end
        if l_brakeX do
            JR.put(l_body, :vx, GDTopDownMotion.jm_arrivalVelocity((JR.get(l_body, :targetX) - JR.call(p_layer, :jm_getXP, [])), l_speed, l_deceleration, l_dt))
            if !p_diagonals do
                JR.put(l_body, :vy, 0.0)
            end
        end
        if l_brakeY do
            JR.put(l_body, :vy, GDTopDownMotion.jm_arrivalVelocity((JR.get(l_body, :targetY) - JR.call(p_layer, :jm_getYP, [])), l_speed, l_deceleration, l_dt))
            if !p_diagonals do
                JR.put(l_body, :vx, 0.0)
            end
        end
        if !__MODULE__.jm_moving(this, p_layer) do
            JR.call(JR.get(l_body, :barriers), :jm_clear, [])
            throw({:jreturn, nil})
        end
        JR.put(l_body, :movementAngle, ((:math.atan2(JR.get(l_body, :vy), JR.get(l_body, :vx))) * (180.0 / :math.pi())))
        if JR.get(l_body, :pixelIsometric) do
            l_projected = (:math.sqrt(0.5) * l_dt)
            JR.put(l_body, :remainderX, (JR.get(l_body, :remainderX) + (((JR.get(l_body, :vx) - JR.get(l_body, :vy))) * l_projected)))
            JR.put(l_body, :remainderY, (JR.get(l_body, :remainderY) + ((((JR.get(l_body, :vx) + JR.get(l_body, :vy))) * l_projected) * 0.5)))
        else
            JR.put(l_body, :remainderX, (JR.get(l_body, :remainderX) + (JR.get(l_body, :vx) * l_dt)))
            JR.put(l_body, :remainderY, (JR.get(l_body, :remainderY) + (JR.get(l_body, :vy) * l_dt)))
        end
        l_dx = JR.int32(JR.d2i(JR.get(l_body, :remainderX)))
        l_dy = JR.int32(JR.d2i(JR.get(l_body, :remainderY)))
        JR.put(l_body, :remainderX, (JR.get(l_body, :remainderX) - (l_dx * 1.0)))
        JR.put(l_body, :remainderY, (JR.get(l_body, :remainderY) - (l_dy * 1.0)))
        if p_rotate do
            l_diff = JR.ieee_remainder(((((:math.atan2(JR.get(l_body, :vy), JR.get(l_body, :vx))) * (180.0 / :math.pi())) + p_offset) - (JR.call(JR.get(p_layer, :gdObject), :jm_Angle, []) * 1.0)), 360)
            JR.put(l_body, :remainderAngle, (JR.get(l_body, :remainderAngle) + max((-p_turnRate * l_dt), min(l_diff, (p_turnRate * l_dt)))))
            l_change = JR.int32(JR.d2i(JR.get(l_body, :remainderAngle)))
            JR.put(l_body, :remainderAngle, (JR.get(l_body, :remainderAngle) - (l_change * 1.0)))
            if (l_change != 0) do
                JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16((JR.int32(JR.int32(JR.call(JR.get(p_layer, :gdObject), :jm_Angle, [])) + l_change))), p_layer])
            end
        end
        if (l_brakeX && (JR.add(JR.call(p_layer, :jm_getXP, []), l_dx) == JR.get(l_body, :targetX))) do
            JR.put(l_body, :vx, 0.0)
            JR.put(l_body, :remainderX, 0.0)
        end
        if (l_brakeY && (JR.add(JR.call(p_layer, :jm_getYP, []), l_dy) == JR.get(l_body, :targetY))) do
            JR.put(l_body, :vy, 0.0)
            JR.put(l_body, :remainderY, 0.0)
        end
        JR.lset(f, :nextX, JR.add(JR.call(p_layer, :jm_getXP, []), l_dx))
        JR.lset(f, :nextY, JR.add(JR.call(p_layer, :jm_getYP, []), l_dy))
        if (JR.get(l_body, :navigationCollision) && !JR.call(JR.get(p_state, :navigation), :jm_traversable, [JR.lget(f, :nextX), JR.lget(f, :nextY)])) do
            if JR.call(JR.get(p_state, :navigation), :jm_traversable, [JR.lget(f, :nextX), JR.call(p_layer, :jm_getYP, [])]) do
                JR.lset(f, :nextY, JR.call(p_layer, :jm_getYP, []))
            else
                if JR.call(JR.get(p_state, :navigation), :jm_traversable, [JR.call(p_layer, :jm_getXP, []), JR.lget(f, :nextY)]) do
                JR.lset(f, :nextX, JR.call(p_layer, :jm_getXP, []))
            else
                JR.lset(f, :nextX, JR.call(p_layer, :jm_getXP, []))
                JR.lset(f, :nextY, JR.call(p_layer, :jm_getYP, []))
            end
            end
        end
        JR.put(l_body, :navigationCollision, false)
        JR.call(p_layer, :jm_setPosition, [JR.lget(f, :nextX), JR.lget(f, :nextY), JR.call(p_layer, :jm_getZP, [])])
        JR.call(p_layer, :jm_updateGDObject, [p_elapsed])
        JR.jforeach(JR.get(l_body, :barriers), fn jitem -> JR.lset(f, :barrier, jitem) end, fn ->
            if !JR.call(JR.lget(f, :barrier), :jm_isDestroyed, []) do
                __MODULE__.jm_pushOut(this, p_layer, JR.lget(f, :barrier), l_body)
            end
        end)
        JR.call(JR.get(l_body, :barriers), :jm_clear, [])
    end)
  end
end


