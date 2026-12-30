# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule ObjectTimer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :start, 0)
    JR.put(this, :pausedAt, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :pausedAt, -1)
    nil
  end


  def jnew(p_now) when is_integer(p_now) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_now)
    this
  end

  def jinit(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :start, p_now)
    end)
  end


  def jm_elapsed(this, p_now) when is_integer(p_now) do
    _ = this
    JR.int64(((if (JR.get(this, :pausedAt) < 0), do: p_now, else: JR.get(this, :pausedAt))) - JR.get(this, :start))
  end
end


