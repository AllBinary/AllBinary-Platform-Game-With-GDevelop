# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPhysicsWorld

defmodule Entry do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :body, nil)
    JR.put(this, :config, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :angle, 0)
    JR.put(this, :seen, 0)
    JR.put(this, :dragId, 0)
    JR.put(this, :dragPointer, 0)
    JR.put(this, :trackingContacts, false)
    JR.put(this, :contacts, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        JR.put(this, :dragPointer, GDInstructionState.jstatic_NO_PHYSICS_POINTER())
        
        JR.rput(this, :contacts, GDPhysicsContacts.jnew())
    nil
  end


  def jnew(p_body, p_config, p_anyType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_body, p_config, p_anyType)
    this
  end

  def jinit(this, p_body, p_config, p_anyType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :body, p_body)
        JR.rput(this, :config, p_config)
        JR.put(this, :x, JR.call(p_anyType, :jm_X, []))
        JR.put(this, :y, JR.call(p_anyType, :jm_Y, []))
        JR.put(this, :angle, JR.call(p_anyType, :jm_Angle, []))
    end)
  end
end


