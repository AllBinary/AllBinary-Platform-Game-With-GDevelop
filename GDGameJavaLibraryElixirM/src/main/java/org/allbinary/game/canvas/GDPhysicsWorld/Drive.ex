# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPhysicsWorld

# collision filtering, while a bounded impulse follows the requested relative pose.
defmodule Drive do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :offset, nil)
    JR.put(this, :angle, 0.0)
    JR.put(this, :force, 0.0)
    JR.put(this, :torque, 0.0)
    JR.put(this, :correction, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_data, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_data, p_scale)
    this
  end

  def jinit(this, p_data, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :offset, Vec2.jm_of(JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [3])), p_scale), JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [4])), p_scale)))
        JR.put(this, :angle, JR.f32(((JR.call(p_data, :jm_n, [5])) * (:math.pi() / 180.0))))
        JR.put(this, :force, JR.f32(max(0, JR.call(p_data, :jm_n, [6]))))
        JR.put(this, :torque, JR.f32(max(0, JR.call(p_data, :jm_n, [7]))))
        JR.put(this, :correction, JR.f32((if (JR.call(JR.call(p_data, :jm_p, [8]), :jm_length, []) == 0), do: JR.f32(0.3), else: JR.f32(max(0, min(1, JR.call(p_data, :jm_n, [8])))))))
    end)
  end


  def jm_step(this, p_joint, p_dt) when is_number(p_dt) do
    p_dt = JR.f32(p_dt)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_a = JR.call(p_joint, :jm_getBodyA, [])
        l_b = JR.call(p_joint, :jm_getBodyB, [])
        l_target = JR.call(l_a, :jm_getWorldPoint, [JR.get(this, :offset)])
        l_error = JR.call(l_target, :jm_sub, [JR.call(l_b, :jm_getPosition, [])])
        l_desired = JR.call(JR.call(JR.call(l_error, :jm_mulLocal, [JR.fdiv(JR.get(this, :correction), p_dt)]), :jm_addLocal, [JR.call(l_a, :jm_getLinearVelocityFromWorldPoint, [l_target])]), :jm_subLocal, [JR.call(l_b, :jm_getLinearVelocity, [])])
        l_speed = JR.call(l_desired, :jm_normalize, [])
        l_arm = Vec2.jm_cross(JR.call(l_target, :jm_sub, [JR.call(l_a, :jm_getWorldCenter, [])]), l_desired)
        l_inverse = JR.f32(JR.add(JR.add(JR.get(l_a, :m_invMass), JR.get(l_b, :m_invMass)), ((l_arm * l_arm) * JR.get(l_a, :m_invI))))
        if ((l_inverse > 0.0) && (l_speed > 0.0)) do
            JR.lset(f, :impulse, JR.call(l_desired, :jm_mulLocal, [min((JR.get(this, :force) * p_dt), JR.fdiv(l_speed, l_inverse))]))
            JR.call(l_b, :jm_applyLinearImpulse, [JR.lget(f, :impulse), JR.call(l_b, :jm_getWorldCenter, [])])
            JR.call(l_a, :jm_applyLinearImpulse, [JR.call(JR.lget(f, :impulse), :jm_negate, []), l_target])
        end
        l_angularInverse = JR.f32(JR.add(JR.get(l_a, :m_invI), JR.get(l_b, :m_invI)))
        if (l_angularInverse > 0.0) do
            l_delta = JR.f32((JR.add(JR.call(l_a, :jm_getAngle, []), JR.get(this, :angle)) - JR.call(l_b, :jm_getAngle, [])))
            l_required = JR.f32(JR.fdiv(((JR.add(JR.fdiv((l_delta * JR.get(this, :correction)), p_dt), JR.call(l_a, :jm_getAngularVelocity, [])) - JR.call(l_b, :jm_getAngularVelocity, []))), l_angularInverse))
            JR.lset(f, :impulse, max((-JR.get(this, :torque) * p_dt), min((JR.get(this, :torque) * p_dt), l_required)))
            JR.call(l_b, :jm_applyAngularImpulse, [JR.lget(f, :impulse)])
            JR.call(l_a, :jm_applyAngularImpulse, [-JR.lget(f, :impulse)])
        end
    end)
  end
end


