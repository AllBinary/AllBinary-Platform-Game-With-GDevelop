# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDEventForces

defmodule GDEventForces_Motion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :vx, 0.0)
    JR.put(this, :vy, 0.0)
    JR.put(this, :xFraction, 0.0)
    JR.put(this, :yFraction, 0.0)
    JR.put(this, :angleFraction, 0.0)
    JR.put(this, :impulseFrame, 0)
    JR.put(this, :frameX, 0.0)
    JR.put(this, :frameY, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.put(this, :impulseFrame, -1)
        
        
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
end


