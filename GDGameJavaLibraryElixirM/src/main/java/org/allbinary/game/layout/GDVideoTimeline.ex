# Generated Code Do Not Modify
# package org.allbinary.game.layout

# Playback clock for an imported silent clip with equally sized strips of video frames. 
defmodule GDVideoTimeline do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDVideoTimeline.jnew(0, 1, 1, false, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :frames, 0)
    JR.put(this, :stripSize, 0)
    JR.put(this, :rate, 0.0)
    JR.put(this, :time, 0.0)
    JR.put(this, :playing, false)
    JR.put(this, :loop, false)
    JR.put(this, :muted, false)
    JR.put(this, :toggleHeld, false)
    JR.put(this, :playingAtToggle, false)
    JR.put(this, :volume, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_frames, p_stripSize, p_rate, p_loop, p_volume) when is_integer(p_frames) and is_integer(p_stripSize) and is_number(p_rate) and is_boolean(p_loop) and is_number(p_volume) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_frames, p_stripSize, p_rate, p_loop, p_volume)
    this
  end

  def jinit(this, p_frames, p_stripSize, p_rate, p_loop, p_volume) when is_integer(p_frames) and is_integer(p_stripSize) and is_number(p_rate) and is_boolean(p_loop) and is_number(p_volume) do
    p_rate = p_rate * 1.0
    p_volume = p_volume * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if (((p_frames < 0) || (p_stripSize < 1)) || !((p_rate > 0.0))) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Invalid video dimensions")})
        end
        JR.put(this, :frames, p_frames)
        JR.put(this, :stripSize, p_stripSize)
        JR.put(this, :rate, p_rate)
        JR.put(this, :loop, p_loop)
        JR.put(this, :volume, max(0, min(100, p_volume)))
    end)
  end


  def jm_toggleRequested(this, p_down) when is_boolean(p_down) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_edge = ((p_down && !JR.get(this, :toggleHeld)) && (JR.get(this, :frames) > 0))
        if l_edge do
            JR.put(this, :playingAtToggle, JR.get(this, :playing))
        end
        JR.put(this, :toggleHeld, (p_down && (JR.get(this, :frames) > 0)))
        throw({:jreturn, l_edge})
    end)
  end


  def jm_play(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :frames) == 0) do
            throw({:jreturn, nil})
        end
        if (JR.get(this, :time) >= __MODULE__.jm_duration(this)) do
            JR.put(this, :time, 0.0)
        end
        JR.put(this, :playing, true)
    end)
  end


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :playing, false)
    end)
  end


  def jm_playing(this) do
    _ = this
    JR.get(this, :playing)
  end


  def jm_wasPlaying(this) do
    _ = this
    JR.get(this, :playingAtToggle)
  end


  def jm_looping(this) do
    _ = this
    JR.get(this, :loop)
  end


  def jm_muted(this) do
    _ = this
    JR.get(this, :muted)
  end


  def jm_loop(this, p_enabled) when is_boolean(p_enabled) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :frames) > 0) do
            JR.put(this, :loop, p_enabled)
        end
    end)
  end


  def jm_mute(this, p_enabled) when is_boolean(p_enabled) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :frames) > 0) do
            JR.put(this, :muted, p_enabled)
        end
    end)
  end


  def jm_volume(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :frames) > 0) do
            JR.put(this, :volume, max(0, min(100, p_value)))
        end
    end)
  end


  def jm_volume(this) do
    _ = this
    JR.get(this, :volume)
  end


  def jm_duration(this) do
    _ = this
    JR.fdiv((JR.get(this, :frames) * 1.0), JR.get(this, :rate))
  end


  def jm_time(this) do
    _ = this
    JR.get(this, :time)
  end


  def jm_seek(this, p_seconds) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :frames) > 0) && !J.Double.jm_isNaN(p_seconds)) do
            JR.put(this, :time, max(0, min(__MODULE__.jm_duration(this), p_seconds)))
        end
    end)
  end


  def jm_advance(this, p_milliseconds) when is_integer(p_milliseconds) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :playing) || (p_milliseconds <= 0)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :time, (JR.get(this, :time) + ((p_milliseconds * 1.0) * 0.001)))
        if (JR.get(this, :time) >= __MODULE__.jm_duration(this)) do
            if JR.get(this, :loop) do
                JR.put(this, :time, JR.jrem(JR.get(this, :time), __MODULE__.jm_duration(this)))
            else
                JR.put(this, :time, __MODULE__.jm_duration(this))
                JR.put(this, :playing, false)
            end
        end
    end)
  end


  def jm_frame(this) do
    _ = this
    max(0, min(JR.int32(JR.get(this, :frames) - 1), JR.int32(JR.d2i(((JR.get(this, :time) * JR.get(this, :rate)))))))
  end


  def jm_strip(this) do
    _ = this
    JR.idiv(__MODULE__.jm_frame(this), JR.get(this, :stripSize))
  end


  def jm_offset(this) do
    _ = this
    rem(__MODULE__.jm_frame(this), JR.get(this, :stripSize))
  end
end


