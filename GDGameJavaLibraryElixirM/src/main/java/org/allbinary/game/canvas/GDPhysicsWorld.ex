# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# One Box2D world per active scene. Only layouts with Physics2 request this class. 
defmodule GDPhysicsWorld do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_restorePlacement), do: GDGameLayer
  def jparam_type(:jm_center), do: GDObject
  def jparam_type(:jm_gear), do: GDInstruction
  def jparam_type(:jm_sleeping), do: GDGameLayer
  def jparam_type(:jm_changeGravityY), do: GDInstruction
  def jparam_type(:jm_add), do: Joint
  def jparam_type(:jm_body), do: GDGameLayer
  def jparam_type(:jm_stationary), do: GDGameLayer
  def jparam_type(:jm_stationaryMode), do: GDGameLayer
  def jparam_type(:jm_damping), do: GDGameLayer
  def jparam_type(:jm_dragging), do: GDGameLayer
  def jparam_type(:jm_release), do: GDGameLayer
  def jparam_type(:jm_mass), do: GDGameLayer
  def jparam_type(:jm_dynamic), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pool, nil)
    JR.put(this, :world, nil)
    JR.put(this, :fixed, nil)
    JR.put(this, :bodies, nil)
    JR.put(this, :contactQueries, nil)
    JR.put(this, :joints, nil)
    JR.put(this, :cameraTargets, nil)
    JR.put(this, :templates, nil)
    JR.put(this, :sequence, 0)
    JR.put(this, :scale, 0.0)
    JR.put(this, :rate, 0.0)
    JR.put(this, :frame, 0)
    JR.put(this, :drives, nil)
    JR.put(this, :inverseStep, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pool, GDPhysicsPool.jnew())
        JR.rput(this, :world, World.jm_withPool(Vec2.jm_of(0, JR.f32(9.8)), JR.get(this, :pool)))
        JR.rput(this, :fixed, JR.call(JR.get(this, :world), :jm_createBody, [BodyDef.jnew()]))
        JR.rput(this, :bodies, IdentityHashMap.jnew())
        JR.rput(this, :contactQueries, J.ArrayList.jnew())
        JR.rput(this, :joints, J.HashMap.jnew())
        JR.rput(this, :cameraTargets, J.HashMap.jnew())
        JR.rput(this, :templates, J.HashMap.jnew())
        
        JR.put(this, :scale, 100.0)
        JR.put(this, :rate, 1.0)
        
        JR.rput(this, :drives, IdentityHashMap.jnew())
        JR.put(this, :inverseStep, 60.0)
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


  def jm_followCamera(this, p_name, p_layer) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cameraTargets), :jm_put, [p_name, p_layer])
    end)
  end


  def jm_timeScale(this) do
    _ = this
    JR.get(this, :rate)
  end


  def jm_timeScale(this, p_rate) when is_number(p_rate) do
    p_rate = p_rate * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_rate >= 0.0) do
            JR.put(this, :rate, p_rate)
        end
    end)
  end


  def jm_gravity(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :world), :jm_setGravity, [Vec2.jm_of(JR.f32(p_x), JR.f32(p_y))])
        JR.jforeach(JR.call(JR.get(this, :bodies), :jm_values, []), fn jitem -> JR.lset(f, :entry, jitem) end, fn ->
            JR.call(JR.get(JR.lget(f, :entry), :body), :jm_setAwake, [true])
        end)
    end)
  end


  def jm_ready(this) do
    _ = this
    (JR.get(this, :frame) > 0)
  end


  def jm_restorePlacement(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) do
            throw({:jreturn, nil})
        end
        l_entry = JR.call(JR.get(this, :bodies), :jm_get, [p_layer])
        l_anyType = JR.get(p_layer, :gdObject)
        JR.put(l_entry, :x, JR.call(l_anyType, :jm_X, []))
        JR.put(l_entry, :y, JR.call(l_anyType, :jm_Y, []))
        JR.put(l_entry, :angle, JR.call(l_anyType, :jm_Angle, []))
        JR.call(JR.get(l_entry, :body), :jm_setTransform, [__MODULE__.jm_center(this, l_anyType), JR.f32(((JR.get(l_entry, :angle)) * (:math.pi() / 180.0)))])
        JR.call(JR.get(l_entry, :body), :jm_setLinearVelocity, [Vec2.jnew()])
        JR.call(JR.get(l_entry, :body), :jm_setAngularVelocity, [0])
        JR.call(JR.get(l_entry, :body), :jm_setAwake, [true])
    end)
  end


  def jm_begin(this, p_scale, p_gravityX, p_gravityY) when is_number(p_scale) and is_number(p_gravityX) and is_number(p_gravityY) do
    p_scale = p_scale * 1.0
    p_gravityX = p_gravityX * 1.0
    p_gravityY = p_gravityY * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cameraTargets), :jm_clear, [])
        if (JR.get(this, :frame) == 0) do
            JR.put(this, :scale, JR.f32((if (p_scale > 0.0), do: JR.f32(p_scale), else: (100 * 1.0))))
            JR.call(JR.get(this, :world), :jm_setGravity, [Vec2.jm_of(JR.f32(p_gravityX), JR.f32(p_gravityY))])
            JR.call(JR.get(this, :world), :jm_setAutoClearForces, [false])
        end
        JR.postinc(this, :frame, 1, :int32)
    end)
  end


  def jm_bind(this, p_layers, p_name, p_bodyType, p_shape, p_width, p_height, p_offsetX, p_offsetY, p_density, p_friction, p_restitution, p_gravityScale, p_linearDamping, p_angularDamping, p_fixedRotation, p_bullet, p_canSleep, p_category, p_mask, p_draggable, p_button, p_force, p_frequency, p_damping) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_bodyType) or is_nil(p_bodyType)) and (is_binary(p_shape) or is_nil(p_shape)) and is_number(p_width) and is_number(p_height) and is_number(p_offsetX) and is_number(p_offsetY) and is_number(p_density) and is_number(p_friction) and is_number(p_restitution) and is_number(p_gravityScale) and is_number(p_linearDamping) and is_number(p_angularDamping) and is_boolean(p_fixedRotation) and is_boolean(p_bullet) and is_boolean(p_canSleep) and is_integer(p_category) and is_integer(p_mask) and is_boolean(p_draggable) and (is_binary(p_button) or is_nil(p_button)) and is_number(p_force) and is_number(p_frequency) and is_number(p_damping) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    p_offsetX = p_offsetX * 1.0
    p_offsetY = p_offsetY * 1.0
    p_density = p_density * 1.0
    p_friction = p_friction * 1.0
    p_restitution = p_restitution * 1.0
    p_gravityScale = p_gravityScale * 1.0
    p_linearDamping = p_linearDamping * 1.0
    p_angularDamping = p_angularDamping * 1.0
    p_force = p_force * 1.0
    p_frequency = p_frequency * 1.0
    p_damping = p_damping * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :templates), :jm_containsKey, [p_name]) do
            l_config = GDPhysicsWorld_Config.jnew()
            JR.rput(JR.get(l_config, :body), :type, (if ("Static" == p_bodyType), do: BodyType.jstatic_STATIC(), else: (if ("Kinematic" == p_bodyType), do: BodyType.jstatic_KINEMATIC(), else: BodyType.jstatic_DYNAMIC())))
            JR.rput(JR.get(l_config, :body), :bullet, p_bullet)
            JR.rput(JR.get(l_config, :body), :fixedRotation, p_fixedRotation)
            JR.rput(JR.get(l_config, :body), :allowSleep, p_canSleep)
            JR.rput(JR.get(l_config, :body), :gravityScale, JR.f32(p_gravityScale))
            JR.rput(JR.get(l_config, :body), :linearDamping, JR.f32(p_linearDamping))
            JR.rput(JR.get(l_config, :body), :angularDamping, JR.f32(p_angularDamping))
            JR.rput(JR.get(JR.get(l_config, :fixture), :filter), :categoryBits, p_category)
            JR.rput(JR.get(JR.get(l_config, :fixture), :filter), :maskBits, p_mask)
            JR.rput(JR.get(l_config, :fixture), :density, JR.f32(max(0, p_density)))
            JR.rput(JR.get(l_config, :fixture), :friction, JR.f32(max(0, p_friction)))
            JR.rput(JR.get(l_config, :fixture), :restitution, JR.f32(max(0, p_restitution)))
            JR.put(l_config, :circle, ("Circle" == p_shape))
            JR.rput(l_config, :width, p_width)
            JR.rput(l_config, :height, p_height)
            JR.rput(l_config, :offsetX, p_offsetX)
            JR.rput(l_config, :offsetY, p_offsetY)
            JR.put(l_config, :draggable, p_draggable)
            JR.rput(l_config, :button, p_button)
            JR.rput(l_config, :force, p_force)
            JR.put(l_config, :frequency, p_frequency)
            JR.rput(l_config, :damping, p_damping)
            JR.call(JR.get(this, :templates), :jm_put, [p_name, l_config])
        end
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(p_layers, :jm_get, [JR.lget(f, :i)])
            if JR.call(l_layer, :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_entry = __MODULE__.jm_attach(this, l_layer, p_name)
            l_anyType = JR.get(l_layer, :gdObject)
            JR.put(l_entry, :seen, JR.get(this, :frame))
            if (((JR.get(l_entry, :x) != JR.call(l_anyType, :jm_X, [])) || (JR.get(l_entry, :y) != JR.call(l_anyType, :jm_Y, []))) || (JR.get(l_entry, :angle) != JR.call(l_anyType, :jm_Angle, []))) do
                JR.call(JR.get(l_entry, :body), :jm_setTransform, [__MODULE__.jm_center(this, l_anyType), JR.f32(((JR.call(l_anyType, :jm_Angle, [])) * (:math.pi() / 180.0)))])
                JR.call(JR.get(l_entry, :body), :jm_setAwake, [true])
            end
        end)
    end)
  end


  def jm_configureActivation(this, p_anyType, p_behavior) when (is_binary(p_anyType) or is_nil(p_anyType)) and (is_binary(p_behavior) or is_nil(p_behavior)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(JR.call(JR.get(this, :templates), :jm_get, [p_anyType]), :activationName, p_behavior)
    end)
  end


  def jm_anchor(this, p_anyType, p_point, p_x, p_y) when (is_binary(p_anyType) or is_nil(p_anyType)) and (is_binary(p_point) or is_nil(p_point)) and is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :frame) == 1) do
            JR.call(JR.get(JR.call(JR.get(this, :templates), :jm_get, [p_anyType]), :anchors), :jm_put, [p_point, Vec2.jm_of(JR.f32(p_x), JR.f32(p_y))])
        end
    end)
  end


  def jm_hasAnchor(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) && (((JR.call(JR.get(JR.get(JR.call(JR.get(this, :bodies), :jm_get, [p_layer]), :config), :anchors), :jm_containsKey, [p_name]) || JR.call("Centre", :jm_equalsIgnoreCase, [p_name])) || JR.call("Center", :jm_equalsIgnoreCase, [p_name]))))})
    end)
  end


  def jm_anchorValue(this, p_layer, p_name, p_horizontal) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_entry = JR.call(JR.get(this, :bodies), :jm_get, [p_layer])
        l_anyType = JR.get(p_layer, :gdObject)
        if !JR.call(JR.get(JR.get(l_entry, :config), :anchors), :jm_containsKey, [p_name]) do
            throw({:jreturn, ((if p_horizontal, do: JR.call(l_anyType, :jm_CenterX, []), else: JR.call(l_anyType, :jm_CenterY, [])) * 1.0)})
        end
        l_point = JR.call(JR.get(JR.get(l_entry, :config), :anchors), :jm_get, [p_name])
        l_local = __MODULE__.jm_point(this, ((JR.get(l_point, :x) * abs(JR.get(l_anyType, :scaleX))) - ((JR.get(l_anyType, :width) * 1.0) * 0.5)), ((JR.get(l_point, :y) * abs(JR.get(l_anyType, :scaleY))) - ((JR.get(l_anyType, :height) * 1.0) * 0.5)))
        l_worldPoint = JR.call(JR.get(l_entry, :body), :jm_getWorldPoint, [l_local])
        throw({:jreturn, (JR.get(this, :scale) * ((if p_horizontal, do: JR.get(l_worldPoint, :x), else: JR.get(l_worldPoint, :y))))})
    end)
  end


  def jm_point(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    _ = this
    Vec2.jm_of(JR.f32((JR.fdiv(p_x, (JR.get(this, :scale) * 1.0)))), JR.f32((JR.fdiv(p_y, (JR.get(this, :scale) * 1.0)))))
  end


  def jm_center(this, p_anyType) do
    _ = this
    __MODULE__.jm_point(this, ((JR.call(p_anyType, :jm_X, []) * 1.0) + ((JR.get(p_anyType, :width) * 1.0) * 0.5)), ((JR.call(p_anyType, :jm_Y, []) * 1.0) + ((JR.get(p_anyType, :height) * 1.0) * 0.5)))
  end


  def jm_attach(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) do
            throw({:jreturn, JR.call(JR.get(this, :bodies), :jm_get, [p_layer])})
        end
        l_config = JR.call(JR.get(this, :templates), :jm_get, [p_name])
        if (l_config == nil) do
            throw({:jexception, JR.exception("IllegalStateException", "Missing Physics2 definition " <> JR.str(p_name))})
        end
        l_anyType = JR.get(p_layer, :gdObject)
        JR.call(JR.get(JR.get(l_config, :body), :position), :jm_set, [__MODULE__.jm_center(this, l_anyType)])
        JR.rput(JR.get(l_config, :body), :angle, JR.f32(((JR.call(l_anyType, :jm_Angle, [])) * (:math.pi() / 180.0))))
        l_body = JR.call(JR.get(this, :world), :jm_createBody, [JR.get(l_config, :body)])
        if JR.get(l_config, :circle) do
            l_circle = CircleShape.jnew()
            JR.call(JR.get(l_circle, :m_p), :jm_set, [__MODULE__.jm_point(this, JR.get(l_config, :offsetX), JR.get(l_config, :offsetY))])
            l_radius = (if (JR.get(l_config, :width) > 0), do: JR.get(l_config, :width), else: (((JR.int32(JR.get(l_anyType, :width) + JR.get(l_anyType, :height))) * 1.0) * 0.25))
            JR.rput(l_circle, :m_radius, JR.f32((JR.fdiv(max(0.1, l_radius), JR.get(this, :scale)))))
            JR.rput(JR.get(l_config, :fixture), :shape, l_circle)
        else
            l_rectangle = PolygonShape.jnew()
            l_w = (if (JR.get(l_config, :width) > 0), do: JR.get(l_config, :width), else: JR.get(l_anyType, :width))
            l_h = (if (JR.get(l_config, :height) > 0), do: JR.get(l_config, :height), else: JR.get(l_anyType, :height))
            JR.call(l_rectangle, :jm_setAsOrientedBox, [JR.f32((JR.fdiv((max(0.1, l_w) * 0.5), JR.get(this, :scale)))), JR.f32((JR.fdiv((max(0.1, l_h) * 0.5), JR.get(this, :scale)))), __MODULE__.jm_point(this, JR.get(l_config, :offsetX), JR.get(l_config, :offsetY)), 0])
            JR.rput(JR.get(l_config, :fixture), :shape, l_rectangle)
        end
        JR.call(l_body, :jm_createFixture, [JR.get(l_config, :fixture)])
        l_entry = Entry.jnew(l_body, l_config, l_anyType)
        JR.put(l_entry, :seen, JR.get(this, :frame))
        JR.call(JR.get(this, :bodies), :jm_put, [p_layer, l_entry])
        throw({:jreturn, l_entry})
    end)
  end


  def jm_connect(this, p_type, p_first, p_second, p_data) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_first == p_second) do
            throw({:jreturn, 0})
        end
        l_a = __MODULE__.jm_body(this, p_first)
        l_b = __MODULE__.jm_body(this, p_second)
        if (p_type == "Physics2::AddMotorJoint") do
            l_link = FrictionJointDef.jnew()
            JR.rput(l_link, :bodyA, l_a)
            JR.rput(l_link, :bodyB, l_b)
            JR.rput(l_link, :collideConnected, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [9])))
            l_drive = Drive.jnew(p_data, JR.get(this, :scale))
            l_handle = JR.call(JR.get(this, :world), :jm_createJoint, [l_link])
            JR.call(JR.get(this, :drives), :jm_put, [l_handle, l_drive])
            throw({:jreturn, __MODULE__.jm_add(this, l_handle)})
        end
        throw({:jreturn, __MODULE__.jm_add(this, JR.call(JR.get(this, :world), :jm_createJoint, [GDPhysicsJoints.jm_create(p_type, l_a, l_b, p_data, JR.get(this, :scale))]))})
    end)
  end


  def jm_gear(this, p_data) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_first = JR.call(JR.get(this, :joints), :jm_get, [JR.int32(JR.d2i(JR.call(p_data, :jm_n, [2])))])
        l_second = JR.call(JR.get(this, :joints), :jm_get, [JR.int32(JR.d2i(JR.call(p_data, :jm_n, [3])))])
        if (((l_first == l_second) || !((JR.instance_of(l_first, RevoluteJoint) || JR.instance_of(l_first, PrismaticJoint)))) || !((JR.instance_of(l_second, RevoluteJoint) || JR.instance_of(l_second, PrismaticJoint)))) do
            throw({:jreturn, 0})
        end
        l_gear = GearJointDef.jnew()
        JR.rput(l_gear, :joint1, l_first)
        JR.rput(l_gear, :joint2, l_second)
        JR.rput(l_gear, :bodyA, JR.call(l_first, :jm_getBodyB, []))
        JR.rput(l_gear, :bodyB, JR.call(l_second, :jm_getBodyB, []))
        JR.rput(l_gear, :ratio, (if (JR.call(JR.call(p_data, :jm_p, [4]), :jm_length, []) == 0), do: (1 * 1.0), else: JR.f32(JR.call(p_data, :jm_n, [4]))))
        JR.rput(l_gear, :collideConnected, GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [5])))
        throw({:jreturn, __MODULE__.jm_add(this, JR.call(JR.get(this, :world), :jm_createJoint, [l_gear]))})
    end)
  end


  def jm_sleeping(this, p_layer) do
    _ = this
    (JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) && !JR.call(__MODULE__.jm_body(this, p_layer), :jm_isAwake, []))
  end


  def jm_firstJointBody(this, p_layer, p_id) when is_integer(p_id) do
    _ = this
    ((JR.call(JR.get(this, :joints), :jm_containsKey, [p_id]) && JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer])) && (JR.call(JR.call(JR.get(this, :joints), :jm_get, [p_id]), :jm_getBodyA, []) == __MODULE__.jm_body(this, p_layer)))
  end


  def jm_changeGravityY(this, p_data) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_gravity(this, JR.get(JR.call(JR.get(this, :world), :jm_getGravity, []), :x), JR.call(p_data, :jm_speedValue, [JR.get(JR.call(JR.get(this, :world), :jm_getGravity, []), :y), 2]))
    end)
  end


  def jm_jointValue(this, p_property, p_id) when (is_binary(p_property) or is_nil(p_property)) and is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_joint = JR.call(JR.get(this, :joints), :jm_get, [p_id])
        if JR.call(JR.get(this, :drives), :jm_containsKey, [l_joint]) do
            l_drive = JR.call(JR.get(this, :drives), :jm_get, [l_joint])
            if ("MotorJointOffsetX" == p_property) do
                throw({:jreturn, (JR.get(JR.get(l_drive, :offset), :x) * JR.get(this, :scale))})
            end
            if ("MotorJointOffsetY" == p_property) do
                throw({:jreturn, (JR.get(JR.get(l_drive, :offset), :y) * JR.get(this, :scale))})
            end
            if ("MotorJointAngularOffset" == p_property) do
                throw({:jreturn, ((JR.get(l_drive, :angle)) * (180.0 / :math.pi()))})
            end
            if ("MotorJointMaxForce" == p_property) do
                throw({:jreturn, JR.get(l_drive, :force)})
            end
            if ("MotorJointMaxTorque" == p_property) do
                throw({:jreturn, JR.get(l_drive, :torque)})
            end
            if ("MotorJointCorrectionFactor" == p_property) do
                throw({:jreturn, (JR.get(l_drive, :correction) * 1.0)})
            end
            throw({:jreturn, 0.0})
        end
        throw({:jreturn, GDPhysicsJointSettings.jm_read(JR.get(this, :joints), l_joint, p_property, JR.get(this, :scale), JR.get(this, :inverseStep))})
    end)
  end


  def jm_adjustJoint(this, p_type, p_data) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_id = JR.int32(JR.d2i(JR.call(p_data, :jm_n, [2])))
        if !JR.call(JR.get(this, :joints), :jm_containsKey, [l_id]) do
            throw({:jreturn, nil})
        end
        l_joint = JR.call(JR.get(this, :joints), :jm_get, [l_id])
        l_property = JR.substring(p_type, JR.string_length("Physics2::"))
        JR.call(JR.call(l_joint, :jm_getBodyA, []), :jm_setAwake, [true])
        JR.call(JR.call(l_joint, :jm_getBodyB, []), :jm_setAwake, [true])
        if String.starts_with?(l_property, "Enable") do
            l_enabled = GDPhysicsJoints.jm_enabled(JR.call(p_data, :jm_p, [3]))
            if JR.instance_of(l_joint, RevoluteJoint) do
                if (l_property == "EnableRevoluteJointLimits") do
                    JR.call((l_joint), :jm_enableLimit, [l_enabled])
                else
                    if (l_property == "EnableRevoluteJointMotor") do
                    JR.call((l_joint), :jm_enableMotor, [l_enabled])
                end
                end
            else
                if JR.instance_of(l_joint, PrismaticJoint) do
                if (l_property == "EnablePrismaticJointLimits") do
                    JR.call((l_joint), :jm_enableLimit, [l_enabled])
                else
                    if (l_property == "EnablePrismaticJointMotor") do
                    JR.call((l_joint), :jm_enableMotor, [l_enabled])
                end
                end
            else
                if (JR.instance_of(l_joint, WheelJoint) && (l_property == "EnableWheelJointMotor")) do
                JR.call((l_joint), :jm_enableMotor, [l_enabled])
            end
            end
            end
        else
            if ((l_property == "RevoluteJointLimits") && JR.instance_of(l_joint, RevoluteJoint)) do
            JR.lset(f, :lower, JR.f32(((JR.call(p_data, :jm_n, [3])) * (:math.pi() / 180.0))))
            JR.lset(f, :upper, JR.f32(((JR.call(p_data, :jm_n, [4])) * (:math.pi() / 180.0))))
            if (JR.lget(f, :lower) <= JR.lget(f, :upper)) do
                JR.call((l_joint), :jm_setLimits, [JR.lget(f, :lower), JR.lget(f, :upper)])
            end
        else
            if ((l_property == "PrismaticJointLimits") && JR.instance_of(l_joint, PrismaticJoint)) do
            JR.lset(f, :lower, JR.f32(JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [3])), JR.get(this, :scale))))
            JR.lset(f, :upper, JR.f32(JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [4])), JR.get(this, :scale))))
            if (JR.lget(f, :lower) <= JR.lget(f, :upper)) do
                JR.call((l_joint), :jm_setLimits, [JR.lget(f, :lower), JR.lget(f, :upper)])
            end
        else
            if JR.call(JR.get(this, :drives), :jm_containsKey, [l_joint]) do
            l_drive = JR.call(JR.get(this, :drives), :jm_get, [l_joint])
            if (l_property == "MotorJointOffset") do
                JR.call(JR.get(l_drive, :offset), :jm_setXY, [JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [3])), JR.get(this, :scale)), JR.fdiv(JR.f32(JR.call(p_data, :jm_n, [4])), JR.get(this, :scale))])
            else
                l_value = JR.f32(JR.call(p_data, :jm_speedValue, [__MODULE__.jm_jointValue(this, l_property, l_id), 3]))
                if ((l_property == "MotorJointMaxForce") && (l_value >= 0.0)) do
                    JR.rput(l_drive, :force, l_value)
                else
                    if ((l_property == "MotorJointMaxTorque") && (l_value >= 0.0)) do
                    JR.rput(l_drive, :torque, l_value)
                else
                    if (((l_property == "MotorJointCorrectionFactor") && (l_value >= 0.0)) && (l_value <= 1.0)) do
                    JR.put(l_drive, :correction, l_value)
                else
                    if (l_property == "MotorJointAngularOffset") do
                    JR.put(l_drive, :angle, JR.f32(((l_value) * (:math.pi() / 180.0))))
                end
                end
                end
                end
            end
        else
            GDPhysicsJointSettings.jm_update(l_joint, l_property, JR.call(p_data, :jm_speedValue, [__MODULE__.jm_jointValue(this, l_property, l_id), 3]), JR.get(this, :scale))
        end
        end
        end
        end
    end)
  end


  def jm_add(this, p_joint) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_id = JR.preinc(this, :sequence, 1, :int32)
        JR.call(JR.get(this, :joints), :jm_put, [l_id, p_joint])
        JR.call(JR.call(p_joint, :jm_getBodyB, []), :jm_setAwake, [true])
        throw({:jreturn, l_id})
    end)
  end


  def jm_mouse(this, p_layer, p_x, p_y, p_force, p_frequency, p_damping) when is_number(p_x) and is_number(p_y) and is_number(p_force) and is_number(p_frequency) and is_number(p_damping) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_force = p_force * 1.0
    p_frequency = p_frequency * 1.0
    p_damping = p_damping * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_joint = MouseJointDef.jnew()
        JR.rput(l_joint, :bodyA, JR.get(this, :fixed))
        JR.rput(l_joint, :bodyB, JR.get(__MODULE__.jm_attach(this, p_layer, JR.get(JR.get(p_layer, :gdObject), :name)), :body))
        JR.call(JR.get(l_joint, :target), :jm_set, [__MODULE__.jm_point(this, p_x, p_y)])
        JR.rput(l_joint, :maxForce, JR.f32(max(0, p_force)))
        JR.rput(l_joint, :frequencyHz, (if (p_frequency > 0.0), do: JR.f32(p_frequency), else: (1 * 1.0)))
        JR.rput(l_joint, :dampingRatio, JR.f32(max(0, p_damping)))
        throw({:jreturn, __MODULE__.jm_add(this, JR.call(JR.get(this, :world), :jm_createJoint, [l_joint]))})
    end)
  end


  def jm_target(this, p_id, p_x, p_y) when is_integer(p_id) and is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(JR.call(JR.get(this, :joints), :jm_get, [p_id]), MouseJoint) do
            JR.call((JR.call(JR.get(this, :joints), :jm_get, [p_id])), :jm_setTarget, [__MODULE__.jm_point(this, p_x, p_y)])
        end
    end)
  end


  def jm_remove(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :joints), :jm_containsKey, [p_id]) do
            l_joint = JR.call(JR.get(this, :joints), :jm_remove, [p_id])
            JR.call(JR.get(this, :drives), :jm_remove, [l_joint])
            JR.call(JR.get(this, :world), :jm_destroyJoint, [l_joint])
        end
    end)
  end


  def jm_pivot(this, p_layer, p_x, p_y, p_limit, p_reference, p_lower, p_upper, p_motor, p_speed, p_torque) when is_number(p_x) and is_number(p_y) and is_boolean(p_limit) and is_number(p_reference) and is_number(p_lower) and is_number(p_upper) and is_boolean(p_motor) and is_number(p_speed) and is_number(p_torque) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_reference = p_reference * 1.0
    p_lower = p_lower * 1.0
    p_upper = p_upper * 1.0
    p_speed = p_speed * 1.0
    p_torque = p_torque * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_joint = RevoluteJointDef.jnew()
        JR.call(l_joint, :jm_initialize, [JR.get(this, :fixed), JR.get(__MODULE__.jm_attach(this, p_layer, JR.get(JR.get(p_layer, :gdObject), :name)), :body), __MODULE__.jm_point(this, p_x, p_y)])
        JR.rput(l_joint, :referenceAngle, JR.f32(((p_reference) * (:math.pi() / 180.0))))
        JR.rput(l_joint, :enableLimit, p_limit)
        JR.rput(l_joint, :lowerAngle, JR.f32(((p_lower) * (:math.pi() / 180.0))))
        JR.rput(l_joint, :upperAngle, JR.f32(((p_upper) * (:math.pi() / 180.0))))
        JR.rput(l_joint, :enableMotor, p_motor)
        JR.rput(l_joint, :motorSpeed, JR.f32(((p_speed) * (:math.pi() / 180.0))))
        JR.rput(l_joint, :maxMotorTorque, JR.f32(p_torque))
        throw({:jreturn, __MODULE__.jm_add(this, JR.call(JR.get(this, :world), :jm_createJoint, [l_joint]))})
    end)
  end


  def jm_reactionForce(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :joints), :jm_containsKey, [p_id]) do
            throw({:jreturn, 0.0})
        end
        l_force = Vec2.jnew()
        JR.call(JR.call(JR.get(this, :joints), :jm_get, [p_id]), :jm_getReactionForce, [60, l_force])
        throw({:jreturn, (JR.call(l_force, :jm_length, []) * 1.0)})
    end)
  end


  def jm_body(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_attach(this, p_layer, JR.get(JR.get(p_layer, :gdObject), :name)), :body)
  end


  def jm_stationary(this, p_layer) do
    _ = this
    (JR.call(__MODULE__.jm_body(this, p_layer), :jm_getType, []) == BodyType.jstatic_STATIC())
  end


  def jm_stationaryMode(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_body(this, p_layer), :jm_setType, [BodyType.jstatic_STATIC()])
    end)
  end


  def jm_fixedRotation(this, p_layer, p_fixed) when is_boolean(p_fixed) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if (JR.call(l_body, :jm_isFixedRotation, []) != p_fixed) do
            if p_fixed do
                JR.call(l_body, :jm_setAngularVelocity, [0])
            end
            JR.call(l_body, :jm_setFixedRotation, [p_fixed])
            JR.call(l_body, :jm_setAwake, [true])
        end
    end)
  end


  def jm_resizeCircle(this, p_layer, p_diameter) when is_integer(p_diameter) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_entry = JR.call(JR.get(this, :bodies), :jm_get, [p_layer])
        if ((l_entry == nil) || !JR.get(JR.get(l_entry, :config), :circle)) do
            throw({:jreturn, nil})
        end
        l_circle = CircleShape.jnew()
        JR.call(JR.get(l_circle, :m_p), :jm_set, [__MODULE__.jm_point(this, JR.get(JR.get(l_entry, :config), :offsetX), JR.get(JR.get(l_entry, :config), :offsetY))])
        JR.rput(l_circle, :m_radius, JR.f32((JR.fdiv(max(0.1, ((p_diameter * 1.0) * 0.5)), JR.get(this, :scale)))))
        JR.rput(JR.get(JR.get(l_entry, :config), :fixture), :shape, l_circle)
        JR.call(JR.get(l_entry, :body), :jm_destroyFixture, [JR.call(JR.get(l_entry, :body), :jm_getFixtureList, [])])
        JR.call(JR.get(l_entry, :body), :jm_createFixture, [JR.get(JR.get(l_entry, :config), :fixture)])
        JR.call(JR.get(l_entry, :body), :jm_setTransform, [__MODULE__.jm_center(this, JR.get(p_layer, :gdObject)), JR.call(JR.get(l_entry, :body), :jm_getAngle, [])])
    end)
  end


  def jm_velocity(this, p_layer, p_velocityX) when is_boolean(p_velocityX) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_v = JR.call(__MODULE__.jm_body(this, p_layer), :jm_getLinearVelocity, [])
        throw({:jreturn, (((if p_velocityX, do: JR.get(l_v, :x), else: JR.get(l_v, :y))) * JR.get(this, :scale))})
    end)
  end


  def jm_velocity(this, p_layer, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.call(l_body, :jm_setLinearVelocity, [__MODULE__.jm_point(this, p_x, p_y)])
        JR.call(l_body, :jm_setAwake, [true])
    end)
  end


  def jm_damping(this, p_layer) do
    _ = this
    JR.call(__MODULE__.jm_body(this, p_layer), :jm_getLinearDamping, [])
  end


  def jm_damping(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_body(this, p_layer), :jm_setLinearDamping, [JR.f32(max(0, p_value))])
    end)
  end


  def jm_torque(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_body(this, p_layer), :jm_applyTorque, [JR.f32(p_value)])
    end)
  end


  def jm_dragging(this, p_layer) do
    _ = this
    (JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) && (JR.get(JR.call(JR.get(this, :bodies), :jm_get, [p_layer]), :dragId) > 0))
  end


  def jm_release(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if __MODULE__.jm_dragging(this, p_layer) do
            l_entry = JR.call(JR.get(this, :bodies), :jm_get, [p_layer])
            __MODULE__.jm_remove(this, JR.get(l_entry, :dragId))
            JR.put(l_entry, :dragId, 0)
        end
    end)
  end


  def jm_dragButton(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) do
            JR.rput(JR.get(JR.call(JR.get(this, :bodies), :jm_get, [p_layer]), :config), :button, p_name)
        end
    end)
  end


  def jm_dragSetting(this, p_layer, p_property, p_value) when (is_binary(p_property) or is_nil(p_property)) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) do
            throw({:jreturn, nil})
        end
        l_config = JR.get(JR.call(JR.get(this, :bodies), :jm_get, [p_layer]), :config)
        if ("SetMaxForce" == p_property) do
            JR.rput(l_config, :force, p_value)
        end
        if ("SetFrequency" == p_property) do
            JR.put(l_config, :frequency, p_value)
        end
        if ("SetDamping" == p_property) do
            JR.rput(l_config, :damping, p_value)
        end
    end)
  end


  def jm_mass(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) && !JR.call(JR.get(this, :templates), :jm_containsKey, [JR.get(JR.get(p_layer, :gdObject), :name)])) do
            throw({:jreturn, 0.0})
        end
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.call(l_body, :jm_setAwake, [true])
        throw({:jreturn, JR.call(l_body, :jm_getMass, [])})
    end)
  end


  def jm_massCenter(this, p_layer, p_horizontal) when is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) && !JR.call(JR.get(this, :templates), :jm_containsKey, [JR.get(JR.get(p_layer, :gdObject), :name)])) do
            throw({:jreturn, ((if p_horizontal, do: JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, []), else: JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, [])) * 1.0)})
        end
        l_center = JR.call(__MODULE__.jm_body(this, p_layer), :jm_getWorldCenter, [])
        throw({:jreturn, (((if p_horizontal, do: JR.get(l_center, :x), else: JR.get(l_center, :y))) * JR.get(this, :scale))})
    end)
  end


  def jm_impulseToward(this, p_layer, p_magnitude, p_x, p_y, p_px, p_py) when is_number(p_magnitude) and is_number(p_x) and is_number(p_y) and is_number(p_px) and is_number(p_py) do
    p_magnitude = p_magnitude * 1.0
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_px = p_px * 1.0
    p_py = p_py * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_position = JR.call(__MODULE__.jm_body(this, p_layer), :jm_getPosition, [])
        l_angle = :math.atan2((JR.fdiv(p_y, (JR.get(this, :scale) * 1.0)) - JR.get(l_position, :y)), (JR.fdiv(p_x, (JR.get(this, :scale) * 1.0)) - JR.get(l_position, :x)))
        __MODULE__.jm_impulseAt(this, p_layer, (p_magnitude * :math.cos(l_angle)), (p_magnitude * :math.sin(l_angle)), p_px, p_py)
    end)
  end


  def jm_impulseAt(this, p_layer, p_x, p_y, p_px, p_py) when is_number(p_x) and is_number(p_y) and is_number(p_px) and is_number(p_py) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_px = p_px * 1.0
    p_py = p_py * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_body(this, p_layer), :jm_applyLinearImpulse, [Vec2.jm_of(JR.f32(p_x), JR.f32(p_y)), __MODULE__.jm_point(this, p_px, p_py)])
    end)
  end


  def jm_forceAt(this, p_layer, p_x, p_y, p_px, p_py) when is_number(p_x) and is_number(p_y) and is_number(p_px) and is_number(p_py) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_px = p_px * 1.0
    p_py = p_py * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_body(this, p_layer), :jm_applyForce, [Vec2.jm_of(JR.f32(p_x), JR.f32(p_y)), __MODULE__.jm_point(this, p_px, p_py)])
    end)
  end


  def jm_dynamic(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(__MODULE__.jm_attach(this, p_layer, JR.get(JR.get(p_layer, :gdObject), :name)), :body), :jm_setType, [BodyType.jstatic_DYNAMIC()])
    end)
  end


  def jm_force(this, p_layer, p_strength, p_x, p_y, p_px, p_py) when is_number(p_strength) and is_number(p_x) and is_number(p_y) and is_number(p_px) and is_number(p_py) do
    p_strength = p_strength * 1.0
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_px = p_px * 1.0
    p_py = p_py * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = JR.get(__MODULE__.jm_attach(this, p_layer, JR.get(JR.get(p_layer, :gdObject), :name)), :body)
        l_direction = JR.call(__MODULE__.jm_point(this, p_x, p_y), :jm_sub, [JR.call(l_body, :jm_getPosition, [])])
        if (JR.call(l_direction, :jm_normalize, []) > 0) do
            JR.call(l_body, :jm_applyForce, [JR.call(l_direction, :jm_mulLocal, [JR.f32(p_strength)]), __MODULE__.jm_point(this, p_px, p_py)])
        end
    end)
  end


  def jm_touching(this, p_layer, p_others, p_started) when is_boolean(p_started) do
    cond do
      JR.instance_of(p_others, J.ArrayList) -> jm_touching__LGDGameLayer_2LArrayList_2Z(this, p_layer, p_others, p_started)
      true -> jm_touching__LGDGameLayer_2LGDGameLayer_2Z(this, p_layer, p_others, p_started)
    end
  end

  # Java overload touching(GDGameLayer layer, GDGameLayer other, BOOLEAN started) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_touching__LGDGameLayer_2LArrayList_2Z(this, p_layer, p_others, p_started) when is_boolean(p_started) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(p_others, fn jitem -> JR.lset(f, :other, jitem) end, fn ->
            if __MODULE__.jm_touching(this, p_layer, JR.lget(f, :other), p_started) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end

  def jm_touching__LGDGameLayer_2LGDGameLayer_2Z(this, p_layer, p_other, p_started) when is_boolean(p_started) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) do
            throw({:jreturn, false})
        end
        l_entry = JR.call(JR.get(this, :bodies), :jm_get, [p_layer])
        if !JR.get(l_entry, :trackingContacts) do
            JR.put(l_entry, :trackingContacts, true)
            JR.call(JR.get(l_entry, :contacts), :jm_sample, [JR.get(l_entry, :body)])
        end
        throw({:jreturn, (JR.call(JR.get(this, :bodies), :jm_containsKey, [p_other]) && JR.call(JR.get(l_entry, :contacts), :jm_touching, [JR.get(JR.call(JR.get(this, :bodies), :jm_get, [p_other]), :body), p_started]))})
    end)
  end



  def jm_step(this, p_state, p_elapsed) when is_integer(p_elapsed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :contactQueries), :jm_clear, [])
        l_it = JR.call(JR.call(JR.get(this, :bodies), :jm_keySet, []), :jm_iterator, [])
        JR.jwhile(fn -> JR.call(l_it, :jm_hasNext, []) end, fn ->
            JR.lset(f, :layer, JR.call(l_it, :jm_next, []))
            JR.lset(f, :entry, JR.call(JR.get(this, :bodies), :jm_get, [JR.lget(f, :layer)]))
            if ((JR.get(JR.lget(f, :entry), :seen) == JR.get(this, :frame)) && !JR.call(JR.lget(f, :layer), :jm_isDestroyed, [])) do
                JR.lset(f, :anyType, JR.get(JR.lget(f, :layer), :gdObject))
                l_moved = ((((JR.get(JR.lget(f, :entry), :x) != JR.call(JR.lget(f, :anyType), :jm_X, [])) || (JR.get(JR.lget(f, :entry), :y) != JR.call(JR.lget(f, :anyType), :jm_Y, [])))) && (JR.call(JR.get(p_state, :eventForces), :jm_speed, [JR.lget(f, :layer)]) > 0.0))
                if (l_moved || (JR.get(JR.lget(f, :entry), :angle) != JR.call(JR.lget(f, :anyType), :jm_Angle, []))) do
                    JR.lset(f, :position, (if l_moved, do: __MODULE__.jm_center(this, JR.lget(f, :anyType)), else: JR.call(JR.get(JR.lget(f, :entry), :body), :jm_getPosition, [])))
                    JR.call(JR.get(JR.lget(f, :entry), :body), :jm_setTransform, [JR.lget(f, :position), JR.f32(((JR.call(JR.lget(f, :anyType), :jm_Angle, [])) * (:math.pi() / 180.0)))])
                    JR.call(JR.get(JR.lget(f, :entry), :body), :jm_setAwake, [true])
                end
            end
            if ((JR.get(JR.lget(f, :entry), :seen) != JR.get(this, :frame)) || JR.call(JR.lget(f, :layer), :jm_isDestroyed, [])) do
                l_joints = JR.call(JR.call(JR.get(this, :joints), :jm_values, []), :jm_iterator, [])
                JR.jwhile(fn -> JR.call(l_joints, :jm_hasNext, []) end, fn ->
                    JR.lset(f, :joint, JR.call(l_joints, :jm_next, []))
                    if ((JR.call(JR.lget(f, :joint), :jm_getBodyB, []) == JR.get(JR.lget(f, :entry), :body)) || (JR.call(JR.lget(f, :joint), :jm_getBodyA, []) == JR.get(JR.lget(f, :entry), :body))) do
                        JR.call(JR.get(this, :drives), :jm_remove, [JR.lget(f, :joint)])
                        JR.call(l_joints, :jm_remove, [])
                    end
                end)
                JR.call(JR.get(this, :world), :jm_destroyBody, [JR.get(JR.lget(f, :entry), :body)])
                JR.call(l_it, :jm_remove, [])
                throw(:jcontinue)
            end
            l_config = JR.get(JR.lget(f, :entry), :config)
            if (JR.call(JR.get(l_config, :activationName), :jm_length, []) > 0) do
                l_active = JR.call(p_state, :jm_enabled, [JR.lget(f, :layer), JR.get(l_config, :activationName)])
                if (JR.call(JR.get(JR.lget(f, :entry), :body), :jm_isActive, []) != l_active) do
                    if l_active do
                        JR.call(JR.get(JR.lget(f, :entry), :body), :jm_setTransform, [__MODULE__.jm_center(this, JR.get(JR.lget(f, :layer), :gdObject)), JR.f32(((JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_Angle, [])) * (:math.pi() / 180.0)))])
                        JR.call(JR.get(JR.lget(f, :entry), :body), :jm_setAwake, [true])
                    end
                    JR.call(JR.get(JR.lget(f, :entry), :body), :jm_setActive, [l_active])
                end
                if !l_active do
                    if (JR.get(JR.lget(f, :entry), :dragId) > 0) do
                        __MODULE__.jm_remove(this, JR.get(JR.lget(f, :entry), :dragId))
                        JR.put(JR.lget(f, :entry), :dragId, 0)
                    end
                    JR.call(JR.get(JR.lget(f, :entry), :contacts), :jm_begin, [JR.get(JR.lget(f, :entry), :body)])
                    throw(:jcontinue)
                end
            end
            if JR.get(JR.lget(f, :entry), :trackingContacts) do
                JR.call(JR.get(this, :contactQueries), :jm_add, [JR.lget(f, :entry)])
            end
            if !JR.get(l_config, :draggable) do
                throw(:jcontinue)
            end
            if (((JR.get(JR.lget(f, :entry), :dragId) == 0) && JR.get(p_state, :touchStarted)) && JR.call(p_state, :jm_pointerDown, [JR.get(l_config, :button)])) do
                JR.put(JR.lget(f, :entry), :dragPointer, JR.call(p_state, :jm_physicsPress, [JR.lget(f, :layer)]))
                if (JR.get(JR.lget(f, :entry), :dragPointer) != GDInstructionState.jstatic_NO_PHYSICS_POINTER()) do
                    JR.put(JR.lget(f, :entry), :dragId, __MODULE__.jm_mouse(this, JR.lget(f, :layer), JR.call(p_state, :jm_physicsPointer, [JR.lget(f, :layer), JR.get(JR.lget(f, :entry), :dragPointer), true, true]), JR.call(p_state, :jm_physicsPointer, [JR.lget(f, :layer), JR.get(JR.lget(f, :entry), :dragPointer), true, false]), JR.get(l_config, :force), JR.get(l_config, :frequency), JR.get(l_config, :damping)))
                end
            end
            if (JR.get(JR.lget(f, :entry), :dragId) > 0) do
                if (JR.call(p_state, :jm_pointerDown, [JR.get(l_config, :button)]) && JR.call(p_state, :jm_physicsHeld, [JR.get(JR.lget(f, :entry), :dragPointer)])) do
                    __MODULE__.jm_target(this, JR.get(JR.lget(f, :entry), :dragId), JR.call(p_state, :jm_physicsPointer, [JR.lget(f, :layer), JR.get(JR.lget(f, :entry), :dragPointer), false, true]), JR.call(p_state, :jm_physicsPointer, [JR.lget(f, :layer), JR.get(JR.lget(f, :entry), :dragPointer), false, false]))
                else
                    __MODULE__.jm_remove(this, JR.get(JR.lget(f, :entry), :dragId))
                    JR.put(JR.lget(f, :entry), :dragId, 0)
                end
            end
        end)
        if (p_elapsed <= 0) do
            throw({:jreturn, nil})
        end
        if (JR.get(this, :rate) == 0.0) do
            JR.call(JR.get(this, :world), :jm_clearForces, [])
            throw({:jreturn, nil})
        end
        l_seconds = JR.f32((JR.divide((min(100, p_elapsed) * JR.get(this, :rate)), 1000)))
        JR.jforeach(JR.get(this, :contactQueries), fn jitem -> JR.lset(f, :entry, jitem) end, fn ->
            JR.call(JR.get(JR.lget(f, :entry), :contacts), :jm_begin, [JR.get(JR.lget(f, :entry), :body)])
        end)
        l_steps = min(60, max(1, JR.int32(JR.d2i(:math.ceil((l_seconds * 60.0))))))
        (jloop_n107360 = fn jloop_n107360, l_frameIndex ->
          if (l_frameIndex < l_steps) do
            if !JR.call(JR.get(this, :drives), :jm_isEmpty, []) do
                JR.jforeach(JR.call(JR.get(this, :drives), :jm_keySet, []), fn jitem -> JR.lset(f, :joint, jitem) end, fn ->
                    JR.call(JR.call(JR.get(this, :drives), :jm_get, [JR.lget(f, :joint)]), :jm_step, [JR.lget(f, :joint), JR.fdiv(l_seconds, JR.i2f(l_steps))])
                end)
            end
            if (l_seconds > 0.0) do
                JR.put(this, :inverseStep, JR.f32(JR.fdiv(JR.i2f(l_steps), l_seconds)))
            end
            JR.call(JR.get(this, :pool), :jm_step, [JR.get(this, :world), JR.fdiv(l_seconds, JR.i2f(l_steps)), 8, 4])
            JR.jforeach(JR.get(this, :contactQueries), fn jitem -> JR.lset(f, :entry, jitem) end, fn ->
                JR.call(JR.get(JR.lget(f, :entry), :contacts), :jm_sample, [JR.get(JR.lget(f, :entry), :body)])
            end)
            jloop_n107360.(jloop_n107360, JR.int32(l_frameIndex + 1))
          end
        end
        jloop_n107360.(jloop_n107360, 0))
        JR.call(JR.get(this, :world), :jm_clearForces, [])
        JR.jforeach(JR.call(JR.get(this, :bodies), :jm_keySet, []), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            JR.lset(f, :entry, JR.call(JR.get(this, :bodies), :jm_get, [JR.lget(f, :layer)]))
            if (!JR.call(JR.get(JR.lget(f, :entry), :body), :jm_isActive, []) || (JR.call(JR.get(JR.lget(f, :entry), :body), :jm_getType, []) == BodyType.jstatic_STATIC())) do
                throw(:jcontinue)
            end
            JR.lset(f, :anyType, JR.get(JR.lget(f, :layer), :gdObject))
            JR.lset(f, :position, JR.call(JR.get(JR.lget(f, :entry), :body), :jm_getPosition, []))
            JR.put(JR.lget(f, :entry), :x, JR.jround(((JR.get(JR.lget(f, :position), :x) * JR.get(this, :scale)) - (JR.i2f(JR.get(JR.lget(f, :anyType), :width)) * 0.5))))
            JR.put(JR.lget(f, :entry), :y, JR.jround(((JR.get(JR.lget(f, :position), :y) * JR.get(this, :scale)) - (JR.i2f(JR.get(JR.lget(f, :anyType), :height)) * 0.5))))
            JR.put(JR.lget(f, :entry), :angle, JR.int16(JR.jround(JR.jrem(((JR.call(JR.get(JR.lget(f, :entry), :body), :jm_getAngle, [])) * (180.0 / :math.pi())), 360.0))))
            JR.call(JR.lget(f, :layer), :jm_setPosition, [JR.get(JR.lget(f, :entry), :x), JR.get(JR.lget(f, :entry), :y), JR.call(JR.lget(f, :layer), :jm_getZP, [])])
            if (JR.get(JR.lget(f, :entry), :angle) != JR.call(JR.lget(f, :anyType), :jm_Angle, [])) do
                JR.call(JR.lget(f, :anyType), :jm_setAngle, [JR.get(JR.lget(f, :entry), :angle), JR.lget(f, :layer)])
            end
            JR.call(JR.lget(f, :layer), :jm_updateGDObject, [p_elapsed])
            JR.put(JR.lget(f, :entry), :angle, JR.call(JR.lget(f, :anyType), :jm_Angle, []))
        end)
        JR.jforeach(JR.call(JR.get(this, :cameraTargets), :jm_keySet, []), fn jitem -> JR.lset(f, :camera, jitem) end, fn ->
            l_target = JR.call(JR.get(this, :cameraTargets), :jm_get, [JR.lget(f, :camera)])
            if (JR.call(JR.get(this, :bodies), :jm_containsKey, [l_target]) && !JR.call(l_target, :jm_isDestroyed, [])) do
                l_focus = JR.get(l_target, :gdObject)
                l_util = GDUtil.jm_getInstance()
                JR.call(p_state, :jm_centerWorldView, [JR.lget(f, :camera), JR.int32(JR.int32(JR.call(l_focus, :jm_X, []) + div(JR.get(l_focus, :width), 2)) - div(JR.call(l_util, :jm_SceneWindowWidth, []), 2)), JR.int32(JR.int32(JR.call(l_focus, :jm_Y, []) + div(JR.get(l_focus, :height), 2)) - div(JR.call(l_util, :jm_SceneWindowHeight, []), 2))])
            end
        end)
        JR.call(JR.get(this, :cameraTargets), :jm_clear, [])
    end)
  end
end


