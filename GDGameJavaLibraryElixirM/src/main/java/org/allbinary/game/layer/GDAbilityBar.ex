# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
defmodule GDAbilityBar do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_slot), do: String
  def jparam_type(:jm_triggered), do: String
  def jparam_type(:jm_locked), do: String
  def jparam_type(:jm_charges), do: String
  def jparam_type(:jm_remaining), do: String
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDAbilityBar.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :slots, nil)
    JR.put(this, :icons, nil)
    JR.put(this, :startX, 0)
    JR.put(this, :startY, 0)
    JR.put(this, :stepX, 0)
    JR.put(this, :stepY, 0)
    JR.put(this, :size, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :stride, 0)
    JR.put(this, :pixels, nil)
    JR.put(this, :useKeys, false)
    JR.put(this, :time, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :slots, J.ArrayList.jnew())
        JR.rput(this, :icons, J.ArrayList.jnew())
        
        
        
        
        
        
        
        
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        
        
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


  def jnew(p_atlas, p_names, p_width, p_height, p_x, p_y, p_size, p_spacing, p_vertical, p_keys) when (is_binary(p_atlas) or is_nil(p_atlas)) and (is_binary(p_names) or is_nil(p_names)) and is_integer(p_width) and is_integer(p_height) and is_integer(p_x) and is_integer(p_y) and is_integer(p_size) and is_integer(p_spacing) and is_boolean(p_vertical) and is_boolean(p_keys) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_atlas, p_names, p_width, p_height, p_x, p_y, p_size, p_spacing, p_vertical, p_keys)
    this
  end

  def jinit(this, p_atlas, p_names, p_width, p_height, p_x, p_y, p_size, p_spacing, p_vertical, p_keys) when (is_binary(p_atlas) or is_nil(p_atlas)) and (is_binary(p_names) or is_nil(p_names)) and is_integer(p_width) and is_integer(p_height) and is_integer(p_x) and is_integer(p_y) and is_integer(p_size) and is_integer(p_spacing) and is_boolean(p_vertical) and is_boolean(p_keys) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :startX, p_x)
        JR.put(this, :startY, p_y)
        JR.put(this, :size, p_size)
        JR.put(this, :stepX, (if p_vertical, do: 0, else: JR.int32(p_size + p_spacing)))
        JR.put(this, :stepY, (if p_vertical, do: JR.int32(p_size + p_spacing), else: 0))
        JR.put(this, :useKeys, p_keys)
        JR.jforeach(JR.call(p_names, :jm_split, [","]), fn jitem -> JR.lset(f, :icon, jitem) end, fn ->
            JR.call(JR.get(this, :icons), :jm_add, [JR.lget(f, :icon)])
        end)
        l_image = GDWorldImage.jm_load(p_atlas)
        JR.put(this, :stride, JR.call(l_image, :jm_getWidth, []))
        JR.rput(this, :pixels, JR.anew((JR.get(this, :stride) * JR.call(l_image, :jm_getHeight, [])), 0, "I"))
        JR.call(l_image, :jm_getRGB, [JR.get(this, :pixels), 0, JR.get(this, :stride), 0, 0, JR.get(this, :stride), JR.call(l_image, :jm_getHeight, [])])
    end)
  end


  def jm_slot(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :slots), fn jitem -> JR.lset(f, :slot, jitem) end, fn ->
            if JR.call(JR.get(JR.lget(f, :slot), :id), :jm_equals, [p_id]) do
                throw({:jreturn, JR.lget(f, :slot)})
            end
        end)
        throw({:jexception, JR.exception("IllegalArgumentException", "Unknown ability " <> JR.str(p_id))})
    end)
  end


  def jm_add(this, p_id, p_name, p_icon, p_key, p_seconds, p_maximum) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_key) or is_nil(p_key)) and is_number(p_seconds) and is_integer(p_maximum) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (this == GDAbilityBar.jstatic_EMPTY()) do
            throw({:jexception, JR.exception("IllegalStateException", "Uninitialized ability bar")})
        end
        JR.lset(f, :found, false)
        JR.jforeach(JR.get(this, :slots), fn jitem -> JR.lset(f, :existing, jitem) end, fn ->
            if JR.call(JR.get(JR.lget(f, :existing), :id), :jm_equals, [p_id]) do
                JR.lset(f, :found, true)
                throw(:jbreak)
            end
        end)
        l_slot = (if JR.lget(f, :found), do: __MODULE__.jm_slot(this, p_id), else: Slot.jnew())
        JR.rput(l_slot, :id, p_id)
        JR.rput(l_slot, :name, p_name)
        JR.rput(l_slot, :key, p_key)
        JR.put(l_slot, :icon, JR.call(JR.get(this, :icons), :jm_indexOf, [p_icon]))
        if (JR.get(l_slot, :icon) < 0) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Missing ability icon " <> JR.str(p_icon))})
        end
        JR.put(l_slot, :interval, max(0, JR.jround((p_seconds * 1000.0))))
        JR.put(l_slot, :maximum, max(0, p_maximum))
        JR.call(l_slot, :jm_reset, [])
        if !JR.lget(f, :found) do
            JR.call(JR.get(this, :slots), :jm_add, [l_slot])
        end
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :slots), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
            JR.call(JR.lget(f, :item), :jm_reset, [])
        end)
    end)
  end


  def jm_lock(this, p_id, p_locked) when (is_binary(p_id) or is_nil(p_id)) and is_boolean(p_locked) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(__MODULE__.jm_slot(this, p_id), :locked, p_locked)
    end)
  end


  def jm_highlight(this, p_id, p_active) when (is_binary(p_id) or is_nil(p_id)) and is_boolean(p_active) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(__MODULE__.jm_slot(this, p_id), :highlighted, p_active)
    end)
  end


  def jm_triggered(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    JR.get(__MODULE__.jm_slot(this, p_id), :triggered)
  end


  def jm_locked(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    JR.get(__MODULE__.jm_slot(this, p_id), :locked)
  end


  def jm_charges(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    JR.get(__MODULE__.jm_slot(this, p_id), :charges)
  end


  def jm_count(this) do
    _ = this
    JR.call(JR.get(this, :slots), :jm_size, [])
  end


  def jm_key(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.call(JR.get(this, :slots), :jm_get, [p_index]), :key)
  end


  def jm_keys(this) do
    _ = this
    JR.get(this, :useKeys)
  end


  def jm_remaining(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    max(0, JR.int64(JR.get(__MODULE__.jm_slot(this, p_id), :deadline) - JR.get(this, :time)))
  end


  def jm_begin(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :time, p_now)
        JR.jforeach(JR.get(this, :slots), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
            JR.call(JR.lget(f, :item), :jm_advance, [p_now])
        end)
    end)
  end


  def jm_input(this, p_index, p_held, p_pressed) when is_integer(p_index) and is_boolean(p_held) and is_boolean(p_pressed) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_slot = JR.call(JR.get(this, :slots), :jm_get, [p_index])
        if (p_pressed || ((p_held && !JR.get(l_slot, :held)))) do
            JR.call(l_slot, :jm_trigger, [JR.get(this, :time)])
        end
        JR.put(l_slot, :held, p_held)
    end)
  end


  def jm_at(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n70013 = fn jloop_n70013, l_index ->
          if (l_index < JR.call(JR.get(this, :slots), :jm_size, [])) do
            l_dx = JR.int32(JR.int32(p_x - JR.get(this, :startX)) - JR.int32(l_index * JR.get(this, :stepX)))
            l_dy = JR.int32(JR.int32(p_y - JR.get(this, :startY)) - JR.int32(l_index * JR.get(this, :stepY)))
            if ((((l_dx >= 0) && (l_dx < JR.get(this, :size))) && (l_dy >= 0)) && (l_dy < JR.get(this, :size))) do
                throw({:jreturn, l_index})
            end
            jloop_n70013.(jloop_n70013, JR.int32(l_index + 1))
          end
        end
        jloop_n70013.(jloop_n70013, 0))
        throw({:jreturn, -1})
    end)
  end


  def jm_click(this, p_x1, p_y1, p_x2, p_y2) when is_integer(p_x1) and is_integer(p_y1) and is_integer(p_x2) and is_integer(p_y2) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = __MODULE__.jm_at(this, p_x1, p_y1)
        if ((l_index >= 0) && (l_index == __MODULE__.jm_at(this, p_x2, p_y2))) do
            JR.call(JR.call(JR.get(this, :slots), :jm_get, [l_index]), :jm_trigger, [JR.get(this, :time)])
        end
    end)
  end


  def jm_draw(this, p_graphics, p_index, p_x, p_y, p_rows) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) and is_integer(p_rows) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_start = JR.int32(JR.get(this, :size) - p_rows)
        if (p_rows > 0) do
            l_offset = JR.int32(JR.int32((JR.int32(JR.int32(JR.get(this, :height) + JR.int32(div(p_index, 4) * JR.get(this, :size))) + l_start)) * JR.get(this, :stride)) + JR.int32(rem(p_index, 4) * JR.get(this, :size)))
            JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), l_offset, JR.get(this, :stride), p_x, JR.int32(p_y + l_start), JR.get(this, :size), p_rows, true])
        end
    end)
  end


  def jm_label(this, p_graphics, p_value, p_kind, p_x, p_y) when (is_binary(p_value) or is_nil(p_value)) and is_integer(p_kind) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_first = JR.int32(JR.get(this, :height) + JR.int32(JR.get(this, :size) * (div((JR.int32(JR.call(JR.get(this, :icons), :jm_size, []) + 6)), 4))))
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.string_length(p_value)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_glyph = JR.index_of("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", J.Character.jm_toUpperCase(JR.char_at(p_value, JR.lget(f, :i))))
            if (l_glyph < 0) do
                throw(:jcontinue)
            end
            l_offset = JR.int32(JR.int32((JR.int32(l_first + JR.int32((JR.int32(p_kind + div(l_glyph, 10))) * 30))) * JR.get(this, :stride)) + JR.int32(rem(l_glyph, 10) * 28))
            JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), l_offset, JR.get(this, :stride), JR.int32(p_x + JR.int32(JR.lget(f, :i) * 16)), p_y, 28, 30, true])
        end)
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, JR.get(this, :stride), p_x, p_y, JR.get(this, :width), JR.get(this, :height), true])
        (jloop_n72013 = fn jloop_n72013, l_index ->
          if (l_index < JR.call(JR.get(this, :slots), :jm_size, [])) do
            l_slot = JR.call(JR.get(this, :slots), :jm_get, [l_index])
            l_left = JR.int32(JR.int32(p_x + JR.get(this, :startX)) + JR.int32(l_index * JR.get(this, :stepX)))
            l_top = JR.int32(JR.int32(p_y + JR.get(this, :startY)) + JR.int32(l_index * JR.get(this, :stepY)))
            __MODULE__.jm_draw(this, p_graphics, JR.get(l_slot, :icon), l_left, l_top, JR.get(this, :size))
            if JR.get(l_slot, :highlighted) do
                __MODULE__.jm_draw(this, p_graphics, JR.int32(JR.call(JR.get(this, :icons), :jm_size, []) + 1), l_left, l_top, JR.get(this, :size))
            end
            if JR.get(l_slot, :locked) do
                __MODULE__.jm_draw(this, p_graphics, JR.call(JR.get(this, :icons), :jm_size, []), l_left, l_top, JR.get(this, :size))
            end
            l_remaining = max(0, JR.int64(JR.get(l_slot, :deadline) - JR.get(this, :time)))
            if ((l_remaining > 0) && (JR.get(l_slot, :interval) > 0)) do
                __MODULE__.jm_draw(this, p_graphics, JR.int32(JR.call(JR.get(this, :icons), :jm_size, []) + 2), l_left, l_top, JR.int32(min(JR.get(this, :size), JR.ldiv(JR.int64(l_remaining * JR.get(this, :size)), JR.get(l_slot, :interval)))))
                __MODULE__.jm_label(this, p_graphics, JR.str(div((JR.int64(l_remaining + 999)), 1000)), 5, JR.int32(JR.int32(l_left + div(JR.get(this, :size), 2)) - 14), JR.int32(JR.int32(l_top + div(JR.get(this, :size), 2)) - 12))
            end
            if JR.get(this, :useKeys) do
                __MODULE__.jm_label(this, p_graphics, JR.get(l_slot, :key), 0, l_left, JR.int32(l_top - 3))
            end
            if (JR.get(l_slot, :maximum) > 0) do
                __MODULE__.jm_label(this, p_graphics, JR.str(JR.get(l_slot, :charges)), 4, JR.int32(JR.int32(l_left + JR.get(this, :size)) - 29), JR.int32(JR.int32(l_top + JR.get(this, :size)) - 31))
            end
            jloop_n72013.(jloop_n72013, JR.int32(l_index + 1))
          end
        end
        jloop_n72013.(jloop_n72013, 0))
    end)
  end
end


