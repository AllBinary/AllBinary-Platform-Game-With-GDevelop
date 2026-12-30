# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Fixed-step ground and air motion on a Tiled polygon profile. 
defmodule GDHedgehogMotion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_approach, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_body), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :bodies, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :bodies, IdentityHashMap.jnew())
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


  def jm_body(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :bodies), :jm_put, [p_layer, GDHedgehogMotion_Body.jnew(p_layer)])
        end
        throw({:jreturn, JR.call(JR.get(this, :bodies), :jm_get, [p_layer])})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :bodies), :jm_clear, [])
    end)
  end


  def jm_control(this, p_layer, p_control) when (is_binary(p_control) or is_nil(p_control)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if ("Left" == p_control) do
            JR.rput(l_body, :left, true)
        else
            if ("Right" == p_control) do
            JR.rput(l_body, :right, true)
        else
            if ("Jump" == p_control) do
            JR.put(l_body, :jump, true)
        end
        end
        end
    end)
  end


  def jm_approach(p_value, p_target, p_change) when is_number(p_value) and is_number(p_target) and is_number(p_change) do
    p_value = p_value * 1.0
    p_target = p_target * 1.0
    p_change = p_change * 1.0
    (if (p_value < p_target), do: min(p_target, (p_value + p_change)), else: max(p_target, (p_value - p_change)))
  end


  def jm_step(this, p_layer, p_state, p_profile, p_milliseconds, p_name, p_controls, p_gravity, p_jump, p_maxSpeed, p_fallLimit, p_acceleration, p_airAcceleration, p_friction, p_braking, p_jumpReducer, p_originToFoot, p_sensor) when is_integer(p_milliseconds) and (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_controls) and is_number(p_gravity) and is_number(p_jump) and is_number(p_maxSpeed) and is_number(p_fallLimit) and is_number(p_acceleration) and is_number(p_airAcceleration) and is_number(p_friction) and is_number(p_braking) and is_number(p_jumpReducer) and is_number(p_originToFoot) and is_number(p_sensor) do
    p_gravity = p_gravity * 1.0
    p_jump = p_jump * 1.0
    p_maxSpeed = p_maxSpeed * 1.0
    p_fallLimit = p_fallLimit * 1.0
    p_acceleration = p_acceleration * 1.0
    p_airAcceleration = p_airAcceleration * 1.0
    p_friction = p_friction * 1.0
    p_braking = p_braking * 1.0
    p_jumpReducer = p_jumpReducer * 1.0
    p_originToFoot = p_originToFoot * 1.0
    p_sensor = p_sensor * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        l_anyType = JR.get(p_layer, :gdObject)
        l_foot = (JR.get(l_anyType, :height) * 1.0)
        if p_controls do
            JR.rput(l_body, :left, JR.like(JR.get(l_body, :left), JR.bit_or(JR.get(l_body, :left), JR.call(p_state, :jm_held, ["Left"]))))
            JR.rput(l_body, :right, JR.like(JR.get(l_body, :right), JR.bit_or(JR.get(l_body, :right), JR.call(p_state, :jm_held, ["Right"]))))
            JR.put(l_body, :jump, JR.bit_or(JR.get(l_body, :jump), JR.call(p_state, :jm_held, ["Space"])))
        end
        if ((JR.jround(JR.get(l_body, :x)) != JR.call(p_layer, :jm_getXP, [])) || (JR.jround(JR.get(l_body, :y)) != JR.call(p_layer, :jm_getYP, []))) do
            JR.rput(l_body, :x, JR.call(p_layer, :jm_getXP, []))
            JR.rput(l_body, :y, JR.call(p_layer, :jm_getYP, []))
            JR.put(l_body, :grounded, false)
        end
        if !JR.get(l_body, :placed) do
            JR.rput(l_body, :y, JR.like(JR.get(l_body, :y), (JR.get(l_body, :y) - (l_foot - p_originToFoot))))
            JR.put(l_body, :placed, true)
        end
        l_direction = JR.int32(((if JR.get(l_body, :right), do: 1, else: 0)) - ((if JR.get(l_body, :left), do: 1, else: 0)))
        if ((!JR.get(l_body, :jump) && JR.get(l_body, :previousJump)) && (JR.get(l_body, :vy) < (-p_jump * p_jumpReducer))) do
            JR.put(l_body, :vy, (-p_jump * p_jumpReducer))
        end
        l_steps = max(1, JR.int32(JR.d2i(:math.ceil((min(100, p_milliseconds) / 8.0)))))
        l_dt = JR.divide((min(100, p_milliseconds) * 0.001), l_steps)
        (jloop_n80789 = fn jloop_n80789, l_i ->
          if (l_i < l_steps) do
            l_bottom = JR.add(JR.get(l_body, :y), l_foot)
            l_rate = (if JR.get(l_body, :grounded), do: ((if (l_direction == 0), do: p_friction, else: ((if ((JR.get(l_body, :vx) * (l_direction * 1.0)) < 0.0), do: p_braking, else: p_acceleration)))), else: p_airAcceleration)
            if ((l_direction != 0) || JR.get(l_body, :grounded)) do
                JR.put(l_body, :vx, GDHedgehogMotion.jm_approach(JR.get(l_body, :vx), ((l_direction * 1.0) * p_maxSpeed), (l_rate * l_dt)))
            end
            if ((JR.get(l_body, :grounded) && JR.get(l_body, :jump)) && !JR.get(l_body, :previousJump)) do
                JR.put(l_body, :vy, -p_jump)
                JR.put(l_body, :grounded, false)
            end
            l_dx = (JR.get(l_body, :vx) * l_dt)
            JR.rput(l_body, :x, JR.like(JR.get(l_body, :x), JR.add(JR.get(l_body, :x), l_dx)))
            JR.put(l_body, :vy, min(p_fallLimit, (JR.get(l_body, :vy) + (p_gravity * l_dt))))
            l_dy = (JR.get(l_body, :vy) * l_dt)
            l_snap = (if JR.get(l_body, :grounded), do: max(3, JR.add(abs(l_dx), 1)), else: 1)
            l_surface = JR.call(p_profile, :jm_support, [JR.add(JR.get(l_body, :x), p_sensor), l_bottom, l_snap, max(l_snap, l_dy)])
            if ((JR.get(l_body, :vy) >= 0.0) && J.Double.jm_isFinite(l_surface)) do
                JR.rput(l_body, :y, (l_surface - l_foot))
                JR.put(l_body, :vy, 0.0)
                JR.put(l_body, :grounded, true)
            else
                JR.put(l_body, :grounded, false)
                JR.rput(l_body, :y, JR.like(JR.get(l_body, :y), JR.add(JR.get(l_body, :y), l_dy)))
            end
            jloop_n80789.(jloop_n80789, JR.int32(l_i + 1))
          end
        end
        jloop_n80789.(jloop_n80789, 0))
        JR.call(l_anyType, :jm_setX, [JR.int32(JR.jround(JR.get(l_body, :x)))])
        JR.call(l_anyType, :jm_setY, [JR.int32(JR.jround(JR.get(l_body, :y)))])
        JR.call(p_layer, :jm_updatePosition, [])
        l_prefix = "__behavior." <> JR.str(p_name) <> "."
        JR.call(JR.get(p_state, :variables), :jm_set, [l_anyType, JR.str(l_prefix) <> "GroundSpeed", JR.get(l_body, :vx)])
        JR.call(JR.get(p_state, :variables), :jm_set, [l_anyType, JR.str(l_prefix) <> "SpeedX", JR.get(l_body, :vx)])
        JR.call(JR.get(p_state, :variables), :jm_set, [l_anyType, JR.str(l_prefix) <> "SpeedY", JR.get(l_body, :vy)])
        JR.call(JR.get(p_state, :variables), :jm_set, [l_anyType, JR.str(l_prefix) <> "IsOnFloor", JR.get(l_body, :grounded)])
        JR.call(JR.get(p_state, :variables), :jm_set, [l_anyType, JR.str(l_prefix) <> "IsJumping", (!JR.get(l_body, :grounded) && (JR.get(l_body, :vy) < 0.0))])
        JR.call(JR.get(p_state, :variables), :jm_set, [l_anyType, JR.str(l_prefix) <> "IsLeftKeyPressed", JR.get(l_body, :left)])
        JR.call(JR.get(p_state, :variables), :jm_set, [l_anyType, JR.str(l_prefix) <> "IsRightKeyPressed", JR.get(l_body, :right)])
        JR.put(l_body, :previousJump, JR.get(l_body, :jump))
        JR.rput(l_body, :left, false)
        JR.rput(l_body, :right, false)
        JR.put(l_body, :jump, false)
    end)
  end
end


