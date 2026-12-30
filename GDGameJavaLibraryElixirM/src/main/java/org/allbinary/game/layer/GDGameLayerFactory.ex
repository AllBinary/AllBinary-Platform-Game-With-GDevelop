#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

defmodule GDGameLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :behaviorList, nil)
    JR.put(this, :groupInterface, nil)
    JR.put(this, :animationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :proceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :layerInfo, nil)
    JR.put(this, :rectangleArrayOfArrays, nil)
    JR.put(this, :animationBehaviorFactory, nil)
    JR.put(this, :gameLayerList, nil)
    JR.put(this, :gameLayerDestroyedList, nil)
    JR.put(this, :resetAnimationBehavior, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory, p_resetAnimationBehavior) when is_boolean(p_resetAnimationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory, p_resetAnimationBehavior)
    this
  end

  def jinit(this, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory, p_resetAnimationBehavior) when is_boolean(p_resetAnimationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :groupInterface, p_groupInterface)
        JR.rput(this, :behaviorList, p_behaviorList)
        JR.rput(this, :animationInterfaceFactoryInterfaceArray, p_animationInterfaceFactoryInterfaceArray)
        JR.rput(this, :proceduralAnimationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray)
        JR.rput(this, :layerInfo, p_layerInfo)
        JR.rput(this, :rectangleArrayOfArrays, p_rectangleArrayOfArrays)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
        JR.rput(this, :gameLayerList, p_gameLayerList)
        JR.rput(this, :gameLayerDestroyedList, p_gameLayerDestroyedList)
        JR.put(this, :resetAnimationBehavior, p_resetAnimationBehavior)
    end)
  end


  def jm_create(this, p_layoutIndex, p_name, p_gdObject, p_scaleX, p_scaleY, p_collidableBehavior) when is_integer(p_layoutIndex) and (is_binary(p_name) or is_nil(p_name)) and is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        if !String.starts_with?(p_name, JR.get(p_gdObject, :name)) do
            l_animationName = (if (JR.alength(JR.get(this, :animationInterfaceFactoryInterfaceArray)) > 0), do: JR.call(JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0), :jm_toString, []), else: "empty")
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_name]), :jm_append, [" GDObject name: "]), :jm_append, [JR.get(p_gdObject, :name)]), :jm_append, [" animationInterfaceFactoryInterfaceArray size: "]), :jm_appendint, [JR.alength(JR.get(this, :animationInterfaceFactoryInterfaceArray))]), :jm_append, [" animationInterfaceFactoryInterfaceArray[0]: "]), :jm_append, [l_animationName]), :jm_toString, []), this, "create", JR.exception("Exception", "")])
        end
        l_rectangle = GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), JR.int32(((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []) * p_scaleX))), JR.int32(((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []) * p_scaleY))))
        JR.call(p_gdObject, :jm_updateScale, [p_scaleX, p_scaleY])
        l_gameLayer = GDGameLayer.jnew(JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]), JR.get(this, :gameLayerList), JR.get(this, :gameLayerDestroyedList), JR.get(this, :behaviorList), VelocityProperties.jnew(9600, 9600), RemoteInfo.jstatic_REMOTE_INFO(), JR.get(this, :groupInterface), p_name, JR.get(this, :animationInterfaceFactoryInterfaceArray), JR.get(this, :proceduralAnimationInterfaceFactoryInterfaceArray), l_rectangle, JR.get(this, :rectangleArrayOfArrays), ViewPosition.jm_getInstanceD(), p_gdObject, JR.call(JR.get(this, :animationBehaviorFactory), :jm_create, []), JR.get(this, :resetAnimationBehavior))
        throw({:jreturn, l_gameLayer})
    end)
  end
end


