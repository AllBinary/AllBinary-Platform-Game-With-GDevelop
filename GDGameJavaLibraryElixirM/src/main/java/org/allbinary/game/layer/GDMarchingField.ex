# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Inverse-square samples in scene space. Render and collision share the same threshold contour. 
defmodule GDMarchingField do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_combine, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paintFill), do: Graphics
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDMarchingField.jnew(0, 0, 1, 1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :cellWidth, 0.0)
    JR.put(this, :cellHeight, 0.0)
    JR.put(this, :threshold, 0.0)
    JR.put(this, :outside, false)
    JR.put(this, :interpolated, false)
    JR.put(this, :territoryBorder, 0.0)
    JR.put(this, :values, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :runs, nil)
    JR.put(this, :bounds, nil)
    JR.put(this, :dirty, false)
    JR.put(this, :hitboxesDirty, false)
    JR.put(this, :pixels, nil)
    JR.put(this, :fill, 0)
    JR.put(this, :firstRow, 0)
    JR.put(this, :lastRow, 0)
    JR.put(this, :floodQueue, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :threshold, 1.0)
        
        
        JR.put(this, :territoryBorder, 19.0)
        
        
        
        JR.rput(this, :runs, JR.anew(0, 0, "I"))
        JR.rput(this, :bounds, JR.anew(0, 0, "I"))
        
        
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        
        
        
        JR.rput(this, :floodQueue, JR.anew(0, 0, "I"))
    nil
  end


  def jm_setFill(this, p_red, p_green, p_blue, p_alpha) when is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) and is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :fill, Bitwise.bor(Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl(p_alpha, 24))), (JR.int32(Bitwise.bsl(p_red, 16)))), (JR.int32(Bitwise.bsl(p_green, 8)))), p_blue))
        JR.rput(this, :pixels, JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I"))
        JR.put(this, :dirty, true)
    end)
  end


  def jm_fillOpacity(this) do
    _ = this
    JR.ushr(JR.get(this, :fill), 24)
  end


  def jm_setFillColor(this, p_color) when is_integer(p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_next = Bitwise.bor((Bitwise.band(JR.get(this, :fill), JR.int32(0xff000000))), (Bitwise.band(p_color, JR.int32(0xffffff))))
        if ((JR.get(this, :fill) != l_next) && (this != GDMarchingField.jstatic_EMPTY())) do
            JR.put(this, :fill, l_next)
            JR.put(this, :dirty, true)
        end
    end)
  end


  def jm_setFillOpacity(this, p_opacity) when is_integer(p_opacity) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_next = JR.bit_or((Bitwise.band(JR.get(this, :fill), JR.int32(0xffffff))), (JR.int32(Bitwise.bsl(max(0, min(255, p_opacity)), 24))))
        if ((JR.get(this, :fill) != l_next) && (this != GDMarchingField.jstatic_EMPTY())) do
            JR.put(this, :fill, l_next)
            JR.put(this, :dirty, true)
        end
    end)
  end


  def jm_threshold(this) do
    _ = this
    JR.get(this, :threshold)
  end


  def jm_cellWidth(this) do
    _ = this
    JR.get(this, :cellWidth)
  end


  def jm_cellHeight(this) do
    _ = this
    JR.get(this, :cellHeight)
  end


  def jm_fillOutside(this) do
    _ = this
    JR.get(this, :outside)
  end


  def jm_setInterpolated(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :interpolated, p_value)
    end)
  end


  def jm_setThreshold(this, p_threshold) when is_number(p_threshold) do
    p_threshold = p_threshold * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((this != GDMarchingField.jstatic_EMPTY()) && (JR.get(this, :threshold) != p_threshold)) do
            JR.put(this, :threshold, p_threshold)
            JR.put(this, :dirty, true)
            JR.put(this, :hitboxesDirty, true)
        end
    end)
  end


  def jm_setFillOutside(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((this != GDMarchingField.jstatic_EMPTY()) && (JR.get(this, :outside) != p_value)) do
            JR.put(this, :outside, p_value)
            JR.put(this, :dirty, true)
        end
    end)
  end


  def jm_setCellSize(this, p_width, p_height) when is_number(p_width) and is_number(p_height) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (((((this == GDMarchingField.jstatic_EMPTY()) || (p_width < 1.0)) || (p_height < 1.0)) || J.Double.jm_isNaN(p_width)) || J.Double.jm_isNaN(p_height)) do
            throw({:jreturn, nil})
        end
        if ((p_width != JR.get(this, :cellWidth)) || (p_height != JR.get(this, :cellHeight))) do
            JR.put(this, :cellWidth, p_width)
            JR.put(this, :cellHeight, p_height)
            if JR.get(this, :interpolated) do
                __MODULE__.jm_clear(this)
            end
            JR.put(this, :dirty, true)
            JR.put(this, :hitboxesDirty, true)
        end
    end)
  end


  def jm_valueAt(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_column = JR.int32(JR.d2i(:math.floor(JR.fdiv(p_x, JR.get(this, :cellWidth)))))
        l_row = JR.int32(JR.d2i(:math.floor(JR.fdiv(p_y, JR.get(this, :cellHeight)))))
        if ((((l_row < 0) || (l_column < 0)) || (l_row >= JR.alength(JR.get(this, :values)))) || (l_column >= JR.alength(JR.aget(JR.get(this, :values), 0)))) do
            throw({:jreturn, 0.0})
        end
        if !JR.get(this, :interpolated) do
            throw({:jreturn, JR.aget(JR.aget(JR.get(this, :values), l_row), l_column)})
        end
        if ((JR.int32(l_row + 1) >= __MODULE__.jm_rows(this)) || (JR.int32(l_column + 1) >= __MODULE__.jm_columns(this))) do
            throw({:jreturn, 0.0})
        end
        l_gridX = JR.fdiv(p_x, JR.get(this, :cellWidth))
        l_gridY = JR.fdiv(p_y, JR.get(this, :cellHeight))
        JR.lset(f, :weighted, 0.0)
        JR.lset(f, :total, 0.0)
        (jloop_n69330 = fn jloop_n69330, l_v ->
          if (l_v <= JR.int32(l_row + 1)) do
            (jloop_n69338 = fn jloop_n69338, l_u ->
              if (l_u <= JR.int32(l_column + 1)) do
                l_distance = JR.hypot(((l_u * 1.0) - l_gridX), ((l_v * 1.0) - l_gridY))
                if (l_distance == 0.0) do
                    throw({:jreturn, JR.aget(JR.aget(JR.get(this, :values), l_v), l_u)})
                end
                JR.lset(f, :weighted, (JR.lget(f, :weighted) + JR.fdiv(JR.aget(JR.aget(JR.get(this, :values), l_v), l_u), l_distance)))
                JR.lset(f, :total, (JR.lget(f, :total) + JR.fdiv(1.0, l_distance)))
                jloop_n69338.(jloop_n69338, JR.int32(l_u + 1))
              end
            end
            jloop_n69338.(jloop_n69338, l_column))
            jloop_n69330.(jloop_n69330, JR.int32(l_v + 1))
          end
        end
        jloop_n69330.(jloop_n69330, l_row))
        throw({:jreturn, JR.fdiv(JR.lget(f, :weighted), JR.lget(f, :total))})
    end)
  end


  def jm_contains(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :interpolated) && JR.get(this, :outside)) do
            throw({:jreturn, (__MODULE__.jm_valueAt(this, p_x, p_y) < JR.get(this, :threshold))})
        end
        throw({:jreturn, (__MODULE__.jm_valueAt(this, p_x, p_y) > JR.get(this, :threshold))})
    end)
  end


  def jm_initializeTerritory(this, p_border) when is_number(p_border) do
    p_border = p_border * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (this == GDMarchingField.jstatic_EMPTY()) do
            throw({:jreturn, nil})
        end
        JR.put(this, :territoryBorder, p_border)
        __MODULE__.jm_clear(this)
        __MODULE__.jm_stroke(this, 0, 0, JR.get(this, :width), 0, p_border, 1.5, false)
        __MODULE__.jm_stroke(this, JR.get(this, :width), 0, JR.get(this, :width), JR.get(this, :height), p_border, 1.5, false)
        __MODULE__.jm_stroke(this, JR.get(this, :width), JR.get(this, :height), 0, JR.get(this, :height), p_border, 1.5, false)
        __MODULE__.jm_stroke(this, 0, JR.get(this, :height), 0, 0, p_border, 1.5, false)
        __MODULE__.jm_draw(this)
        __MODULE__.jm_updateHitboxes(this)
    end)
  end


  def jm_completion(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_start = (JR.get(this, :territoryBorder) * 1.5)
        l_strideX = ((((JR.get(this, :width) * 1.0) - (2.0 * l_start))) / 9.0)
        l_strideY = ((((JR.get(this, :height) * 1.0) - (2.0 * l_start))) / 9.0)
        JR.lset(f, :count, 0)
        (jloop_n70710 = fn jloop_n70710, l_y ->
          if (l_y < 10) do
            (jloop_n70718 = fn jloop_n70718, l_x ->
              if (l_x < 10) do
                if (__MODULE__.jm_valueAt(this, (l_start + ((l_x * 1.0) * l_strideX)), (l_start + ((l_y * 1.0) * l_strideY))) > 1.0) do
                    JR.lpostinc(f, :count, 1, :int32)
                end
                jloop_n70718.(jloop_n70718, JR.int32(l_x + 1))
              end
            end
            jloop_n70718.(jloop_n70718, 0))
            jloop_n70710.(jloop_n70710, JR.int32(l_y + 1))
          end
        end
        jloop_n70710.(jloop_n70710, 0))
        throw({:jreturn, JR.lget(f, :count)})
    end)
  end


  def jm_visit(this, p_x, p_y, p_threshold, p_fillValue, p_erase, p_count) when is_integer(p_x) and is_integer(p_y) and is_number(p_threshold) and is_number(p_fillValue) and is_boolean(p_erase) and is_integer(p_count) do
    p_threshold = p_threshold * 1.0
    p_fillValue = p_fillValue * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_x < 0) || (p_x >= __MODULE__.jm_columns(this))) || (p_y < 0)) || (p_y >= __MODULE__.jm_rows(this))) do
            throw({:jreturn, p_count})
        end
        l_old = JR.aget(JR.aget(JR.get(this, :values), p_y), p_x)
        if ((l_old == p_fillValue) || ((if p_erase, do: (l_old <= p_threshold), else: (l_old >= p_threshold)))) do
            throw({:jreturn, p_count})
        end
        JR.aset(JR.aget(JR.get(this, :values), p_y), p_x, p_fillValue)
        JR.aset(JR.get(this, :floodQueue), p_count, JR.int32(JR.int32(p_y * __MODULE__.jm_columns(this)) + p_x))
        throw({:jreturn, JR.int32(p_count + 1)})
    end)
  end


  def jm_flood(this, p_originX, p_originY, p_limit, p_thickness, p_cappingRatio, p_erase) when is_number(p_originX) and is_number(p_originY) and is_number(p_limit) and is_number(p_thickness) and is_number(p_cappingRatio) and is_boolean(p_erase) do
    p_originX = p_originX * 1.0
    p_originY = p_originY * 1.0
    p_limit = p_limit * 1.0
    p_thickness = p_thickness * 1.0
    p_cappingRatio = p_cappingRatio * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (this == GDMarchingField.jstatic_EMPTY()) do
            throw({:jreturn, nil})
        end
        l_columns = __MODULE__.jm_columns(this)
        l_rows = __MODULE__.jm_rows(this)
        if (JR.alength(JR.get(this, :floodQueue)) < JR.int32(l_rows * l_columns)) do
            JR.rput(this, :floodQueue, JR.anew(JR.int32(l_rows * l_columns), 0, "I"))
        end
        l_radius = JR.fdiv(p_thickness, JR.get(this, :cellWidth))
        l_fillValue = (if p_erase, do: 0, else: max(p_limit, (((l_radius * l_radius) * 1024.0) * 1024.0)))
        JR.lset(f, :count, __MODULE__.jm_visit(this, JR.int32(JR.jround(JR.fdiv(p_originX, JR.get(this, :cellWidth)))), JR.int32(JR.jround(JR.fdiv(p_originY, JR.get(this, :cellHeight)))), p_limit, l_fillValue, p_erase, 0))
        if (JR.lget(f, :count) == 0) do
            throw({:jreturn, nil})
        end
        (jloop_n72236 = fn jloop_n72236, l_i ->
          if (l_i < JR.lget(f, :count)) do
            JR.lset(f, :x, rem(JR.aget(JR.get(this, :floodQueue), l_i), l_columns))
            JR.lset(f, :y, JR.idiv(JR.aget(JR.get(this, :floodQueue), l_i), l_columns))
            JR.lset(f, :count, __MODULE__.jm_visit(this, JR.int32(JR.lget(f, :x) - 1), JR.lget(f, :y), p_limit, l_fillValue, p_erase, JR.lget(f, :count)))
            JR.lset(f, :count, __MODULE__.jm_visit(this, JR.int32(JR.lget(f, :x) + 1), JR.lget(f, :y), p_limit, l_fillValue, p_erase, JR.lget(f, :count)))
            JR.lset(f, :count, __MODULE__.jm_visit(this, JR.lget(f, :x), JR.int32(JR.lget(f, :y) - 1), p_limit, l_fillValue, p_erase, JR.lget(f, :count)))
            JR.lset(f, :count, __MODULE__.jm_visit(this, JR.lget(f, :x), JR.int32(JR.lget(f, :y) + 1), p_limit, l_fillValue, p_erase, JR.lget(f, :count)))
            jloop_n72236.(jloop_n72236, JR.int32(l_i + 1))
          end
        end
        jloop_n72236.(jloop_n72236, 0))
        if ((p_cappingRatio > 0.0) && (p_thickness > 0.0)) do
            (jloop_n72841 = fn jloop_n72841, l_i ->
              if (l_i < JR.lget(f, :count)) do
                JR.lset(f, :x, rem(JR.aget(JR.get(this, :floodQueue), l_i), l_columns))
                JR.lset(f, :y, JR.idiv(JR.aget(JR.get(this, :floodQueue), l_i), l_columns))
                if ((((((JR.lget(f, :x) > 0) && (JR.aget(JR.aget(JR.get(this, :values), JR.lget(f, :y)), JR.int32(JR.lget(f, :x) - 1)) != l_fillValue))) || (((JR.int32(JR.lget(f, :x) + 1) < l_columns) && (JR.aget(JR.aget(JR.get(this, :values), JR.lget(f, :y)), JR.int32(JR.lget(f, :x) + 1)) != l_fillValue)))) || (((JR.lget(f, :y) > 0) && (JR.aget(JR.aget(JR.get(this, :values), JR.int32(JR.lget(f, :y) - 1)), JR.lget(f, :x)) != l_fillValue)))) || (((JR.int32(JR.lget(f, :y) + 1) < l_rows) && (JR.aget(JR.aget(JR.get(this, :values), JR.int32(JR.lget(f, :y) + 1)), JR.lget(f, :x)) != l_fillValue)))) do
                    __MODULE__.jm_stroke(this, ((JR.lget(f, :x) * 1.0) * JR.get(this, :cellWidth)), ((JR.lget(f, :y) * 1.0) * JR.get(this, :cellHeight)), ((JR.lget(f, :x) * 1.0) * JR.get(this, :cellWidth)), ((JR.lget(f, :y) * 1.0) * JR.get(this, :cellHeight)), p_thickness, p_cappingRatio, p_erase)
                    JR.aset(JR.aget(JR.get(this, :values), JR.lget(f, :y)), JR.lget(f, :x), l_fillValue)
                end
                jloop_n72841.(jloop_n72841, JR.int32(l_i + 1))
              end
            end
            jloop_n72841.(jloop_n72841, 0))
        end
        JR.put(this, :dirty, true)
        JR.put(this, :hitboxesDirty, true)
    end)
  end


  def jm_width(this) do
    _ = this
    JR.get(this, :width)
  end


  def jm_height(this) do
    _ = this
    JR.get(this, :height)
  end


  def jm_columns(this) do
    _ = this
    JR.alength(JR.aget(JR.get(this, :values), 0))
  end


  def jm_rows(this) do
    _ = this
    JR.alength(JR.get(this, :values))
  end


  def jm_setGridValue(this, p_column, p_row, p_value) when is_integer(p_column) and is_integer(p_row) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (((((this == GDMarchingField.jstatic_EMPTY()) || (p_column < 0)) || (p_row < 0)) || (p_column >= __MODULE__.jm_columns(this))) || (p_row >= __MODULE__.jm_rows(this))) do
            throw({:jreturn, nil})
        end
        if (JR.aget(JR.aget(JR.get(this, :values), p_row), p_column) != p_value) do
            JR.aset(JR.aget(JR.get(this, :values), p_row), p_column, p_value)
            JR.put(this, :dirty, true)
            JR.put(this, :hitboxesDirty, true)
        end
    end)
  end


  def jm_transform(this, p_coefficient, p_offset) when is_number(p_coefficient) and is_number(p_offset) do
    p_coefficient = p_coefficient * 1.0
    p_offset = p_offset * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (this == GDMarchingField.jstatic_EMPTY()) do
            throw({:jreturn, nil})
        end
        JR.jforeach(JR.get(this, :values), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
            (jloop_n74445 = fn jloop_n74445, l_x ->
              if (l_x < JR.alength(JR.lget(f, :row))) do
                JR.aset(JR.lget(f, :row), l_x, (if (p_coefficient == 0.0), do: p_offset, else: ((p_coefficient * JR.aget(JR.lget(f, :row), l_x)) + p_offset)))
                jloop_n74445.(jloop_n74445, JR.int32(l_x + 1))
              end
            end
            jloop_n74445.(jloop_n74445, 0))
        end)
        JR.put(this, :dirty, true)
        JR.put(this, :hitboxesDirty, true)
    end)
  end


  def jm_clamp(this, p_minimum, p_maximum) when is_number(p_minimum) and is_number(p_maximum) do
    p_minimum = p_minimum * 1.0
    p_maximum = p_maximum * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (this == GDMarchingField.jstatic_EMPTY()) do
            throw({:jreturn, nil})
        end
        JR.jforeach(JR.get(this, :values), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
            (jloop_n74838 = fn jloop_n74838, l_x ->
              if (l_x < JR.alength(JR.lget(f, :row))) do
                JR.aset(JR.lget(f, :row), l_x, max(p_minimum, min(p_maximum, JR.aget(JR.lget(f, :row), l_x))))
                jloop_n74838.(jloop_n74838, JR.int32(l_x + 1))
              end
            end
            jloop_n74838.(jloop_n74838, 0))
        end)
        JR.put(this, :dirty, true)
        JR.put(this, :hitboxesDirty, true)
    end)
  end


  def jm_combine(p_old, p_value, p_operation) when is_number(p_old) and is_number(p_value) and (is_binary(p_operation) or is_nil(p_operation)) do
    p_old = p_old * 1.0
    p_value = p_value * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        jswitch = p_operation
        cond do
            jswitch == "Addition" ->
                throw({:jreturn, (p_old + p_value)})
            jswitch == "Subtraction" ->
                throw({:jreturn, (p_old - p_value)})
            jswitch == "Multiplication" ->
                throw({:jreturn, (p_old * p_value)})
            jswitch == "Minimum" ->
                throw({:jreturn, min(p_old, p_value)})
            true ->
                throw({:jreturn, max(p_old, p_value)})
        end
    end)
  end


  def jm_hill(this, p_centerX, p_centerY, p_height, p_radius, p_opacity, p_cappingRatio, p_operation) when is_number(p_centerX) and is_number(p_centerY) and is_number(p_height) and is_number(p_radius) and is_number(p_opacity) and is_number(p_cappingRatio) and (is_binary(p_operation) or is_nil(p_operation)) do
    p_centerX = p_centerX * 1.0
    p_centerY = p_centerY * 1.0
    p_height = p_height * 1.0
    p_radius = p_radius * 1.0
    p_opacity = p_opacity * 1.0
    p_cappingRatio = p_cappingRatio * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((this == GDMarchingField.jstatic_EMPTY()) || (p_radius <= 0.0)) do
            throw({:jreturn, nil})
        end
        l_peak = max(1, p_height)
        l_scale = JR.fdiv(((:math.log(l_peak) * JR.get(this, :cellWidth)) * JR.get(this, :cellWidth)), ((p_radius * p_radius)))
        l_reach = (p_radius * p_cappingRatio)
        l_firstX = max(0, JR.int32(JR.d2i(:math.floor(JR.fdiv(((p_centerX - l_reach)), JR.get(this, :cellWidth))))))
        l_lastX = min(JR.int32(__MODULE__.jm_columns(this) - 1), JR.int32(JR.d2i(:math.ceil(JR.fdiv(((p_centerX + l_reach)), JR.get(this, :cellWidth))))))
        l_firstY = max(0, JR.int32(JR.d2i(:math.floor(JR.fdiv(((p_centerY - l_reach)), JR.get(this, :cellHeight))))))
        l_lastY = min(JR.int32(__MODULE__.jm_rows(this) - 1), JR.int32(JR.d2i(:math.ceil(JR.fdiv(((p_centerY + l_reach)), JR.get(this, :cellHeight))))))
        (jloop_n76329 = fn jloop_n76329, l_y ->
          if (l_y <= l_lastY) do
            l_dy = ((l_y * 1.0) - JR.fdiv(p_centerY, JR.get(this, :cellHeight)))
            (jloop_n76404 = fn jloop_n76404, l_x ->
              if (l_x <= l_lastX) do
                l_dx = ((l_x * 1.0) - JR.fdiv(p_centerX, JR.get(this, :cellWidth)))
                l_distanceSquared = max(JR.fdiv(1.0, ((JR.int32(1024 * 1024)) * 1.0)), ((l_dx * l_dx) + (l_dy * l_dy)))
                l_strength = ((p_opacity * l_peak) * :math.exp((-l_distanceSquared * l_scale)))
                __MODULE__.jm_setGridValue(this, l_x, l_y, GDMarchingField.jm_combine(JR.aget(JR.aget(JR.get(this, :values), l_y), l_x), l_strength, p_operation))
                jloop_n76404.(jloop_n76404, JR.int32(l_x + 1))
              end
            end
            jloop_n76404.(jloop_n76404, l_firstX))
            jloop_n76329.(jloop_n76329, JR.int32(l_y + 1))
          end
        end
        jloop_n76329.(jloop_n76329, l_firstY))
    end)
  end


  def jm_normal(this, p_pointX, p_pointY, p_component) when is_number(p_pointX) and is_number(p_pointY) and is_integer(p_component) do
    p_pointX = p_pointX * 1.0
    p_pointY = p_pointY * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((((p_pointX < 0.0) || (p_pointY < 0.0)) || (p_pointX > (JR.get(this, :width) * 1.0))) || (p_pointY > (JR.get(this, :height) * 1.0))) do
            throw({:jreturn, 0.0})
        end
        if ((__MODULE__.jm_rows(this) < 3) || (__MODULE__.jm_columns(this) < 3)) do
            throw({:jreturn, ((if (p_component == 2), do: 1, else: 0) * 1.0)})
        end
        l_gridX = max(1, min(JR.int32(__MODULE__.jm_columns(this) - 2), JR.fdiv(p_pointX, JR.get(this, :cellWidth))))
        l_gridY = max(1, min(JR.int32(__MODULE__.jm_rows(this) - 2), JR.fdiv(p_pointY, JR.get(this, :cellHeight))))
        l_column = JR.int32(JR.d2i(l_gridX))
        l_row = JR.int32(JR.d2i(l_gridY))
        JR.lset(f, :nx, 0.0)
        JR.lset(f, :ny, 0.0)
        JR.lset(f, :nz, 0.0)
        (jloop_n77732 = fn jloop_n77732, l_y ->
          if ((l_y * 1.0) <= :math.ceil(l_gridY)) do
            (jloop_n77740 = fn jloop_n77740, l_x ->
              if ((l_x * 1.0) <= :math.ceil(l_gridX)) do
                l_z = JR.aget(JR.aget(JR.get(this, :values), l_y), l_x)
                l_left = (JR.aget(JR.aget(JR.get(this, :values), l_y), JR.int32(l_x - 1)) - l_z)
                l_right = (JR.aget(JR.aget(JR.get(this, :values), l_y), JR.int32(l_x + 1)) - l_z)
                l_top = (JR.aget(JR.aget(JR.get(this, :values), JR.int32(l_y - 1)), l_x) - l_z)
                l_bottom = (JR.aget(JR.aget(JR.get(this, :values), JR.int32(l_y + 1)), l_x) - l_z)
                l_l = JR.fdiv(1.0, JR.hypot(1, l_left))
                l_r = JR.fdiv(1.0, JR.hypot(1, l_right))
                l_t = JR.fdiv(1.0, JR.hypot(1, l_top))
                l_b = JR.fdiv(1.0, JR.hypot(1, l_bottom))
                l_distance = JR.hypot((l_gridX - (l_x * 1.0)), (l_gridY - (l_y * 1.0)))
                l_weight = (if (l_distance == 0.0), do: (1 * 1.0), else: JR.fdiv(1.0, l_distance))
                JR.lset(f, :nx, (JR.lget(f, :nx) + (((((l_left * l_l) - (l_right * l_r))) * ((l_t + l_b))) * l_weight)))
                JR.lset(f, :ny, (JR.lget(f, :ny) + (((((l_top * l_t) - (l_bottom * l_b))) * ((l_l + l_r))) * l_weight)))
                JR.lset(f, :nz, (JR.lget(f, :nz) + ((((l_l + l_r)) * ((l_t + l_b))) * l_weight)))
                jloop_n77740.(jloop_n77740, JR.int32(l_x + 1))
              end
            end
            jloop_n77740.(jloop_n77740, l_column))
            jloop_n77732.(jloop_n77732, JR.int32(l_y + 1))
          end
        end
        jloop_n77732.(jloop_n77732, l_row))
        l_length = :math.sqrt((((JR.lget(f, :nx) * JR.lget(f, :nx)) + (JR.lget(f, :ny) * JR.lget(f, :ny))) + (JR.lget(f, :nz) * JR.lget(f, :nz))))
        if (l_length == 0.0) do
            throw({:jreturn, ((if (p_component == 2), do: 1, else: 0) * 1.0)})
        end
        throw({:jreturn, JR.fdiv(((if (p_component == 0), do: JR.lget(f, :nx), else: (if (p_component == 1), do: JR.lget(f, :ny), else: JR.lget(f, :nz)))), l_length)})
    end)
  end


  def jm_merge(this, p_source, p_operation) when (is_binary(p_operation) or is_nil(p_operation)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((this == GDMarchingField.jstatic_EMPTY()) || (p_source == GDMarchingField.jstatic_EMPTY())) do
            throw({:jreturn, nil})
        end
        l_rows = min(JR.alength(JR.get(this, :values)), JR.alength(JR.get(p_source, :values)))
        l_columns = min(JR.alength(JR.aget(JR.get(this, :values), 0)), JR.alength(JR.aget(JR.get(p_source, :values), 0)))
        (jloop_n79724 = fn jloop_n79724, l_row ->
          if (l_row < l_rows) do
            l_output = JR.aget(JR.get(this, :values), l_row)
            l_input = JR.aget(JR.get(p_source, :values), l_row)
            (jloop_n79853 = fn jloop_n79853, l_column ->
              if (l_column < l_columns) do
                l_old = JR.aget(l_output, l_column)
                l_value = JR.aget(l_input, l_column)
                JR.aset(l_output, l_column, GDMarchingField.jm_combine(l_old, l_value, p_operation))
                if (JR.aget(l_output, l_column) != l_old) do
                    JR.put(this, :dirty, true)
                    JR.put(this, :hitboxesDirty, true)
                end
                jloop_n79853.(jloop_n79853, JR.int32(l_column + 1))
              end
            end
            jloop_n79853.(jloop_n79853, 0))
            jloop_n79724.(jloop_n79724, JR.int32(l_row + 1))
          end
        end
        jloop_n79724.(jloop_n79724, 0))
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_columns = JR.int32(1 + JR.int32(JR.d2i(:math.ceil(JR.fdiv((JR.get(this, :width) * 1.0), JR.get(this, :cellWidth))))))
        l_rows = JR.int32(1 + JR.int32(JR.d2i(:math.ceil(JR.fdiv((JR.get(this, :height) * 1.0), JR.get(this, :cellHeight))))))
        if ((JR.alength(JR.get(this, :values)) != l_rows) || (JR.alength(JR.aget(JR.get(this, :values), 0)) != l_columns)) do
            JR.rput(this, :values, JR.anew_of(l_rows, fn -> JR.anew(l_columns, 0.0) end))
        else
            JR.jforeach(JR.get(this, :values), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
                Arrays.jm_fill(JR.lget(f, :row), 0.0)
            end)
        end
        JR.put(this, :dirty, true)
        JR.put(this, :hitboxesDirty, true)
    end)
  end


  def jnew(p_width, p_height, p_cellWidth, p_cellHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_cellWidth) and is_integer(p_cellHeight) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_cellWidth, p_cellHeight)
    this
  end

  def jinit(this, p_width, p_height, p_cellWidth, p_cellHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_cellWidth) and is_integer(p_cellHeight) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :cellWidth, max(1, p_cellWidth))
        JR.put(this, :cellHeight, max(1, p_cellHeight))
        JR.rput(this, :values, JR.anew_of(JR.int32(1 + JR.int32(JR.d2i(:math.ceil(JR.fdiv((p_height * 1.0), JR.get(this, :cellHeight)))))), fn -> JR.anew(JR.int32(1 + JR.int32(JR.d2i(:math.ceil(JR.fdiv((p_width * 1.0), JR.get(this, :cellWidth)))))), 0.0) end))
    end)
  end


  def jm_stroke(this, p_startX, p_startY, p_endX, p_endY, p_radius, p_cap, p_erase) when is_number(p_startX) and is_number(p_startY) and is_number(p_endX) and is_number(p_endY) and is_number(p_radius) and is_number(p_cap) and is_boolean(p_erase) do
    p_startX = p_startX * 1.0
    p_startY = p_startY * 1.0
    p_endX = p_endX * 1.0
    p_endY = p_endY * 1.0
    p_radius = p_radius * 1.0
    p_cap = p_cap * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_stroke(this, p_startX, p_startY, p_endX, p_endY, p_radius, p_cap, p_erase, false)
    end)
  end


  def jm_stroke(this, p_startX, p_startY, p_endX, p_endY, p_radius, p_cap, p_erase, p_additive) when is_number(p_startX) and is_number(p_startY) and is_number(p_endX) and is_number(p_endY) and is_number(p_radius) and is_number(p_cap) and is_boolean(p_erase) and is_boolean(p_additive) do
    p_startX = p_startX * 1.0
    p_startY = p_startY * 1.0
    p_endX = p_endX * 1.0
    p_endY = p_endY * 1.0
    p_radius = p_radius * 1.0
    p_cap = p_cap * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((p_radius <= 0.0) || (this == GDMarchingField.jstatic_EMPTY())) do
            throw({:jreturn, nil})
        end
        l_dx = (p_endX - p_startX)
        l_dy = (p_endY - p_startY)
        l_length2 = ((l_dx * l_dx) + (l_dy * l_dy))
        l_r2 = (p_radius * p_radius)
        l_reach = (if (p_cap <= 0.0), do: J.Double.jstatic_POSITIVE_INFINITY(), else: (p_cap * p_radius))
        l_firstX = max(0, JR.int32(JR.d2i(:math.ceil(JR.fdiv(((min(p_startX, p_endX) - l_reach)), JR.get(this, :cellWidth))))))
        l_lastX = min(JR.int32(JR.alength(JR.aget(JR.get(this, :values), 0)) - 1), JR.int32(JR.d2i(:math.floor(JR.fdiv((JR.add(max(p_startX, p_endX), l_reach)), JR.get(this, :cellWidth))))))
        l_firstY = max(0, JR.int32(JR.d2i(:math.ceil(JR.fdiv(((min(p_startY, p_endY) - l_reach)), JR.get(this, :cellHeight))))))
        l_lastY = min(JR.int32(JR.alength(JR.get(this, :values)) - 1), JR.int32(JR.d2i(:math.floor(JR.fdiv((JR.add(max(p_startY, p_endY), l_reach)), JR.get(this, :cellHeight))))))
        JR.lset(f, :row, l_firstY)
        JR.jfor(fn -> (JR.lget(f, :row) <= l_lastY) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
            l_y = (((JR.lget(f, :row) * 1.0) * JR.get(this, :cellHeight)) - p_startY)
            JR.lset(f, :col, l_firstX)
            JR.jfor(fn -> (JR.lget(f, :col) <= l_lastX) end, fn -> JR.lpostinc(f, :col, 1, :int32) end, fn ->
                l_x = (((JR.lget(f, :col) * 1.0) * JR.get(this, :cellWidth)) - p_startX)
                l_t = (if (l_length2 == 0.0), do: 0, else: max(0, min(1, JR.fdiv((((l_x * l_dx) + (l_y * l_dy))), l_length2))))
                l_a = (l_x - (l_t * l_dx))
                l_b = (l_y - (l_t * l_dy))
                l_d2 = ((l_a * l_a) + (l_b * l_b))
                if ((p_cap > 0.0) && (l_d2 > ((p_cap * p_cap) * l_r2))) do
                    throw(:jcontinue)
                end
                l_old = JR.aget(JR.aget(JR.get(this, :values), JR.lget(f, :row)), JR.lget(f, :col))
                l_strength = JR.fdiv(l_r2, max(l_d2, 0.000001))
                l_value = (if p_erase, do: min(l_old, JR.fdiv(l_d2, l_r2)), else: (if p_additive, do: (l_old + l_strength), else: max(l_old, l_strength)))
                if (l_old != l_value) do
                    JR.aset(JR.aget(JR.get(this, :values), JR.lget(f, :row)), JR.lget(f, :col), l_value)
                    JR.put(this, :dirty, true)
                    JR.put(this, :hitboxesDirty, true)
                end
            end)
        end)
    end)
  end


  def jm_spans(this, p_vertical) when is_boolean(p_vertical) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_across = (if p_vertical, do: JR.get(this, :height), else: JR.get(this, :width))
        l_along = (if p_vertical, do: JR.get(this, :width), else: JR.get(this, :height))
        l_step = (if p_vertical, do: JR.get(this, :cellHeight), else: JR.get(this, :cellWidth))
        l_stride = (if p_vertical, do: JR.get(this, :cellWidth), else: JR.get(this, :cellHeight))
        l_axis = (if p_vertical, do: 1, else: 0)
        l_cells = JR.int32(((if p_vertical, do: JR.alength(JR.get(this, :values)), else: JR.alength(JR.aget(JR.get(this, :values), 0)))) - 1)
        l_strips = JR.int32(((if p_vertical, do: JR.alength(JR.aget(JR.get(this, :values), 0)), else: JR.alength(JR.get(this, :values)))) - 1)
        l_inverse = (!p_vertical && JR.get(this, :outside))
        JR.lset(f, :result, JR.anew(128, 0, "I"))
        JR.lset(f, :size, 0)
        JR.lset(f, :offset, 0)
        JR.jfor(fn -> (JR.lget(f, :offset) < l_along) end, fn -> JR.lset(f, :offset, JR.int32(JR.lget(f, :offset) + 2)) end, fn ->
            l_index = JR.int32(JR.d2i((JR.fdiv((JR.lget(f, :offset) * 1.0), l_stride))))
            if (l_index >= l_strips) do
                throw(:jbreak)
            end
            l_fraction = min(1, JR.fdiv(((JR.jrem((JR.lget(f, :offset) * 1.0), l_stride) + 0.5)), l_stride))
            JR.lset(f, :start, -1)
            JR.lset(f, :previous, 0.0)
            JR.lset(f, :wasInside, false)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) <= l_cells) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_lo = (if p_vertical, do: JR.aget(JR.aget(JR.get(this, :values), JR.lget(f, :i)), l_index), else: JR.aget(JR.aget(JR.get(this, :values), l_index), JR.lget(f, :i)))
                l_hi = (if p_vertical, do: JR.aget(JR.aget(JR.get(this, :values), JR.lget(f, :i)), JR.int32(l_index + 1)), else: JR.aget(JR.aget(JR.get(this, :values), JR.int32(l_index + 1)), JR.lget(f, :i)))
                l_value = (l_lo + (((l_hi - l_lo)) * l_fraction))
                l_inside = (l_inverse != ((l_value >= JR.get(this, :threshold))))
                if ((l_inside != JR.lget(f, :wasInside)) || ((l_inside && (JR.lget(f, :i) == l_cells)))) do
                    JR.lset(f, :edge, 0)
                    if (l_inside && JR.lget(f, :wasInside)) do
                        JR.lset(f, :edge, l_across)
                    else
                        if (JR.lget(f, :i) == 0) do
                        JR.lset(f, :edge, 0)
                    else
                        JR.lset(f, :edge, min(l_across, JR.int32(JR.jround(((((JR.int32(JR.lget(f, :i) - 1) * 1.0) + JR.fdiv(((JR.get(this, :threshold) - JR.lget(f, :previous))), ((l_value - JR.lget(f, :previous)))))) * l_step)))))
                    end
                    end
                    if (l_inside && !JR.lget(f, :wasInside)) do
                        JR.lset(f, :start, JR.lget(f, :edge))
                    end
                    JR.lset(f, :wasInside, l_inside)
                    if (!l_inside || (JR.lget(f, :i) == l_cells)) do
                        if (JR.int32(JR.lget(f, :size) + 4) > JR.alength(JR.lget(f, :result))) do
                            JR.lset(f, :result, Arrays.jm_copyOf(JR.lget(f, :result), JR.int32(JR.alength(JR.lget(f, :result)) * 2)))
                        end
                        l_end = (if l_inside, do: l_across, else: JR.lget(f, :edge))
                        l_thickness = min(2, JR.int32(l_along - JR.lget(f, :offset)))
                        if (l_end == JR.lget(f, :start)) do
                            JR.lset(f, :previous, l_value)
                            throw(:jcontinue)
                        end
                        if ((((JR.lget(f, :size) >= 4) && (JR.aget(JR.lget(f, :result), JR.int32(JR.int32(JR.lget(f, :size) - 4) + l_axis)) == JR.lget(f, :start))) && (JR.aget(JR.lget(f, :result), JR.int32(JR.int32(JR.lget(f, :size) - 2) + l_axis)) == JR.int32(l_end - JR.lget(f, :start)))) && (JR.int32(JR.aget(JR.lget(f, :result), JR.int32(JR.int32(JR.lget(f, :size) - 3) - l_axis)) + JR.aget(JR.lget(f, :result), JR.int32(JR.int32(JR.lget(f, :size) - 1) - l_axis))) == JR.lget(f, :offset))) do
                            JR.aset(JR.lget(f, :result), JR.int32(JR.int32(JR.lget(f, :size) - 1) - l_axis), JR.int32(JR.aget(JR.lget(f, :result), JR.int32(JR.int32(JR.lget(f, :size) - 1) - l_axis)) + l_thickness))
                            JR.lset(f, :previous, l_value)
                            throw(:jcontinue)
                        end
                        JR.aset(JR.lget(f, :result), JR.lpostinc(f, :size, 1, :int32), (if p_vertical, do: JR.lget(f, :offset), else: JR.lget(f, :start)))
                        JR.aset(JR.lget(f, :result), JR.lpostinc(f, :size, 1, :int32), (if p_vertical, do: JR.lget(f, :start), else: JR.lget(f, :offset)))
                        JR.aset(JR.lget(f, :result), JR.lpostinc(f, :size, 1, :int32), (if p_vertical, do: l_thickness, else: JR.int32(l_end - JR.lget(f, :start))))
                        JR.aset(JR.lget(f, :result), JR.lpostinc(f, :size, 1, :int32), (if p_vertical, do: JR.int32(l_end - JR.lget(f, :start)), else: l_thickness))
                    end
                end
                JR.lset(f, :previous, l_value)
            end)
        end)
        throw({:jreturn, Arrays.jm_copyOf(JR.lget(f, :result), JR.lget(f, :size))})
    end)
  end


  def jm_draw(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.get(this, :dirty) do
            JR.rput(this, :runs, __MODULE__.jm_spans(this, false))
            if (JR.alength(JR.get(this, :pixels)) > 0) do
                Arrays.jm_fill(JR.get(this, :pixels), 0)
                JR.put(this, :firstRow, JR.get(this, :height))
                JR.put(this, :lastRow, 0)
                JR.lset(f, :i, 0)
                JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.get(this, :runs))) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 4)) end, fn ->
                    l_top = JR.aget(JR.get(this, :runs), JR.int32(JR.lget(f, :i) + 1))
                    l_bottom = JR.int32(l_top + JR.aget(JR.get(this, :runs), JR.int32(JR.lget(f, :i) + 3)))
                    JR.put(this, :firstRow, min(JR.get(this, :firstRow), l_top))
                    JR.put(this, :lastRow, max(JR.get(this, :lastRow), l_bottom))
                    (jloop_n87386 = fn jloop_n87386, l_y ->
                      if (l_y < l_bottom) do
                        l_start = JR.int32(JR.int32(JR.get(this, :width) * l_y) + JR.aget(JR.get(this, :runs), JR.lget(f, :i)))
                        Arrays.jm_fill(JR.get(this, :pixels), l_start, JR.int32(l_start + JR.aget(JR.get(this, :runs), JR.int32(JR.lget(f, :i) + 2))), JR.get(this, :fill))
                        jloop_n87386.(jloop_n87386, JR.int32(l_y + 1))
                      end
                    end
                    jloop_n87386.(jloop_n87386, l_top))
                end)
            end
            JR.put(this, :dirty, false)
        end
    end)
  end


  def jm_updateHitboxes(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :hitboxesDirty) do
            JR.rput(this, :bounds, __MODULE__.jm_spans(this, true))
            JR.put(this, :hitboxesDirty, false)
        end
    end)
  end


  def jm_hitboxes(this) do
    _ = this
    JR.get(this, :bounds)
  end


  def jm_paintFill(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :lastRow) > JR.get(this, :firstRow)) do
            JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), JR.int32(JR.get(this, :firstRow) * JR.get(this, :width)), JR.get(this, :width), 0, JR.get(this, :firstRow), JR.get(this, :width), JR.int32(JR.get(this, :lastRow) - JR.get(this, :firstRow)), true])
        end
    end)
  end


  def jm_paint(this, p_graphics, p_image, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_spans = JR.get(this, :runs)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(l_spans)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 4)) end, fn ->
            JR.call(p_image, :jm_region, [p_graphics, p_x, p_y, JR.aget(l_spans, JR.lget(f, :i)), JR.aget(l_spans, JR.int32(JR.lget(f, :i) + 1)), JR.aget(l_spans, JR.int32(JR.lget(f, :i) + 2)), JR.aget(l_spans, JR.int32(JR.lget(f, :i) + 3))])
        end)
    end)
  end
end


