# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule Drag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layer, nil)
    JR.put(this, :behavior, nil)
    JR.put(this, :offsetX, 0)
    JR.put(this, :offsetY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_layer, p_behavior, p_x, p_y) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_behavior, p_x, p_y)
    this
  end

  def jinit(this, p_layer, p_behavior, p_x, p_y) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layer, p_layer)
        JR.rput(this, :behavior, p_behavior)
        JR.put(this, :offsetX, (p_x - JR.call(p_layer, :jm_getXP, [])))
        JR.put(this, :offsetY, (p_y - JR.call(p_layer, :jm_getYP, [])))
    end)
  end
end


