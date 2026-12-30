# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDSettingsDialog

defmodule Row do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :item, nil)
    JR.put(this, :caption, nil)
    JR.put(this, :category, nil)
    JR.put(this, :description, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :description, "")
    nil
  end


  def jnew(p_item, p_caption, p_category) when (is_binary(p_caption) or is_nil(p_caption)) and (is_binary(p_category) or is_nil(p_category)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_item, p_caption, p_category)
    this
  end

  def jinit(this, p_item, p_caption, p_category) when (is_binary(p_caption) or is_nil(p_caption)) and (is_binary(p_category) or is_nil(p_category)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :item, p_item)
        JR.rput(this, :caption, p_caption)
        JR.rput(this, :category, p_category)
    end)
  end
end


