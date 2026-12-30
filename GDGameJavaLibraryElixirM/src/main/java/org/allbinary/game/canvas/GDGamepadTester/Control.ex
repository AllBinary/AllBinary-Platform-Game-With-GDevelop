# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDGamepadTester

defmodule GDGamepadTester_Control do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :frame, nil)
    JR.put(this, :button, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :image, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_state, p_spec) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_state, p_spec)
    this
  end

  def jinit(this, p_state, p_spec) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, JR.aget(p_spec, 0))
        JR.rput(this, :frame, JR.aget(p_spec, 1))
        JR.rput(this, :image, JR.aget(JR.call(p_state, :jm_worldImage, [JR.aget(p_spec, 2)]), 0))
        JR.put(this, :x, JR.int32(String.to_float(String.trim(JR.aget(p_spec, 3)))))
        JR.put(this, :y, JR.int32(String.to_float(String.trim(JR.aget(p_spec, 4)))))
        if String.ends_with?(JR.get(this, :name), "_Button") do
            JR.rput(this, :button, JR.substring(JR.get(this, :name), 0, JR.int32(JR.string_length(JR.get(this, :name)) - 7)))
        else
            if ("LeftTrigger" == JR.get(this, :name)) do
            JR.rput(this, :button, "LT")
        else
            if ("RightTrigger" == JR.get(this, :name)) do
            JR.rput(this, :button, "RT")
        else
            JR.rput(this, :button, JR.get(this, :name))
        end
        end
        end
    end)
  end
end


