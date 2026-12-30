# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDShadowClones

defmodule Pose do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_read), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :angle, 0)
    JR.put(this, :scaleX, 0.0)
    JR.put(this, :scaleY, 0.0)
    JR.put(this, :animation, 0)
    JR.put(this, :frame, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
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


  def jm_read(this, p_owner) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anyType = JR.get(p_owner, :gdObject)
        JR.put(this, :x, JR.call(l_anyType, :jm_X, []))
        JR.put(this, :y, JR.call(l_anyType, :jm_Y, []))
        JR.put(this, :angle, JR.call(l_anyType, :jm_Angle, []))
        JR.put(this, :scaleX, JR.get(l_anyType, :scaleX))
        JR.put(this, :scaleY, JR.get(l_anyType, :scaleY))
        JR.put(this, :animation, JR.get(l_anyType, :animation))
        JR.put(this, :frame, JR.call(JR.call(p_owner, :jm_getIndexedAnimationInterface, []), :jm_getFrame, []))
    end)
  end
end


