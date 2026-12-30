# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

defmodule GDFlagLayerInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [LayerInterfaceFactoryInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_NAME(), do: "GDFlagLayerInterfaceFactory"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDFlagLayerInterfaceFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :index, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :index, 0)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDFlagLayerInterfaceFactory.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getNextInstance(this, p_hashtable, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameLayerList = BasicArrayListD.jnew()
        l_gameLayerDestroyedList = BasicArrayListD.jnew()
        l_behaviorList = BasicArrayListD.jnew()
        l_groupInterface = JR.afrom([])
        l_animationInterfaceFactoryInterfaceArray = JR.afrom([NullRotationAnimationFactory.jm_getFactoryInstance()])
        l_proceduralAnimationInterfaceFactoryInterfaceArray = JR.afrom([NullRotationAnimationFactory.jm_getFactoryInstance()])
        l_layerInfo = RectangleFactory.jstatic_SINGLETON()
        l_rectangleArrayOfArrays = RectangleFactory.jstatic_ARRAY_OF_ARRAYS()
        l_gameLayerFactory = GDGameLayerFactory.jnew(l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, GDRotationBehaviorFactory.jm_getInstance(), false)
        l_gdObject = GDObject.jnew(0, 0, GDFlagLayerInterfaceFactory.jstatic_NAME(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.call(l_gdObject, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), p_x, p_y, p_z])
        l_layer = JR.call(l_gameLayerFactory, :jm_create, [-1, GDFlagLayerInterfaceFactory.jstatic_NAME(), l_gdObject, 0.0, 0.0, GDConditionWithGroupActions.jnew()])
        JR.call(l_layer, :jm_setAllBinaryGameLayerManager, [JR.call(p_hashtable, :jm_get, [AllBinaryGameLayerManager.jstatic_ID()])])
        throw({:jreturn, l_layer})
    end)
  end
end


