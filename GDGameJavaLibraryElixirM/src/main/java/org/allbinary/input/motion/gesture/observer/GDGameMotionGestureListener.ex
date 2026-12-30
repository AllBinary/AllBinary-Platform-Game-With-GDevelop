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
# package org.allbinary.input.motion.gesture.observer

defmodule GDGameMotionGestureListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [MotionGestureEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onUpMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDownMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onLeftMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onRightMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalDownRightMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalDownLeftMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalUpRightMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalUpLeftMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onScrolledMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onPressedMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_released), do: MotionGestureEvent
  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :gameLayerDraggedList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :gameLayerDraggedList, BasicArrayListD.jnew())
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
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this)
    end)
  end


  def jm_onUpMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDownMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onLeftMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onRightMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalDownRightMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalDownLeftMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalUpRightMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalUpLeftMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onPressedMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_abToGBUtil = ABToGBUtil.jm_getInstance()
        l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
        l_point = JR.call(p_ev, :jm_getCurrentPoint, [])
        l_size = JR.call(l_allBinaryGameLayerManager, :jm_getSize, [])
        JR.lset(f, :draggableGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            if !(JR.instance_of(JR.call(l_allBinaryGameLayerManager, :jm_getLayerAt, [JR.lget(f, :index)]), CollidableDestroyableDamageableLayer)) do
                throw(:jcontinue)
            end
            JR.lset(f, :draggableGameLayer, JR.call(l_allBinaryGameLayerManager, :jm_getLayerAt, [JR.lget(f, :index)]))
            if (JR.call(JR.get(this, :gameLayerDraggedList), :jm_size, []) == 0) do
                if JR.get(JR.lget(f, :draggableGameLayer), :isDraggable) do
                    if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.call(JR.lget(f, :draggableGameLayer), :jm_getXP, []), JR.call(JR.lget(f, :draggableGameLayer), :jm_getYP, []), JR.call(JR.lget(f, :draggableGameLayer), :jm_getX2, []), JR.call(JR.lget(f, :draggableGameLayer), :jm_getY2, []), JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, [])]) do
                        JR.rput(JR.lget(f, :draggableGameLayer), :isDropped, false)
                        JR.rput(JR.lget(f, :draggableGameLayer), :isDragged, true)
                        JR.call(JR.get(this, :gameLayerDraggedList), :jm_add, [JR.lget(f, :draggableGameLayer)])
                    end
                end
            end
        end)
    end)
  end


  def jm_released(this, p_ev) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_size = JR.call(JR.get(this, :gameLayerDraggedList), :jm_size, [])
            JR.lset(f, :draggableGameLayer, nil)
            (jloop_n68130 = fn jloop_n68130, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :draggableGameLayer, JR.call(JR.get(this, :gameLayerDraggedList), :jm_get, [l_index]))
                JR.rput(JR.lget(f, :draggableGameLayer), :isDragged, false)
                JR.rput(JR.lget(f, :draggableGameLayer), :isDropped, true)
                jloop_n68130.(jloop_n68130, JR.int32(l_index + 1))
              end
            end
            jloop_n68130.(jloop_n68130, 0))
            JR.call(JR.get(this, :gameLayerDraggedList), :jm_clear, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(p_ev, :jm_getMotionGesture, [])])])
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(l_stringBuffer, :jm_toString, []), this, "release", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_motionGestureInput = JR.call(p_ev, :jm_getMotionGesture, [])
            if (l_motionGestureInput == JR.get(TouchMotionGestureFactory.jm_getInstance(), :PRESSED)) do
                JR.call(this, :jm_onPressedMotionGestureEvent, [p_ev])
            else
                if (l_motionGestureInput == JR.get(TouchMotionGestureFactory.jm_getInstance(), :RELEASED)) do
                JR.call(this, :jm_released, [p_ev])
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(p_ev, :jm_getMotionGesture, [])])])
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(l_stringBuffer, :jm_toString, []), this, "onMotionGestureEvent", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


