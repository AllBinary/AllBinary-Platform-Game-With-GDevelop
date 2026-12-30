# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
defmodule GDPhysicsJointSettings do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_axisAngle, 1), do: true
  def jstatic_method?(:jm_id, 2), do: true
  def jstatic_method?(:jm_read, 5), do: true
  def jstatic_method?(:jm_update, 4), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_axisAngle(p_axis) do
    ((:math.atan2(JR.get(p_axis, :y), JR.get(p_axis, :x))) * (180.0 / :math.pi()))
  end


  def jm_id(p_joints, p_joint) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(p_joints, :jm_keySet, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
            if (p_joint == JR.call(p_joints, :jm_get, [JR.lget(f, :key)])) do
                throw({:jreturn, JR.lget(f, :key)})
            end
        end)
        throw({:jreturn, 0})
    end)
  end


  def jm_read(p_joints, p_joint, p_property, p_scale, p_inverseDt) when (is_binary(p_property) or is_nil(p_property)) and is_number(p_scale) and is_number(p_inverseDt) do
    p_scale = JR.f32(p_scale)
    p_inverseDt = JR.f32(p_inverseDt)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        if JR.instance_of(p_joint, DistanceJoint) do
            JR.lset(f, :current, p_joint)
            if ("DistanceJointDampingRatio" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getDampingRatio, [])})
            end
            if ("DistanceJointFrequency" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getFrequency, [])})
            end
            if ("DistanceJointLength" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getLength, []) * p_scale)})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, RevoluteJoint) do
            JR.lset(f, :current, p_joint)
            if ("RevoluteJointReferenceAngle" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getReferenceAngle, [])) * (180.0 / :math.pi()))})
            end
            if ("RevoluteJointAngle" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getJointAngle, [])) * (180.0 / :math.pi()))})
            end
            if ("RevoluteJointSpeed" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getJointSpeed, [])) * (180.0 / :math.pi()))})
            end
            if ("RevoluteJointMinAngle" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getLowerLimit, [])) * (180.0 / :math.pi()))})
            end
            if ("RevoluteJointMaxAngle" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getUpperLimit, [])) * (180.0 / :math.pi()))})
            end
            if ("RevoluteJointMaxMotorTorque" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMaxMotorTorque, [])})
            end
            if ("RevoluteJointMotorTorque" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMotorTorque, [p_inverseDt])})
            end
            if ("RevoluteJointMotorSpeed" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getMotorSpeed, [])) * (180.0 / :math.pi()))})
            end
            if ("RevoluteJointMotorEnabled" == p_property) do
                throw({:jreturn, ((if JR.call(JR.lget(f, :current), :jm_isMotorEnabled, []), do: 1, else: 0) * 1.0)})
            end
            if ("RevoluteJointLimitsEnabled" == p_property) do
                throw({:jreturn, ((if JR.call(JR.lget(f, :current), :jm_isLimitEnabled, []), do: 1, else: 0) * 1.0)})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, PrismaticJoint) do
            JR.lset(f, :current, p_joint)
            if ("PrismaticJointAxisAngle" == p_property) do
                throw({:jreturn, GDPhysicsJointSettings.jm_axisAngle(JR.call(JR.lget(f, :current), :jm_getLocalAxisA, []))})
            end
            if ("PrismaticJointSpeed" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getJointSpeed, []) * p_scale)})
            end
            if ("PrismaticJointTranslation" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getJointTranslation, []) * p_scale)})
            end
            if ("PrismaticJointReferenceAngle" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getReferenceAngle, [])) * (180.0 / :math.pi()))})
            end
            if ("PrismaticJointMinTranslation" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getLowerLimit, []) * p_scale)})
            end
            if ("PrismaticJointMaxTranslation" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getUpperLimit, []) * p_scale)})
            end
            if ("PrismaticJointMotorForce" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMotorForce, [p_inverseDt])})
            end
            if ("PrismaticJointMotorSpeed" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getMotorSpeed, []) * p_scale)})
            end
            if ("PrismaticJointMaxMotorForce" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMaxMotorForce, [])})
            end
            if ("PrismaticJointMotorEnabled" == p_property) do
                throw({:jreturn, ((if JR.call(JR.lget(f, :current), :jm_isMotorEnabled, []), do: 1, else: 0) * 1.0)})
            end
            if ("PrismaticJointLimitsEnabled" == p_property) do
                throw({:jreturn, ((if JR.call(JR.lget(f, :current), :jm_isLimitEnabled, []), do: 1, else: 0) * 1.0)})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, PulleyJoint) do
            JR.lset(f, :current, p_joint)
            if ("PulleyJointFirstLength" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getLengthA, []) * p_scale)})
            end
            if ("PulleyJointSecondLength" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getLengthB, []) * p_scale)})
            end
            if ("PulleyJointFirstGroundAnchorX" == p_property) do
                throw({:jreturn, (JR.get(JR.call(JR.lget(f, :current), :jm_getGroundAnchorA, []), :x) * p_scale)})
            end
            if ("PulleyJointFirstGroundAnchorY" == p_property) do
                throw({:jreturn, (JR.get(JR.call(JR.lget(f, :current), :jm_getGroundAnchorA, []), :y) * p_scale)})
            end
            if ("PulleyJointSecondGroundAnchorX" == p_property) do
                throw({:jreturn, (JR.get(JR.call(JR.lget(f, :current), :jm_getGroundAnchorB, []), :x) * p_scale)})
            end
            if ("PulleyJointSecondGroundAnchorY" == p_property) do
                throw({:jreturn, (JR.get(JR.call(JR.lget(f, :current), :jm_getGroundAnchorB, []), :y) * p_scale)})
            end
            if ("PulleyJointRatio" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getRatio, [])})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, GearJoint) do
            JR.lset(f, :current, p_joint)
            if ("GearJointRatio" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getRatio, [])})
            end
            if ("GearJointFirstJoint" == p_property) do
                throw({:jreturn, GDPhysicsJointSettings.jm_id(p_joints, JR.call(JR.lget(f, :current), :jm_getJoint1, []))})
            end
            if ("GearJointSecondJoint" == p_property) do
                throw({:jreturn, GDPhysicsJointSettings.jm_id(p_joints, JR.call(JR.lget(f, :current), :jm_getJoint2, []))})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, MouseJoint) do
            JR.lset(f, :current, p_joint)
            if ("MouseJointTargetX" == p_property) do
                throw({:jreturn, (JR.get(JR.call(JR.lget(f, :current), :jm_getTarget, []), :x) * p_scale)})
            end
            if ("MouseJointTargetY" == p_property) do
                throw({:jreturn, (JR.get(JR.call(JR.lget(f, :current), :jm_getTarget, []), :y) * p_scale)})
            end
            if ("MouseJointMaxForce" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMaxForce, [])})
            end
            if ("MouseJointFrequency" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getFrequency, [])})
            end
            if ("MouseJointDampingRatio" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getDampingRatio, [])})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, WheelJoint) do
            JR.lset(f, :current, p_joint)
            if ("WheelJointAxisAngle" == p_property) do
                throw({:jreturn, GDPhysicsJointSettings.jm_axisAngle(JR.call(JR.lget(f, :current), :jm_getLocalAxisA, []))})
            end
            if ("WheelJointTranslation" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getJointTranslation, []) * p_scale)})
            end
            if ("WheelJointSpeed" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getJointSpeed, [])) * (180.0 / :math.pi()))})
            end
            if ("WheelJointMaxMotorTorque" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMaxMotorTorque, [])})
            end
            if ("WheelJointMotorTorque" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMotorTorque, [p_inverseDt])})
            end
            if ("WheelJointMotorSpeed" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getMotorSpeed, [])) * (180.0 / :math.pi()))})
            end
            if ("WheelJointFrequency" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getSpringFrequencyHz, [])})
            end
            if ("WheelJointDampingRatio" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getSpringDampingRatio, [])})
            end
            if ("WheelJointMotorEnabled" == p_property) do
                throw({:jreturn, ((if JR.call(JR.lget(f, :current), :jm_isMotorEnabled, []), do: 1, else: 0) * 1.0)})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, FrictionJoint) do
            JR.lset(f, :current, p_joint)
            if ("FrictionJointMaxForce" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMaxForce, [])})
            end
            if ("FrictionJointMaxTorque" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getMaxTorque, [])})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, RopeJoint) do
            JR.lset(f, :current, p_joint)
            if ("RopeJointMaxLength" == p_property) do
                throw({:jreturn, (JR.call(JR.lget(f, :current), :jm_getMaxLength, []) * p_scale)})
            end
            throw({:jreturn, 0.0})
        end
        if JR.instance_of(p_joint, WeldJoint) do
            JR.lset(f, :current, p_joint)
            if ("WeldJointReferenceAngle" == p_property) do
                throw({:jreturn, ((JR.call(JR.lget(f, :current), :jm_getReferenceAngle, [])) * (180.0 / :math.pi()))})
            end
            if ("WeldJointFrequency" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getFrequency, [])})
            end
            if ("WeldJointDampingRatio" == p_property) do
                throw({:jreturn, JR.call(JR.lget(f, :current), :jm_getDampingRatio, [])})
            end
            throw({:jreturn, 0.0})
        end
        throw({:jreturn, 0.0})
    end)
  end


  def jm_update(p_joint, p_property, p_value, p_scale) when (is_binary(p_property) or is_nil(p_property)) and is_number(p_value) and is_number(p_scale) do
    p_value = p_value * 1.0
    p_scale = JR.f32(p_scale)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        if (J.Double.jm_isNaN(p_value) || J.Double.jm_isInfinite(p_value)) do
            throw({:jreturn, nil})
        end
        l_v = JR.f32(p_value)
        if JR.instance_of(p_joint, DistanceJoint) do
            JR.lset(f, :target, p_joint)
            if ((p_property == "DistanceJointLength") && (l_v > 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setLength, [JR.fdiv(l_v, p_scale)])
            else
                if ((p_property == "DistanceJointFrequency") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setFrequency, [l_v])
            else
                if ((p_property == "DistanceJointDampingRatio") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setDampingRatio, [l_v])
            end
            end
            end
        else
            if JR.instance_of(p_joint, RevoluteJoint) do
            JR.lset(f, :target, p_joint)
            if ((p_property == "RevoluteJointMaxMotorTorque") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setMaxMotorTorque, [l_v])
            else
                if (p_property == "RevoluteJointMotorSpeed") do
                JR.call(JR.lget(f, :target), :jm_setMotorSpeed, [JR.f32(((p_value) * (:math.pi() / 180.0)))])
            end
            end
        else
            if JR.instance_of(p_joint, PrismaticJoint) do
            JR.lset(f, :target, p_joint)
            if ((p_property == "PrismaticJointMaxMotorForce") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setMaxMotorForce, [l_v])
            else
                if (p_property == "PrismaticJointMotorSpeed") do
                JR.call(JR.lget(f, :target), :jm_setMotorSpeed, [JR.fdiv(l_v, p_scale)])
            end
            end
        else
            if JR.instance_of(p_joint, MouseJoint) do
            JR.lset(f, :target, p_joint)
            if ((p_property == "MouseJointFrequency") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setFrequency, [l_v])
            else
                if ((p_property == "MouseJointDampingRatio") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setDampingRatio, [l_v])
            else
                if ((p_property == "MouseJointMaxForce") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setMaxForce, [l_v])
            end
            end
            end
        else
            if JR.instance_of(p_joint, WheelJoint) do
            JR.lset(f, :target, p_joint)
            if ((p_property == "WheelJointFrequency") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setSpringFrequencyHz, [l_v])
            else
                if ((p_property == "WheelJointDampingRatio") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setSpringDampingRatio, [l_v])
            else
                if ((p_property == "WheelJointMaxMotorTorque") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setMaxMotorTorque, [l_v])
            else
                if (p_property == "WheelJointMotorSpeed") do
                JR.call(JR.lget(f, :target), :jm_setMotorSpeed, [JR.f32(((p_value) * (:math.pi() / 180.0)))])
            end
            end
            end
            end
        else
            if JR.instance_of(p_joint, WeldJoint) do
            JR.lset(f, :target, p_joint)
            if ((p_property == "WeldJointFrequency") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setFrequency, [l_v])
            else
                if ((p_property == "WeldJointDampingRatio") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setDampingRatio, [l_v])
            end
            end
        else
            if JR.instance_of(p_joint, FrictionJoint) do
            JR.lset(f, :target, p_joint)
            if ((p_property == "FrictionJointMaxTorque") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setMaxTorque, [l_v])
            else
                if ((p_property == "FrictionJointMaxForce") && (l_v >= 0.0)) do
                JR.call(JR.lget(f, :target), :jm_setMaxForce, [l_v])
            end
            end
        else
            if (JR.instance_of(p_joint, GearJoint) && (p_property == "GearJointRatio")) do
            JR.call((p_joint), :jm_setRatio, [l_v])
        else
            if ((JR.instance_of(p_joint, RopeJoint) && (p_property == "RopeJointMaxLength")) && (l_v > 0.0)) do
            JR.call((p_joint), :jm_setMaxLength, [JR.fdiv(l_v, p_scale)])
        end
        end
        end
        end
        end
        end
        end
        end
        end
    end)
  end
end


