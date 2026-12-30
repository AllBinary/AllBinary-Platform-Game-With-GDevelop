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

defmodule GDTwodBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationBehavior, nil)
    JR.put(this, :rotationRemainder, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationBehavior)
    this
  end

  def jinit(this, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :animationBehavior, p_animationBehavior)
    end)
  end


  def jm_process(this, p_gdObject, p_rotationAnimation) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this, p_gameLayer, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :rotationRemainder, 0.0)
        JR.call(JR.get(this, :animationBehavior), :jm_set, [p_gameLayer, p_gdObject])
    end)
  end


  def jm_updateRotation(this, p_gameLayer, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        l_newPortion = JR.f32((((JR.get(l_gdObject, :rotationP) * JR.f32(p_timeDelta)) / 1000.0)))
        JR.put(this, :rotationRemainder, JR.f32((JR.get(this, :rotationRemainder) + l_newPortion)))
        l_angleAdjustment = JR.int16(JR.d2i(JR.get(this, :rotationRemainder)))
        if (JR.int32(l_angleAdjustment) != 0) do
            JR.lset(f, :adjustedAngle2, JR.int32(JR.get(l_gdObject, :angleP) + l_angleAdjustment))
            JR.jwhile(fn -> (JR.lget(f, :adjustedAngle2) > 359) end, fn ->
                JR.lset(f, :adjustedAngle2, JR.int32(JR.lget(f, :adjustedAngle2) - 360))
            end)
            JR.jwhile(fn -> (JR.lget(f, :adjustedAngle2) < 0) end, fn ->
                JR.lset(f, :adjustedAngle2, JR.int32(JR.lget(f, :adjustedAngle2) + 360))
            end)
            JR.call(l_gdObject, :jm_setAngle, [JR.int16(JR.lget(f, :adjustedAngle2))])
            JR.put(l_gdObject, :angleP, JR.int16(JR.lget(f, :adjustedAngle2)))
            JR.call(JR.call(this, :jm_getAnimationBehavior, []), :jm_setRotation, [p_gameLayer, l_angleAdjustment])
            JR.put(this, :rotationRemainder, JR.f32((JR.get(this, :rotationRemainder) - (l_angleAdjustment * 1.0))))
        else
            nil
        end
    end)
  end


  def jm_getAnimationBehavior(this) do
    _ = this
    JR.get(this, :animationBehavior)
  end
end


