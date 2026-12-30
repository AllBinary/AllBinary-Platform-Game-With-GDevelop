# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
defmodule GDRelativePointer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_DEFAULT_TOUCH_SPEED(), do: 2.0
  def jstatic_set_DEFAULT_TOUCH_SPEED(value), do: JR.static_put(__MODULE__, :DEFAULT_TOUCH_SPEED, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :active, false)
    JR.put(this, :contact, false)
    JR.put(this, :releaseWithContact, false)
    JR.put(this, :contactId, 0)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :sampled, false)
    JR.put(this, :dx, 0.0)
    JR.put(this, :dy, 0.0)
    JR.put(this, :touchSpeed, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        JR.put(this, :touchSpeed, GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED())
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


  def jm_active(this) do
    _ = this
    JR.get(this, :active)
  end


  def jm_request(this, p_mouseX, p_mouseY) when is_integer(p_mouseX) and is_integer(p_mouseY) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :active) do
            throw({:jreturn, nil})
        end
        JR.put(this, :active, true)
        JR.put(this, :releaseWithContact, JR.get(this, :contact))
        if !JR.get(this, :contact) do
            JR.put(this, :x, p_mouseX)
            JR.put(this, :y, p_mouseY)
        end
        JR.put(this, :sampled, true)
        JR.put(this, :dx, 0.0)
        JR.put(this, :dy, 0.0)
    end)
  end


  def jm_exit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :active, false)
        JR.put(this, :releaseWithContact, false)
        JR.put(this, :dx, 0.0)
        JR.put(this, :dy, 0.0)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_exit(this)
        JR.put(this, :contact, false)
        JR.put(this, :sampled, false)
        JR.put(this, :touchSpeed, GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED())
    end)
  end


  def jm_pressed(this, p_id, p_point) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :contact) && (JR.get(this, :contactId) != p_id)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :contact, true)
        JR.put(this, :contactId, p_id)
        JR.put(this, :x, JR.call(p_point, :jm_getX, []))
        JR.put(this, :y, JR.call(p_point, :jm_getY, []))
        JR.put(this, :sampled, true)
    end)
  end


  def jm_moved(this, p_id, p_point, p_ended) when is_integer(p_id) and is_boolean(p_ended) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :contact) || (p_id != JR.get(this, :contactId))) do
            throw({:jreturn, nil})
        end
        if JR.get(this, :active) do
            JR.put(this, :dx, (JR.get(this, :dx) + (((JR.call(p_point, :jm_getX, []) - JR.get(this, :x))) * JR.get(this, :touchSpeed))))
            JR.put(this, :dy, (JR.get(this, :dy) + (((JR.call(p_point, :jm_getY, []) - JR.get(this, :y))) * JR.get(this, :touchSpeed))))
        end
        JR.put(this, :x, JR.call(p_point, :jm_getX, []))
        JR.put(this, :y, JR.call(p_point, :jm_getY, []))
        JR.put(this, :sampled, true)
        if p_ended do
            JR.put(this, :contact, false)
            if JR.get(this, :releaseWithContact) do
                __MODULE__.jm_exit(this)
            end
        end
    end)
  end


  def jm_hover(this, p_mouseX, p_mouseY) when is_integer(p_mouseX) and is_integer(p_mouseY) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((!JR.get(this, :active) || JR.get(this, :contact)) || JR.get(this, :sampled)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :dx, (JR.get(this, :dx) + (JR.int32(p_mouseX - JR.get(this, :x)) * 1.0)))
        JR.put(this, :dy, (JR.get(this, :dy) + (JR.int32(p_mouseY - JR.get(this, :y)) * 1.0)))
        JR.put(this, :x, p_mouseX)
        JR.put(this, :y, p_mouseY)
        JR.put(this, :sampled, true)
    end)
  end


  def jm_finishFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :sampled, false)
        JR.put(this, :dx, 0.0)
        JR.put(this, :dy, 0.0)
    end)
  end
end


