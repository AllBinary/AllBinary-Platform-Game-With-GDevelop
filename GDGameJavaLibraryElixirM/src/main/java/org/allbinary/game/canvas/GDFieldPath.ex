# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
defmodule GDFieldPath do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_condition), do: String
  def jparam_type(:jm_deposit), do: GDMarchingField
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :width, 0.0)
    JR.put(this, :height, 0.0)
    JR.put(this, :minimumLength, 0.0)
    JR.put(this, :x, nil)
    JR.put(this, :y, nil)
    JR.put(this, :count, 0)
    JR.put(this, :frame, 0)
    JR.put(this, :length, 0.0)
    JR.put(this, :start, false)
    JR.put(this, :vertex, false)
    JR.put(this, :done, false)
    JR.put(this, :drawing, false)
    JR.put(this, :hitX, 0.0)
    JR.put(this, :hitY, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :x, JR.anew(32, 0.0, "D"))
        JR.rput(this, :y, JR.anew(32, 0.0, "D"))
        
        JR.put(this, :frame, -1)
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_width, p_height, p_minimumLength) when is_number(p_width) and is_number(p_height) and is_number(p_minimumLength) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_minimumLength)
    this
  end

  def jinit(this, p_width, p_height, p_minimumLength) when is_number(p_width) and is_number(p_height) and is_number(p_minimumLength) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    p_minimumLength = p_minimumLength * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :width, max(1, p_width))
        JR.put(this, :height, max(1, p_height))
        JR.put(this, :minimumLength, p_minimumLength)
    end)
  end


  def jm_append(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :count) == JR.alength(JR.get(this, :x))) do
            JR.rput(this, :x, Arrays.jm_copyOf(JR.get(this, :x), JR.int32(JR.get(this, :count) * 2)))
            JR.rput(this, :y, Arrays.jm_copyOf(JR.get(this, :y), JR.int32(JR.get(this, :count) * 2)))
        end
        if (JR.get(this, :count) > 0) do
            JR.put(this, :length, JR.int32(JR.d2i(((JR.get(this, :length) * 1.0) + JR.hypot((JR.aget(JR.get(this, :x), JR.int32(JR.get(this, :count) - 1)) - p_x), (JR.aget(JR.get(this, :y), JR.int32(JR.get(this, :count) - 1)) - p_y))))))
        end
        JR.aset(JR.get(this, :x), JR.get(this, :count), p_x)
        JR.aset(JR.get(this, :y), JR.get(this, :count), p_y)
        JR.postinc(this, :count, 1, :int32)
    end)
  end


  def jm_reset(this, p_down, p_x, p_y) when is_boolean(p_down) and is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :start, false)
        JR.put(this, :vertex, false)
        JR.put(this, :done, false)
        JR.put(this, :drawing, p_down)
        JR.put(this, :count, 0)
        JR.put(this, :length, 0)
        if p_down do
            __MODULE__.jm_append(this, p_x, p_y)
        end
    end)
  end


  def jm_step(this, p_frame, p_down, p_x, p_y) when is_integer(p_frame) and is_boolean(p_down) and is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :frame) == p_frame) do
            throw({:jreturn, false})
        end
        JR.put(this, :frame, p_frame)
        JR.put(this, :start, false)
        JR.put(this, :vertex, false)
        JR.put(this, :done, false)
        if (!JR.get(this, :drawing) && p_down) do
            __MODULE__.jm_reset(this, true, p_x, p_y)
            JR.put(this, :start, true)
        else
            if JR.get(this, :drawing) do
            l_last = JR.int32(JR.get(this, :count) - 1)
            if ((:math.floor(JR.fdiv(p_x, JR.get(this, :width))) != :math.floor(JR.fdiv(JR.aget(JR.get(this, :x), l_last), JR.get(this, :width)))) || (:math.floor(JR.fdiv(p_y, JR.get(this, :height))) != :math.floor(JR.fdiv(JR.aget(JR.get(this, :y), l_last), JR.get(this, :height))))) do
                __MODULE__.jm_append(this, p_x, p_y)
                JR.put(this, :vertex, true)
            end
            if !p_down do
                JR.put(this, :drawing, false)
                JR.put(this, :done, ((JR.get(this, :length) * 1.0) >= JR.get(this, :minimumLength)))
                JR.put(this, :vertex, false)
            end
        end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_condition(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if String.ends_with?(p_type, "::PathIsStarted") do
            throw({:jreturn, JR.get(this, :start)})
        end
        if String.ends_with?(p_type, "::VertexIsAdded") do
            throw({:jreturn, JR.get(this, :vertex)})
        end
        if String.ends_with?(p_type, "::PathIsDone") do
            throw({:jreturn, JR.get(this, :done)})
        end
        if String.ends_with?(p_type, "::IsDrawingPath") do
            throw({:jreturn, JR.get(this, :drawing)})
        end
        if String.ends_with?(p_type, "::PathIsLongEnough") do
            throw({:jreturn, ((JR.get(this, :length) * 1.0) >= JR.get(this, :minimumLength))})
        end
        if String.ends_with?(p_type, "::HasIntersection") do
            throw({:jreturn, __MODULE__.jm_crossed(this)})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_crossed(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_last = JR.int32(JR.get(this, :count) - 1)
        if (l_last < 3) do
            throw({:jreturn, false})
        end
        l_ax = JR.aget(JR.get(this, :x), JR.int32(l_last - 1))
        l_ay = JR.aget(JR.get(this, :y), JR.int32(l_last - 1))
        l_dx = (JR.aget(JR.get(this, :x), l_last) - l_ax)
        l_dy = (JR.aget(JR.get(this, :y), l_last) - l_ay)
        JR.lset(f, :i, 1)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.int32(l_last - 1)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_ex = (JR.aget(JR.get(this, :x), JR.lget(f, :i)) - JR.aget(JR.get(this, :x), JR.int32(JR.lget(f, :i) - 1)))
            l_ey = (JR.aget(JR.get(this, :y), JR.lget(f, :i)) - JR.aget(JR.get(this, :y), JR.int32(JR.lget(f, :i) - 1)))
            l_divisor = ((l_dx * l_ey) - (l_dy * l_ex))
            if (l_divisor == 0.0) do
                throw(:jcontinue)
            end
            l_ux = (JR.aget(JR.get(this, :x), JR.int32(JR.lget(f, :i) - 1)) - l_ax)
            l_uy = (JR.aget(JR.get(this, :y), JR.int32(JR.lget(f, :i) - 1)) - l_ay)
            l_t = JR.fdiv((((l_ux * l_ey) - (l_uy * l_ex))), l_divisor)
            l_u = JR.fdiv((((l_ux * l_dy) - (l_uy * l_dx))), l_divisor)
            if ((((l_t >= 0.0) && (l_t <= 1.0)) && (l_u >= 0.0)) && (l_u <= 1.0)) do
                JR.put(this, :hitX, (l_ax + (l_t * l_dx)))
                JR.put(this, :hitY, (l_ay + (l_t * l_dy)))
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_intersects(this, p_field, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n77055 = fn jloop_n77055, l_i ->
          if (l_i <= JR.get(this, :count)) do
            l_px = (if (l_i == JR.get(this, :count)), do: p_x, else: JR.aget(JR.get(this, :x), l_i))
            l_py = (if (l_i == JR.get(this, :count)), do: p_y, else: JR.aget(JR.get(this, :y), l_i))
            if JR.call(p_field, :jm_contains, [l_px, l_py]) do
                JR.put(this, :hitX, l_px)
                JR.put(this, :hitY, l_py)
                throw({:jreturn, true})
            end
            jloop_n77055.(jloop_n77055, JR.int32(l_i + 1))
          end
        end
        jloop_n77055.(jloop_n77055, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_deposit(this, p_field) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n77514 = fn jloop_n77514, l_i ->
          if (l_i < JR.get(this, :count)) do
            JR.call(p_field, :jm_stroke, [JR.aget(JR.get(this, :x), JR.int32(l_i - 1)), JR.aget(JR.get(this, :y), JR.int32(l_i - 1)), JR.aget(JR.get(this, :x), l_i), JR.aget(JR.get(this, :y), l_i), 10, 1.5, false])
            jloop_n77514.(jloop_n77514, JR.int32(l_i + 1))
          end
        end
        jloop_n77514.(jloop_n77514, 1))
    end)
  end


  def jm_display(this, p_layer, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing)) do
            throw({:jreturn, nil})
        end
        l_painter = JR.get(p_layer, :primitiveDrawing)
        JR.call(l_painter, :jm_clearShapes, [])
        if !JR.get(this, :drawing) do
            throw({:jreturn, nil})
        end
        (jloop_n77944 = fn jloop_n77944, l_i ->
          if (l_i <= JR.get(this, :count)) do
            l_px = (if (l_i == JR.get(this, :count)), do: p_x, else: JR.aget(JR.get(this, :x), l_i))
            l_py = (if (l_i == JR.get(this, :count)), do: p_y, else: JR.aget(JR.get(this, :y), l_i))
            JR.call(l_painter, :jm_draw, [false, (JR.int32(JR.d2i(JR.aget(JR.get(this, :x), JR.int32(l_i - 1)))) - JR.call(p_layer, :jm_getXP, [])), (JR.int32(JR.d2i(JR.aget(JR.get(this, :y), JR.int32(l_i - 1)))) - JR.call(p_layer, :jm_getYP, [])), (JR.int32(JR.d2i(l_px)) - JR.call(p_layer, :jm_getXP, [])), (JR.int32(JR.d2i(l_py)) - JR.call(p_layer, :jm_getYP, [])), 4])
            jloop_n77944.(jloop_n77944, JR.int32(l_i + 1))
          end
        end
        jloop_n77944.(jloop_n77944, 1))
    end)
  end
end


