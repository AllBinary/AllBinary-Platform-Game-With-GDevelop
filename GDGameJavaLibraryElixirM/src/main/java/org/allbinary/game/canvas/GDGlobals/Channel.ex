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
# package org.allbinary.game.canvas.GDGlobals

# Sound and music channels have separate identifiers and persist across scenes.
defmodule Channel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :player, nil)
    JR.put(this, :volume, 0)
    JR.put(this, :volumeFraction, 0.0)
    JR.put(this, :paused, false)
    JR.put(this, :spatial, false)
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :z, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jm_setVolume(this, p_volume) when is_integer(p_volume) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :volume, p_volume)
        if !JR.get(this, :spatial) do
            JR.call(JR.get(this, :jouter), :jm_setPlaybackVolume, [JR.get(this, :player), p_volume])
            throw({:jreturn, nil})
        end
        l_dx = (JR.get(this, :x) - JR.get(JR.get(this, :jouter), :listenerX))
        l_dy = (JR.get(this, :y) - JR.get(JR.get(this, :jouter), :listenerY))
        l_dz = (JR.get(this, :z) - JR.get(JR.get(this, :jouter), :listenerZ))
        l_distance = :math.sqrt((((l_dx * l_dx) + (l_dy * l_dy)) + (l_dz * l_dz)))
        l_horizontal = JR.hypot(l_dx, l_dz)
        l_pan = (if (l_horizontal == 0.0), do: (0 * 1.0), else: JR.fdiv(l_dx, l_horizontal))
        l_level = JR.fdiv((((p_volume * 1.0) * JR.get(JR.get(this, :jouter), :masterVolume)) * (JR.get(JR.get(this, :jouter), :soundShare) * 1.0)), ((10000 * max(1, l_distance))))
        l_angle = ((((l_pan + 1.0)) * J.Math.jstatic_PI()) / 4.0)
        JR.call(JR.get(this, :player), :jm_setVolume, [JR.int32(JR.jround((l_level * :math.cos(l_angle)))), JR.int32(JR.jround((l_level * :math.sin(l_angle))))])
    end)
  end


  def jnew(p_jouter, p_player, p_volume) when is_integer(p_volume) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_player, p_volume)
    this
  end

  def jinit(this, p_jouter, p_player, p_volume) when is_integer(p_volume) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :player, p_player)
        JR.put(this, :volume, p_volume)
    end)
  end
end


