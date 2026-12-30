# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule Fade do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :channels, nil)
    JR.put(this, :index, 0)
    JR.put(this, :channel, nil)
    JR.put(this, :initial, 0)
    JR.put(this, :target, 0)
    JR.put(this, :start, 0)
    JR.put(this, :duration, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.put(this, :start, :os.system_time(:millisecond))
        
    nil
  end


  def jnew(p_channels, p_index, p_target, p_duration) when is_integer(p_index) and is_integer(p_target) and is_integer(p_duration) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_channels, p_index, p_target, p_duration)
    this
  end

  def jinit(this, p_channels, p_index, p_target, p_duration) when is_integer(p_index) and is_integer(p_target) and is_integer(p_duration) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :channels, p_channels)
        JR.put(this, :index, p_index)
        JR.rput(this, :channel, JR.call(p_channels, :jm_get, [p_index]))
        JR.put(this, :initial, JR.get(JR.get(this, :channel), :volume))
        JR.put(this, :target, max(0, min(100, p_target)))
        JR.put(this, :duration, p_duration)
    end)
  end


  def jm_step(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :channels), :jm_get, [JR.get(this, :index)]) != JR.get(this, :channel)) do
            throw({:jreturn, true})
        end
        l_ratio = (if (JR.get(this, :duration) <= 0), do: 1, else: min(1, JR.fdiv(max(0, JR.int64(p_now - JR.get(this, :start))), (JR.get(this, :duration) * 1.0))))
        l_volume = JR.int32(JR.jround(((JR.get(this, :initial) * 1.0) + (((JR.int32(JR.get(this, :target) - JR.get(this, :initial))) * 1.0) * l_ratio))))
        JR.call(JR.get(this, :channel), :jm_setVolume, [l_volume])
        JR.put(JR.get(this, :channel), :volumeFraction, 0.0)
        throw({:jreturn, (l_ratio >= 1.0)})
    end)
  end
end


