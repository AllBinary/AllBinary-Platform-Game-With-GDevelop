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
# package org.allbinary.game.layer

defmodule GDThreedBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDTwodBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rotationAnimationInterfaceArray, nil)
    JR.put(this, :rotationRemainderZ, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_animationBehavior, p_rotationAnimationInterfaceArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationBehavior, p_rotationAnimationInterfaceArray)
    this
  end

  def jinit(this, p_animationBehavior, p_rotationAnimationInterfaceArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDTwodBehavior.jinit(this, p_animationBehavior)
        GDThreedBehavior.jinitfields(this)
        JR.rput(this, :rotationAnimationInterfaceArray, p_rotationAnimationInterfaceArray)
    end)
  end


  def jm_reset(this, p_gameLayer, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GDTwodBehavior, :jm_reset, [this, p_gameLayer, p_gdObject])
        JR.put(this, :rotationRemainderZ, 0.0)
    end)
  end


  def jm_updateRotation(this, p_gameLayer, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GDTwodBehavior, :jm_updateRotation, [this, p_gameLayer, p_timeDelta])
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        l_newPortion = JR.f32((((JR.get(l_gdObject, :rotationZP) * JR.f32(p_timeDelta)) / 1000.0)))
        JR.put(this, :rotationRemainderZ, JR.f32((JR.get(this, :rotationRemainderZ) + l_newPortion)))
        l_angleAdjustment = JR.int16(JR.d2i(JR.get(this, :rotationRemainderZ)))
        if (JR.int32(l_angleAdjustment) != 0) do
            JR.put(l_gdObject, :angleP, JR.int16((JR.int32(JR.get(l_gdObject, :angleP) + l_angleAdjustment))))
            JR.call(this, :jm_setRotationZ, [l_gdObject, l_angleAdjustment])
            JR.put(this, :rotationRemainderZ, JR.f32((JR.get(this, :rotationRemainderZ) - (l_angleAdjustment * 1.0))))
        else
            nil
        end
    end)
  end

  def jm_updateRotation(this, a1, a2), do: JR.scall(GDTwodBehavior, :jm_updateRotation, [this, a1, a2])


  def jm_setRotationZ(this, p_gdObject, p_angleAdjustment) when is_integer(p_angleAdjustment) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_rotationAnimation = JR.aget(JR.get(this, :rotationAnimationInterfaceArray), JR.get(p_gdObject, :animation))
        if (JR.int32(p_angleAdjustment) > 0) do
            JR.lset(f, :value, p_angleAdjustment)
            JR.jwhile(fn -> (JR.int32(JR.lget(f, :value)) > 0) end, fn ->
                JR.call(l_rotationAnimation, :jm_nextRotationZ, [])
                JR.lpostinc(f, :value, -1, :int16)
            end)
        else
            JR.lset(f, :value, p_angleAdjustment)
            JR.jwhile(fn -> (JR.int32(JR.lget(f, :value)) < 0) end, fn ->
                JR.call(l_rotationAnimation, :jm_previousRotationZ, [])
                JR.lpostinc(f, :value, 1, :int16)
            end)
        end
    end)
  end

  def jm_setRotationZ(this, a1, a2), do: JR.scall(GDTwodBehavior, :jm_setRotationZ, [this, a1, a2])
end


