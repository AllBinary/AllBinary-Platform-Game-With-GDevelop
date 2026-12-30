# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.input.motion.gesture.observer

defmodule GDMotionGestureEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BaseMotionGestureEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onScrolledMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil

def jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(), do: JR.static_get(__MODULE__, :NULL_GD_MOTION_GESTURE_EVENT_LISTENER, fn -> nil end)
  def jstatic_set_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(value), do: JR.static_put(__MODULE__, :NULL_GD_MOTION_GESTURE_EVENT_LISTENER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GD_MOTION_GESTURE_EVENT_LISTENER, fn -> jstatic_set_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(GDMotionGestureEventListener.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :initialized, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :initialized, false)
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


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


