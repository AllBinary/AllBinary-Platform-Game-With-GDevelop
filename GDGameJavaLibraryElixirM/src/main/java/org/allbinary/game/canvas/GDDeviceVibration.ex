# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
defmodule GDDeviceVibration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_installPlatform, 1), do: true
  def jstatic_method?(:jm_installDisplay, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_startPattern), do: String
  def jparam_type(_), do: nil

def jstatic_output(), do: JR.static_get(__MODULE__, :output, fn -> nil end)
  def jstatic_set_output(value), do: JR.static_put(__MODULE__, :output, value)
def jstatic_platformInstalled(), do: JR.static_get(__MODULE__, :platformInstalled, fn -> false end)
  def jstatic_set_platformInstalled(value), do: JR.static_put(__MODULE__, :platformInstalled, value)
def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :output, fn -> jstatic_set_output(Output.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(JR.anew(0, 0, "I")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :pattern, nil)
    JR.put(this, :index, 0)
    JR.put(this, :remaining, 0)
    JR.put(this, :pulseCount, 0)
    JR.put(this, :lastPulse, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pattern, GDDeviceVibration.jstatic_EMPTY())
        
        
        
        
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


  def jm_installPlatform(p_output) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDDeviceVibration.jstatic_set_output(p_output)
        GDDeviceVibration.jstatic_set_platformInstalled(true)
    end)
  end


  def jm_installDisplay(p_output) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if !GDDeviceVibration.jstatic_platformInstalled() do
            GDDeviceVibration.jstatic_set_output(p_output)
        end
    end)
  end


  def jm_pulseCount(this) do
    _ = this
    JR.get(this, :pulseCount)
  end


  def jm_lastPulse(this) do
    _ = this
    JR.get(this, :lastPulse)
  end


  def jm_active(this) do
    _ = this
    (JR.get(this, :index) < JR.alength(JR.get(this, :pattern)))
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if __MODULE__.jm_active(this) do
            JR.call(GDDeviceVibration.jstatic_output(), :jm_vibrate, [0])
        end
        JR.rput(this, :pattern, GDDeviceVibration.jstatic_EMPTY())
        JR.put(this, :index, 0)
        JR.put(this, :remaining, 0)
    end)
  end


  def jm_start(this, p_duration) when is_integer(p_duration) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_stop(this)
        if (p_duration > 0) do
            __MODULE__.jm_play(this, JR.afrom([p_duration]))
        end
    end)
  end


  def jm_startPattern(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_parts = JR.call(p_text, :jm_split, [",", -1])
        l_values = JR.anew(JR.alength(l_parts), 0, "I")
        (jloop_n66854 = fn jloop_n66854, l_i ->
          if (l_i < JR.alength(l_parts)) do
            try do
                JR.aset(l_values, l_i, max(0, JR.parse_integer(JR.call(JR.aget(l_parts, l_i), :jm_trim, []), 10, 32)))
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                            JR.lset(f, :invalid, jexception)
                throw({:jreturn, nil})
                        true -> throw({:jexception, jexception})
                    end
            end
            jloop_n66854.(jloop_n66854, JR.int32(l_i + 1))
          end
        end
        jloop_n66854.(jloop_n66854, 0))
        __MODULE__.jm_stop(this)
        __MODULE__.jm_play(this, l_values)
    end)
  end


  def jm_play(this, p_values) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pattern, p_values)
        JR.put(this, :remaining, JR.aget(p_values, 0))
        __MODULE__.jm_advance(this, 0, true)
    end)
  end


  def jm_advance(this, p_elapsed) when is_integer(p_elapsed) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_elapsed > 0) do
            __MODULE__.jm_advance(this, p_elapsed, false)
        end
    end)
  end


  def jm_advance(this, p_elapsed, p_starting) when is_integer(p_elapsed) and is_boolean(p_starting) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_active(this) do
            throw({:jreturn, nil})
        end
        l_previous = JR.get(this, :index)
        JR.lset(f, :delta, max(0, p_elapsed))
        JR.jwhile(fn -> (__MODULE__.jm_active(this) && (JR.lget(f, :delta) >= JR.get(this, :remaining))) end, fn ->
            JR.lset(f, :delta, JR.int64(JR.lget(f, :delta) - JR.get(this, :remaining)))
            JR.postinc(this, :index, 1, :int32)
            if __MODULE__.jm_active(this) do
                JR.put(this, :remaining, JR.aget(JR.get(this, :pattern), JR.get(this, :index)))
            end
        end)
        if !__MODULE__.jm_active(this) do
            throw({:jreturn, nil})
        end
        JR.put(this, :remaining, JR.int32(JR.get(this, :remaining) - JR.int32(JR.lget(f, :delta))))
        if (((Bitwise.band(JR.get(this, :index), 1)) == 0) && (((l_previous != JR.get(this, :index)) || p_starting))) do
            JR.postinc(this, :pulseCount, 1, :int32)
            JR.put(this, :lastPulse, JR.aget(JR.get(this, :pattern), JR.get(this, :index)))
            JR.call(GDDeviceVibration.jstatic_output(), :jm_vibrate, [JR.get(this, :remaining)])
        end
    end)
  end
end


