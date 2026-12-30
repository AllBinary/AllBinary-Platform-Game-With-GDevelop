# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Clockwise phase follows the four edge durations, with a movable origin. 
defmodule GDRectanglePath do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_corner), do: String
  def jparam_type(:jm_matches), do: String
  def jparam_type(:jm_value), do: String
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDRectanglePath.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :left, 0.0)
    JR.put(this, :right, 0.0)
    JR.put(this, :top, 0.0)
    JR.put(this, :bottom, 0.0)
    JR.put(this, :horizontal, 0.0)
    JR.put(this, :vertical, 0.0)
    JR.put(this, :progress, 0.0)
    JR.put(this, :easing, nil)
    JR.put(this, :previousX, 0)
    JR.put(this, :previousY, 0)
    JR.put(this, :clockwise, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        JR.rput(this, :easing, "")
        
        
        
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


  def jnew(p_layer, p_width, p_height, p_horizontal, p_vertical, p_clockwise, p_corner, p_easing) when is_number(p_width) and is_number(p_height) and is_number(p_horizontal) and is_number(p_vertical) and is_boolean(p_clockwise) and (is_binary(p_corner) or is_nil(p_corner)) and (is_binary(p_easing) or is_nil(p_easing)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_width, p_height, p_horizontal, p_vertical, p_clockwise, p_corner, p_easing)
    this
  end

  def jinit(this, p_layer, p_width, p_height, p_horizontal, p_vertical, p_clockwise, p_corner, p_easing) when is_number(p_width) and is_number(p_height) and is_number(p_horizontal) and is_number(p_vertical) and is_boolean(p_clockwise) and (is_binary(p_corner) or is_nil(p_corner)) and (is_binary(p_easing) or is_nil(p_easing)) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    p_horizontal = p_horizontal * 1.0
    p_vertical = p_vertical * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :previousX, JR.call(p_layer, :jm_getXP, []))
        JR.put(this, :previousY, JR.call(p_layer, :jm_getYP, []))
        JR.put(this, :left, (JR.get(this, :previousX) - ((if JR.call(p_corner, :jm_contains, ["right"]), do: p_width, else: (0 * 1.0)))))
        JR.put(this, :top, (JR.get(this, :previousY) - ((if String.starts_with?(p_corner, "Bottom"), do: p_height, else: (0 * 1.0)))))
        JR.put(this, :right, (JR.get(this, :left) + p_width))
        JR.put(this, :bottom, (JR.get(this, :top) + p_height))
        JR.put(this, :horizontal, max(0.001, p_horizontal))
        JR.put(this, :vertical, max(0.001, p_vertical))
        JR.put(this, :clockwise, p_clockwise)
        JR.rput(this, :easing, p_easing)
        __MODULE__.jm_corner(this, p_corner)
    end)
  end


  def jm_duration(this) do
    _ = this
    (2.0 * ((JR.get(this, :horizontal) + JR.get(this, :vertical))))
  end


  def jm_nearestCorner(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_rightSide = (abs((JR.get(this, :right) - p_x)) < abs((JR.get(this, :left) - p_x)))
        l_bottomSide = (abs((JR.get(this, :bottom) - p_y)) < abs((JR.get(this, :top) - p_y)))
        if l_bottomSide do
            __MODULE__.jm_corner(this, (if l_rightSide, do: "Bottom-right corner", else: "Bottom-left corner"))
        else
            __MODULE__.jm_corner(this, (if l_rightSide, do: "Top-right corner", else: "Top-left corner"))
        end
    end)
  end


  def jm_corner(this, p_corner) when (is_binary(p_corner) or is_nil(p_corner)) do
    JR.method(fn ->
      _ = this
      _ = nil
        jswitch = p_corner
        cond do
            jswitch == "Top-right corner" ->
                JR.put(this, :progress, JR.fdiv(JR.get(this, :horizontal), __MODULE__.jm_duration(this)))
                nil
            jswitch == "Bottom-right corner" ->
                JR.put(this, :progress, 0.5)
                nil
            jswitch == "Bottom-left corner" ->
                JR.put(this, :progress, (0.5 + JR.fdiv(JR.get(this, :horizontal), __MODULE__.jm_duration(this))))
                nil
            true ->
                JR.put(this, :progress, 0.0)
        end
    end)
  end


  def jm_edge(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_t = (JR.get(this, :progress) * __MODULE__.jm_duration(this))
        if (l_t < JR.get(this, :horizontal)) do
            throw({:jreturn, 0})
        end
        if (l_t < (JR.get(this, :horizontal) + JR.get(this, :vertical))) do
            throw({:jreturn, 1})
        end
        if (l_t < ((2.0 * JR.get(this, :horizontal)) + JR.get(this, :vertical))) do
            throw({:jreturn, 2})
        end
        throw({:jreturn, 3})
    end)
  end


  def jm_matches(this, p_condition) when (is_binary(p_condition) or is_nil(p_condition)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_edge = __MODULE__.jm_edge(this)
        l_moving = rem((JR.int32(l_edge + ((if JR.get(this, :clockwise), do: 0, else: 2)))), 4)
        jswitch = p_condition
        cond do
            jswitch == "IsMovingClockwise" ->
                throw({:jreturn, JR.get(this, :clockwise)})
            jswitch == "IsMovingRight" ->
                throw({:jreturn, (l_moving == 0)})
            jswitch == "IsMovingDown" ->
                throw({:jreturn, (l_moving == 1)})
            jswitch == "IsMovingLeft" ->
                throw({:jreturn, (l_moving == 2)})
            jswitch == "IsMovingUp" ->
                throw({:jreturn, (l_moving == 3)})
            jswitch == "IsOnTop" ->
                throw({:jreturn, (l_edge == 0)})
            jswitch == "IsOnRight" ->
                throw({:jreturn, (l_edge == 1)})
            jswitch == "IsOnBottom" ->
                throw({:jreturn, (l_edge == 2)})
            jswitch == "IsOnLeft" ->
                throw({:jreturn, (l_edge == 3)})
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", p_condition)})
        end
    end)
  end


  def jm_value(this, p_property) when (is_binary(p_property) or is_nil(p_property)) do
    JR.method(fn ->
      _ = this
      _ = nil
        jswitch = p_property
        cond do
            jswitch == "HorizontalEdgeDuration" ->
                throw({:jreturn, JR.get(this, :horizontal)})
            jswitch == "VerticalEdgeDuration" ->
                throw({:jreturn, JR.get(this, :vertical)})
            jswitch == "Left" ->
                throw({:jreturn, JR.get(this, :left)})
            jswitch == "Right" ->
                throw({:jreturn, JR.get(this, :right)})
            jswitch == "Top" ->
                throw({:jreturn, JR.get(this, :top)})
            jswitch == "Bottom" ->
                throw({:jreturn, JR.get(this, :bottom)})
            jswitch == "Width" ->
                throw({:jreturn, (JR.get(this, :right) - JR.get(this, :left))})
            jswitch == "Height" ->
                throw({:jreturn, (JR.get(this, :bottom) - JR.get(this, :top))})
            jswitch == "LoopDuration" ->
                throw({:jreturn, __MODULE__.jm_duration(this)})
            jswitch == "CurrentTime" ->
                throw({:jreturn, (JR.get(this, :progress) * __MODULE__.jm_duration(this))})
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", p_property)})
        end
    end)
  end


  def jm_toggle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :clockwise, !JR.get(this, :clockwise))
    end)
  end


  def jm_set(this, p_property, p_value) when (is_binary(p_property) or is_nil(p_property)) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        jswitch = p_property
        cond do
            jswitch == "SetLeft" ->
                JR.put(this, :left, p_value)
                nil
            jswitch == "SetRight" ->
                JR.put(this, :right, p_value)
                nil
            jswitch == "SetTop" ->
                JR.put(this, :top, p_value)
                nil
            jswitch == "SetBottom" ->
                JR.put(this, :bottom, p_value)
                nil
            jswitch == "SetHorizontalEdgeDuration" ->
                JR.put(this, :horizontal, max(0.001, p_value))
                nil
            jswitch == "SetVerticalEdgeDuration" ->
                JR.put(this, :vertical, max(0.001, p_value))
                nil
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", p_property)})
        end
    end)
  end


  def jm_ease(this, p_t) when is_number(p_t) do
    p_t = p_t * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ("easeInOutSine" == JR.get(this, :easing)) do
            throw({:jreturn, (((1.0 - :math.cos((J.Math.jstatic_PI() * p_t)))) * 0.5)})
        end
        if ("easeInOutBack" == JR.get(this, :easing)) do
            l_s = (1.70158 * 1.525)
            l_x = (if (p_t < 0.5), do: (2.0 * p_t), else: ((2.0 * p_t) - 2.0))
            throw({:jreturn, (if (p_t < 0.5), do: (((l_x * l_x) * (((((l_s + 1.0)) * l_x) - l_s))) / 2.0), else: (((((l_x * l_x) * (((((l_s + 1.0)) * l_x) + l_s))) + 2.0)) / 2.0))})
        end
        if ("easeInOutQuad" == JR.get(this, :easing)) do
            throw({:jreturn, (if (p_t < 0.5), do: ((2.0 * p_t) * p_t), else: (1.0 - ((2.0 * ((1.0 - p_t))) * ((1.0 - p_t)))))})
        end
        throw({:jreturn, p_t})
    end)
  end


  def jm_step(this, p_layer, p_millis) when is_integer(p_millis) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (this == GDRectanglePath.jstatic_EMPTY()) do
            throw({:jreturn, nil})
        end
        l_dx = (JR.call(p_layer, :jm_getXP, []) - JR.get(this, :previousX))
        l_dy = (JR.call(p_layer, :jm_getYP, []) - JR.get(this, :previousY))
        JR.put(this, :left, (JR.get(this, :left) + (l_dx * 1.0)))
        JR.put(this, :right, (JR.get(this, :right) + (l_dx * 1.0)))
        JR.put(this, :top, (JR.get(this, :top) + (l_dy * 1.0)))
        JR.put(this, :bottom, (JR.get(this, :bottom) + (l_dy * 1.0)))
        l_time = (__MODULE__.jm_duration(this) * JR.get(this, :progress))
        l_edge = __MODULE__.jm_edge(this)
        JR.lset(f, :x, JR.get(this, :left))
        JR.lset(f, :y, JR.get(this, :top))
        l_width = (JR.get(this, :right) - JR.get(this, :left))
        l_height = (JR.get(this, :bottom) - JR.get(this, :top))
        jswitch = l_edge
        cond do
            jswitch == 0 ->
                JR.lset(f, :x, (JR.lget(f, :x) + (l_width * __MODULE__.jm_ease(this, JR.fdiv(l_time, JR.get(this, :horizontal))))))
                nil
            jswitch == 1 ->
                JR.lset(f, :x, JR.get(this, :right))
                JR.lset(f, :y, (JR.lget(f, :y) + (l_height * __MODULE__.jm_ease(this, JR.fdiv(((l_time - JR.get(this, :horizontal))), JR.get(this, :vertical))))))
                nil
            jswitch == 2 ->
                JR.lset(f, :y, JR.get(this, :bottom))
                JR.lset(f, :x, (JR.get(this, :right) - (l_width * __MODULE__.jm_ease(this, JR.fdiv((((l_time - JR.get(this, :horizontal)) - JR.get(this, :vertical))), JR.get(this, :horizontal))))))
                nil
            jswitch == 3 ->
                JR.lset(f, :y, (JR.get(this, :bottom) - (l_height * __MODULE__.jm_ease(this, JR.fdiv((((l_time - (2.0 * JR.get(this, :horizontal))) - JR.get(this, :vertical))), JR.get(this, :vertical))))))
                nil
            true ->
                throw({:jexception, JR.exception("IllegalStateException", "")})
        end
        JR.put(this, :previousX, JR.int32(JR.jround(JR.lget(f, :x))))
        JR.put(this, :previousY, JR.int32(JR.jround(JR.lget(f, :y))))
        JR.call(JR.get(p_layer, :gdObject), :jm_setX, [JR.get(this, :previousX)])
        JR.call(JR.get(p_layer, :gdObject), :jm_setY, [JR.get(this, :previousY)])
        JR.call(p_layer, :jm_updatePosition, [])
        JR.put(this, :progress, (JR.get(this, :progress) + JR.fdiv((JR.int64(((if JR.get(this, :clockwise), do: 1, else: -1)) * p_millis) * 1.0), ((1000.0 * __MODULE__.jm_duration(this))))))
        JR.put(this, :progress, (JR.get(this, :progress) - :math.floor(JR.get(this, :progress))))
    end)
  end
end


