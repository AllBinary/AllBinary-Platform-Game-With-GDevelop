# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDQuestUI

defmodule GDQuestUI_Item do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :consumable, false)
    JR.put(this, :count, 0)
    JR.put(this, :equipped, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_name, p_consumable) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_consumable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_consumable)
    this
  end

  def jinit(this, p_name, p_consumable) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_consumable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.put(this, :consumable, p_consumable)
    end)
  end
end


