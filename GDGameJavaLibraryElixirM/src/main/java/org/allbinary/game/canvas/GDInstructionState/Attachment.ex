# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule Attachment do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_apply), do: GDGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :base, nil)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :start, 0)
    JR.put(this, :offset, 0)
    JR.put(this, :baseX, 0.0)
    JR.put(this, :baseY, 0.0)
    JR.put(this, :lastX, 0.0)
    JR.put(this, :lastY, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_child, p_base) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_child, p_base)
    this
  end

  def jinit(this, p_child, p_base) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :base, p_base)
        JR.put(this, :start, JR.int32(JR.call(JR.get(p_base, :gdObject), :jm_Angle, [])))
        JR.put(this, :baseX, max(JR.f32(0.0001), JR.jabs(JR.get(JR.get(p_base, :gdObject), :scaleX))))
        JR.put(this, :baseY, max(JR.f32(0.0001), JR.jabs(JR.get(JR.get(p_base, :gdObject), :scaleY))))
        JR.put(this, :lastX, JR.get(this, :baseX))
        JR.put(this, :lastY, JR.get(this, :baseY))
        JR.put(this, :offset, JR.int32(JR.int32(JR.call(JR.get(p_child, :gdObject), :jm_Angle, [])) - JR.get(this, :start)))
        JR.put(this, :dx, JR.int32(JR.call(JR.get(p_child, :gdObject), :jm_CenterX, []) - JR.call(JR.get(p_base, :gdObject), :jm_CenterX, [])))
        JR.put(this, :dy, JR.int32(JR.call(JR.get(p_child, :gdObject), :jm_CenterY, []) - JR.call(JR.get(p_base, :gdObject), :jm_CenterY, [])))
    end)
  end


  def jm_apply(this, p_child) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.int32(JR.call(JR.get(JR.get(this, :base), :gdObject), :jm_Angle, []))
        l_radians = ((JR.int32(l_angle - JR.get(this, :start))) * (:math.pi() / 180.0))
        l_cos = :math.cos(l_radians)
        l_sin = :math.sin(l_radians)
        l_sx = max(JR.f32(0.0001), JR.jabs(JR.get(JR.get(JR.get(this, :base), :gdObject), :scaleX)))
        l_sy = max(JR.f32(0.0001), JR.jabs(JR.get(JR.get(JR.get(this, :base), :gdObject), :scaleY)))
        l_dx = (JR.fdiv((JR.i2f(JR.get(this, :dx)) * l_sx), JR.get(this, :baseX)) * 1.0)
        l_dy = (JR.fdiv((JR.i2f(JR.get(this, :dy)) * l_sy), JR.get(this, :baseY)) * 1.0)
        if ((l_sx != JR.get(this, :lastX)) || (l_sy != JR.get(this, :lastY))) do
            JR.rput(JR.get(p_child, :gdObject), :scaleX, JR.like(JR.get(JR.get(p_child, :gdObject), :scaleX), (JR.get(JR.get(p_child, :gdObject), :scaleX) * JR.fdiv(l_sx, JR.get(this, :lastX)))))
            JR.rput(JR.get(p_child, :gdObject), :scaleY, JR.like(JR.get(JR.get(p_child, :gdObject), :scaleY), (JR.get(JR.get(p_child, :gdObject), :scaleY) * JR.fdiv(l_sy, JR.get(this, :lastY)))))
            JR.call(p_child, :jm_updateSize, [])
            JR.put(this, :lastX, l_sx)
            JR.put(this, :lastY, l_sy)
        end
        JR.call(p_child, :jm_setPosition, [(JR.int32(JR.call(JR.get(JR.get(this, :base), :gdObject), :jm_CenterX, []) + JR.int32(JR.jround(((l_dx * l_cos) - (l_dy * l_sin))))) - JR.divide(JR.get(JR.get(p_child, :gdObject), :width), 2)), (JR.int32(JR.call(JR.get(JR.get(this, :base), :gdObject), :jm_CenterY, []) + JR.int32(JR.jround(((l_dx * l_sin) + (l_dy * l_cos))))) - JR.divide(JR.get(JR.get(p_child, :gdObject), :height), 2)), JR.call(p_child, :jm_getZP, [])])
        JR.call(JR.get(p_child, :gdObject), :jm_setAngle, [JR.int16((JR.int32(l_angle + JR.get(this, :offset)))), p_child])
        JR.call(p_child, :jm_updateGDObject, [0])
    end)
  end
end


