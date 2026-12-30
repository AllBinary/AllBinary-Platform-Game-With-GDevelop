# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

# The SwipeGesture extension tracks a single left button or touch in scene time.
defmodule Swipe do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_measure), do: String
  def jparam_type(:jm_direction), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :enabled, false)
    JR.put(this, :active, false)
    JR.put(this, :pointer, 0)
    JR.put(this, :start, 0)
    JR.put(this, :end, 0)
    JR.put(this, :endFrame, 0)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :lastX, 0)
    JR.put(this, :lastY, 0)
    JR.put(this, :layer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.put(this, :endFrame, -1)
        
        
        
        
        JR.rput(this, :layer, "")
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


  def jm_begin(this, p_pointer, p_point, p_now) when is_integer(p_pointer) and is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :enabled) || JR.get(this, :active)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :active, true)
        JR.put(this, :pointer, p_pointer)
        JR.put(this, :start, p_now)
        JR.put(this, :x, JR.call(p_point, :jm_getX, []))
        JR.put(this, :y, JR.call(p_point, :jm_getY, []))
        JR.put(this, :lastX, JR.get(this, :x))
        JR.put(this, :lastY, JR.get(this, :y))
    end)
  end


  def jm_move(this, p_pointer, p_point, p_ended, p_now, p_frame) when is_integer(p_pointer) and is_boolean(p_ended) and is_integer(p_now) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :active) || (p_pointer != JR.get(this, :pointer))) do
            throw({:jreturn, nil})
        end
        JR.put(this, :lastX, JR.call(p_point, :jm_getX, []))
        JR.put(this, :lastY, JR.call(p_point, :jm_getY, []))
        if p_ended do
            JR.put(this, :active, false)
            JR.put(this, :end, p_now)
            JR.put(this, :endFrame, p_frame)
        end
    end)
  end


  def jm_measure(this, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dx = JR.int32(JR.get(this, :lastX) - JR.get(this, :x))
        l_dy = JR.int32(JR.get(this, :lastY) - JR.get(this, :y))
        l_length = :math.ceil(JR.hypot(l_dx, l_dy))
        jswitch = JR.call(JR.call(JR.substring(p_expression, JR.add(JR.call(p_expression, :jm_lastIndexOf, [?:]), 1)), :jm_replace, ["this.gdUtil.", ""]), :jm_replace, ["()", ""])
        cond do
            jswitch == "StartPointX" ->
                throw({:jreturn, (JR.get(this, :x) * 1.0)})
            jswitch == "StartPointY" ->
                throw({:jreturn, (JR.get(this, :y) * 1.0)})
            jswitch == "EndPointX" ->
                throw({:jreturn, (JR.get(this, :lastX) * 1.0)})
            jswitch == "EndPointY" ->
                throw({:jreturn, (JR.get(this, :lastY) * 1.0)})
            jswitch == "DirectionX" ->
                throw({:jreturn, (l_dx * 1.0)})
            jswitch == "DirectionY" ->
                throw({:jreturn, (l_dy * 1.0)})
            jswitch == "DirectionNormX" ->
                throw({:jreturn, (if (l_length == 0.0), do: (0 * 1.0), else: JR.fdiv((l_dx * 1.0), l_length))})
            jswitch == "DirectionNormY" ->
                throw({:jreturn, (if (l_length == 0.0), do: (0 * 1.0), else: JR.fdiv((l_dy * 1.0), l_length))})
            jswitch == "Length" ->
                throw({:jreturn, l_length})
            jswitch == "Angle" ->
                throw({:jreturn, ((:math.atan2(l_dy, l_dx)) * (180.0 / :math.pi()))})
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", p_expression)})
        end
    end)
  end


  def jm_average(this, p_diagonal) when is_boolean(p_diagonal) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = Integer.mod(JR.int32(JR.d2i(:math.floor((JR.fdiv(__MODULE__.jm_measure(this, "Angle"), (((if p_diagonal, do: 45, else: 90)) * 1.0)) + 0.5)))), (if p_diagonal, do: 8, else: 4))
        throw({:jreturn, (if p_diagonal, do: JR.aget(JR.afrom(["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"]), l_index), else: JR.aget(JR.afrom(["RIGHT", "DOWN", "LEFT", "UP"]), l_index))})
    end)
  end


  def jm_value(this, p_function, p_now) when (is_binary(p_function) or is_nil(p_function)) and is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dx = JR.int32(JR.get(this, :lastX) - JR.get(this, :x))
        l_dy = JR.int32(JR.get(this, :lastY) - JR.get(this, :y))
        jswitch = JR.call(JR.substring(p_function, JR.add(JR.call(p_function, :jm_lastIndexOf, [?:]), 1)), :jm_replace, ["this.gdUtil.", ""])
        cond do
            jswitch == "StartX" ->
                throw({:jreturn, (JR.get(this, :x) * 1.0)})
            jswitch == "StartY" ->
                throw({:jreturn, (JR.get(this, :y) * 1.0)})
            jswitch == "EndX" ->
                throw({:jreturn, ((if JR.get(this, :active), do: 0, else: JR.get(this, :lastX)) * 1.0)})
            jswitch == "EndY" ->
                throw({:jreturn, ((if JR.get(this, :active), do: 0, else: JR.get(this, :lastY)) * 1.0)})
            jswitch == "DistanceX" ->
                throw({:jreturn, JR.jabs(l_dx)})
            jswitch == "DistanceY" ->
                throw({:jreturn, JR.jabs(l_dy)})
            jswitch == "Distance" ->
                throw({:jreturn, :math.sqrt((((l_dx * 1.0) * (l_dx * 1.0)) + ((l_dy * 1.0) * (l_dy * 1.0))))})
            jswitch == "Angle" ->
                throw({:jreturn, ((:math.atan2(l_dy, l_dx)) * (180.0 / :math.pi()))})
            jswitch == "Duration" ->
                throw({:jreturn, (((JR.int64(((if JR.get(this, :active), do: p_now, else: JR.get(this, :end))) - JR.get(this, :start))) * 1.0) * 0.001)})
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", p_function)})
        end
    end)
  end


  def jm_direction(this, p_expected) when (is_binary(p_expected) or is_nil(p_expected)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dx = JR.int32(JR.get(this, :lastX) - JR.get(this, :x))
        l_dy = JR.int32(JR.get(this, :lastY) - JR.get(this, :y))
        throw({:jreturn, (p_expected == (if (JR.jabs(l_dx) > JR.jabs(l_dy)), do: ((if (l_dx < 0), do: "Left", else: "Right")), else: ((if (l_dy < 0), do: "Up", else: "Down"))))})
    end)
  end
end


