# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer

defmodule ResetRotationAnimationBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ResetAnimationBehavior
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ResetRotationAnimationBehavior.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :frameUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :frameUtil, FrameUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    ResetAnimationBehavior.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ResetRotationAnimationBehavior.jstatic_instance()
  end


  def jm_resetAnimation(this, p_indexedAnimationInterfaceArray, p_animationIndex) when is_integer(p_animationIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(p_indexedAnimationInterfaceArray, p_animationIndex), :jm_setFrame, [JR.call(JR.get(this, :frameUtil), :jm_getFrameForAngle, [JR.int16(0), 1])])
    end)
  end

  def jm_resetAnimation(this, a1, a2), do: JR.scall(ResetAnimationBehavior, :jm_resetAnimation, [this, a1, a2])
end


