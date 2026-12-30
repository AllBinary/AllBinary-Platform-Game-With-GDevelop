# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionOperands

defmodule PositionFilter do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :target, nil)
    JR.put(this, :horizontal, false)
    JR.put(this, :op, nil)
    JR.put(this, :threshold, nil)
    JR.put(this, :inverted, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_target, p_horizontal, p_op, p_threshold, p_inverted) when (is_binary(p_target) or is_nil(p_target)) and is_boolean(p_horizontal) and (is_binary(p_op) or is_nil(p_op)) and (is_binary(p_threshold) or is_nil(p_threshold)) and is_boolean(p_inverted) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_target, p_horizontal, p_op, p_threshold, p_inverted)
    this
  end

  def jinit(this, p_target, p_horizontal, p_op, p_threshold, p_inverted) when (is_binary(p_target) or is_nil(p_target)) and is_boolean(p_horizontal) and (is_binary(p_op) or is_nil(p_op)) and (is_binary(p_threshold) or is_nil(p_threshold)) and is_boolean(p_inverted) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :target, p_target)
        JR.put(this, :horizontal, p_horizontal)
        JR.rput(this, :op, p_op)
        JR.rput(this, :threshold, p_threshold)
        JR.put(this, :inverted, p_inverted)
    end)
  end
end


