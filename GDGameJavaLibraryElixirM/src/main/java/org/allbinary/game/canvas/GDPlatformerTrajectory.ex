# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
defmodule GDPlatformerTrajectory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_jumpY, 5), do: true
  def jstatic_method?(:jm_peakTime, 4), do: true
  def jstatic_method?(:jm_speedForHeight, 4), do: true
  def jstatic_method?(:jm_crossingTime, 6), do: true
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


  def jm_jumpY(p_time, p_sustain, p_speed, p_gravity, p_maxFall) when is_number(p_time) and is_number(p_sustain) and is_number(p_speed) and is_number(p_gravity) and is_number(p_maxFall) do
    p_time = p_time * 1.0
    p_sustain = p_sustain * 1.0
    p_speed = p_speed * 1.0
    p_gravity = p_gravity * 1.0
    p_maxFall = p_maxFall * 1.0
    JR.method(fn ->
      _ = nil
        if (p_gravity <= 0.0) do
            throw({:jreturn, (-p_speed * p_time)})
        end
        l_fallTime = min(p_time, JR.fdiv(p_maxFall, p_gravity))
        l_falling = ((((p_gravity * l_fallTime) * l_fallTime) / 2.0) + (p_maxFall * ((p_time - l_fallTime))))
        l_held = min(p_time, p_sustain)
        l_decay = min((p_time - l_held), JR.fdiv(p_speed, p_gravity))
        throw({:jreturn, ((l_falling - (p_speed * ((l_held + l_decay)))) + (((p_gravity * l_decay) * l_decay) / 2.0))})
    end)
  end


  def jm_peakTime(p_sustain, p_speed, p_gravity, p_maxFall) when is_number(p_sustain) and is_number(p_speed) and is_number(p_gravity) and is_number(p_maxFall) do
    p_sustain = p_sustain * 1.0
    p_speed = p_speed * 1.0
    p_gravity = p_gravity * 1.0
    p_maxFall = p_maxFall * 1.0
    JR.method(fn ->
      _ = nil
        if (p_gravity <= 0.0) do
            throw({:jreturn, 0.0})
        end
        if (p_speed <= min(p_maxFall, (p_gravity * p_sustain))) do
            throw({:jreturn, JR.fdiv(p_speed, p_gravity)})
        end
        l_peak = (((p_sustain + JR.fdiv(p_speed, p_gravity))) / 2.0)
        if (l_peak <= JR.fdiv(p_maxFall, p_gravity)) do
            throw({:jreturn, l_peak})
        end
        throw({:jreturn, (p_sustain + JR.fdiv(((p_speed - p_maxFall)), p_gravity))})
    end)
  end


  def jm_speedForHeight(p_height, p_sustain, p_gravity, p_maxFall) when is_number(p_height) and is_number(p_sustain) and is_number(p_gravity) and is_number(p_maxFall) do
    p_height = p_height * 1.0
    p_sustain = p_sustain * 1.0
    p_gravity = p_gravity * 1.0
    p_maxFall = p_maxFall * 1.0
    JR.method(fn ->
      _ = nil
        if (p_gravity <= 0.0) do
            throw({:jreturn, 0.0})
        end
        l_energy = ((2 * abs(p_height)) * p_gravity)
        l_heldSpeed = :math.sqrt(l_energy)
        l_change = (p_gravity * p_sustain)
        if (l_heldSpeed <= min(l_change, p_maxFall)) do
            throw({:jreturn, l_heldSpeed})
        end
        l_common = :math.sqrt((2.0 * (((l_change * l_change) + l_energy))))
        if (l_common <= (2.0 * p_maxFall)) do
            throw({:jreturn, (l_common - l_change)})
        end
        throw({:jreturn, ((p_maxFall - l_change) + :math.sqrt(max(0, (((l_change * l_change) + l_energy) - (p_maxFall * p_maxFall)))))})
    end)
  end


  def jm_crossingTime(p_y, p_descending, p_sustain, p_speed, p_gravity, p_maxFall) when is_number(p_y) and is_boolean(p_descending) and is_number(p_sustain) and is_number(p_speed) and is_number(p_gravity) and is_number(p_maxFall) do
    p_y = p_y * 1.0
    p_sustain = p_sustain * 1.0
    p_speed = p_speed * 1.0
    p_gravity = p_gravity * 1.0
    p_maxFall = p_maxFall * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
        if ((p_gravity <= 0.0) || (p_maxFall <= 0.0)) do
            throw({:jreturn, 0.0})
        end
        l_peak = GDPlatformerTrajectory.jm_peakTime(p_sustain, p_speed, p_gravity, p_maxFall)
        if (p_y <= GDPlatformerTrajectory.jm_jumpY(l_peak, p_sustain, p_speed, p_gravity, p_maxFall)) do
            throw({:jreturn, l_peak})
        end
        if (!p_descending && (p_y >= 0.0)) do
            throw({:jreturn, 0.0})
        end
        JR.lset(f, :left, (if p_descending, do: l_peak, else: (0 * 1.0)))
        JR.lset(f, :right, (if p_descending, do: max((p_sustain + JR.fdiv(p_speed, p_gravity)), JR.fdiv(p_maxFall, p_gravity)), else: l_peak))
        if p_descending do
            l_terminalY = GDPlatformerTrajectory.jm_jumpY(JR.lget(f, :right), p_sustain, p_speed, p_gravity, p_maxFall)
            if (p_y >= l_terminalY) do
                throw({:jreturn, (JR.lget(f, :right) + JR.fdiv(((p_y - l_terminalY)), p_maxFall))})
            end
        end
        (jloop_n68074 = fn jloop_n68074, l_i ->
          if (l_i < 48) do
            l_middle = (((JR.lget(f, :left) + JR.lget(f, :right))) / 2.0)
            if (((GDPlatformerTrajectory.jm_jumpY(l_middle, p_sustain, p_speed, p_gravity, p_maxFall) < p_y)) == p_descending) do
                JR.lset(f, :left, l_middle)
            else
                JR.lset(f, :right, l_middle)
            end
            jloop_n68074.(jloop_n68074, JR.int32(l_i + 1))
          end
        end
        jloop_n68074.(jloop_n68074, 0))
        throw({:jreturn, (((JR.lget(f, :left) + JR.lget(f, :right))) / 2.0)})
    end)
  end
end


