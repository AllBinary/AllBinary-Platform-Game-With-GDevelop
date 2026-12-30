# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

defmodule GDGlobals do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_removeChannels, 2), do: true
  def jstatic_method?(:jm_pitch, 1), do: true
  def jstatic_method?(:jm_applyPitch, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_playExtensionSound), do: String
  def jparam_type(:jm_prepareAudio), do: Sound
  def jparam_type(:jm_includeLoadedAudio), do: BasicArrayList
  def jparam_type(:jm_unloadAudio), do: Sound
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :extensionNodes, nil)
    JR.put(this, :implicitStructureStrings, nil)
    JR.put(this, :selectedLeaderboardIndex, 0)
    JR.put(this, :highScoresTitle, nil)
    JR.put(this, :highScoresNameArray, nil)
    JR.put(this, :highScoresLongArray, nil)
    JR.put(this, :masterVolume, 0.0)
    JR.put(this, :listenerX, 0.0)
    JR.put(this, :listenerY, 0.0)
    JR.put(this, :listenerZ, 0.0)
    JR.put(this, :pendingSoundPositions, nil)
    JR.put(this, :songShare, 0)
    JR.put(this, :soundShare, 0)
    JR.put(this, :songVolumes, nil)
    JR.put(this, :soundChannels, nil)
    JR.put(this, :musicChannels, nil)
    JR.put(this, :loadedSounds, nil)
    JR.put(this, :extensionSounds, nil)
    JR.put(this, :extraChannels, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :groupFactory, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :extensionNodes, J.HashMap.jnew())
        JR.rput(this, :implicitStructureStrings, J.HashMap.jnew())
        
        JR.rput(this, :highScoresTitle, "")
        JR.rput(this, :highScoresNameArray, JR.anew(0, nil))
        JR.rput(this, :highScoresLongArray, JR.anew(0, 0, "J"))
        JR.put(this, :masterVolume, 100.0)
        
        
        
        JR.rput(this, :pendingSoundPositions, J.HashMap.jnew())
        JR.put(this, :songShare, 100)
        JR.put(this, :soundShare, 100)
        JR.rput(this, :songVolumes, J.HashMap.jnew())
        JR.rput(this, :soundChannels, J.HashMap.jnew())
        JR.rput(this, :musicChannels, J.HashMap.jnew())
        JR.rput(this, :loadedSounds, J.HashSet.jnew())
        JR.rput(this, :extensionSounds, J.HashMap.jnew())
        JR.rput(this, :extraChannels, J.HashMap.jnew())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :groupFactory, GroupFactory.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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


  def jm_registerExtensionNode(this, p_name, p_node) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_node != nil) do
            JR.call(JR.get(this, :extensionNodes), :jm_put, [p_name, p_node])
        end
    end)
  end


  def jm_extensionNode(this, p_name, p_registry) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :extensionNodes), :jm_containsKey, [p_name]) do
            throw({:jreturn, JR.call(JR.get(this, :extensionNodes), :jm_get, [p_name])})
        end
        throw({:jreturn, JR.call(JR.call(JR.class_name(p_registry), :jm_getField, [p_name]), :jm_get, [p_registry])})
    end)
  end


  def jm_positionSound(this, p_index, p_x, p_y, p_z) when is_integer(p_index) and is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_z = p_z * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_sound = JR.call(JR.get(this, :soundChannels), :jm_get, [p_index])
        if (l_sound == nil) do
            JR.call(JR.get(this, :pendingSoundPositions), :jm_put, [p_index, JR.afloats([p_x, p_y, p_z])])
            throw({:jreturn, nil})
        end
        JR.put(l_sound, :spatial, true)
        JR.put(l_sound, :x, p_x)
        JR.put(l_sound, :y, p_y)
        JR.put(l_sound, :z, p_z)
        JR.call(l_sound, :jm_setVolume, [JR.get(l_sound, :volume)])
    end)
  end


  def jm_moveListener(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_z = p_z * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (((JR.get(this, :listenerX) == p_x) && (JR.get(this, :listenerY) == p_y)) && (JR.get(this, :listenerZ) == p_z)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :listenerX, p_x)
        JR.put(this, :listenerY, p_y)
        JR.put(this, :listenerZ, p_z)
        JR.jforeach(JR.call(JR.get(this, :soundChannels), :jm_values, []), fn jitem -> JR.lset(f, :sound, jitem) end, fn ->
            if JR.get(JR.lget(f, :sound), :spatial) do
                JR.call(JR.lget(f, :sound), :jm_setVolume, [JR.get(JR.lget(f, :sound), :volume)])
            end
        end)
    end)
  end


  def jm_masterVolume(this) do
    _ = this
    JR.get(this, :masterVolume)
  end


  def jm_setPlaybackVolume(this, p_player, p_requested) when is_integer(p_requested) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_share = (if JR.call(JR.get(this, :songVolumes), :jm_containsKey, [p_player]), do: JR.get(this, :songShare), else: JR.get(this, :soundShare))
        l_level = JR.int32(JR.jround((((((p_requested * 1.0) * JR.get(this, :masterVolume)) / 100.0) * (l_share * 1.0)) / 100.0)))
        JR.call(p_player, :jm_setVolume, [l_level, l_level])
    end)
  end


  def jm_setSongVolume(this, p_player, p_requested) when is_integer(p_requested) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :songVolumes), :jm_put, [p_player, p_requested])
        JR.call(this, :jm_setPlaybackVolume, [p_player, p_requested])
    end)
  end


  def jm_songLevel(this, p_requested) when is_integer(p_requested) do
    _ = this
    div(JR.int32(p_requested * JR.get(this, :songShare)), 100)
  end


  def jm_setVolumeShares(this, p_songShare, p_soundShare) when is_integer(p_songShare) and is_integer(p_soundShare) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :songShare) == p_songShare) && (JR.get(this, :soundShare) == p_soundShare)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :songShare, p_songShare)
        JR.put(this, :soundShare, p_soundShare)
        JR.jforeach(JR.call(JR.get(this, :songVolumes), :jm_keySet, []), fn jitem -> JR.lset(f, :player, jitem) end, fn ->
            JR.call(this, :jm_setPlaybackVolume, [JR.lget(f, :player), JR.call(JR.get(this, :songVolumes), :jm_get, [JR.lget(f, :player)])])
        end)
        JR.jforeach(JR.call(JR.get(this, :soundChannels), :jm_values, []), fn jitem -> JR.lset(f, :channel, jitem) end, fn ->
            JR.call(JR.lget(f, :channel), :jm_setVolume, [JR.get(JR.lget(f, :channel), :volume)])
        end)
        JR.jforeach(JR.call(JR.get(this, :musicChannels), :jm_values, []), fn jitem -> JR.lset(f, :channel, jitem) end, fn ->
            JR.call(JR.lget(f, :channel), :jm_setVolume, [JR.get(JR.lget(f, :channel), :volume)])
        end)
    end)
  end


  def jm_setMasterVolume(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :masterVolume, max(0, min(100, p_value)))
        JR.jforeach(JR.call(JR.get(this, :soundChannels), :jm_values, []), fn jitem -> JR.lset(f, :channel, jitem) end, fn ->
            JR.call(JR.lget(f, :channel), :jm_setVolume, [JR.get(JR.lget(f, :channel), :volume)])
        end)
        JR.jforeach(JR.call(JR.get(this, :musicChannels), :jm_values, []), fn jitem -> JR.lset(f, :channel, jitem) end, fn ->
            JR.call(JR.lget(f, :channel), :jm_setVolume, [JR.get(JR.lget(f, :channel), :volume)])
        end)
    end)
  end


  def jm_playExtensionSound(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_playExtensionSound, [p_name, 100])
    end)
  end


  def jm_playExtensionSound(this, p_name, p_volume) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_volume) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((!String.ends_with?(p_name, ".wav") || JR.call(p_name, :jm_contains, ["/"])) || JR.call(p_name, :jm_contains, ["\\"])) || JR.call(p_name, :jm_contains, [".."])) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Expected a packaged WAV resource")})
        end
        if !JR.call(JR.get(this, :extensionSounds), :jm_containsKey, [p_name]) do
            JR.call(JR.get(this, :extensionSounds), :jm_put, [p_name, GDExtensionSound.jnew(p_name)])
        end
        l_player = JR.call(this, :jm_prepareAudio, [JR.call(JR.get(this, :extensionSounds), :jm_get, [p_name])])
        JR.call(this, :jm_setPlaybackVolume, [l_player, p_volume])
        JR.call(l_player, :jm_start, [])
    end)
  end


  def jm_prepareAudio(this, p_sound) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :loadedSounds), :jm_add, [p_sound])
        if (JR.call(p_sound, :jm_getPlayerP, []) == NoPlayer.jstatic_NO_PLAYER()) do
            JR.call(p_sound, :jm_init, [])
        end
        throw({:jreturn, JR.call(p_sound, :jm_getPlayerP, [])})
    end)
  end


  def jm_includeLoadedAudio(this, p_sounds) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n71096 = fn jloop_n71096, l_i ->
          if (l_i < JR.call(p_sounds, :jm_size, [])) do
            JR.call(JR.get(this, :loadedSounds), :jm_add, [JR.call(p_sounds, :jm_get, [l_i])])
            jloop_n71096.(jloop_n71096, JR.int32(l_i + 1))
          end
        end
        jloop_n71096.(jloop_n71096, 0))
    end)
  end


  def jm_unloadAllAudio(this, p_channels) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(J.HashSet.jnew(JR.get(this, :loadedSounds)), fn jitem -> JR.lset(f, :sound, jitem) end, fn ->
            JR.call(this, :jm_unloadAudio, [JR.lget(f, :sound)])
        end)
        JR.call(JR.get(this, :musicChannels), :jm_clear, [])
        JR.call(JR.get(this, :pendingSoundPositions), :jm_clear, [])
        JR.call(JR.get(this, :soundChannels), :jm_clear, [])
        JR.call(JR.get(this, :extraChannels), :jm_clear, [])
        JR.jforeach(p_channels, fn jitem -> JR.lset(f, :list, jitem) end, fn ->
            if (JR.lget(f, :list) != nil) do
                JR.call(JR.lget(f, :list), :jm_clear, [])
            end
        end)
    end)
  end


  def jm_removeChannels(p_channels, p_player) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_matching = J.HashSet.jnew()
        JR.jforeach(JR.call(p_channels, :jm_keySet, []), fn jitem -> JR.lset(f, :index, jitem) end, fn ->
            if (JR.get(JR.call(p_channels, :jm_get, [JR.lget(f, :index)]), :player) == p_player) do
                JR.call(l_matching, :jm_add, [JR.lget(f, :index)])
            end
        end)
        JR.jforeach(l_matching, fn jitem -> JR.lset(f, :index, jitem) end, fn ->
            JR.call(p_channels, :jm_remove, [JR.lget(f, :index)])
        end)
    end)
  end


  def jm_unloadAudio(this, p_sound) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :loadedSounds), :jm_remove, [p_sound])
        if (JR.call(p_sound, :jm_getPlayerP, []) == NoPlayer.jstatic_NO_PLAYER()) do
            throw({:jreturn, nil})
        end
        l_player = JR.call(p_sound, :jm_getPlayerP, [])
        GDGlobals.jm_removeChannels(JR.get(this, :soundChannels), l_player)
        GDGlobals.jm_removeChannels(JR.get(this, :musicChannels), l_player)
        JR.call(JR.get(this, :songVolumes), :jm_remove, [l_player])
        JR.call(l_player, :jm_stop, [])
        JR.call(l_player, :jm_deallocate, [])
        JR.call(l_player, :jm_close, [])
        JR.call(p_sound, :jm_setPlayerP, [NoPlayer.jstatic_NO_PLAYER()])
    end)
  end


  def jm_musicPaused(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_music = JR.call(JR.get(this, :musicChannels), :jm_get, [p_index])
        throw({:jreturn, ((l_music != nil) && JR.get(l_music, :paused))})
    end)
  end


  def jm_musicPlaying(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_music = JR.call(JR.get(this, :musicChannels), :jm_get, [p_index])
        throw({:jreturn, (((l_music != nil) && !JR.get(l_music, :paused)) && (JR.call(JR.get(l_music, :player), :jm_getState, []) == Player.jstatic_STARTED()))})
    end)
  end


  def jm_soundPaused(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_channel = JR.call(JR.get(this, :soundChannels), :jm_get, [p_index])
        throw({:jreturn, ((l_channel != nil) && JR.get(l_channel, :paused))})
    end)
  end


  def jm_soundStopped(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_channel = JR.call(JR.get(this, :soundChannels), :jm_get, [p_index])
        if (l_channel == nil) do
            throw({:jreturn, true})
        end
        if JR.get(l_channel, :paused) do
            throw({:jreturn, false})
        end
        l_state = JR.call(JR.get(l_channel, :player), :jm_getState, [])
        throw({:jreturn, ((l_state == Player.jstatic_PREFETCHED()) || (l_state == Player.jstatic_CLOSED()))})
    end)
  end


  def jm_channelIndex(this, p_expression, p_argument) when (is_binary(p_argument) or is_nil(p_argument)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_objects = JR.afrom(["", p_argument])
        JR.call(p_expression, :jm_processExtensionParams, [l_objects, JR.anew(2, 0, "I"), JR.anew(2, 0, "J"), JR.anew(2, 0.0, "F")])
        throw({:jreturn, JR.call((JR.call(p_expression, :jm_getReturnValue, [])), :jm_intValue, [])})
    end)
  end


  def jm_channelList(this, p_channels, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_index >= 0) && (p_index < JR.alength(p_channels))) do
            throw({:jreturn, JR.aget(p_channels, p_index)})
        end
        if (p_index < 0) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Negative channel " <> JR.str(p_index))})
        end
        if !JR.call(JR.get(this, :extraChannels), :jm_containsKey, [p_index]) do
            JR.call(JR.get(this, :extraChannels), :jm_put, [p_index, BasicArrayListD.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :extraChannels), :jm_get, [p_index])})
    end)
  end


  def jm_stopSoundChannel(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_channel = JR.call(JR.get(this, :soundChannels), :jm_remove, [p_index])
        if (l_channel != nil) do
            JR.call(JR.get(l_channel, :player), :jm_stop, [])
        end
    end)
  end


  def jm_stopMusicChannel(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_channel = JR.call(JR.get(this, :musicChannels), :jm_remove, [p_index])
        if (l_channel != nil) do
            JR.call(JR.get(l_channel, :player), :jm_stop, [])
        end
    end)
  end


  def jm_pitch(p_channel) do
    JR.method(fn ->
      _ = nil
        if (p_channel == nil) do
            throw({:jreturn, 1.0})
        end
        l_control = JR.call(JR.get(p_channel, :player), :jm_getControl, ["RateControl"])
        if JR.instance_of(l_control, RateControl) do
            throw({:jreturn, (JR.call((l_control), :jm_getRate, []) / 100000.0)})
        end
        throw({:jreturn, 1.0})
    end)
  end


  def jm_applyPitch(p_player, p_pitch) when is_number(p_pitch) do
    p_pitch = p_pitch * 1.0
    JR.method(fn ->
      _ = nil
        l_control = JR.call(p_player, :jm_getControl, ["RateControl"])
        if JR.instance_of(l_control, RateControl) do
            JR.call((l_control), :jm_setRate, [JR.int32(JR.jround((max(0.5, min(4, p_pitch)) * 100000)))])
        end
    end)
  end


  def jm_trackSound(this, p_index, p_player, p_volume) when is_integer(p_index) and is_integer(p_volume) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :soundChannels), :jm_put, [p_index, Channel.jnew(this, p_player, p_volume)])
        l_pending = JR.call(JR.get(this, :pendingSoundPositions), :jm_remove, [p_index])
        if (l_pending != nil) do
            JR.call(this, :jm_positionSound, [p_index, JR.aget(l_pending, 0), JR.aget(l_pending, 1), JR.aget(l_pending, 2)])
        end
    end)
  end


  def jm_trackMusic(this, p_index, p_player, p_volume) when is_integer(p_index) and is_integer(p_volume) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :songVolumes), :jm_put, [p_player, p_volume])
        JR.call(JR.get(this, :musicChannels), :jm_put, [p_index, Channel.jnew(this, p_player, p_volume)])
    end)
  end
end


