# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDCurvePath

defmodule GDCurvePath_Motion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :track, nil)
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :repeat, false)
    JR.put(this, :speed, 0.0)
    JR.put(this, :target, 0.0)
    JR.put(this, :acceleration, 0.0)
    JR.put(this, :offset, 0.0)
    JR.put(this, :angle, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_track, p_layer, p_repeat) when is_boolean(p_repeat) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_track, p_layer, p_repeat)
    this
  end

  def jinit(this, p_track, p_layer, p_repeat) when is_boolean(p_repeat) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :track, p_track)
        JR.put(this, :x, (JR.call(p_layer, :jm_getXP, []) - JR.aget(JR.call(JR.get(p_track, :points), :jm_get, [0]), 0)))
        JR.put(this, :y, (JR.call(p_layer, :jm_getYP, []) - JR.aget(JR.call(JR.get(p_track, :points), :jm_get, [0]), 1)))
        JR.put(this, :repeat, p_repeat)
    end)
  end
end


