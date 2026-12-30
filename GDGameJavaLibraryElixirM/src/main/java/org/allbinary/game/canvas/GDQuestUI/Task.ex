# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDQuestUI

defmodule GDQuestUI_Task do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :title, nil)
    JR.put(this, :target, 0)
    JR.put(this, :reward, 0)
    JR.put(this, :progress, 0)
    JR.put(this, :claimed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_title, p_target, p_reward) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_target) and is_integer(p_reward) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_target, p_reward)
    this
  end

  def jinit(this, p_title, p_target, p_reward) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_target) and is_integer(p_reward) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :title, p_title)
        JR.put(this, :target, max(1, p_target))
        JR.put(this, :reward, p_reward)
    end)
  end
end


