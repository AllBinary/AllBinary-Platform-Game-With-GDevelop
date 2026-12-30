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

defmodule GDAnimationBehaviorBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDAnimationBehaviorBase.jnew()) end)
    end)
    nil
  end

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDAnimationBehaviorBase.jstatic_instance()
  end


  def jm_init(this, p_gdObject, p_animationInterfaceFactoryInterfaceArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_animationInterfaceFactoryInterfaceArray)
        l_initIndexedAnimationInterfaceArray = JR.anew(l_size, nil)
        (jloop_n73637 = fn jloop_n73637, l_index ->
          if (l_index < l_size) do
            try do
                JR.aset(l_initIndexedAnimationInterfaceArray, l_index, JR.call(JR.aget(p_animationInterfaceFactoryInterfaceArray, l_index), :jm_getInstance, [JR.call(p_gdObject, :jm_hashCode, [])]))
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
            jloop_n73637.(jloop_n73637, JR.int32(l_index + 1))
          end
        end
        jloop_n73637.(jloop_n73637, 0))
        throw({:jreturn, l_initIndexedAnimationInterfaceArray})
    end)
  end


  def jm_setAnimationArray(this, p_rotationAnimationInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_hasFocus(this) do
    _ = this
    false
  end


  def jm_setFocus(this, p_focused) when is_boolean(p_focused) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_add(this, p_gameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_set(this, p_gameLayer, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setRotation(this, p_gameLayer, p_angleAdjustment) when is_integer(p_angleAdjustment) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_animate(this, p_gdObject, p_initIndexedAnimationInterfaceArray, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_toString(this, p_gdObject, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


