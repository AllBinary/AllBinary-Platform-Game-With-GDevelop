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
# package org.allbinary.game.layer.form

defmodule GDTextInputAnimationBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDItemAnimationBehavior
  def jinterfaces(), do: [GDGameLayerItemStateListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: GDGameLayer
  def jparam_type(:jm_itemStateChanged), do: GDGameLayer
  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      GDItemAnimationBehavior.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_gdObject, p_animationInterfaceFactoryInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setAnimationArray(this, p_animationArray) do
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


  def jm_itemStateChanged(this, p_gameLayerAsItem) do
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


  def jm_keyPressed(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_keyPressed(this, a1), do: JR.scall(GDItemAnimationBehavior, :jm_keyPressed, [this, a1])


  def jm_setFocus(this, p_hasFocus) when is_boolean(p_hasFocus) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setFocus(this, a1), do: JR.scall(GDItemAnimationBehavior, :jm_setFocus, [this, a1])
end


