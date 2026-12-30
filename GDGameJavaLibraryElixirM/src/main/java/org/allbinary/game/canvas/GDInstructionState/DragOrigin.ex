# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule DragOrigin do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :anyType, nil)
    JR.put(this, :behavior, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_layer, p_behavior) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_behavior)
    this
  end

  def jinit(this, p_layer, p_behavior) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :anyType, JR.get(p_layer, :gdObject))
        JR.rput(this, :behavior, p_behavior)
        JR.put(this, :x, JR.call(p_layer, :jm_getXP, []))
        JR.put(this, :y, JR.call(p_layer, :jm_getYP, []))
    end)
  end
end


