# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPhysicsWorld

defmodule GDPhysicsWorld_Config do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :activationName, nil)
    JR.put(this, :body, nil)
    JR.put(this, :fixture, nil)
    JR.put(this, :anchors, nil)
    JR.put(this, :circle, false)
    JR.put(this, :width, 0.0)
    JR.put(this, :height, 0.0)
    JR.put(this, :offsetX, 0.0)
    JR.put(this, :offsetY, 0.0)
    JR.put(this, :draggable, false)
    JR.put(this, :button, nil)
    JR.put(this, :force, 0.0)
    JR.put(this, :frequency, 0.0)
    JR.put(this, :damping, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :activationName, "")
        JR.rput(this, :body, BodyDef.jnew())
        JR.rput(this, :fixture, FixtureDef.jnew())
        JR.rput(this, :anchors, J.HashMap.jnew())
        
        
        
        
        
        
        JR.rput(this, :button, "Left")
        
        
        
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


