# Generated Code Do Not Modify
# package org.allbinary.game.layer

# One editable square-tile layer, with shared visual and platform state. 
defmodule GDMutableGrid do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_rebuild), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDMutableGrid.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :columns, 0)
    JR.put(this, :rows, 0)
    JR.put(this, :size, 0)
    JR.put(this, :stride, 0)
    JR.put(this, :ids, nil)
    JR.put(this, :source, nil)
    JR.put(this, :picture, nil)
    JR.put(this, :solid, nil)
    JR.put(this, :bounds, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :ids, JR.anew(0, 0, "I"))
        JR.rput(this, :source, JR.anew(0, 0, "I"))
        JR.rput(this, :picture, JR.anew(0, 0, "I"))
        JR.rput(this, :solid, JR.anew(0, false, "Z"))
        JR.rput(this, :bounds, JR.anew(0, 0, "I"))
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


  def jnew(p_map, p_resource, p_columns, p_rows, p_size, p_cells, p_collision) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_size) and (is_binary(p_cells) or is_nil(p_cells)) and (is_binary(p_collision) or is_nil(p_collision)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_map, p_resource, p_columns, p_rows, p_size, p_cells, p_collision)
    this
  end

  def jinit(this, p_map, p_resource, p_columns, p_rows, p_size, p_cells, p_collision) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_size) and (is_binary(p_cells) or is_nil(p_cells)) and (is_binary(p_collision) or is_nil(p_collision)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :columns, p_columns)
        JR.put(this, :rows, p_rows)
        JR.put(this, :size, p_size)
        l_image = GDWorldImage.jm_load(p_resource)
        JR.put(this, :stride, JR.call(l_image, :jm_getWidth, []))
        JR.rput(this, :source, JR.anew((JR.get(this, :stride) * JR.call(l_image, :jm_getHeight, [])), 0, "I"))
        JR.call(l_image, :jm_getRGB, [JR.get(this, :source), 0, JR.get(this, :stride), 0, 0, JR.get(this, :stride), JR.call(l_image, :jm_getHeight, [])])
        JR.rput(this, :solid, JR.anew((JR.idiv(JR.get(this, :stride), p_size) * (JR.divide(JR.call(l_image, :jm_getHeight, []), p_size))), false, "Z"))
        JR.jforeach(JR.call(p_collision, :jm_split, [","]), fn jitem -> JR.lset(f, :token, jitem) end, fn ->
            if !(String.trim(JR.lget(f, :token)) == "") do
                JR.aset(JR.get(this, :solid), JR.parse_integer(String.trim(JR.lget(f, :token)), 10, 32), true)
            end
        end)
        JR.rput(this, :picture, JR.anew(JR.int32(JR.int32(JR.int32(p_columns * p_rows) * p_size) * p_size), 0, "I"))
        l_tokens = JR.call(p_cells, :jm_split, [","])
        if (JR.alength(l_tokens) != JR.int32(p_columns * p_rows)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Bad grid length")})
        end
        JR.rput(this, :ids, JR.anew(JR.alength(l_tokens), 0, "I"))
        (jloop_n74109 = fn jloop_n74109, l_i ->
          if (l_i < JR.alength(JR.get(this, :ids))) do
            JR.aset(JR.get(this, :ids), l_i, JR.parse_integer(JR.aget(l_tokens, l_i), 10, 32))
            __MODULE__.jm_copyCell(this, l_i)
            jloop_n74109.(jloop_n74109, JR.int32(l_i + 1))
          end
        end
        jloop_n74109.(jloop_n74109, 0))
        __MODULE__.jm_rebuild(this, p_map)
    end)
  end


  def jm_copyCell(this, p_at) when is_integer(p_at) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_id = JR.aget(JR.get(this, :ids), p_at)
        l_across = JR.idiv(JR.get(this, :stride), JR.get(this, :size))
        l_from = JR.int32((JR.int32(JR.int32(JR.idiv(l_id, l_across) * JR.get(this, :stride)) + rem(l_id, l_across))) * JR.get(this, :size))
        l_width = JR.int32(JR.get(this, :columns) * JR.get(this, :size))
        l_to = JR.int32((JR.int32(JR.int32(JR.idiv(p_at, JR.get(this, :columns)) * l_width) + rem(p_at, JR.get(this, :columns)))) * JR.get(this, :size))
        (jloop_n74905 = fn jloop_n74905, l_y ->
          if (l_y < JR.get(this, :size)) do
            if (l_id < 0) do
                Arrays.jm_fill(JR.get(this, :picture), JR.int32(l_to + JR.int32(l_y * l_width)), JR.int32(JR.int32(l_to + JR.int32(l_y * l_width)) + JR.get(this, :size)), 0)
            else
                JR.arraycopy(JR.get(this, :source), JR.int32(l_from + JR.int32(l_y * JR.get(this, :stride))), JR.get(this, :picture), JR.int32(l_to + JR.int32(l_y * l_width)), JR.get(this, :size))
            end
            jloop_n74905.(jloop_n74905, JR.int32(l_y + 1))
          end
        end
        jloop_n74905.(jloop_n74905, 0))
    end)
  end


  def jm_rebuild(this, p_map) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.aget(JR.get(p_map, :worldImage), 0), :jm_setFrame, [JR.get(this, :picture)])
        l_rectangles = JR.anew(JR.int32(JR.alength(JR.get(this, :ids)) * 4), 0, "I")
        JR.lset(f, :used, 0)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.get(this, :ids))) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_id = JR.aget(JR.get(this, :ids), JR.lget(f, :i))
            if ((l_id < 0) || !JR.aget(JR.get(this, :solid), l_id)) do
                throw(:jcontinue)
            end
            l_x = rem(JR.lget(f, :i), JR.get(this, :columns))
            l_y = JR.idiv(JR.lget(f, :i), JR.get(this, :columns))
            l_left = JR.divide((l_x * JR.get(JR.get(p_map, :gdObject), :width)), JR.get(this, :columns))
            l_top = JR.divide((l_y * JR.get(JR.get(p_map, :gdObject), :height)), JR.get(this, :rows))
            JR.aset(l_rectangles, JR.lpostinc(f, :used, 1, :int32), l_left)
            JR.aset(l_rectangles, JR.lpostinc(f, :used, 1, :int32), l_top)
            JR.aset(l_rectangles, JR.lpostinc(f, :used, 1, :int32), (JR.divide(((JR.int32(l_x + 1)) * JR.get(JR.get(p_map, :gdObject), :width)), JR.get(this, :columns)) - l_left))
            JR.aset(l_rectangles, JR.lpostinc(f, :used, 1, :int32), (JR.divide(((JR.int32(l_y + 1)) * JR.get(JR.get(p_map, :gdObject), :height)), JR.get(this, :rows)) - l_top))
        end)
        JR.rput(this, :bounds, Arrays.jm_copyOf(l_rectangles, JR.lget(f, :used)))
        JR.rput(p_map, :tileSurfaces, Arrays.jm_copyOf(JR.get(this, :bounds), JR.alength(JR.get(this, :bounds))))
        JR.lset(f, :r, 0)
        JR.jfor(fn -> (JR.lget(f, :r) < JR.lget(f, :used)) end, fn -> JR.lset(f, :r, JR.int32(JR.lget(f, :r) + 4)) end, fn ->
            JR.aupdate(JR.get(p_map, :tileSurfaces), JR.int32(JR.lget(f, :r) + 2), fn jold -> JR.like(jold, JR.add(jold, JR.aget(JR.get(p_map, :tileSurfaces), JR.lget(f, :r)))) end)
            JR.aupdate(JR.get(p_map, :tileSurfaces), JR.int32(JR.lget(f, :r) + 3), fn jold -> JR.like(jold, JR.add(jold, JR.aget(JR.get(p_map, :tileSurfaces), JR.int32(JR.lget(f, :r) + 1)))) end)
        end)
    end)
  end


  def jm_at(this, p_map, p_cursor) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.int32(JR.call(JR.get(p_cursor, :gdObject), :jm_CenterX, []) - JR.call(JR.get(p_map, :gdObject), :jm_X, []))
        l_y = JR.int32(JR.call(JR.get(p_cursor, :gdObject), :jm_CenterY, []) - JR.call(JR.get(p_map, :gdObject), :jm_Y, []))
        if ((((l_x < 0) || (l_y < 0)) || (l_x >= JR.get(JR.get(p_map, :gdObject), :width))) || (l_y >= JR.get(JR.get(p_map, :gdObject), :height))) do
            throw({:jreturn, -1})
        end
        throw({:jreturn, JR.add(((JR.divide(JR.int32(l_y * JR.get(this, :rows)), JR.get(JR.get(p_map, :gdObject), :height))) * JR.get(this, :columns)), JR.divide(JR.int32(l_x * JR.get(this, :columns)), JR.get(JR.get(p_map, :gdObject), :width)))})
    end)
  end


  def jm_id(this, p_cell) when is_integer(p_cell) do
    _ = this
    (if ((p_cell < 0) || (p_cell >= JR.alength(JR.get(this, :ids)))), do: -1, else: JR.aget(JR.get(this, :ids), p_cell))
  end


  def jm_set(this, p_map, p_cell, p_value) when is_integer(p_cell) and is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((((p_cell < 0) || (p_cell >= JR.alength(JR.get(this, :ids)))) || (p_value < -1)) || (p_value >= JR.alength(JR.get(this, :solid)))) || (JR.aget(JR.get(this, :ids), p_cell) == p_value)) do
            throw({:jreturn, nil})
        end
        JR.aset(JR.get(this, :ids), p_cell, p_value)
        __MODULE__.jm_copyCell(this, p_cell)
        __MODULE__.jm_rebuild(this, p_map)
    end)
  end


  def jm_snap(this, p_map, p_cursor, p_cell) when is_integer(p_cell) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_cell < 0) do
            throw({:jreturn, nil})
        end
        l_x = JR.add(JR.call(JR.get(p_map, :gdObject), :jm_X, []), JR.divide(((JR.int32(JR.int32(2 * (rem(p_cell, JR.get(this, :columns)))) + 1)) * JR.get(JR.get(p_map, :gdObject), :width)), (JR.int32(2 * JR.get(this, :columns)))))
        l_y = JR.add(JR.call(JR.get(p_map, :gdObject), :jm_Y, []), JR.divide(((JR.int32(JR.int32(2 * (JR.idiv(p_cell, JR.get(this, :columns)))) + 1)) * JR.get(JR.get(p_map, :gdObject), :height)), (JR.int32(2 * JR.get(this, :rows)))))
        JR.call(p_cursor, :jm_setPosition, [(l_x - JR.divide(JR.get(JR.get(p_cursor, :gdObject), :width), 2)), (l_y - JR.divide(JR.get(JR.get(p_cursor, :gdObject), :height), 2)), JR.call(p_cursor, :jm_getZP, [])])
        JR.call(p_cursor, :jm_updateGDObject, [0])
    end)
  end
end


