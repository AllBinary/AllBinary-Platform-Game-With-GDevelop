# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDHedgehogMotion

defmodule GDHedgehogMotion_Body do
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
    JR.put(this, :grounded, false)
    JR.put(this, :placed, false)
    JR.put(this, :left, false)
    JR.put(this, :right, false)
    JR.put(this, :jump, false)
    JR.put(this, :previousJump, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_layer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer)
    this
  end

  def jinit(this, p_layer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :x, JR.call(p_layer, :jm_getXP, []))
        JR.put(this, :y, JR.call(p_layer, :jm_getYP, []))
    end)
  end
end


