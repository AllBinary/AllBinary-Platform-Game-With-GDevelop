# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDCharacterSelector

defmodule Card do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, nil)
    JR.put(this, :name, nil)
    JR.put(this, :description, nil)
    JR.put(this, :animation, nil)
    JR.put(this, :stats, nil)
    JR.put(this, :images, nil)
    JR.put(this, :locked, false)
    JR.put(this, :price, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :stats, JR.anew(3, 0, "I"))
        JR.rput(this, :images, JR.anew(0, nil))
        
        
    nil
  end


  def jnew(p_id, p_name, p_description, p_animation) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_animation) or is_nil(p_animation)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_name, p_description, p_animation)
    this
  end

  def jinit(this, p_id, p_name, p_description, p_animation) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_animation) or is_nil(p_animation)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, p_id)
        JR.rput(this, :name, p_name)
        JR.rput(this, :description, p_description)
        JR.rput(this, :animation, p_animation)
    end)
  end
end


