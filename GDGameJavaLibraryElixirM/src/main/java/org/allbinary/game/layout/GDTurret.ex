# Generated Code Do Not Modify
# package org.allbinary.game.layout

# Per-instance aiming and post-event movement from the Turret behavior. 
defmodule GDTurret do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_degrees, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :minimum, 0.0)
    JR.put(this, :maximum, 0.0)
    JR.put(this, :speedMax, 0.0)
    JR.put(this, :acceleration, 0.0)
    JR.put(this, :deceleration, 0.0)
    JR.put(this, :rotate, false)
    JR.put(this, :origin, 0.0)
    JR.put(this, :angle, 0.0)
    JR.put(this, :speed, 0.0)
    JR.put(this, :clockwise, false)
    JR.put(this, :counterClockwise, false)
    JR.put(this, :moved, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_name, p_minimum, p_maximum, p_speedMax, p_acceleration, p_deceleration, p_rotate) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_minimum) and is_number(p_maximum) and is_number(p_speedMax) and is_number(p_acceleration) and is_number(p_deceleration) and is_boolean(p_rotate) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_minimum, p_maximum, p_speedMax, p_acceleration, p_deceleration, p_rotate)
    this
  end

  def jinit(this, p_name, p_minimum, p_maximum, p_speedMax, p_acceleration, p_deceleration, p_rotate) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_minimum) and is_number(p_maximum) and is_number(p_speedMax) and is_number(p_acceleration) and is_number(p_deceleration) and is_boolean(p_rotate) do
    p_minimum = p_minimum * 1.0
    p_maximum = p_maximum * 1.0
    p_speedMax = p_speedMax * 1.0
    p_acceleration = p_acceleration * 1.0
    p_deceleration = p_deceleration * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.put(this, :minimum, p_minimum)
        JR.put(this, :maximum, p_maximum)
        JR.put(this, :speedMax, p_speedMax)
        JR.put(this, :acceleration, p_acceleration)
        JR.put(this, :deceleration, p_deceleration)
        JR.put(this, :rotate, p_rotate)
        JR.put(this, :angle, __MODULE__.jm_limit(this, (((p_minimum + p_maximum)) / 2.0)))
        JR.put(this, :origin, ((((p_minimum + p_maximum)) / 2.0) - 180.0))
    end)
  end


  def jm_degrees(p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    (p_value - (360.0 * :math.floor((p_value / 360.0))))
  end


  def jm_limit(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :minimum) == JR.get(this, :maximum)) do
            throw({:jreturn, GDTurret.jm_degrees(p_value)})
        end
        if (JR.get(this, :minimum) < JR.get(this, :maximum)) do
            throw({:jreturn, max(JR.get(this, :minimum), min(JR.get(this, :maximum), p_value))})
        end
        throw({:jreturn, p_value})
    end)
  end


  def jm_target(this, p_anyType, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_direction = ((:math.atan2((p_y - (JR.call(p_anyType, :jm_Y, []) * 1.0)), (p_x - (JR.call(p_anyType, :jm_X, []) * 1.0)))) * (180.0 / :math.pi()))
        throw({:jreturn, JR.add(JR.get(this, :origin), GDTurret.jm_degrees((l_direction - JR.get(this, :origin))))})
    end)
  end


  def jm_angle(this) do
    _ = this
    JR.get(this, :angle)
  end


  def jm_moving(this) do
    _ = this
    JR.get(this, :moved)
  end


  def jm_moveClockwise(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :clockwise, true)
    end)
  end


  def jm_moveCounterClockwise(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :counterClockwise, true)
    end)
  end


  def jm_moveToward(this, p_anyType, p_x, p_y, p_margin) when is_number(p_x) and is_number(p_y) and is_number(p_margin) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_margin = p_margin * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_target = __MODULE__.jm_target(this, p_anyType, p_x, p_y)
        if (JR.get(this, :minimum) < JR.get(this, :maximum)) do
            if (JR.get(this, :angle) > (l_target + p_margin)) do
                __MODULE__.jm_moveCounterClockwise(this)
            end
            if (JR.get(this, :angle) < (l_target - p_margin)) do
                __MODULE__.jm_moveClockwise(this)
            end
        else
            if (JR.get(this, :minimum) == JR.get(this, :maximum)) do
            if (GDTurret.jm_degrees(((180.0 + l_target) - JR.get(this, :angle))) < (180.0 - p_margin)) do
                __MODULE__.jm_moveCounterClockwise(this)
            end
            if (GDTurret.jm_degrees(((180.0 + JR.get(this, :angle)) - l_target)) < (180.0 - p_margin)) do
                __MODULE__.jm_moveClockwise(this)
            end
        end
        end
    end)
  end


  def jm_aimToward(this, p_layer, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_aim(this, p_layer, __MODULE__.jm_target(this, JR.get(p_layer, :gdObject), p_x, p_y))
    end)
  end


  def jm_aim(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :angle, __MODULE__.jm_limit(this, p_value))
        if JR.get(this, :rotate) do
            JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16(JR.d2i(JR.get(this, :angle))), p_layer])
        end
    end)
  end


  def jm_step(this, p_layer, p_elapsedMillis) when is_integer(p_elapsedMillis) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_seconds = ((p_elapsedMillis * 1.0) / 1000.0)
        if (JR.get(this, :clockwise) == JR.get(this, :counterClockwise)) do
            if (JR.get(this, :speed) > 0.0) do
                JR.put(this, :speed, max(0, (JR.get(this, :speed) - (JR.get(this, :deceleration) * l_seconds))))
            else
                if (JR.get(this, :speed) < 0.0) do
                JR.put(this, :speed, min(0, (JR.get(this, :speed) + (JR.get(this, :deceleration) * l_seconds))))
            end
            end
        else
            JR.put(this, :speed, (JR.get(this, :speed) + (((if JR.get(this, :clockwise), do: JR.get(this, :acceleration), else: -JR.get(this, :acceleration))) * l_seconds)))
            JR.put(this, :speed, max(-JR.get(this, :speedMax), min(JR.get(this, :speedMax), JR.get(this, :speed))))
        end
        __MODULE__.jm_aim(this, p_layer, (JR.get(this, :angle) + (JR.get(this, :speed) * l_seconds)))
        JR.put(this, :moved, (JR.get(this, :speed) != 0.0))
        JR.put(this, :clockwise, false)
        JR.put(this, :counterClockwise, false)
    end)
  end
end


