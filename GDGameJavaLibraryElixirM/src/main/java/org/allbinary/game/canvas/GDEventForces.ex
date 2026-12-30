# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
defmodule GDEventForces do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_speed), do: GDGameLayer
  def jparam_type(:jm_angle), do: GDGameLayer
  def jparam_type(:jm_stop), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :motions, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :motions, WeakHashMap.jnew())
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


  def jm_setVelocity(this, p_layer, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_motion = GDEventForces_Motion.jnew()
        JR.rput(l_motion, :vx, p_x)
        JR.rput(l_motion, :vy, p_y)
        JR.call(JR.get(this, :motions), :jm_put, [JR.get(p_layer, :gdObject), l_motion])
    end)
  end


  def jm_add(this, p_layer, p_degrees, p_speed) when is_number(p_degrees) and is_number(p_speed) do
    p_degrees = p_degrees * 1.0
    p_speed = p_speed * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            JR.call(JR.get(this, :motions), :jm_put, [JR.get(p_layer, :gdObject), GDEventForces_Motion.jnew()])
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        JR.rput(l_motion, :vx, JR.like(JR.get(l_motion, :vx), JR.add(JR.get(l_motion, :vx), (:math.cos(((p_degrees) * (:math.pi() / 180.0))) * p_speed))))
        JR.rput(l_motion, :vy, JR.like(JR.get(l_motion, :vy), JR.add(JR.get(l_motion, :vy), (:math.sin(((p_degrees) * (:math.pi() / 180.0))) * p_speed))))
    end)
  end


  def jm_speed(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            throw({:jreturn, 0.0})
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        throw({:jreturn, JR.hypot(JR.get(l_motion, :vx), JR.get(l_motion, :vy))})
    end)
  end


  def jm_angle(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            throw({:jreturn, (JR.call(JR.get(p_layer, :gdObject), :jm_ForceAngle, []) * 1.0)})
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        throw({:jreturn, JR.jrem(((360.0 + ((:math.atan2(JR.get(l_motion, :vy), JR.get(l_motion, :vx))) * (180.0 / :math.pi())))), 360.0)})
    end)
  end


  def jm_reflectNormal(this, p_layer, p_nx, p_ny) when is_number(p_nx) and is_number(p_ny) do
    p_nx = p_nx * 1.0
    p_ny = p_ny * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            throw({:jreturn, nil})
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        l_dot = JR.add((JR.get(l_motion, :vx) * p_nx), (JR.get(l_motion, :vy) * p_ny))
        if (l_dot >= 0.0) do
            throw({:jreturn, nil})
        end
        JR.rput(l_motion, :vx, JR.like(JR.get(l_motion, :vx), (JR.get(l_motion, :vx) - ((2.0 * l_dot) * p_nx))))
        JR.rput(l_motion, :vy, JR.like(JR.get(l_motion, :vy), (JR.get(l_motion, :vy) - ((2.0 * l_dot) * p_ny))))
        JR.rput(l_motion, :xFraction, 0)
        JR.rput(l_motion, :yFraction, 0)
    end)
  end


  def jm_reflect(this, p_layer, p_horizontal, p_sign) when is_boolean(p_horizontal) and is_integer(p_sign) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            throw({:jreturn, nil})
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        if p_horizontal do
            JR.rput(l_motion, :vx, (p_sign * JR.jabs(JR.get(l_motion, :vx))))
            JR.rput(l_motion, :xFraction, 0)
        else
            JR.rput(l_motion, :vy, (p_sign * JR.jabs(JR.get(l_motion, :vy))))
            JR.rput(l_motion, :yFraction, 0)
        end
    end)
  end


  def jm_stop(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :motions), :jm_remove, [JR.get(p_layer, :gdObject)])
        JR.call(p_layer, :jm_StopForce, [])
    end)
  end


  def jm_impulse(this, p_layer, p_degrees, p_speed, p_elapsed) when is_number(p_degrees) and is_number(p_speed) and is_integer(p_elapsed) do
    p_degrees = p_degrees * 1.0
    p_speed = p_speed * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_elapsed <= 0) || JR.call(p_layer, :jm_isDestroyed, [])) do
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            JR.call(JR.get(this, :motions), :jm_put, [JR.get(p_layer, :gdObject), GDEventForces_Motion.jnew()])
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        l_distance = ((p_speed * (p_elapsed * 1.0)) / 1000.0)
        __MODULE__.jm_advance(this, p_layer, l_motion, (:math.cos(((p_degrees) * (:math.pi() / 180.0))) * l_distance), (:math.sin(((p_degrees) * (:math.pi() / 180.0))) * l_distance), p_elapsed)
    end)
  end


  def jm_component(this, p_layer, p_horizontal, p_frame) when is_boolean(p_horizontal) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        if (l_motion == nil) do
            throw({:jreturn, 0.0})
        end
        l_base = (if p_horizontal, do: JR.get(l_motion, :vx), else: JR.get(l_motion, :vy))
        if (JR.get(l_motion, :impulseFrame) != p_frame) do
            throw({:jreturn, l_base})
        end
        throw({:jreturn, JR.add(l_base, ((if p_horizontal, do: JR.get(l_motion, :frameX), else: JR.get(l_motion, :frameY))))})
    end)
  end


  def jm_impulseXY(this, p_layer, p_vx, p_vy, p_elapsed) when is_number(p_vx) and is_number(p_vy) and is_integer(p_elapsed) do
    p_vx = p_vx * 1.0
    p_vy = p_vy * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_moveBy(this, p_layer, ((p_vx * (p_elapsed * 1.0)) / 1000.0), ((p_vy * (p_elapsed * 1.0)) / 1000.0), p_elapsed)
    end)
  end


  def jm_impulseXY(this, p_layer, p_vx, p_vy, p_elapsed, p_frame) when is_number(p_vx) and is_number(p_vy) and is_integer(p_elapsed) and is_integer(p_frame) do
    p_vx = p_vx * 1.0
    p_vy = p_vy * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_impulseXY(this, p_layer, p_vx, p_vy, p_elapsed)
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        if (JR.get(l_motion, :impulseFrame) != p_frame) do
            JR.rput(l_motion, :frameX, 0)
            JR.rput(l_motion, :frameY, 0)
            JR.rput(l_motion, :impulseFrame, p_frame)
        end
        JR.rput(l_motion, :frameX, JR.like(JR.get(l_motion, :frameX), JR.add(JR.get(l_motion, :frameX), p_vx)))
        JR.rput(l_motion, :frameY, JR.like(JR.get(l_motion, :frameY), JR.add(JR.get(l_motion, :frameY), p_vy)))
    end)
  end


  def jm_moveBy(this, p_layer, p_dx, p_dy, p_elapsed) when is_number(p_dx) and is_number(p_dy) and is_integer(p_elapsed) do
    p_dx = p_dx * 1.0
    p_dy = p_dy * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            JR.call(JR.get(this, :motions), :jm_put, [JR.get(p_layer, :gdObject), GDEventForces_Motion.jnew()])
        end
        __MODULE__.jm_advance(this, p_layer, JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)]), p_dx, p_dy, p_elapsed)
    end)
  end


  def jm_rotate(this, p_layer, p_degrees) when is_number(p_degrees) do
    p_degrees = p_degrees * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            JR.call(JR.get(this, :motions), :jm_put, [JR.get(p_layer, :gdObject), GDEventForces_Motion.jnew()])
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(p_layer, :gdObject)])
        JR.rput(l_motion, :angleFraction, JR.like(JR.get(l_motion, :angleFraction), JR.add(JR.get(l_motion, :angleFraction), p_degrees)))
        l_turn = JR.int32(JR.jround(JR.get(l_motion, :angleFraction)))
        JR.rput(l_motion, :angleFraction, JR.like(JR.get(l_motion, :angleFraction), (JR.get(l_motion, :angleFraction) - l_turn)))
        if (l_turn != 0) do
            JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16((JR.int32(JR.int32(JR.call(JR.get(p_layer, :gdObject), :jm_Angle, [])) + l_turn))), p_layer])
        end
    end)
  end


  def jm_advance(this, p_layer, p_motion, p_x, p_y, p_elapsed) when is_number(p_x) and is_number(p_y) and is_integer(p_elapsed) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(p_motion, :xFraction, JR.like(JR.get(p_motion, :xFraction), JR.add(JR.get(p_motion, :xFraction), p_x)))
        JR.rput(p_motion, :yFraction, JR.like(JR.get(p_motion, :yFraction), JR.add(JR.get(p_motion, :yFraction), p_y)))
        l_dx = JR.int32(JR.jround(JR.get(p_motion, :xFraction)))
        l_dy = JR.int32(JR.jround(JR.get(p_motion, :yFraction)))
        JR.rput(p_motion, :xFraction, JR.like(JR.get(p_motion, :xFraction), (JR.get(p_motion, :xFraction) - l_dx)))
        JR.rput(p_motion, :yFraction, JR.like(JR.get(p_motion, :yFraction), (JR.get(p_motion, :yFraction) - l_dy)))
        JR.call(p_layer, :jm_setPosition, [JR.add(JR.call(p_layer, :jm_getXP, []), l_dx), JR.add(JR.call(p_layer, :jm_getYP, []), l_dy), JR.call(p_layer, :jm_getZP, [])])
        JR.call(p_layer, :jm_updateGDObject, [p_elapsed])
    end)
  end


  def jm_step(this, p_layers, p_elapsed) when is_integer(p_elapsed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_elapsed <= 0) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(p_layers, :jm_get, [JR.lget(f, :i)])
            if (!JR.call(JR.get(this, :motions), :jm_containsKey, [JR.get(l_layer, :gdObject)]) || JR.call(l_layer, :jm_isDestroyed, [])) do
                throw(:jcontinue)
            end
            l_motion = JR.call(JR.get(this, :motions), :jm_get, [JR.get(l_layer, :gdObject)])
            __MODULE__.jm_advance(this, l_layer, l_motion, ((JR.get(l_motion, :vx) * p_elapsed) / 1000.0), ((JR.get(l_motion, :vy) * p_elapsed) / 1000.0), p_elapsed)
        end)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :motions), :jm_clear, [])
    end)
  end
end


