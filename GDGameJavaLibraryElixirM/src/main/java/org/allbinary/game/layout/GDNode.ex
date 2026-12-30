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
# package org.allbinary.game.layout

defmodule GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processGameKey), do: GameKeyEvent
  def jparam_type(:jm_processKeyAsInteger), do: J.Integer
  def jparam_type(:jm_processMotionStats), do: MotionGestureEvent
  def jparam_type(:jm_processCreateWithGDObject), do: GDObject
  def jparam_type(:jm_processCreateStats), do: GDObject
  def jparam_type(:jm_processReleasedStats), do: GDObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :nodeStatsFactory, nil)
    JR.put(this, :currentRunnable, nil)
    JR.put(this, :matchedForElse, false)
    JR.put(this, :name, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :nodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :currentRunnable, NullRunnable.jm_getInstance())
        
        
    nil
  end


  def jnew(p_name) when is_integer(p_name) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when is_integer(p_name) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :name, p_name)
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentRunnable, NullRunnable.jm_getInstance())
    end)
  end


  def jm_process(this) do
    _ = this
    true
  end


  def jm_processExtensionParams(this, p_objecArray, p_intArray, p_longArray, p_floatArray) do
    _ = this
    true
  end


  def jm_processStats(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [2, JR.get(this, :name)])
    end)
  end


  def jm_processStatsE(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [3, JR.get(this, :name)])
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_processReleasedStats, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleasedStats(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [4, JR.get(this, :name)])
    end)
  end


  def jm_processGameKey(this, p_gameKeyEvent) do
    _ = this
    false
  end


  def jm_processReleased(this, p_gameKeyEvent) do
    cond do
      JR.instance_of(p_gameKeyEvent, GameKeyEvent) -> jm_processReleased__LGameKeyEvent_2(this, p_gameKeyEvent)
      true -> jm_processReleased__LInteger_2(this, p_gameKeyEvent)
    end
  end

  # Java overload processReleased(Integer keyAsInteger) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_processReleased__LGameKeyEvent_2(this, p_gameKeyEvent) do
    _ = this
    false
  end

  def jm_processReleased__LInteger_2(this, p_keyAsInteger) do
    _ = this
    false
  end


  def jm_processKeyAsInteger(this, p_keyAsInteger) do
    _ = this
    false
  end



  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    _ = this
    false
  end


  def jm_processScrolling(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    _ = this
    false
  end


  def jm_processMotionStats(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [5, JR.get(this, :name)])
    end)
  end


  def jm_processIndex(this, p_index) when is_integer(p_index) do
    _ = this
    false
  end


  def jm_processIndexStats(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [6, JR.get(this, :name)])
    end)
  end


  def jm_processEnd(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processIndexEnd(this, p_index, p_createIndex) when is_integer(p_index) and is_integer(p_createIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processEndStats(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [7, JR.get(this, :name)])
    end)
  end


  def jm_processCreate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if true do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processCreateWithGDObject(this, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        if true do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processCreateByName(this, p_gdObject, p_createString, p_createIndex) when (is_binary(p_createString) or is_nil(p_createString)) and is_integer(p_createIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        if true do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processCreateGD(this, p_gameLayerArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        if true do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processCreateStats(this, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [10, JR.get(this, :name)])
    end)
  end


  def jm_processReleasedStats(this, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [11, JR.get(this, :name)])
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_processGDStats, [p_gameLayerArray])
        throw({:jreturn, false})
    end)
  end


  def jm_processGDStats(this, p_gameLayerArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nodeStatsFactory), :jm_push, [14, JR.get(this, :name)])
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_processSub(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_processMotionSub(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_processArraySub(this, p_gameLayerArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_processC(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getReturnValue(this) do
    _ = this
    JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end
end


