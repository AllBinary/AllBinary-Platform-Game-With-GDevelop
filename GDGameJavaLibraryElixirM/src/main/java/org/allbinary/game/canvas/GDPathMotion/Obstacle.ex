# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPathMotion

defmodule GDPathMotion_Obstacle do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :objects, nil)
    JR.put(this, :cost, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_objects, p_cost) when is_number(p_cost) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_objects, p_cost)
    this
  end

  def jinit(this, p_objects, p_cost) when is_number(p_cost) do
    p_cost = p_cost * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :objects, p_objects)
        JR.put(this, :cost, p_cost)
    end)
  end
end


