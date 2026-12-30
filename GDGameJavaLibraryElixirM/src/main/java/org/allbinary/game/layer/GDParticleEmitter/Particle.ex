# Generated Code Do Not Modify
# package org.allbinary.game.layer.GDParticleEmitter

defmodule Particle do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :vx, 0.0)
    JR.put(this, :vy, 0.0)
    JR.put(this, :age, 0.0)
    JR.put(this, :life, 0.0)
    JR.put(this, :spin, 0.0)
    JR.put(this, :bearing, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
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


