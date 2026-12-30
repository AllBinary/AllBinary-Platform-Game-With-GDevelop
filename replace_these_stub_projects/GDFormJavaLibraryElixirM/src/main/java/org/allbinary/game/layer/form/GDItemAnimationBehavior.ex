# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

defmodule GDItemAnimationBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDAnimationBehaviorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameKeyFactory, nil)
    JR.put(this, :hasFocus, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameKeyFactory, GameKeyFactory.jm_getInstance())
        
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


  def jm_select(this, p_gameKey, p_keyCode) when is_integer(p_keyCode) do
    _ = this
    0
  end

  def jm_select(this, a1, a2), do: JR.scall(GDAnimationBehaviorBase, :jm_select, [this, a1, a2])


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

  def jm_keyPressed(this, a1), do: JR.scall(GDAnimationBehaviorBase, :jm_keyPressed, [this, a1])


  def jm_isFocusable(this) do
    _ = this
    true
  end


  def jm_setFocus(this, p_hasFocus) when is_boolean(p_hasFocus) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hasFocus, p_hasFocus)
    end)
  end

  def jm_setFocus(this, a1), do: JR.scall(GDAnimationBehaviorBase, :jm_setFocus, [this, a1])


  def jm_hasFocus(this) do
    _ = this
    JR.get(this, :hasFocus)
  end


  def jm_traverse(this, p_gameKeyCode, p_top, p_bottom, p_action) when is_integer(p_gameKeyCode) and is_integer(p_top) and is_integer(p_bottom) and is_boolean(p_action) do
    _ = this
    0
  end

  def jm_traverse(this, a1, a2, a3, a4), do: JR.scall(GDAnimationBehaviorBase, :jm_traverse, [this, a1, a2, a3, a4])
end


