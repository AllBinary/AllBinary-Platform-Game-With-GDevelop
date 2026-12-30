# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy

defmodule GDDestroyableSimpleBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DestroyableSimpleBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jnew(p_ownerLayer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayer)
    this
  end

  def jinit(this, p_ownerLayer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DestroyableSimpleBehavior.jinit(this, p_ownerLayer)
        GDDestroyableSimpleBehavior.jinitfields(this)
    end)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(DestroyableSimpleBehavior, :jm_setDestroyed, [this, p_destroyed])
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(DestroyableSimpleBehavior, :jm_setDestroyed, [this, a1])
end


