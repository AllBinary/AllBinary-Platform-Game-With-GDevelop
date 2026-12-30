# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDTopDownMotion

defmodule GDTopDownMotion_Motion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :vx, 0.0)
    JR.put(this, :vy, 0.0)
    JR.put(this, :remainderX, 0.0)
    JR.put(this, :remainderY, 0.0)
    JR.put(this, :remainderAngle, 0.0)
    JR.put(this, :movementAngle, 0.0)
    JR.put(this, :speedSetting, 0.0)
    JR.put(this, :decelerationSetting, 0.0)
    JR.put(this, :defaultControls, 0)
    JR.put(this, :controls, 0)
    JR.put(this, :cellSize, 0)
    JR.put(this, :offsetX, 0)
    JR.put(this, :offsetY, 0)
    JR.put(this, :brakingX, false)
    JR.put(this, :brakingY, false)
    JR.put(this, :pixelIsometric, false)
    JR.put(this, :navigationCollision, false)
    JR.put(this, :targetX, 0)
    JR.put(this, :targetY, 0)
    JR.put(this, :barriers, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        JR.put(this, :speedSetting, (-1 * 1.0))
        JR.put(this, :decelerationSetting, (-1 * 1.0))
        JR.put(this, :defaultControls, -1)
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :barriers, J.ArrayList.jnew())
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


