# Generated Code Do Not Modify
# package org.allbinary.game.init.GDSwtRichText

defmodule GDSwtRichText_Line do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layout, nil)
    JR.put(this, :start, 0)
    JR.put(this, :baseline, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_layout, p_start, p_baseline) when is_integer(p_start) and is_integer(p_baseline) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layout, p_start, p_baseline)
    this
  end

  def jinit(this, p_layout, p_start, p_baseline) when is_integer(p_start) and is_integer(p_baseline) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layout, p_layout)
        JR.put(this, :start, p_start)
        JR.put(this, :baseline, p_baseline)
    end)
  end
end


