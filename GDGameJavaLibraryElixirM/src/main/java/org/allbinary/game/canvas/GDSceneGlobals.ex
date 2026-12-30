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
# package org.allbinary.game.canvas

defmodule GDSceneGlobals do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_hasCurrent, 0), do: true
  def jstatic_method?(:jm_current, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ACTIVE(), do: JR.static_get(__MODULE__, :ACTIVE, fn -> nil end)
  def jstatic_set_ACTIVE(value), do: JR.static_put(__MODULE__, :ACTIVE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ACTIVE, fn -> jstatic_set_ACTIVE(ThreadLocal.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :instructions, nil)
    JR.put(this, :anyKeyProcessorArray, nil)
    JR.put(this, :inputProcessorArray, nil)
    JR.put(this, :unmappedInputProcessorArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :instructions, GDInstructionState.jnew())
        JR.rput(this, :anyKeyProcessorArray, JR.anew(1, nil))
        JR.rput(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.rput(this, :unmappedInputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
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


  def jm_hasCurrent() do
    JR.class_init(__MODULE__)
    (JR.call(GDSceneGlobals.jstatic_ACTIVE(), :jm_get, []) != nil)
  end


  def jm_deactivate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(GDSceneGlobals.jstatic_ACTIVE(), :jm_get, []) == this) do
            JR.call(GDSceneGlobals.jstatic_ACTIVE(), :jm_remove, [])
        end
    end)
  end


  def jm_current() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_globals = JR.call(GDSceneGlobals.jstatic_ACTIVE(), :jm_get, [])
        if (l_globals == nil) do
            throw({:jexception, JR.exception("IllegalStateException", "No active GDevelop scene")})
        end
        throw({:jreturn, l_globals})
    end)
  end


  def jm_activate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(GDSceneGlobals.jstatic_ACTIVE(), :jm_set, [this])
    end)
  end
end


