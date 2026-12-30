# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPathMotion

defmodule Route do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :points, nil)
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :speed, 0.0)
    JR.put(this, :angle, 0.0)
    JR.put(this, :heading, 0.0)
    JR.put(this, :targetX, 0)
    JR.put(this, :targetY, 0)
    JR.put(this, :next, 0)
    JR.put(this, :pending, false)
    JR.put(this, :failedRefresh, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :points, J.ArrayList.jnew())
        
        
        
        
        
        
        
        
        JR.put(this, :pending, true)
        
    nil
  end


  def jnew(p_anyType, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_x, p_y)
    this
  end

  def jinit(this, p_anyType, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :x, (JR.call(p_anyType, :jm_X, []) * 1.0))
        JR.put(this, :y, (JR.call(p_anyType, :jm_Y, []) * 1.0))
        JR.put(this, :angle, (JR.call(p_anyType, :jm_Angle, []) * 1.0))
        JR.put(this, :targetX, p_x)
        JR.put(this, :targetY, p_y)
    end)
  end
end


