# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Build a constraint from the two independent world-space anchors supplied by Physics2. 
defmodule GDPhysicsJoints do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_enabled, 1), do: true
  def jstatic_method?(:jm_angle, 1), do: true
  def jstatic_method?(:jm_axis, 2), do: true
  def jstatic_method?(:jm_position, 3), do: true
  def jstatic_method?(:jm_create, 5), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_enabled(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = nil
        throw({:jreturn, ((JR.call("yes", :jm_equalsIgnoreCase, [p_value]) || ("1" == p_value)) || (p_value == "true"))})
    end)
  end


  def jm_angle(p_degrees) when is_number(p_degrees) do
    p_degrees = p_degrees * 1.0
    JR.f32(((p_degrees) * (:math.pi() / 180.0)))
  end


  def jm_axis(p_owner, p_degrees) when is_number(p_degrees) do
    p_degrees = p_degrees * 1.0
    JR.method(fn ->
      _ = nil
        l_angle = (((p_degrees) * (:math.pi() / 180.0)) - JR.call(p_owner, :jm_getAngle, []))
        throw({:jreturn, Vec2.jm_of(JR.f32(:math.cos(l_angle)), JR.f32(:math.sin(l_angle)))})
    end)
  end


  def jm_position(p_action, p_index, p_scale) when is_integer(p_index) and is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    Vec2.jm_of(JR.fdiv(JR.f32(JR.call(p_action, :jm_n, [p_index])), p_scale), JR.fdiv(JR.f32(JR.call(p_action, :jm_n, [JR.int32(p_index + 1)])), p_scale))
  end


  def jm_create(p_type, p_a, p_b, p_data, p_scale) when (is_binary(p_type) or is_nil(p_type)) and is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_first = GDPhysicsJoints.jm_position(p_data, 2, p_scale)
        l_second = GDPhysicsJoints.jm_position(p_data, 5, p_scale)
        l_localA = JR.call(p_a, :jm_getLocalPoint, [l_first])
        l_localB = JR.call(p_b, :jm_getLocalPoint, [l_second])
        JR.lset(f, :result, nil)
        if ("Physics2::AddDistanceJoint" == p_type) do
            l_distance = DistanceJointDef.jnew()
            JR.call(l_distance, :jm_initialize, [p_a, p_b, l_first, l_second])
            if (JR.call(p_data, :jm_n, [7]) > 0.0) do
                JR.put(l_distance, :length, JR.int32(JR.d2i(JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [7])), p_scale))))
            end
            JR.rput(l_distance, :frequencyHz, JR.f32(max(0, JR.call(p_data, :jm_n, [8]))))
            JR.rput(l_distance, :dampingRatio, (if (JR.call(JR.call(p_data, :jm_p, [9]), :jm_length, []) == 0), do: (1 * 1.0), else: JR.f32(max(0, JR.call(p_data, :jm_n, [9])))))
            JR.lset(f, :result, l_distance)
        else
            if ("Physics2::AddRevoluteJointBetweenTwoBodies" == p_type) do
            l_pivot = RevoluteJointDef.jnew()
            JR.call(JR.get(l_pivot, :localAnchorA), :jm_set, [l_localA])
            JR.call(JR.get(l_pivot, :localAnchorB), :jm_set, [l_localB])
            JR.rput(l_pivot, :enableLimit, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [7])))
            JR.rput(l_pivot, :referenceAngle, GDPhysicsJoints.jm_angle(JR.call(p_data, :jm_n, [8])))
            JR.rput(l_pivot, :lowerAngle, GDPhysicsJoints.jm_angle(JR.call(p_data, :jm_n, [9])))
            JR.rput(l_pivot, :upperAngle, GDPhysicsJoints.jm_angle(JR.call(p_data, :jm_n, [10])))
            JR.rput(l_pivot, :enableMotor, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [11])))
            JR.rput(l_pivot, :motorSpeed, GDPhysicsJoints.jm_angle(JR.call(p_data, :jm_n, [12])))
            JR.rput(l_pivot, :maxMotorTorque, JR.f32(max(0, JR.call(p_data, :jm_n, [13]))))
            JR.lset(f, :result, l_pivot)
        else
            if ("Physics2::AddPrismaticJoint" == p_type) do
            l_slider = PrismaticJointDef.jnew()
            JR.call(JR.get(l_slider, :localAnchorA), :jm_set, [l_localA])
            JR.call(JR.get(l_slider, :localAnchorB), :jm_set, [l_localB])
            JR.call(JR.get(l_slider, :localAxisA), :jm_set, [GDPhysicsJoints.jm_axis(p_a, JR.call(p_data, :jm_n, [7]))])
            JR.rput(l_slider, :referenceAngle, GDPhysicsJoints.jm_angle(JR.call(p_data, :jm_n, [8])))
            JR.rput(l_slider, :enableLimit, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [9])))
            JR.rput(l_slider, :lowerTranslation, JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [10])), p_scale))
            JR.rput(l_slider, :upperTranslation, JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [11])), p_scale))
            JR.rput(l_slider, :enableMotor, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [12])))
            JR.rput(l_slider, :motorSpeed, JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [13])), p_scale))
            JR.rput(l_slider, :maxMotorForce, JR.f32(max(0, JR.call(p_data, :jm_n, [14]))))
            JR.lset(f, :result, l_slider)
        else
            if ("Physics2::AddPulleyJoint" == p_type) do
            l_pulley = PulleyJointDef.jnew()
            l_ratio = JR.f32(JR.call(p_data, :jm_n, [13]))
            JR.call(l_pulley, :jm_initialize, [p_a, p_b, GDPhysicsJoints.jm_position(p_data, 7, p_scale), GDPhysicsJoints.jm_position(p_data, 9, p_scale), l_first, l_second, (if (l_ratio > 0.0), do: l_ratio, else: (1 * 1.0))])
            if (JR.call(p_data, :jm_n, [11]) > 0.0) do
                JR.rput(l_pulley, :lengthA, JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [11])), p_scale))
            end
            if (JR.call(p_data, :jm_n, [12]) > 0.0) do
                JR.rput(l_pulley, :lengthB, JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [12])), p_scale))
            end
            JR.lset(f, :result, l_pulley)
        else
            if ("Physics2::AddWheelJoint" == p_type) do
            l_wheel = WheelJointDef.jnew()
            JR.call(JR.get(l_wheel, :localAnchorA), :jm_set, [l_localA])
            JR.call(JR.get(l_wheel, :localAnchorB), :jm_set, [l_localB])
            JR.call(JR.get(l_wheel, :localAxisA), :jm_set, [GDPhysicsJoints.jm_axis(p_a, JR.call(p_data, :jm_n, [7]))])
            JR.rput(l_wheel, :frequencyHz, (if (JR.call(p_data, :jm_n, [8]) > 0.0), do: JR.f32(JR.call(p_data, :jm_n, [8])), else: (1 * 1.0)))
            JR.rput(l_wheel, :dampingRatio, JR.f32(max(0, JR.call(p_data, :jm_n, [9]))))
            JR.rput(l_wheel, :enableMotor, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [10])))
            JR.rput(l_wheel, :motorSpeed, GDPhysicsJoints.jm_angle(JR.call(p_data, :jm_n, [11])))
            JR.rput(l_wheel, :maxMotorTorque, JR.f32(max(0, JR.call(p_data, :jm_n, [12]))))
            JR.lset(f, :result, l_wheel)
        else
            if ("Physics2::AddWeldJoint" == p_type) do
            l_weld = WeldJointDef.jnew()
            JR.call(JR.get(l_weld, :localAnchorA), :jm_set, [l_localA])
            JR.call(JR.get(l_weld, :localAnchorB), :jm_set, [l_localB])
            JR.rput(l_weld, :referenceAngle, GDPhysicsJoints.jm_angle(JR.call(p_data, :jm_n, [7])))
            JR.rput(l_weld, :frequencyHz, (if (JR.call(p_data, :jm_n, [8]) > 0.0), do: JR.f32(JR.call(p_data, :jm_n, [8])), else: (1 * 1.0)))
            JR.rput(l_weld, :dampingRatio, JR.f32(max(0, JR.call(p_data, :jm_n, [9]))))
            JR.lset(f, :result, l_weld)
        else
            if ("Physics2::AddRopeJoint" == p_type) do
            l_rope = RopeJointDef.jnew()
            JR.call(JR.get(l_rope, :localAnchorA), :jm_set, [l_localA])
            JR.call(JR.get(l_rope, :localAnchorB), :jm_set, [l_localB])
            JR.rput(l_rope, :maxLength, (if (JR.call(p_data, :jm_n, [7]) > 0.0), do: JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [7])), p_scale), else: (JR.call(JR.call(l_second, :jm_sub, [l_first]), :jm_length, []) * 1.0)))
            JR.lset(f, :result, l_rope)
        else
            if ("Physics2::AddFrictionJoint" == p_type) do
            l_friction = FrictionJointDef.jnew()
            JR.call(JR.get(l_friction, :localAnchorA), :jm_set, [l_localA])
            JR.call(JR.get(l_friction, :localAnchorB), :jm_set, [l_localB])
            JR.rput(l_friction, :maxForce, JR.f32(max(0, JR.call(p_data, :jm_n, [7]))))
            JR.rput(l_friction, :maxTorque, JR.f32(max(0, JR.call(p_data, :jm_n, [8]))))
            JR.lset(f, :result, l_friction)
        else
            throw({:jexception, JR.exception("IllegalArgumentException", p_type)})
        end
        end
        end
        end
        end
        end
        end
        end
        JR.rput(JR.lget(f, :result), :bodyA, p_a)
        JR.rput(JR.lget(f, :result), :bodyB, p_b)
        JR.rput(JR.lget(f, :result), :collideConnected, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [JR.int32(JR.call(p_data, :jm_parameterCount, []) - 2)])))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end
end


