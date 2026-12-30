# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDDialogueBox

defmodule GDDialogueBox_Line do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :speaker, nil)
    JR.put(this, :body, nil)
    JR.put(this, :portrait, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_speaker, p_body, p_portrait) when (is_binary(p_speaker) or is_nil(p_speaker)) and (is_binary(p_body) or is_nil(p_body)) and (is_binary(p_portrait) or is_nil(p_portrait)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_speaker, p_body, p_portrait)
    this
  end

  def jinit(this, p_speaker, p_body, p_portrait) when (is_binary(p_speaker) or is_nil(p_speaker)) and (is_binary(p_body) or is_nil(p_body)) and (is_binary(p_portrait) or is_nil(p_portrait)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :speaker, p_speaker)
        JR.rput(this, :body, p_body)
        JR.rput(this, :portrait, p_portrait)
    end)
  end
end


