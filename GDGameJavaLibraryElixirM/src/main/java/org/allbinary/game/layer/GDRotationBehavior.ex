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

defmodule GDRotationBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDAnimationBehaviorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :frameUtil, nil)
    JR.put(this, :rotationAnimationInterfaceArrayP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :frameUtil, FrameUtil.jm_getInstance())
        JR.rput(this, :rotationAnimationInterfaceArrayP, JR.get(NullRotationAnimationFactory.jm_getFactoryInstance(), :NULL_ROTATION_ANIMATION_ARRAY))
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
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_animationInterfaceFactoryInterfaceArray)
        l_initIndexedAnimationInterfaceArray = JR.anew(l_size, nil)
        (jloop_n73744 = fn jloop_n73744, l_index ->
          if (l_index < l_size) do
            try do
                JR.aset(l_initIndexedAnimationInterfaceArray, l_index, JR.call(JR.aget(p_animationInterfaceFactoryInterfaceArray, l_index), :jm_getInstance, [0]))
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.aget(p_animationInterfaceFactoryInterfaceArray, l_index), :jm_toString, [])]), :jm_append, [" index: "]), :jm_appendint, [l_index]), :jm_toString, []), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(p_gdObject, :jm_toString, []), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
            jloop_n73744.(jloop_n73744, JR.int32(l_index + 1))
          end
        end
        jloop_n73744.(jloop_n73744, 0))
        JR.rput(this, :rotationAnimationInterfaceArrayP, l_initIndexedAnimationInterfaceArray)
        throw({:jreturn, l_initIndexedAnimationInterfaceArray})
    end)
  end


  def jm_setAnimationArray(this, p_rotationAnimationInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rotationAnimationInterfaceArrayP, p_rotationAnimationInterfaceArray)
    end)
  end


  def jm_getRotationAnimationInterfaceArray(this) do
    _ = this
    JR.get(this, :rotationAnimationInterfaceArrayP)
  end


  def jm_set(this, p_gameLayer, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :rotationAnimationInterfaceArrayP))
        (jloop_n74559 = fn jloop_n74559, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :rotationAnimationInterfaceArrayP), l_index), :jm_setFrame, [JR.call(JR.get(this, :frameUtil), :jm_getFrameForAngle, [JR.int16(0), 1])])
            jloop_n74559.(jloop_n74559, JR.int32(l_index + 1))
          end
        end
        jloop_n74559.(jloop_n74559, 0))
    end)
  end


  def jm_setRotation(this, p_gameLayer, p_angleAdjustment) when is_integer(p_angleAdjustment) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.lset(f, :rotationAnimation, nil)
        JR.lset(f, :rotationAnimation, JR.aget(JR.get(this, :rotationAnimationInterfaceArrayP), JR.get(l_gdObject, :animation)))
        if (JR.int32(p_angleAdjustment) > 0) do
            JR.lset(f, :value, p_angleAdjustment)
            JR.jwhile(fn -> (JR.int32(JR.lget(f, :value)) > 0) end, fn ->
                JR.call(JR.lget(f, :rotationAnimation), :jm_nextRotation, [])
                JR.lpostinc(f, :value, -1, :int16)
            end)
        else
            JR.lset(f, :value, p_angleAdjustment)
            JR.jwhile(fn -> (JR.int32(JR.lget(f, :value)) < 0) end, fn ->
                JR.call(JR.lget(f, :rotationAnimation), :jm_previousRotation, [])
                JR.lpostinc(f, :value, 1, :int16)
            end)
        end
    end)
  end

  def jm_setRotation(this, a1, a2), do: JR.scall(GDAnimationBehaviorBase, :jm_setRotation, [this, a1, a2])


  def jm_toString(this, p_gdObject, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimation = JR.aget(JR.get(this, :rotationAnimationInterfaceArrayP), JR.get(p_gdObject, :animation))
        JR.call(JR.call(p_stringBuffer, :jm_append, [JR.get(GraphicsStrings.jm_getInstance(), :ANGLE)]), :jm_appendint, [JR.int32(JR.call(JR.call(l_rotationAnimation, :jm_getAngleInfoP, []), :jm_getAngle, []))])
    end)
  end
end


