# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule LinkedPress do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :slots, nil)
    JR.put(this, :sourceSlot, 0)
    JR.put(this, :targetSlot, 0)
    JR.put(this, :previousSource, nil)
    JR.put(this, :previousTarget, nil)
    JR.put(this, :previousPicks, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_slots, p_sourceSlot, p_targetSlot, p_picks) when is_integer(p_sourceSlot) and is_integer(p_targetSlot) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_slots, p_sourceSlot, p_targetSlot, p_picks)
    this
  end

  def jinit(this, p_slots, p_sourceSlot, p_targetSlot, p_picks) when is_integer(p_sourceSlot) and is_integer(p_targetSlot) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :slots, p_slots)
        JR.put(this, :sourceSlot, p_sourceSlot)
        JR.put(this, :targetSlot, p_targetSlot)
        JR.rput(this, :previousSource, JR.aget(p_slots, p_sourceSlot))
        JR.rput(this, :previousTarget, JR.aget(p_slots, p_targetSlot))
        JR.rput(this, :previousPicks, J.HashMap.jnew(p_picks))
    end)
  end
end


