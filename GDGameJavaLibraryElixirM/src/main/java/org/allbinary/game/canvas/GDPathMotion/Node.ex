# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPathMotion

defmodule GDPathMotion_Node do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Comparable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_compareTo), do: GDPathMotion_Node
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, 0)
    JR.put(this, :score, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_id, p_score) when is_integer(p_id) and is_number(p_score) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_score)
    this
  end

  def jinit(this, p_id, p_score) when is_integer(p_id) and is_number(p_score) do
    p_score = p_score * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :id, p_id)
        JR.put(this, :score, p_score)
    end)
  end


  def jm_compareTo(this, p_other) do
    _ = this
    J.Double.jm_compare(JR.get(this, :score), JR.get(p_other, :score))
  end
end


