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

defmodule GDSoftJoystickAnimationBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDAnimationBehaviorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :initialX, 0)
    JR.put(this, :initialY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        
        
    nil
  end

  def jinit(this) do
    GDAnimationBehaviorBase.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(this, p_gdObject, p_animationInterfaceFactoryInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_indexedAnimationArray = JR.scall(GDAnimationBehaviorBase, :jm_init, [this, p_gdObject, p_animationInterfaceFactoryInterfaceArray])
        l_simultaneousCompoundIndexedAnimation = JR.aget(l_indexedAnimationArray, 0)
        l_animation = JR.aget(JR.call(l_simultaneousCompoundIndexedAnimation, :jm_getAnimationInterfaceArray, []), 1)
        if JR.call(GDConfig.jm_getInstance(), :jm_isFingerControls, []) do
            JR.call(l_animation, :jm_setDx, [Bitwise.bsr(JR.get(p_gdObject, :width), 2)])
            JR.call(l_animation, :jm_setDy, [Bitwise.bsr(JR.get(p_gdObject, :height), 2)])
        end
        JR.put(this, :initialX, JR.call(l_animation, :jm_getDx, []))
        JR.put(this, :initialY, JR.call(l_animation, :jm_getDy, []))
        throw({:jreturn, l_indexedAnimationArray})
    end)
  end


  def jm_set(this, p_gameLayer, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_simultaneousCompoundIndexedAnimation = JR.aget(JR.call(p_gameLayer, :jm_getIndexedAnimationInterfaceArray, []), 0)
        l_animation = JR.aget(JR.call(l_simultaneousCompoundIndexedAnimation, :jm_getAnimationInterfaceArray, []), 1)
        l_softJoystickInterface = p_gdObject
        l_point = JR.call(l_softJoystickInterface, :jm_getPoint, [])
        if (l_point == JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO)) do
            JR.call(l_animation, :jm_setDx, [JR.get(this, :initialX)])
            JR.call(l_animation, :jm_setDy, [JR.get(this, :initialY)])
        else
            JR.call(l_animation, :jm_setDx, [((JR.call(l_point, :jm_getX, []) - JR.call(p_gameLayer, :jm_getXP, [])) - (Bitwise.bsr(JR.call(p_gameLayer, :jm_getWidth, []), 2)))])
            JR.call(l_animation, :jm_setDy, [((JR.call(l_point, :jm_getY, []) - JR.call(p_gameLayer, :jm_getYP, [])) - (Bitwise.bsr(JR.call(p_gameLayer, :jm_getHeight, []), 2)))])
        end
    end)
  end
end


