# Generated Code Do Not Modify
# package org.allbinary.game.layer.GDAbilityBar

defmodule Slot do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, nil)
    JR.put(this, :name, nil)
    JR.put(this, :key, nil)
    JR.put(this, :icon, 0)
    JR.put(this, :interval, 0)
    JR.put(this, :deadline, 0)
    JR.put(this, :maximum, 0)
    JR.put(this, :charges, 0)
    JR.put(this, :locked, false)
    JR.put(this, :highlighted, false)
    JR.put(this, :triggered, false)
    JR.put(this, :held, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :id, "")
        JR.rput(this, :name, "")
        JR.rput(this, :key, "")
        
        
        
        
        
        
        
        
        
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :deadline, 0)
        JR.put(this, :charges, JR.get(this, :maximum))
    end)
  end


  def jm_advance(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :triggered, false)
        if ((JR.get(this, :deadline) == 0) || (JR.get(this, :deadline) > p_now)) do
            throw({:jreturn, nil})
        end
        if ((JR.get(this, :maximum) > 0) && (JR.get(this, :charges) < JR.get(this, :maximum))) do
            JR.postinc(this, :charges, 1, :int32)
        end
        JR.put(this, :deadline, (if (JR.get(this, :charges) < JR.get(this, :maximum)), do: JR.int64(p_now + JR.get(this, :interval)), else: 0))
    end)
  end


  def jm_trigger(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :locked) || JR.get(this, :triggered)) || ((if (JR.get(this, :maximum) == 0), do: (JR.get(this, :deadline) > p_now), else: (JR.get(this, :charges) == 0)))) do
            throw({:jreturn, nil})
        end
        if (JR.get(this, :maximum) > 0) do
            JR.postinc(this, :charges, -1, :int32)
        end
        if ((JR.get(this, :interval) > 0) && (JR.get(this, :deadline) == 0)) do
            JR.put(this, :deadline, JR.int64(p_now + JR.get(this, :interval)))
        end
        JR.put(this, :triggered, true)
    end)
  end
end


