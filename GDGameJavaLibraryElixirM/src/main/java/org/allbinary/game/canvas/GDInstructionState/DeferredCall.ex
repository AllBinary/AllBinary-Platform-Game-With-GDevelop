# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule DeferredCall do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :due, 0)
    JR.put(this, :action, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_due, p_action) when is_integer(p_due) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_due, p_action)
    this
  end

  def jinit(this, p_due, p_action) when is_integer(p_due) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :due, p_due)
        JR.rput(this, :action, p_action)
    end)
  end
end


