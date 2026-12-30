# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstruction

defmodule RayMask do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :animation, 0)
    JR.put(this, :polygons, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_name, p_animation, p_polygons) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_animation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_animation, p_polygons)
    this
  end

  def jinit(this, p_name, p_animation, p_polygons) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_animation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.put(this, :animation, p_animation)
        JR.rput(this, :polygons, p_polygons)
    end)
  end
end


