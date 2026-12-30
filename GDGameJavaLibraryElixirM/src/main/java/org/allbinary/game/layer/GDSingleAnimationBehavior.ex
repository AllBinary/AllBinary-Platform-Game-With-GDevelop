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

defmodule GDSingleAnimationBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDAnimationBehaviorBase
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDSingleAnimationBehavior.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :elapsedTime, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :elapsedTime, 0)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDSingleAnimationBehavior.jstatic_instance()
  end


  def jm_animate(this, p_gdObject, p_initIndexedAnimationInterfaceArray, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.put(this, :elapsedTime, JR.int64(JR.get(this, :elapsedTime) + p_timeDelta))
            if (JR.get(this, :elapsedTime) > 200) do
                JR.put(this, :elapsedTime, JR.int64(JR.get(this, :elapsedTime) - 200))
                JR.call(JR.aget(p_initIndexedAnimationInterfaceArray, JR.get(p_gdObject, :animation)), :jm_nextFrame, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "animate", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_animate(this, a1, a2, a3), do: JR.scall(GDAnimationBehaviorBase, :jm_animate, [this, a1, a2, a3])
end


