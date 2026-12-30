# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

defmodule GDForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RawKeyEventListener, DownKeyEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onPressGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onDownGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onDownKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onDownKey), do: J.Integer
  def jparam_type(:jm_onUpGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_append), do: GDGameLayer
  def jparam_type(:jm_setItemStateListener), do: GDGameLayerItemStateListener
  def jparam_type(:jm_fireItemStateListener), do: GDGameLayer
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_onEventRaw(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_submit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_close(this) do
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


  def jm_onPressGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onDownGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onDownKeyEvent(this, p_keyInteger) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onDownKey(this, p_keyInteger) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onUpGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_append(this, p_gameLayerAsItem) do
    _ = this
    -1
  end


  def jm_delete(this, p_itemNum) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_deleteAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_get(this, p_itemNum) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getHeight(this) do
    _ = this
    -1
  end


  def jm_getWidth(this) do
    _ = this
    -1
  end


  def jm_insert(this, p_itemNum, p_gameLayerAsItem) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_set(this, p_itemNum, p_gameLayerAsItem) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setItemStateListener(this, p_iListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_size(this) do
    _ = this
    0
  end


  def jm_fireItemStateListener(this, p_gameLayerAsItem) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_fireItemStateListener(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_hideNotify(this) do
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


  def jm_keyReleased(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_keyRepeated(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_keyReleasedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_showNotify(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_traverse(this, p_keyCode, p_top, p_bottom) when is_integer(p_keyCode) and is_integer(p_top) and is_integer(p_bottom) do
    _ = this
    -1
  end


  def jm_getTopVisibleIndex(this, p_top) when is_integer(p_top) do
    _ = this
    -1
  end


  def jm_getBottomVisibleIndex(this, p_bottom) when is_integer(p_bottom) do
    _ = this
    -1
  end


  def jm_getHeightToItem(this, p_itemIndex) when is_integer(p_itemIndex) do
    _ = this
    -1
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


