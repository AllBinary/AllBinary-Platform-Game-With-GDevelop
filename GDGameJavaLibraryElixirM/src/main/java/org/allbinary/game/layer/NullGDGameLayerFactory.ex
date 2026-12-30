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

defmodule NullGDGameLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_create), do: GDObject
  def jparam_type(_), do: nil

def jstatic_NULL_GD_GAME_LAYER_FACTORY(), do: JR.static_get(__MODULE__, :NULL_GD_GAME_LAYER_FACTORY, fn -> nil end)
  def jstatic_set_NULL_GD_GAME_LAYER_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_GD_GAME_LAYER_FACTORY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GD_GAME_LAYER_FACTORY, fn -> jstatic_set_NULL_GD_GAME_LAYER_FACTORY(NullGDGameLayerFactory.jnew()) end)
    end)
    nil
  end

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
        GDGameLayerFactory.jinit(this, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []), JR.get(GroupFactory.jm_getInstance(), :NULL_GROUP_ARRAY), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []), JR.afrom([NullRotationAnimationFactory.jm_getFactoryInstance()]), JR.afrom([NullRotationAnimationFactory.jm_getFactoryInstance()]), RectangleFactory.jstatic_SINGLETON(), RectangleFactory.jstatic_ARRAY_OF_ARRAYS(), GDRotationBehaviorFactory.jm_getInstance(), false)
        NullGDGameLayerFactory.jinitfields(this)
    end)
  end


  def jm_create(this, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


