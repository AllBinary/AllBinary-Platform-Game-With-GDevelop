# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
defmodule GDCurvePath do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_speed), do: GDGameLayer
  def jparam_type(:jm_angle), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :paths, nil)
    JR.put(this, :motions, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :paths, J.HashMap.jnew())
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


  def jm_create(this, p_name, p_svg) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_svg) or is_nil(p_svg)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_track = Track.jnew()
        JR.call(l_track, :jm_parse, [p_svg])
        JR.call(JR.get(this, :paths), :jm_put, [p_name, l_track])
    end)
  end


  def jm_endpoint(this, p_name, p_horizontal) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :paths), :jm_containsKey, [p_name]) do
            throw({:jreturn, 0.0})
        end
        l_track = JR.call(JR.get(this, :paths), :jm_get, [p_name])
        throw({:jreturn, (if p_horizontal, do: JR.get(l_track, :x), else: JR.get(l_track, :y))})
    end)
  end


  def jm_scale(this, p_name, p_x, p_y) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_result = Track.jnew()
        JR.jforeach(JR.get(JR.call(JR.get(this, :paths), :jm_get, [p_name]), :points), fn jitem -> JR.lset(f, :point, jitem) end, fn ->
            JR.call(l_result, :jm_add, [(p_x * JR.aget(JR.lget(f, :point), 0)), (p_y * JR.aget(JR.lget(f, :point), 1))])
        end)
        JR.call(JR.get(this, :paths), :jm_put, [p_name, l_result])
    end)
  end


  def jm_assign(this, p_owner, p_name, p_repeat) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_repeat) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :motions), :jm_put, [p_owner, GDCurvePath_Motion.jnew(JR.call(JR.get(this, :paths), :jm_get, [p_name]), p_owner, p_repeat)])
    end)
  end


  def jm_position(this, p_owner, p_offset) when is_number(p_offset) do
    p_offset = p_offset * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :motions), :jm_containsKey, [p_owner]) do
            JR.put(JR.call(JR.get(this, :motions), :jm_get, [p_owner]), :offset, JR.int32(JR.d2i(p_offset)))
        end
    end)
  end


  def jm_accelerate(this, p_owner, p_target, p_amount) when is_number(p_target) and is_number(p_amount) do
    p_target = p_target * 1.0
    p_amount = p_amount * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [p_owner]) do
            throw({:jreturn, nil})
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [p_owner])
        JR.rput(l_motion, :target, p_target)
        JR.rput(l_motion, :acceleration, abs(p_amount))
    end)
  end


  def jm_speed(this, p_owner) do
    _ = this
    (if JR.call(JR.get(this, :motions), :jm_containsKey, [p_owner]), do: JR.get(JR.call(JR.get(this, :motions), :jm_get, [p_owner]), :speed), else: 0)
  end


  def jm_angle(this, p_owner) do
    _ = this
    (if JR.call(JR.get(this, :motions), :jm_containsKey, [p_owner]), do: JR.get(JR.call(JR.get(this, :motions), :jm_get, [p_owner]), :angle), else: 0)
  end


  def jm_step(this, p_layer, p_delta) when is_integer(p_delta) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :motions), :jm_containsKey, [p_layer]) do
            throw({:jreturn, nil})
        end
        l_motion = JR.call(JR.get(this, :motions), :jm_get, [p_layer])
        l_change = ((JR.get(l_motion, :acceleration) * p_delta) / 1000.0)
        JR.rput(l_motion, :speed, JR.like(JR.get(l_motion, :speed), JR.add(JR.get(l_motion, :speed), max(-l_change, min(l_change, (JR.get(l_motion, :target) - JR.get(l_motion, :speed)))))))
        l_track = JR.get(l_motion, :track)
        JR.put(l_motion, :offset, JR.int32(JR.get(l_motion, :offset) + ((JR.get(l_motion, :speed) * p_delta) / 1000.0)))
        if JR.get(l_motion, :repeat) do
            JR.put(l_motion, :offset, JR.int32(JR.d2i(((JR.get(l_motion, :offset) * 1.0) - (:math.floor(JR.idiv(JR.get(l_motion, :offset), JR.alength(l_track))) * (JR.alength(l_track) * 1.0))))))
        else
            JR.put(l_motion, :offset, max(0, min(JR.alength(l_track), JR.get(l_motion, :offset))))
        end
        JR.lset(f, :high, JR.int32(JR.call(JR.get(l_track, :points), :jm_size, []) - 1))
        JR.lset(f, :low, 0)
        JR.jwhile(fn -> (JR.int32(JR.lget(f, :high) - JR.lget(f, :low)) > 1) end, fn ->
            l_middle = div((JR.int32(JR.lget(f, :high) + JR.lget(f, :low))), 2)
            if (JR.aget(JR.call(JR.get(l_track, :points), :jm_get, [l_middle]), 2) < JR.get(l_motion, :offset)) do
                JR.lset(f, :low, l_middle)
            else
                JR.lset(f, :high, l_middle)
            end
        end)
        l_a = JR.call(JR.get(l_track, :points), :jm_get, [JR.lget(f, :low)])
        l_b = JR.call(JR.get(l_track, :points), :jm_get, [JR.lget(f, :high)])
        l_t = JR.fdiv((((JR.get(l_motion, :offset) * 1.0) - JR.aget(l_a, 2))), max(0.000001, (JR.aget(l_b, 2) - JR.aget(l_a, 2))))
        JR.rput(l_motion, :angle, (((:math.atan2((JR.aget(l_b, 1) - JR.aget(l_a, 1)), (JR.aget(l_b, 0) - JR.aget(l_a, 0)))) * (180.0 / :math.pi())) + (((if (JR.get(l_motion, :speed) < 0), do: 180, else: 0)) * 1.0)))
        if (JR.get(l_motion, :angle) < 0) do
            JR.rput(l_motion, :angle, JR.like(JR.get(l_motion, :angle), JR.add(JR.get(l_motion, :angle), 360)))
        end
        JR.call(JR.get(p_layer, :gdObject), :jm_setX, [JR.int32(JR.jround(JR.add(JR.add(JR.get(l_motion, :x), JR.aget(l_a, 0)), (((JR.aget(l_b, 0) - JR.aget(l_a, 0))) * l_t))))])
        JR.call(JR.get(p_layer, :gdObject), :jm_setY, [JR.int32(JR.jround(JR.add(JR.add(JR.get(l_motion, :y), JR.aget(l_a, 1)), (((JR.aget(l_b, 1) - JR.aget(l_a, 1))) * l_t))))])
        JR.call(p_layer, :jm_updatePosition, [])
    end)
  end
end


