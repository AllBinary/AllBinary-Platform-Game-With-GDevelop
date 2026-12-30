# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Tracks the drag preview independently of the committed selection. 
defmodule GDRtsSelection do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :selected, nil)
    JR.put(this, :preview, nil)
    JR.put(this, :startX, 0)
    JR.put(this, :startY, 0)
    JR.put(this, :dragging, false)
    JR.put(this, :additive, false)
    JR.put(this, :subtractive, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :selected, J.HashSet.jnew())
        JR.rput(this, :preview, J.HashSet.jnew())
        
        
        
        
        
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


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :selected), :jm_clear, [])
        JR.call(JR.get(this, :preview), :jm_clear, [])
        JR.put(this, :dragging, false)
    end)
  end


  def jm_contains(this, p_unit, p_pending) when is_boolean(p_pending) do
    _ = this
    JR.call(((if p_pending, do: JR.get(this, :preview), else: JR.get(this, :selected))), :jm_contains, [p_unit])
  end


  def jm_update(this, p_state, p_units, p_painter, p_x, p_y, p_button, p_add, p_subtract, p_color) when is_integer(p_x) and is_integer(p_y) and (is_binary(p_button) or is_nil(p_button)) and (is_binary(p_add) or is_nil(p_add)) and (is_binary(p_subtract) or is_nil(p_subtract)) and is_integer(p_color) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.call(p_painter, :jm_control, []), :jm_beginFrame, [])
        l_pressed = JR.call(p_state, :jm_pointerDown, [p_button])
        if (l_pressed && !JR.get(this, :dragging)) do
            JR.put(this, :dragging, true)
            JR.put(this, :startX, p_x)
            JR.put(this, :startY, p_y)
            JR.put(this, :additive, JR.call(p_state, :jm_held, [p_add]))
            JR.put(this, :subtractive, JR.call(p_state, :jm_held, [p_subtract]))
            if (!JR.get(this, :additive) && !JR.get(this, :subtractive)) do
                JR.call(JR.get(this, :selected), :jm_clear, [])
            end
        end
        if !JR.get(this, :dragging) do
            throw({:jreturn, nil})
        end
        l_left = min(JR.get(this, :startX), p_x)
        l_right = max(JR.get(this, :startX), p_x)
        l_top = min(JR.get(this, :startY), p_y)
        l_bottom = max(JR.get(this, :startY), p_y)
        l_box = ((l_left != l_right) && (l_top != l_bottom))
        if (l_pressed && l_box) do
            JR.call(JR.call(p_painter, :jm_control, []), :jm_rectangle, [l_left, l_top, l_right, l_bottom, p_color])
        end
        JR.call(JR.get(this, :preview), :jm_clear, [])
        JR.jforeach(p_units, fn jitem -> JR.lset(f, :unit, jitem) end, fn ->
            if JR.call(JR.lget(f, :unit), :jm_isDestroyed, []) do
                JR.call(JR.get(this, :selected), :jm_remove, [JR.lget(f, :unit)])
                throw(:jcontinue)
            end
            l_anyType = JR.get(JR.lget(f, :unit), :gdObject)
            l_centerX = JR.int32(JR.call(l_anyType, :jm_CenterX, []) - JR.call(JR.lget(f, :unit), :jm_spriteOriginX, []))
            l_centerY = JR.int32(JR.call(l_anyType, :jm_CenterY, []) - JR.call(JR.lget(f, :unit), :jm_spriteOriginY, []))
            l_contains = (if l_box, do: ((((l_centerX >= l_left) && (l_centerX <= l_right)) && (l_centerY >= l_top)) && (l_centerY <= l_bottom)), else: JR.call(JR.lget(f, :unit), :jm_pathContains, [p_x, p_y]))
            if l_contains do
                JR.call(JR.get(this, :preview), :jm_add, [JR.lget(f, :unit)])
            end
        end)
        if !l_pressed do
            if JR.get(this, :subtractive) do
                JR.call(JR.get(this, :selected), :jm_removeAll, [JR.get(this, :preview)])
            else
                JR.call(JR.get(this, :selected), :jm_addAll, [JR.get(this, :preview)])
            end
            JR.call(JR.get(this, :preview), :jm_clear, [])
            JR.put(this, :dragging, false)
        end
    end)
  end
end


