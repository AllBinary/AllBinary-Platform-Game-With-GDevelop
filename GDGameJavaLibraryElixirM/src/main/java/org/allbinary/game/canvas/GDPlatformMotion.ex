# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
defmodule GDPlatformMotion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_body), do: GDGameLayer
  def jparam_type(:jm_addLadders), do: BasicArrayList
  def jparam_type(:jm_onLadder), do: GDGameLayer
  def jparam_type(:jm_nearLadder), do: GDGameLayer
  def jparam_type(:jm_addSurfaces), do: BasicArrayList
  def jparam_type(:jm_falling), do: GDGameLayer
  def jparam_type(:jm_grounded), do: GDGameLayer
  def jparam_type(:jm_markFootOrigin), do: GDGameLayer
  def jparam_type(:jm_canJump), do: GDGameLayer
  def jparam_type(:jm_allowJump), do: GDGameLayer
  def jparam_type(:jm_jumpSpeed), do: GDGameLayer
  def jparam_type(:jm_gravity), do: GDGameLayer
  def jparam_type(:jm_maxFall), do: GDGameLayer
  def jparam_type(:jm_sustain), do: GDGameLayer
  def jparam_type(:jm_canCoyoteJump), do: GDGameLayer
  def jparam_type(:jm_jumping), do: GDGameLayer
  def jparam_type(:jm_usesLayerBounds), do: GDGameLayer
  def jparam_type(:jm_horizontalSpeed), do: GDGameLayer
  def jparam_type(:jm_moving), do: GDGameLayer
  def jparam_type(:jm_movingEvenALittle), do: GDGameLayer
  def jparam_type(:jm_maximumSpeed), do: GDGameLayer
  def jparam_type(:jm_dash), do: GDGameLayer
  def jparam_type(:jm_dive), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_WHOLE_OBJECT(), do: JR.static_get(__MODULE__, :WHOLE_OBJECT, fn -> nil end)
  def jstatic_set_WHOLE_OBJECT(value), do: JR.static_put(__MODULE__, :WHOLE_OBJECT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :WHOLE_OBJECT, fn -> jstatic_set_WHOLE_OBJECT(JR.anew(0, 0, "I")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :bodies, nil)
    JR.put(this, :bounds, nil)
    JR.put(this, :surfaces, nil)
    JR.put(this, :ladders, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :bodies, WeakHashMap.jnew())
        JR.rput(this, :bounds, IdentityHashMap.jnew())
        JR.rput(this, :surfaces, J.ArrayList.jnew())
        JR.rput(this, :ladders, J.ArrayList.jnew())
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
            JR.call(JR.get(this, :bodies), :jm_put, [p_layer, GDPlatformMotion_Body.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :bodies), :jm_get, [p_layer])})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :surfaces), :jm_clear, [])
        JR.call(JR.get(this, :ladders), :jm_clear, [])
        JR.call(JR.get(this, :bodies), :jm_clear, [])
        JR.call(JR.get(this, :bounds), :jm_clear, [])
    end)
  end


  def jm_beginFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :surfaces), :jm_clear, [])
        JR.call(JR.get(this, :ladders), :jm_clear, [])
    end)
  end


  def jm_addLadders(this, p_platforms) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :ladders), :jm_add, [p_platforms])
    end)
  end


  def jm_addLadders(this, p_platforms, p_rectangles) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_addLadders(this, p_platforms)
        JR.call(JR.get(this, :bounds), :jm_put, [p_platforms, p_rectangles])
    end)
  end


  def jm_addJumpThroughTiles(this, p_platforms, p_rectangles) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_addSurfaces(this, p_platforms, p_rectangles)
        (jloop_n79685 = fn jloop_n79685, l_i ->
          if (l_i < JR.call(p_platforms, :jm_size, [])) do
            __MODULE__.jm_jumpThrough(this, JR.call(p_platforms, :jm_get, [l_i]), true)
            jloop_n79685.(jloop_n79685, JR.int32(l_i + 1))
          end
        end
        jloop_n79685.(jloop_n79685, 0))
    end)
  end


  def jm_onLadder(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_body(this, p_layer), :climbing)
  end


  def jm_nearLadder(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_mid = JR.add(JR.call(p_layer, :jm_getXP, []), JR.divide(JR.get(JR.get(p_layer, :gdObject), :width), 2))
        JR.jforeach(JR.get(this, :ladders), fn jitem -> JR.lset(f, :list, jitem) end, fn ->
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.lget(f, :list), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_ladder = JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :i)])
                if JR.call(l_ladder, :jm_isDestroyed, []) do
                    throw(:jcontinue)
                end
                if JR.call(JR.get(this, :bounds), :jm_containsKey, [JR.lget(f, :list)]) do
                    l_rectangles = JR.call(JR.get(this, :bounds), :jm_get, [JR.lget(f, :list)])
                    JR.lset(f, :r, 0)
                    JR.jfor(fn -> (JR.lget(f, :r) < JR.alength(l_rectangles)) end, fn -> JR.lset(f, :r, JR.int32(JR.lget(f, :r) + 4)) end, fn ->
                        l_left = JR.add(JR.call(l_ladder, :jm_getXP, []), JR.aget(l_rectangles, JR.lget(f, :r)))
                        l_top = JR.add(JR.call(l_ladder, :jm_getYP, []), JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 1)))
                        if ((((l_mid >= l_left) && (l_mid < JR.int32(l_left + JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 2))))) && (JR.call(p_layer, :jm_getY2, []) > l_top)) && (JR.call(p_layer, :jm_getYP, []) < JR.int32(l_top + JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 3))))) do
                            throw({:jreturn, true})
                        end
                    end)
                    throw(:jcontinue)
                end
                if ((((l_mid >= JR.call(l_ladder, :jm_getXP, [])) && (l_mid < JR.call(l_ladder, :jm_getX2, []))) && (JR.call(p_layer, :jm_getY2, []) > JR.call(l_ladder, :jm_getYP, []))) && (JR.call(p_layer, :jm_getYP, []) < JR.call(l_ladder, :jm_getY2, []))) do
                    throw({:jreturn, true})
                end
            end)
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_addSurfaces(this, p_platforms) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :surfaces), :jm_add, [p_platforms])
    end)
  end


  def jm_contains(this, p_target, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(JR.get(this, :bounds), :jm_keySet, []), fn jitem -> JR.lset(f, :list, jitem) end, fn ->
            if !JR.call(JR.lget(f, :list), :jm_contains, [p_target]) do
                throw(:jcontinue)
            end
            l_rectangles = JR.call(JR.get(this, :bounds), :jm_get, [JR.lget(f, :list)])
            JR.lset(f, :r, 0)
            JR.jfor(fn -> (JR.lget(f, :r) < JR.alength(l_rectangles)) end, fn -> JR.lset(f, :r, JR.int32(JR.lget(f, :r) + 4)) end, fn ->
                l_left = JR.add(JR.call(p_target, :jm_getXP, []), JR.aget(l_rectangles, JR.lget(f, :r)))
                l_top = JR.add(JR.call(p_target, :jm_getYP, []), JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 1)))
                if ((((p_x >= l_left) && (p_x < JR.int32(l_left + JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 2))))) && (p_y >= l_top)) && (p_y < JR.int32(l_top + JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 3))))) do
                    throw({:jreturn, true})
                end
            end)
            throw({:jreturn, false})
        end)
        throw({:jreturn, ((((p_x >= JR.call(p_target, :jm_getXP, [])) && (p_x < JR.call(p_target, :jm_getX2, []))) && (p_y >= JR.call(p_target, :jm_getYP, []))) && (p_y < JR.call(p_target, :jm_getY2, [])))})
    end)
  end


  def jm_addSurfaces(this, p_platforms, p_rectangles) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_addSurfaces(this, p_platforms)
        JR.call(JR.get(this, :bounds), :jm_put, [p_platforms, p_rectangles])
    end)
  end


  def jm_falling(this, p_layer) do
    _ = this
    (JR.get(__MODULE__.jm_body(this, p_layer), :vy) > 0.0)
  end


  def jm_grounded(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_body(this, p_layer), :grounded)
  end


  def jm_markFootOrigin(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_body(this, p_layer), :footOrigin, true)
    end)
  end


  def jm_canJump(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        throw({:jreturn, (!JR.get(l_body, :paused) && ((JR.get(l_body, :canJump) || (JR.get(l_body, :remainingMillis) > 0))))})
    end)
  end


  def jm_allowJump(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(__MODULE__.jm_body(this, p_layer), :canJump, true)
    end)
  end


  def jm_jumpSpeed(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_body(this, p_layer), :jumpSpeed)
  end


  def jm_configureEvaluator(this, p_characters, p_gravity, p_maxFall, p_maxSpeed, p_sustain, p_height) when is_number(p_gravity) and is_number(p_maxFall) and is_number(p_maxSpeed) and is_number(p_sustain) and is_number(p_height) do
    p_gravity = p_gravity * 1.0
    p_maxFall = p_maxFall * 1.0
    p_maxSpeed = p_maxSpeed * 1.0
    p_sustain = p_sustain * 1.0
    p_height = p_height * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.call(p_characters, :jm_size, [])) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_layer = JR.call(p_characters, :jm_get, [JR.lget(f, :index)])
            l_body = __MODULE__.jm_body(this, l_layer)
            if JR.get(l_body, :evaluator) do
                throw(:jcontinue)
            end
            JR.put(l_body, :evaluator, true)
            JR.rput(l_body, :gravity, p_gravity)
            JR.rput(l_body, :maxFall, p_maxFall)
            JR.put(l_body, :maxSpeed, p_maxSpeed)
            __MODULE__.jm_setJumpSustain(this, l_layer, p_sustain)
            __MODULE__.jm_jumpHeight(this, l_layer, p_height)
        end)
    end)
  end


  def jm_gravity(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_body(this, p_layer), :gravity)
  end


  def jm_maxFall(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_body(this, p_layer), :maxFall)
  end


  def jm_sustain(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_body(this, p_layer), :sustainDuration)
  end


  def jm_gravity(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.rput(l_body, :gravity, max(0, p_value))
        JR.put(l_body, :customGravity, true)
    end)
  end


  def jm_maxFall(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.rput(l_body, :maxFall, max(0, p_value))
        JR.put(l_body, :customMaxFall, true)
    end)
  end


  def jm_sustain(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.put(l_body, :sustainDuration, max(0, p_value))
        JR.put(l_body, :customSustain, true)
    end)
  end


  def jm_jumpHeight(this, p_layer, p_height) when is_number(p_height) do
    p_height = p_height * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        __MODULE__.jm_jumpSpeed(this, p_layer, GDPlatformerTrajectory.jm_speedForHeight(p_height, JR.get(l_body, :sustainDuration), JR.get(l_body, :gravity), JR.get(l_body, :maxFall)))
    end)
  end


  def jm_drawJump(this, p_layer, p_painter) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        l_frequency = 30
        l_samples = JR.int32(3 * l_frequency)
        l_x = JR.anew(l_samples, 0, "I")
        l_held = JR.anew(l_samples, 0, "I")
        l_released = JR.anew(l_samples, 0, "I")
        l_speed = __MODULE__.jm_maximumSpeed(this, p_layer)
        (jloop_n84825 = fn jloop_n84825, l_index ->
          if (l_index < l_samples) do
            l_time = JR.fdiv((l_index * 1.0), (l_frequency * 1.0))
            JR.aset(l_x, l_index, JR.int32(JR.jround((l_speed * l_time))))
            JR.aset(l_held, l_index, JR.int32(JR.jround(GDPlatformerTrajectory.jm_jumpY(l_time, JR.get(l_body, :sustainDuration), JR.get(l_body, :jumpSpeed), JR.get(l_body, :gravity), JR.get(l_body, :maxFall)))))
            JR.aset(l_released, l_index, JR.int32(JR.jround(GDPlatformerTrajectory.jm_jumpY(l_time, 0, JR.get(l_body, :jumpSpeed), JR.get(l_body, :gravity), JR.get(l_body, :maxFall)))))
            jloop_n84825.(jloop_n84825, JR.int32(l_index + 1))
          end
        end
        jloop_n84825.(jloop_n84825, 0))
        JR.call(p_painter, :jm_drawBand, [l_x, l_held, l_released])
    end)
  end


  def jm_evaluateJump(this, p_layer, p_property, p_value, p_sustain) when (is_binary(p_property) or is_nil(p_property)) and is_number(p_value) and is_number(p_sustain) do
    p_value = p_value * 1.0
    p_sustain = p_sustain * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        l_speed = JR.get(l_body, :jumpSpeed)
        if (p_property == "JumpY") do
            throw({:jreturn, GDPlatformerTrajectory.jm_jumpY(p_value, p_sustain, l_speed, JR.get(l_body, :gravity), JR.get(l_body, :maxFall))})
        end
        if ((p_property == "JumpPeakTime") || (p_property == "JumpPeakY")) do
            l_peak = GDPlatformerTrajectory.jm_peakTime(p_sustain, l_speed, JR.get(l_body, :gravity), JR.get(l_body, :maxFall))
            throw({:jreturn, (if (p_property == "JumpPeakTime"), do: l_peak, else: GDPlatformerTrajectory.jm_jumpY(l_peak, p_sustain, l_speed, JR.get(l_body, :gravity), JR.get(l_body, :maxFall)))})
        end
        throw({:jreturn, GDPlatformerTrajectory.jm_crossingTime(p_value, (p_property == "JumpDownTime"), p_sustain, l_speed, JR.get(l_body, :gravity), JR.get(l_body, :maxFall))})
    end)
  end


  def jm_jumpSpeed(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.rput(l_body, :jumpSpeed, max(0, p_value))
        JR.put(l_body, :customJumpSpeed, true)
    end)
  end


  def jm_coyoteTime(this, p_layer, p_seconds) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if JR.get(l_body, :initialStep) do
            JR.rput(l_body, :canJump, false)
        end
        JR.put(l_body, :graceMillis, max(0, JR.jround((p_seconds * 1000.0))))
    end)
  end


  def jm_canCoyoteJump(this, p_layer) do
    _ = this
    (JR.get(__MODULE__.jm_body(this, p_layer), :remainingMillis) > 0)
  end


  def jm_jumping(this, p_layer) do
    _ = this
    (!__MODULE__.jm_onLadder(this, p_layer) && (JR.get(__MODULE__.jm_body(this, p_layer), :vy) < 0.0))
  end


  def jm_hasBodies(this) do
    _ = this
    !JR.call(JR.get(this, :bodies), :jm_isEmpty, [])
  end


  def jm_usesLayerBounds(this, p_layer) do
    _ = this
    (JR.call(JR.get(this, :bodies), :jm_containsKey, [p_layer]) && (JR.get(__MODULE__.jm_body(this, p_layer), :maxSpeed) > 0.0))
  end


  def jm_horizontalSpeed(this, p_layer) do
    _ = this
    JR.get(__MODULE__.jm_body(this, p_layer), :vx)
  end


  def jm_moving(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        throw({:jreturn, (((JR.get(l_body, :vx) != 0.0) || (JR.get(l_body, :vy) != 0.0)) || (JR.get(l_body, :move) != 0))})
    end)
  end


  def jm_movingEvenALittle(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        throw({:jreturn, ((JR.get(l_body, :vx) != 0.0) || (JR.get(l_body, :vy) != 0.0))})
    end)
  end


  def jm_setMaximumSpeed(this, p_layer, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_body(this, p_layer), :speedLimit, max(0, p_value))
    end)
  end


  def jm_maximumSpeed(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        throw({:jreturn, (if (JR.get(l_body, :speedLimit) >= 0.0), do: JR.get(l_body, :speedLimit), else: JR.get(l_body, :maxSpeed))})
    end)
  end


  def jm_ignoreControls(this, p_layer, p_ignore) when is_boolean(p_ignore) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(__MODULE__.jm_body(this, p_layer), :ignoreControls, p_ignore)
    end)
  end


  def jm_jumpThrough(this, p_layer, p_jumpThrough) when is_boolean(p_jumpThrough) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(__MODULE__.jm_body(this, p_layer), :jumpThrough, p_jumpThrough)
    end)
  end


  def jm_active(this, p_layer, p_active) when is_boolean(p_active) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_body(this, p_layer), :paused, !p_active)
    end)
  end


  def jm_configureDive(this, p_layer, p_speed, p_gravity, p_limit) when is_number(p_speed) and is_number(p_gravity) and is_number(p_limit) do
    p_speed = p_speed * 1.0
    p_gravity = p_gravity * 1.0
    p_limit = p_limit * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.put(l_body, :diveSpeed, p_speed)
        JR.put(l_body, :diveGravity, p_gravity)
        JR.put(l_body, :diveLimit, p_limit)
    end)
  end


  def jm_configureDash(this, p_layer, p_initial, p_acceleration, p_maximum, p_gravity, p_minimumTime, p_maximumTime) when is_number(p_initial) and is_number(p_acceleration) and is_number(p_maximum) and is_number(p_gravity) and is_number(p_minimumTime) and is_number(p_maximumTime) do
    p_initial = p_initial * 1.0
    p_acceleration = p_acceleration * 1.0
    p_maximum = p_maximum * 1.0
    p_gravity = p_gravity * 1.0
    p_minimumTime = p_minimumTime * 1.0
    p_maximumTime = p_maximumTime * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        JR.put(l_body, :dashInitial, p_initial)
        JR.put(l_body, :dashAcceleration, p_acceleration)
        JR.put(l_body, :dashMax, p_maximum)
        JR.put(l_body, :dashGravity, p_gravity)
        JR.put(l_body, :minDuration, p_minimumTime)
        JR.put(l_body, :maxDuration, p_maximumTime)
    end)
  end


  def jm_dash(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_body(this, p_layer), :dashHeld, true)
    end)
  end


  def jm_dive(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if (((!JR.get(l_body, :paused) && !JR.get(l_body, :grounded)) && !JR.get(l_body, :diving)) && (JR.get(l_body, :vy) != 0.0)) do
            JR.put(l_body, :requestDive, true)
        end
    end)
  end


  def jm_setJumpSustain(this, p_layer, p_seconds) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if !JR.get(l_body, :customSustain) do
            JR.put(l_body, :sustainDuration, max(0, p_seconds))
        end
    end)
  end


  def jm_mapControls(this, p_layer, p_up, p_left, p_down, p_right, p_jump) when (is_binary(p_up) or is_nil(p_up)) and (is_binary(p_left) or is_nil(p_left)) and (is_binary(p_down) or is_nil(p_down)) and (is_binary(p_right) or is_nil(p_right)) and (is_binary(p_jump) or is_nil(p_jump)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(__MODULE__.jm_body(this, p_layer), :controls, JR.afrom([p_up, p_left, p_down, p_right, p_jump]))
    end)
  end


  def jm_remappedControls(this, p_layer, p_state, p_defaults) when is_boolean(p_defaults) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if (JR.alength(JR.get(l_body, :controls)) == 0) do
            if p_defaults do
                __MODULE__.jm_defaultControls(this, p_layer, p_state)
            end
            throw({:jreturn, nil})
        end
        if (JR.get(l_body, :ignoreControls) || JR.get(l_body, :paused)) do
            throw({:jreturn, nil})
        end
        if JR.call(p_state, :jm_held, [JR.aget(JR.get(l_body, :controls), 0)]) do
            __MODULE__.jm_control(this, p_layer, "Up")
        end
        if JR.call(p_state, :jm_held, [JR.aget(JR.get(l_body, :controls), 1)]) do
            __MODULE__.jm_control(this, p_layer, "Left")
        end
        if JR.call(p_state, :jm_held, [JR.aget(JR.get(l_body, :controls), 2)]) do
            __MODULE__.jm_control(this, p_layer, "Down")
        end
        if JR.call(p_state, :jm_held, [JR.aget(JR.get(l_body, :controls), 3)]) do
            __MODULE__.jm_control(this, p_layer, "Right")
        end
        JR.put(l_body, :jumpHeld, JR.call(p_state, :jm_held, [JR.aget(JR.get(l_body, :controls), 4)]))
        if JR.call(p_state, :jm_justPressed, [JR.aget(JR.get(l_body, :controls), 4)]) do
            __MODULE__.jm_control(this, p_layer, "Jump")
        end
    end)
  end


  def jm_defaultControls(this, p_layer, p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if (JR.get(l_body, :ignoreControls) || JR.get(l_body, :paused)) do
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(this, :ladders), :jm_isEmpty, []) do
            if JR.call(p_state, :jm_held, ["Up"]) do
                __MODULE__.jm_control(this, p_layer, "Up")
            end
            if JR.call(p_state, :jm_held, ["Down"]) do
                __MODULE__.jm_control(this, p_layer, "Down")
            end
        end
        if JR.call(p_state, :jm_held, ["Left"]) do
            __MODULE__.jm_control(this, p_layer, "Left")
        end
        if JR.call(p_state, :jm_held, ["Right"]) do
            __MODULE__.jm_control(this, p_layer, "Right")
        end
        JR.put(l_body, :jumpHeld, ((JR.call(p_state, :jm_held, ["Space"]) || JR.call(p_state, :jm_held, ["Up"])) || JR.call(p_state, :jm_held, ["LShift"])))
        if ((JR.call(p_state, :jm_justPressed, ["Space"]) || JR.call(p_state, :jm_justPressed, ["Up"])) || JR.call(p_state, :jm_justPressed, ["LShift"])) do
            __MODULE__.jm_control(this, p_layer, "Jump")
        end
    end)
  end


  def jm_touchControls(this, p_layer, p_state, p_mapper, p_sticks, p_buttons) when (is_binary(p_mapper) or is_nil(p_mapper)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_body = __MODULE__.jm_body(this, p_layer)
        if (JR.get(l_body, :paused) || !JR.call(p_state, :jm_enabled, [p_layer, p_mapper])) do
            JR.put(l_body, :touchJumpHeld, false)
            throw({:jreturn, nil})
        end
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_sticks, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_stick = JR.call(p_sticks, :jm_get, [JR.lget(f, :i)])
            if (JR.call(p_state, :jm_joystick, [l_stick, false]) <= 0.2) do
                throw(:jcontinue)
            end
            l_direction = JR.call(p_state, :jm_joystick, [l_stick, true])
            l_angle = abs(l_direction)
            if (l_angle < 67.5) do
                __MODULE__.jm_control(this, p_layer, "Right")
            end
            if (l_angle > 112.5) do
                __MODULE__.jm_control(this, p_layer, "Left")
            end
            if ((!JR.call(JR.get(this, :ladders), :jm_isEmpty, []) && (l_angle > 22.5)) && (l_angle < 157.5)) do
                __MODULE__.jm_control(this, p_layer, (if (l_direction < 0.0), do: "Up", else: "Down"))
            end
            throw(:jbreak)
        end)
        l_pressed = JR.call(p_state, :jm_pressingAny, [p_buttons])
        if (l_pressed && !JR.get(l_body, :touchJumpHeld)) do
            __MODULE__.jm_control(this, p_layer, "Jump")
        end
        JR.put(l_body, :touchJumpHeld, l_pressed)
        JR.put(l_body, :jumpHeld, JR.bit_or(JR.get(l_body, :jumpHeld), l_pressed))
    end)
  end


  def jm_control(this, p_layer, p_command) when (is_binary(p_command) or is_nil(p_command)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_body = __MODULE__.jm_body(this, p_layer)
        if JR.call("Jump", :jm_equalsIgnoreCase, [p_command]) do
            JR.put(l_body, :jump, true)
            JR.put(l_body, :jumpHeld, true)
        end
        if JR.call("Ladder", :jm_equalsIgnoreCase, [p_command]) do
            JR.put(l_body, :grabLadder, true)
        end
        if JR.call("Up", :jm_equalsIgnoreCase, [p_command]) do
            JR.put(l_body, :climb, -1)
        end
        if JR.call("Down", :jm_equalsIgnoreCase, [p_command]) do
            JR.put(l_body, :climb, 1)
        end
        if JR.call("Right", :jm_equalsIgnoreCase, [p_command]) do
            JR.postinc(l_body, :move, 1, :int32)
        end
        if JR.call("Left", :jm_equalsIgnoreCase, [p_command]) do
            JR.postinc(l_body, :move, -1, :int32)
        end
    end)
  end


  def jm_step(this, p_layer, p_elapsed, p_gravity, p_maxFall, p_jump, p_maxSpeed, p_acceleration, p_deceleration) when is_integer(p_elapsed) and is_number(p_gravity) and is_number(p_maxFall) and is_number(p_jump) and is_number(p_maxSpeed) and is_number(p_acceleration) and is_number(p_deceleration) do
    p_gravity = p_gravity * 1.0
    p_maxFall = p_maxFall * 1.0
    p_jump = p_jump * 1.0
    p_maxSpeed = p_maxSpeed * 1.0
    p_acceleration = p_acceleration * 1.0
    p_deceleration = p_deceleration * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((p_elapsed <= 0) || JR.call(p_layer, :jm_isDestroyed, [])) do
            throw({:jreturn, nil})
        end
        l_body = __MODULE__.jm_body(this, p_layer)
        if !JR.get(l_body, :customJumpSpeed) do
            JR.rput(l_body, :jumpSpeed, p_jump)
        end
        if !JR.get(l_body, :customGravity) do
            JR.rput(l_body, :gravity, p_gravity)
        end
        if !JR.get(l_body, :customMaxFall) do
            JR.rput(l_body, :maxFall, p_maxFall)
        end
        if JR.get(l_body, :paused) do
            throw({:jreturn, nil})
        end
        JR.put(l_body, :maxSpeed, p_maxSpeed)
        l_limit = __MODULE__.jm_maximumSpeed(this, p_layer)
        l_seconds = (min(p_elapsed, 100) / 1000.0)
        if (JR.get(l_body, :remainingMillis) > 0) do
            JR.put(l_body, :remainingMillis, max(0, JR.int64(JR.get(l_body, :remainingMillis) - p_elapsed)))
        end
        l_ladder = (((!JR.call(JR.get(this, :ladders), :jm_isEmpty, []) && (((JR.get(l_body, :climbing) || JR.get(l_body, :grabLadder)) || (JR.get(l_body, :climb) != 0))))) && __MODULE__.jm_nearLadder(this, p_layer))
        JR.put(l_body, :climbing, (l_ladder && ((!JR.get(l_body, :jump) || (JR.get(l_body, :climb) != 0)))))
        JR.put(l_body, :grabLadder, false)
        if JR.get(l_body, :climbing) do
            JR.put(l_body, :jump, false)
            JR.rput(l_body, :canJump, true)
            JR.put(l_body, :sustainLeft, 0.0)
        end
        l_takingOff = (((JR.get(l_body, :canJump) || (JR.get(l_body, :remainingMillis) > 0))) && JR.get(l_body, :jump))
        if l_takingOff do
            JR.put(l_body, :remainingMillis, 0)
            JR.put(l_body, :vy, -JR.get(l_body, :jumpSpeed))
            if JR.get(l_body, :evaluator) do
                JR.put(l_body, :flightTime, 0.0)
                JR.put(l_body, :flightSpeed, JR.get(l_body, :jumpSpeed))
                JR.put(l_body, :flightSustain, JR.get(l_body, :sustainDuration))
            end
            JR.put(l_body, :sustainLeft, JR.get(l_body, :sustainDuration))
            JR.rput(l_body, :canJump, false)
        end
        JR.put(l_body, :jump, false)
        if (!JR.get(l_body, :dashing) && (JR.get(l_body, :move) != 0)) do
            JR.put(l_body, :facing, (if (JR.get(l_body, :move) < 0), do: -1, else: 1))
        end
        if ((JR.get(l_body, :dashHeld) && JR.get(l_body, :dashReady)) && (JR.get(l_body, :maxDuration) > 0.0)) do
            JR.put(l_body, :dashReady, false)
            JR.put(l_body, :dashing, true)
            JR.put(l_body, :dashTime, 0.0)
            JR.put(l_body, :vx, ((JR.get(l_body, :facing) * 1.0) * JR.get(l_body, :dashInitial)))
            JR.put(l_body, :vy, 0.0)
            JR.put(l_body, :remainderY, 0.0)
        end
        if (JR.get(l_body, :dashing) && (((JR.get(l_body, :requestDive) || (JR.get(l_body, :dashTime) >= JR.get(l_body, :maxDuration))) || ((!JR.get(l_body, :dashHeld) && (JR.get(l_body, :dashTime) >= JR.get(l_body, :minDuration))))))) do
            JR.put(l_body, :dashing, false)
        end
        if ((!JR.get(l_body, :dashHeld) && JR.get(l_body, :grounded)) && !JR.get(l_body, :dashing)) do
            JR.put(l_body, :dashReady, true)
        end
        JR.put(l_body, :dashHeld, false)
        if JR.get(l_body, :dashing) do
            JR.put(l_body, :dashTime, (JR.get(l_body, :dashTime) + l_seconds))
            JR.put(l_body, :vx, (JR.get(l_body, :facing) * min(JR.get(l_body, :dashMax), JR.add(abs(JR.get(l_body, :vx)), (JR.get(l_body, :dashAcceleration) * l_seconds)))))
        else
            if (JR.get(l_body, :move) != 0) do
            JR.put(l_body, :vx, max(-l_limit, min(l_limit, JR.add(JR.get(l_body, :vx), ((JR.signum(JR.get(l_body, :move)) * p_acceleration) * l_seconds)))))
        else
            JR.put(l_body, :vx, (JR.signum(JR.get(l_body, :vx)) * max(0, (abs(JR.get(l_body, :vx)) - (p_deceleration * l_seconds)))))
        end
        end
        JR.put(l_body, :move, 0)
        if (JR.get(l_body, :requestDive) && (JR.get(l_body, :diveLimit) > 0.0)) do
            JR.put(l_body, :diving, true)
            JR.put(l_body, :remainingMillis, 0)
            JR.rput(l_body, :canJump, false)
            JR.put(l_body, :vy, JR.get(l_body, :diveSpeed))
            JR.put(l_body, :remainderY, 0.0)
        end
        JR.put(l_body, :requestDive, false)
        if (!JR.get(l_body, :jumpHeld) && JR.get(l_body, :evaluator)) do
            JR.put(l_body, :flightSustain, min(JR.get(l_body, :flightTime), JR.get(l_body, :flightSustain)))
        end
        if (((!JR.get(l_body, :jumpHeld) || (JR.get(l_body, :vy) >= 0.0)) || JR.get(l_body, :dashing)) || JR.get(l_body, :diving)) do
            JR.put(l_body, :sustainLeft, 0.0)
        end
        JR.put(l_body, :jumpHeld, false)
        l_sustained = min(l_seconds, JR.get(l_body, :sustainLeft))
        JR.put(l_body, :sustainLeft, (JR.get(l_body, :sustainLeft) - l_sustained))
        JR.put(l_body, :remainderX, (JR.get(l_body, :remainderX) + (JR.get(l_body, :vx) * l_seconds)))
        if ((((JR.get(l_body, :evaluator) && (JR.get(l_body, :flightSpeed) > 0.0)) && !JR.get(l_body, :diving)) && !JR.get(l_body, :dashing)) && !JR.get(l_body, :climbing)) do
            l_before = GDPlatformerTrajectory.jm_jumpY(JR.get(l_body, :flightTime), JR.get(l_body, :flightSustain), JR.get(l_body, :flightSpeed), JR.get(l_body, :gravity), JR.get(l_body, :maxFall))
            JR.put(l_body, :flightTime, (JR.get(l_body, :flightTime) + l_seconds))
            l_after = GDPlatformerTrajectory.jm_jumpY(JR.get(l_body, :flightTime), JR.get(l_body, :flightSustain), JR.get(l_body, :flightSpeed), JR.get(l_body, :gravity), JR.get(l_body, :maxFall))
            JR.put(l_body, :vy, JR.fdiv(((l_after - l_before)), l_seconds))
            JR.put(l_body, :remainderY, (JR.get(l_body, :remainderY) + (l_after - l_before)))
        else
            JR.put(l_body, :flightSpeed, 0.0)
            JR.put(l_body, :vy, (if JR.get(l_body, :diving), do: min(JR.get(l_body, :diveLimit), (JR.get(l_body, :vy) + (JR.get(l_body, :diveGravity) * l_seconds))), else: min(JR.get(l_body, :maxFall), JR.add(JR.get(l_body, :vy), (((if JR.get(l_body, :dashing), do: JR.get(l_body, :dashGravity), else: JR.get(l_body, :gravity))) * ((l_seconds - l_sustained)))))))
            if JR.get(l_body, :climbing) do
                JR.put(l_body, :vy, ((JR.get(l_body, :climb) * 1.0) * l_limit))
            end
            JR.put(l_body, :remainderY, (JR.get(l_body, :remainderY) + (JR.get(l_body, :vy) * l_seconds)))
        end
        JR.put(l_body, :climb, 0)
        l_dx = JR.int32(JR.d2i(JR.get(l_body, :remainderX)))
        l_dy = JR.int32(JR.d2i(JR.get(l_body, :remainderY)))
        JR.put(l_body, :remainderX, (JR.get(l_body, :remainderX) - (l_dx * 1.0)))
        JR.put(l_body, :remainderY, (JR.get(l_body, :remainderY) - (l_dy * 1.0)))
        l_x = JR.add(JR.call(p_layer, :jm_getXP, []), l_dx)
        JR.lset(f, :y, JR.add(JR.call(p_layer, :jm_getYP, []), l_dy))
        l_height = (JR.call(p_layer, :jm_getY2, []) - JR.call(p_layer, :jm_getYP, []))
        l_wasGrounded = JR.get(l_body, :grounded)
        JR.rput(l_body, :grounded, false)
        JR.jforeach(JR.get(this, :surfaces), fn jitem -> JR.lset(f, :platforms, jitem) end, fn ->
            l_fixed = JR.call(JR.get(this, :bounds), :jm_getOrDefault, [JR.lget(f, :platforms), GDPlatformMotion.jstatic_WHOLE_OBJECT()])
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.lget(f, :platforms), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_platform = JR.call(JR.lget(f, :platforms), :jm_get, [JR.lget(f, :i)])
                if ((l_platform == p_layer) || JR.call(l_platform, :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                l_field = (JR.get(l_platform, :field) != GDMarchingField.jstatic_EMPTY())
                l_grid = (JR.get(l_platform, :grid) != GDMutableGrid.jstatic_EMPTY())
                l_rectangles = (if l_field, do: JR.call(JR.get(l_platform, :field), :jm_hitboxes, []), else: (if l_grid, do: JR.get(JR.get(l_platform, :grid), :bounds), else: l_fixed))
                l_whole = (JR.alength(l_rectangles) == 0)
                if (((l_field || l_grid)) && l_whole) do
                    throw(:jcontinue)
                end
                JR.lset(f, :r, 0)
                JR.jfor(fn -> (JR.lget(f, :r) < max(4, JR.alength(l_rectangles))) end, fn -> JR.lset(f, :r, JR.int32(JR.lget(f, :r) + 4)) end, fn ->
                    l_left = JR.add(((if l_field, do: 0, else: JR.call(l_platform, :jm_getXP, []))), ((if l_whole, do: 0, else: JR.aget(l_rectangles, JR.lget(f, :r)))))
                    l_right = (if l_whole, do: JR.call(l_platform, :jm_getX2, []), else: JR.int32(l_left + JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 2))))
                    if ((l_x >= l_right) || (JR.add(JR.call(p_layer, :jm_getX2, []), l_dx) <= l_left)) do
                        throw(:jcontinue)
                    end
                    l_top = JR.add(((if l_field, do: 0, else: JR.call(l_platform, :jm_getYP, []))), ((if l_whole, do: 0, else: JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 1)))))
                    l_bottom = (if l_whole, do: JR.call(l_platform, :jm_getY2, []), else: JR.int32(l_top + JR.aget(l_rectangles, JR.int32(JR.lget(f, :r) + 3))))
                    l_footAtTop = ((JR.get(l_body, :initialStep) && JR.get(l_body, :footOrigin)) && (JR.call(p_layer, :jm_getYP, []) == l_top))
                    l_startsOnFloor = (((((JR.get(l_body, :initialStep) || l_grid)) && !JR.get(__MODULE__.jm_body(this, l_platform), :jumpThrough)) && ((l_footAtTop || (JR.add(JR.call(p_layer, :jm_getYP, []), div(l_height, 2)) <= l_top)))) && (JR.call(p_layer, :jm_getY2, []) > l_top))
                    if (((JR.get(l_body, :vy) >= 0.0) && (((JR.call(p_layer, :jm_getY2, []) <= l_top) || l_startsOnFloor))) && (JR.int32(JR.lget(f, :y) + l_height) >= l_top)) do
                        JR.lset(f, :y, JR.int32(l_top - l_height))
                        JR.put(l_body, :flightSpeed, 0.0)
                        JR.rput(l_body, :grounded, true)
                        JR.put(l_body, :diving, false)
                        JR.rput(l_body, :canJump, true)
                        JR.put(l_body, :vy, 0.0)
                        JR.put(l_body, :remainderY, 0.0)
                    else
                        if (((!JR.get(__MODULE__.jm_body(this, l_platform), :jumpThrough) && (JR.get(l_body, :vy) < 0.0)) && (JR.call(p_layer, :jm_getYP, []) >= l_bottom)) && (JR.lget(f, :y) <= l_bottom)) do
                        JR.lset(f, :y, l_bottom)
                        JR.put(l_body, :flightSpeed, 0.0)
                        JR.put(l_body, :vy, 0.0)
                        JR.put(l_body, :remainderY, 0.0)
                    end
                    end
                end)
            end)
        end)
        if JR.get(l_body, :grounded) do
            JR.put(l_body, :remainingMillis, 0)
        else
            if ((l_wasGrounded && !l_takingOff) && (JR.get(l_body, :graceMillis) >= 0)) do
            JR.rput(l_body, :canJump, false)
            JR.put(l_body, :remainingMillis, JR.get(l_body, :graceMillis))
        end
        end
        JR.put(l_body, :initialStep, false)
        JR.call(p_layer, :jm_setPosition, [l_x, JR.lget(f, :y), JR.call(p_layer, :jm_getZP, [])])
        JR.call(p_layer, :jm_updateGDObject, [p_elapsed])
    end)
  end
end


