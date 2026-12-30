# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Converts the JointConnector extension's marker sprites into Physics2 constraints. 
defmodule GDJointConnector do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_contains, 2), do: true
  def jstatic_method?(:jm_number, 1), do: true
  def jstatic_method?(:jm_execute, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ID(), do: "JointID"
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)
def jstatic_WELD_FREQUENCY(), do: 30.0
  def jstatic_set_WELD_FREQUENCY(value), do: JR.static_put(__MODULE__, :WELD_FREQUENCY, value)
def jstatic_WELD_DAMPING(), do: 1.0
  def jstatic_set_WELD_DAMPING(value), do: JR.static_put(__MODULE__, :WELD_DAMPING, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :joint, 0)
    JR.put(this, :distance, 0.0)
    JR.put(this, :frequency, 0.0)
    JR.put(this, :damping, 0.0)
    JR.put(this, :breakingForce, 0.0)
    JR.put(this, :motor, false)
    JR.put(this, :speed, 0.0)
    JR.put(this, :torque, 0.0)
    JR.put(this, :limits, false)
    JR.put(this, :lower, 0.0)
    JR.put(this, :upper, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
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


  def jm_configure(this, p_distance, p_frequency, p_damping, p_breakingForce, p_motor, p_speed, p_torque, p_limits, p_lower, p_upper) when is_number(p_distance) and is_number(p_frequency) and is_number(p_damping) and is_number(p_breakingForce) and is_boolean(p_motor) and is_number(p_speed) and is_number(p_torque) and is_boolean(p_limits) and is_number(p_lower) and is_number(p_upper) do
    p_distance = p_distance * 1.0
    p_frequency = p_frequency * 1.0
    p_damping = p_damping * 1.0
    p_breakingForce = p_breakingForce * 1.0
    p_speed = p_speed * 1.0
    p_torque = p_torque * 1.0
    p_lower = p_lower * 1.0
    p_upper = p_upper * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :distance, p_distance)
        JR.put(this, :frequency, p_frequency)
        JR.put(this, :damping, p_damping)
        JR.put(this, :breakingForce, p_breakingForce)
        JR.put(this, :motor, p_motor)
        JR.put(this, :speed, p_speed)
        JR.put(this, :torque, p_torque)
        JR.put(this, :limits, p_limits)
        JR.put(this, :lower, p_lower)
        JR.put(this, :upper, p_upper)
    end)
  end


  def jm_contains(p_area, p_point) do
    JR.method(fn ->
      _ = nil
        l_angle = ((JR.call(p_area, :jm_Angle, [])) * (:math.pi() / 180.0))
        l_cos = :math.cos(l_angle)
        l_sin = :math.sin(l_angle)
        l_dx = (JR.int32(JR.call(p_point, :jm_CenterX, []) - JR.call(p_area, :jm_CenterX, [])) * 1.0)
        l_dy = (JR.int32(JR.call(p_point, :jm_CenterY, []) - JR.call(p_area, :jm_CenterY, [])) * 1.0)
        throw({:jreturn, ((abs(((l_dx * l_cos) + (l_dy * l_sin))) <= ((JR.get(p_area, :width) * 1.0) * 0.5)) && (abs(((l_dy * l_cos) - (l_dx * l_sin))) <= ((JR.get(p_area, :height) * 1.0) * 0.5)))})
    end)
  end


  def jm_number(p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.str(p_value)
  end


  def jm_create(this, p_data, p_operation, p_marker, p_first, p_second, p_commonAnchor) when (is_binary(p_operation) or is_nil(p_operation)) and is_boolean(p_commonAnchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_a = (if p_commonAnchor, do: JR.get(p_marker, :gdObject), else: JR.get(p_first, :gdObject))
        l_b = (if p_commonAnchor, do: JR.get(p_marker, :gdObject), else: JR.get(p_second, :gdObject))
        l_x1 = JR.str(JR.call(l_a, :jm_CenterX, []))
        l_y1 = JR.str(JR.call(l_a, :jm_CenterY, []))
        l_x2 = JR.str(JR.call(l_b, :jm_CenterX, []))
        l_y2 = JR.str(JR.call(l_b, :jm_CenterY, []))
        l_angle = JR.str(JR.int32(JR.call(JR.get(p_second, :gdObject), :jm_Angle, []) - JR.call(JR.get(p_first, :gdObject), :jm_Angle, [])))
        JR.lset(f, :args, nil)
        JR.lset(f, :type, nil)
        jswitch = p_operation
        cond do
            jswitch == "CreateRevoluteJoints" ->
                JR.lset(f, :type, "Physics2::AddRevoluteJointBetweenTwoBodies")
                JR.lset(f, :args, JR.afrom(["", "", l_x1, l_y1, "", l_x2, l_y2, JR.str(JR.get(this, :limits)), l_angle, GDJointConnector.jm_number(JR.get(this, :lower)), GDJointConnector.jm_number(JR.get(this, :upper)), JR.str(JR.get(this, :motor)), GDJointConnector.jm_number(JR.get(this, :speed)), GDJointConnector.jm_number(JR.get(this, :torque)), "no", ""]))
                nil
            jswitch == "CreateWeldJoints" ->
                JR.lset(f, :type, "Physics2::AddWeldJoint")
                JR.lset(f, :args, JR.afrom(["", "", l_x1, l_y1, "", l_x2, l_y2, l_angle, GDJointConnector.jm_number(GDJointConnector.jstatic_WELD_FREQUENCY()), GDJointConnector.jm_number(GDJointConnector.jstatic_WELD_DAMPING()), "no", ""]))
                nil
            jswitch == "CreateDistanceJoints" ->
                JR.lset(f, :type, "Physics2::AddDistanceJoint")
                JR.lset(f, :args, JR.afrom(["", "", l_x1, l_y1, "", l_x2, l_y2, GDJointConnector.jm_number(JR.get(this, :distance)), GDJointConnector.jm_number(JR.get(this, :frequency)), GDJointConnector.jm_number(JR.get(this, :damping)), "no", ""]))
                nil
            jswitch == "CreateRopeJoints" ->
                JR.lset(f, :type, "Physics2::AddRopeJoint")
                JR.lset(f, :args, JR.afrom(["", "", l_x1, l_y1, "", l_x2, l_y2, GDJointConnector.jm_number(JR.get(this, :distance)), "no", ""]))
                nil
            true ->
                throw({:jreturn, 0})
        end
        l_action = GDInstruction.jnew(JR.get(p_data, :scene), JR.get(p_data, :game), JR.anew(0, nil), JR.lget(f, :type), false, JR.lget(f, :args))
        throw({:jreturn, JR.call(JR.call(JR.get(p_data, :state), :jm_physics, []), :jm_connect, [JR.lget(f, :type), p_first, p_second, l_action])})
    end)
  end


  def jm_connect(this, p_data, p_operation, p_marker, p_bodies) when (is_binary(p_operation) or is_nil(p_operation)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :joint) != 0) || JR.call(p_marker, :jm_isDestroyed, [])) do
            throw({:jreturn, nil})
        end
        l_common = ((p_operation == "CreateWeldJoints") || (p_operation == "CreateRevoluteJoints"))
        JR.lset(f, :first, p_marker)
        JR.jforeach(p_bodies, fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
            if (((JR.lget(f, :candidate) == JR.lget(f, :first)) || (JR.lget(f, :candidate) == p_marker)) || JR.call(JR.lget(f, :candidate), :jm_isDestroyed, [])) do
                throw(:jcontinue)
            end
            if !((if l_common, do: GDJointConnector.jm_contains(JR.get(JR.lget(f, :candidate), :gdObject), JR.get(p_marker, :gdObject)), else: GDJointConnector.jm_contains(JR.get(p_marker, :gdObject), JR.get(JR.lget(f, :candidate), :gdObject)))) do
                throw(:jcontinue)
            end
            if (JR.lget(f, :first) == p_marker) do
                JR.lset(f, :first, JR.lget(f, :candidate))
                GDInstruction.jm_link(JR.lget(f, :first), p_marker)
            else
                JR.put(this, :joint, __MODULE__.jm_create(this, p_data, p_operation, p_marker, JR.lget(f, :first), JR.lget(f, :candidate), l_common))
                if (JR.get(this, :joint) != 0) do
                    GDInstruction.jm_link(JR.lget(f, :candidate), p_marker)
                    JR.call(JR.get(p_data, :variables), :jm_set, [JR.get(p_marker, :gdObject), GDJointConnector.jstatic_ID(), JR.get(this, :joint)])
                end
                throw(:jbreak)
            end
        end)
    end)
  end


  def jm_update(this, p_data, p_operation) when (is_binary(p_operation) or is_nil(p_operation)) do
    JR.method(fn ->
      _ = this
      _ = nil
        jswitch = p_operation
        cond do
            jswitch == "SetBreakingForce" ->
                JR.put(this, :breakingForce, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "SetEnableMotor" or jswitch == "SetMotorEnabled" ->
                JR.put(this, :motor, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [2])))
                nil
            jswitch == "SetMotorStrength" ->
                JR.put(this, :torque, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "SetMotorSpeed" ->
                JR.put(this, :speed, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "SetEnableAngleLimits" ->
                JR.put(this, :limits, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [2])))
                nil
            jswitch == "SetClockwiseAngleLimit" ->
                JR.put(this, :upper, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "SetCounterClockwiseAngleLimit" ->
                JR.put(this, :lower, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "SetFrequency" ->
                JR.put(this, :frequency, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "SetDampingRatio" ->
                JR.put(this, :damping, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "SetMaxDistance" ->
                JR.put(this, :distance, JR.call(p_data, :jm_n, [2]))
                nil
            jswitch == "BreakJointIfNeeded" ->
                if ((JR.get(this, :joint) > 0) && (JR.call(JR.call(JR.get(p_data, :state), :jm_physics, []), :jm_reactionForce, [JR.get(this, :joint)]) >= JR.get(this, :breakingForce))) do
                    JR.call(JR.call(JR.get(p_data, :state), :jm_physics, []), :jm_remove, [JR.get(this, :joint)])
                    JR.put(this, :joint, -1)
                end
                nil
            true ->
                throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_execute(p_data, p_type, p_picked, p_index) when (is_binary(p_type) or is_nil(p_type)) and is_integer(p_index) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_operation = JR.substring(p_type, JR.add(JR.call(p_type, :jm_lastIndexOf, ["::"]), 2))
        if String.starts_with?(l_operation, "Create") do
            l_bodies = J.ArrayList.jnew()
            JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [1]), l_bodies])
            JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [3]), JR.get(p_data, :selection)])
            JR.jforeach(JR.get(p_data, :selection), fn jitem -> JR.lset(f, :marker, jitem) end, fn ->
                JR.call(JR.call(JR.get(p_data, :state), :jm_jointConnector, [JR.lget(f, :marker)]), :jm_connect, [p_data, l_operation, JR.lget(f, :marker), l_bodies])
            end)
            throw({:jreturn, true})
        end
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [0]), JR.get(p_data, :selection)])
        if (p_index >= 0) do
            throw({:jreturn, ((p_index < JR.call(JR.get(p_data, :selection), :jm_size, [])) && JR.call(JR.call(JR.get(p_data, :state), :jm_jointConnector, [JR.call(JR.get(p_data, :selection), :jm_get, [p_index])]), :jm_update, [p_data, l_operation]))})
        end
        JR.jforeach(p_picked, fn jitem -> JR.lset(f, :marker, jitem) end, fn ->
            if ((JR.lget(f, :marker) != nil) && JR.call(JR.get(p_data, :selection), :jm_contains, [JR.lget(f, :marker)])) do
                throw({:jreturn, JR.call(JR.call(JR.get(p_data, :state), :jm_jointConnector, [JR.lget(f, :marker)]), :jm_update, [p_data, l_operation])})
            end
        end)
        JR.jforeach(JR.get(p_data, :selection), fn jitem -> JR.lset(f, :marker, jitem) end, fn ->
            if !JR.call(JR.call(JR.get(p_data, :state), :jm_jointConnector, [JR.lget(f, :marker)]), :jm_update, [p_data, l_operation]) do
                throw({:jreturn, false})
            end
        end)
        throw({:jreturn, true})
    end)
  end
end


