# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDLinkedGrid

defmodule GDLinkedGrid_Node do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layer, nil)
    JR.put(this, :cost, 0.0)
    JR.put(this, :depth, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_layer, p_cost, p_depth) when is_number(p_cost) and is_integer(p_depth) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_cost, p_depth)
    this
  end

  def jinit(this, p_layer, p_cost, p_depth) when is_number(p_cost) and is_integer(p_depth) do
    p_cost = p_cost * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layer, p_layer)
        JR.put(this, :cost, p_cost)
        JR.put(this, :depth, p_depth)
    end)
  end
end


