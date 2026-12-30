# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Original dialog bounds and labels, shared settings by storage name. 
defmodule GDSettingsDialog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_contains, 4), do: true
  def jstatic_method?(:jm_box, 6), do: true
  def jstatic_method?(:jm_text, 5), do: true
  def jstatic_method?(:jm_center, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_reset), do: GDGameLayer
  def jparam_type(:jm_clicked), do: String
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)
def jstatic_SLIDER(), do: 0
  def jstatic_set_SLIDER(value), do: JR.static_put(__MODULE__, :SLIDER, value)
def jstatic_TOGGLE(), do: 1
  def jstatic_set_TOGGLE(value), do: JR.static_put(__MODULE__, :TOGGLE, value)
def jstatic_CHOICE(), do: 2
  def jstatic_set_CHOICE(value), do: JR.static_put(__MODULE__, :CHOICE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDSettingsDialog.jnew(false, false, false, false, "", "", "", JR.anew(0, 0, "I"), JR.anew(0, nil))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :pause, false)
    JR.put(this, :freeze, false)
    JR.put(this, :save, false)
    JR.put(this, :closeOnEscape, false)
    JR.put(this, :title, nil)
    JR.put(this, :storage, nil)
    JR.put(this, :resetLabel, nil)
    JR.put(this, :bounds, nil)
    JR.put(this, :buttons, nil)
    JR.put(this, :rows, nil)
    JR.put(this, :categories, nil)
    JR.put(this, :page, 0)
    JR.put(this, :selection, 0)
    JR.put(this, :first, 0)
    JR.put(this, :previousScale, 0.0)
    JR.put(this, :lastInput, 0)
    JR.put(this, :changed, 0)
    JR.put(this, :moved, 0)
    JR.put(this, :closed, 0)
    JR.put(this, :clicked, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        JR.rput(this, :rows, J.ArrayList.jnew())
        JR.rput(this, :categories, J.ArrayList.jnew())
        
        
        
        JR.put(this, :previousScale, 1.0)
        JR.put(this, :lastInput, -1)
        JR.put(this, :changed, -1)
        JR.put(this, :moved, -1)
        JR.put(this, :closed, -1)
        JR.rput(this, :clicked, "")
    nil
  end


  def jnew(p_pause, p_freeze, p_save, p_closeOnEscape, p_title, p_storage, p_resetLabel, p_bounds, p_buttons) when is_boolean(p_pause) and is_boolean(p_freeze) and is_boolean(p_save) and is_boolean(p_closeOnEscape) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_storage) or is_nil(p_storage)) and (is_binary(p_resetLabel) or is_nil(p_resetLabel)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pause, p_freeze, p_save, p_closeOnEscape, p_title, p_storage, p_resetLabel, p_bounds, p_buttons)
    this
  end

  def jinit(this, p_pause, p_freeze, p_save, p_closeOnEscape, p_title, p_storage, p_resetLabel, p_bounds, p_buttons) when is_boolean(p_pause) and is_boolean(p_freeze) and is_boolean(p_save) and is_boolean(p_closeOnEscape) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_storage) or is_nil(p_storage)) and (is_binary(p_resetLabel) or is_nil(p_resetLabel)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :pause, p_pause)
        JR.put(this, :freeze, p_freeze)
        JR.put(this, :save, p_save)
        JR.put(this, :closeOnEscape, p_closeOnEscape)
        JR.rput(this, :title, p_title)
        JR.rput(this, :storage, p_storage)
        JR.rput(this, :resetLabel, p_resetLabel)
        JR.rput(this, :bounds, p_bounds)
        JR.rput(this, :buttons, p_buttons)
    end)
  end


  def jm_add(this, p_state, p_item, p_caption, p_category) when (is_binary(p_caption) or is_nil(p_caption)) and (is_binary(p_category) or is_nil(p_category)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :rows), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
            if JR.call(JR.get(JR.get(JR.lget(f, :row), :item), :id), :jm_equals, [JR.get(p_item, :id)]) do
                throw({:jreturn, nil})
            end
        end)
        l_shared = JR.call(JR.get(p_state, :dialogs), :jm_register, [p_state, this, p_item])
        JR.call(JR.get(this, :rows), :jm_add, [Row.jnew(l_shared, p_caption, p_category)])
        if !JR.call(JR.get(this, :categories), :jm_contains, [p_category]) do
            JR.call(JR.get(this, :categories), :jm_add, [p_category])
        end
    end)
  end


  def jm_slider(this, p_state, p_id, p_label, p_low, p_high, p_initial, p_step, p_suffix, p_group) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_label) or is_nil(p_label)) and is_number(p_low) and is_number(p_high) and is_number(p_initial) and is_number(p_step) and (is_binary(p_suffix) or is_nil(p_suffix)) and (is_binary(p_group) or is_nil(p_group)) do
    p_low = p_low * 1.0
    p_high = p_high * 1.0
    p_initial = p_initial * 1.0
    p_step = p_step * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_add(this, p_state, GDSettingsDialog_Item.jnew(GDSettingsDialog.jstatic_SLIDER(), p_id, p_low, p_high, p_step, p_initial, JR.anew(0, nil), p_suffix), p_label, p_group)
    end)
  end


  def jm_toggle(this, p_state, p_id, p_label, p_on, p_group) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_label) or is_nil(p_label)) and is_boolean(p_on) and (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_add(this, p_state, GDSettingsDialog_Item.jnew(GDSettingsDialog.jstatic_TOGGLE(), p_id, 0, 1, 1, (if p_on, do: 1, else: 0), JR.anew(0, nil), ""), p_label, p_group)
    end)
  end


  def jm_choice(this, p_state, p_id, p_label, p_values, p_initial, p_group) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_values) or is_nil(p_values)) and is_integer(p_initial) and (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_options = JR.call(p_values, :jm_split, [","])
        __MODULE__.jm_add(this, p_state, GDSettingsDialog_Item.jnew(GDSettingsDialog.jstatic_CHOICE(), p_id, 0, JR.int32(JR.alength(l_options) - 1), 1, p_initial, l_options, ""), p_label, p_group)
    end)
  end


  def jm_describe(this, p_id, p_text) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :rows), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
            if JR.call(JR.get(JR.get(JR.lget(f, :row), :item), :id), :jm_equals, [p_id]) do
                JR.rput(JR.lget(f, :row), :description, p_text)
            end
        end)
    end)
  end


  def jm_reset(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rows), :jm_clear, [])
        JR.call(JR.get(this, :categories), :jm_clear, [])
        JR.put(this, :lastInput, -1)
        JR.put(this, :closed, -1)
        JR.put(this, :moved, -1)
        JR.put(this, :changed, -1)
        JR.rput(this, :clicked, "")
        JR.call(p_layer, :jm_setVisible, [false])
    end)
  end


  def jm_open(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.call(p_layer, :jm_isVisible, []) && JR.get(this, :freeze)) do
            JR.put(this, :previousScale, JR.get(p_state, :timeScale))
            JR.put(p_state, :timeScale, 0.0)
        end
        if !JR.get(this, :pause) do
            JR.rput(JR.get(p_state, :dialogs), :active, JR.get(this, :storage))
        end
        JR.put(this, :page, 0)
        JR.put(this, :selection, 0)
        JR.put(this, :first, 0)
        JR.put(this, :lastInput, JR.call(p_state, :jm_frameIndex, []))
        JR.put(this, :closed, -1)
        JR.rput(this, :clicked, "")
        JR.call(p_layer, :jm_setVisible, [true])
    end)
  end


  def jm_close(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :freeze) do
            JR.put(p_state, :timeScale, JR.get(this, :previousScale))
        end
        JR.put(this, :closed, JR.call(p_state, :jm_frameIndex, []))
        JR.call(p_layer, :jm_setVisible, [false])
    end)
  end


  def jm_page(this) do
    _ = this
    JR.get(this, :page)
  end


  def jm_rowCount(this) do
    _ = this
    JR.call(JR.get(this, :rows), :jm_size, [])
  end


  def jm_wasClosed(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :closed) == p_frame)
  end


  def jm_moved(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :moved) == p_frame)
  end


  def jm_changed(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :changed) == p_frame)
  end


  def jm_clicked(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (!(p_name == "") && JR.call(JR.get(this, :clicked), :jm_equalsIgnoreCase, [p_name]))})
    end)
  end


  def jm_count(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.get(this, :pause) do
            throw({:jreturn, JR.alength(JR.get(this, :buttons))})
        end
        if JR.call(JR.get(this, :categories), :jm_isEmpty, []) do
            throw({:jreturn, 0})
        end
        JR.lset(f, :count, 0)
        l_category = JR.call(JR.get(this, :categories), :jm_get, [JR.get(this, :page)])
        JR.jforeach(JR.get(this, :rows), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
            if JR.call(JR.get(JR.lget(f, :row), :category), :jm_equals, [l_category]) do
                JR.lpostinc(f, :count, 1, :int32)
            end
        end)
        throw({:jreturn, JR.lget(f, :count)})
    end)
  end


  def jm_row(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_category = JR.call(JR.get(this, :categories), :jm_get, [JR.get(this, :page)])
        JR.lset(f, :current, 0)
        JR.jforeach(JR.get(this, :rows), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
            if (JR.call(JR.get(JR.lget(f, :row), :category), :jm_equals, [l_category]) && (JR.lpostinc(f, :current, 1, :int32) == p_index)) do
                throw({:jreturn, JR.lget(f, :row)})
            end
        end)
        throw({:jexception, JR.exception("IndexOutOfBoundsException", "Settings row " <> JR.str(p_index))})
    end)
  end


  def jm_capacity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :pause) do
            throw({:jreturn, JR.alength(JR.get(this, :buttons))})
        end
        throw({:jreturn, max(1, JR.idiv((JR.int32(JR.aget(JR.get(this, :bounds), 22) + JR.aget(JR.get(this, :bounds), 2))), (JR.int32(JR.aget(JR.get(this, :bounds), 6) + JR.aget(JR.get(this, :bounds), 2)))))})
    end)
  end


  def jm_top(this, p_index) when is_integer(p_index) do
    _ = this
    JR.int32(JR.aget(JR.get(this, :bounds), 4) + JR.int32((JR.int32(p_index - JR.get(this, :first))) * (JR.int32(JR.aget(JR.get(this, :bounds), 6) + JR.aget(JR.get(this, :bounds), 2)))))
  end


  def jm_contains(p_bounds, p_offset, p_x, p_y) when is_integer(p_offset) and is_integer(p_x) and is_integer(p_y) do
    JR.class_init(__MODULE__)
    ((((p_x >= JR.aget(p_bounds, p_offset)) && (p_y >= JR.aget(p_bounds, JR.int32(p_offset + 1)))) && (p_x < JR.int32(JR.aget(p_bounds, p_offset) + JR.aget(p_bounds, JR.int32(p_offset + 2))))) && (p_y < JR.int32(JR.aget(p_bounds, JR.int32(p_offset + 1)) + JR.aget(p_bounds, JR.int32(p_offset + 3)))))
  end


  def jm_adjust(this, p_state, p_item, p_desired) when is_number(p_desired) do
    p_desired = p_desired * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_previous = JR.get(p_item, :value)
        JR.call(p_item, :jm_assign, [p_desired])
        if (l_previous != JR.get(p_item, :value)) do
            JR.put(this, :changed, JR.call(p_state, :jm_frameIndex, []))
            JR.call(JR.get(p_state, :dialogs), :jm_write, [p_state, this, p_item])
        end
    end)
  end


  def jm_select(this, p_state, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :selection) != p_index) do
            JR.put(this, :moved, JR.call(p_state, :jm_frameIndex, []))
        end
        JR.put(this, :selection, p_index)
        JR.put(this, :first, max(0, min(JR.get(this, :first), p_index)))
        if (p_index >= JR.int32(JR.get(this, :first) + __MODULE__.jm_capacity(this))) do
            JR.put(this, :first, JR.int32(JR.int32(p_index - __MODULE__.jm_capacity(this)) + 1))
        end
    end)
  end


  def jm_input(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_frame = JR.call(p_state, :jm_frameIndex, [])
        if (JR.get(this, :lastInput) == l_frame) do
            throw({:jreturn, nil})
        end
        JR.put(this, :lastInput, l_frame)
        JR.rput(this, :clicked, "")
        if !JR.call(p_layer, :jm_isVisible, []) do
            throw({:jreturn, nil})
        end
        l_px = JR.call(p_state, :jm_dialogCoordinate, [p_layer, true])
        l_py = JR.call(p_state, :jm_dialogCoordinate, [p_layer, false])
        if (((JR.get(this, :closeOnEscape) && JR.call(p_state, :jm_justPressed, ["Escape"]))) || ((!JR.get(this, :pause) && GDSettingsDialog.jm_contains(JR.get(this, :bounds), 11, l_px, l_py)))) do
            __MODULE__.jm_close(this, p_state, p_layer)
            throw({:jreturn, nil})
        end
        if !JR.get(this, :pause) do
            if GDSettingsDialog.jm_contains(JR.get(this, :bounds), 15, l_px, l_py) do
                JR.jforeach(JR.get(this, :rows), fn jitem -> JR.lset(f, :row, jitem) end, fn ->
                    __MODULE__.jm_adjust(this, p_state, JR.get(JR.lget(f, :row), :item), JR.get(JR.get(JR.lget(f, :row), :item), :initial))
                end)
                throw({:jreturn, nil})
            end
            if ((((JR.call(JR.get(this, :categories), :jm_size, []) > 1) && (l_py >= JR.aget(JR.get(this, :bounds), 8))) && (l_py < JR.int32(JR.aget(JR.get(this, :bounds), 8) + JR.aget(JR.get(this, :bounds), 10)))) && (l_px >= JR.aget(JR.get(this, :bounds), 7))) do
                l_requested = JR.idiv((JR.int32(l_px - JR.aget(JR.get(this, :bounds), 7))), (JR.int32(JR.aget(JR.get(this, :bounds), 9) + JR.aget(JR.get(this, :bounds), 2))))
                if ((l_requested < JR.call(JR.get(this, :categories), :jm_size, [])) && (l_requested != JR.get(this, :page))) do
                    JR.put(this, :page, l_requested)
                    JR.put(this, :first, 0)
                    JR.put(this, :selection, 0)
                    JR.put(this, :moved, l_frame)
                end
                throw({:jreturn, nil})
            end
        end
        l_count = __MODULE__.jm_count(this)
        if (l_count == 0) do
            throw({:jreturn, nil})
        end
        if (JR.call(p_state, :jm_justPressed, ["Up"]) || JR.call(p_state, :jm_justPressed, ["w"])) do
            __MODULE__.jm_select(this, p_state, rem((JR.int32(JR.int32(JR.get(this, :selection) + l_count) - 1)), l_count))
        end
        if (JR.call(p_state, :jm_justPressed, ["Down"]) || JR.call(p_state, :jm_justPressed, ["s"])) do
            __MODULE__.jm_select(this, p_state, rem((JR.int32(JR.get(this, :selection) + 1)), l_count))
        end
        l_left = JR.aget(JR.get(this, :bounds), 3)
        l_width = JR.aget(JR.get(this, :bounds), 5)
        JR.lset(f, :hit, false)
        if ((l_px >= l_left) && (l_px < JR.int32(l_left + l_width))) do
            JR.lset(f, :i, JR.get(this, :first))
            JR.jfor(fn -> (JR.lget(f, :i) < min(l_count, JR.int32(JR.get(this, :first) + __MODULE__.jm_capacity(this)))) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                if ((l_py >= __MODULE__.jm_top(this, JR.lget(f, :i))) && (l_py < JR.int32(__MODULE__.jm_top(this, JR.lget(f, :i)) + JR.aget(JR.get(this, :bounds), 6)))) do
                    __MODULE__.jm_select(this, p_state, JR.lget(f, :i))
                    JR.lset(f, :hit, true)
                    throw(:jbreak)
                end
            end)
        end
        l_confirm = (JR.call(p_state, :jm_justPressed, ["Return"]) || JR.call(p_state, :jm_justPressed, ["Space"]))
        if JR.get(this, :pause) do
            if (JR.lget(f, :hit) || l_confirm) do
                JR.rput(this, :clicked, JR.aget(JR.get(this, :buttons), JR.get(this, :selection)))
                __MODULE__.jm_close(this, p_state, p_layer)
            end
            throw({:jreturn, nil})
        end
        l_previous = (JR.call(p_state, :jm_justPressed, ["Left"]) || JR.call(p_state, :jm_justPressed, ["a"]))
        l_next = (JR.call(p_state, :jm_justPressed, ["Right"]) || JR.call(p_state, :jm_justPressed, ["d"]))
        if (((!JR.lget(f, :hit) && !l_previous) && !l_next) && !l_confirm) do
            throw({:jreturn, nil})
        end
        l_item = JR.get(__MODULE__.jm_row(this, JR.get(this, :selection)), :item)
        if (JR.get(l_item, :kind) == GDSettingsDialog.jstatic_TOGGLE()) do
            __MODULE__.jm_adjust(this, p_state, l_item, (if (JR.get(l_item, :value) >= 0.5), do: 0, else: 1))
        else
            if (JR.get(l_item, :kind) == GDSettingsDialog.jstatic_CHOICE()) do
            l_step = (if (l_previous || (JR.lget(f, :hit) && (l_px < JR.int32(l_left + div(JR.int32(l_width * 3), 5))))), do: -1, else: 1)
            l_size = JR.alength(JR.get(l_item, :choices))
            if (l_size > 0) do
                __MODULE__.jm_adjust(this, p_state, l_item, rem((JR.int32(JR.int32(JR.int32(JR.d2i(JR.get(l_item, :value))) + l_size) + l_step)), l_size))
            end
        else
            if JR.lget(f, :hit) do
            l_sliderLeft = JR.int32(l_left + div(l_width, 2))
            l_fraction = JR.fdiv(((JR.int32(l_px - l_sliderLeft)) * 1.0), (max(1, JR.int32(div(l_width, 2) - 100)) * 1.0))
            __MODULE__.jm_adjust(this, p_state, l_item, JR.add(JR.get(l_item, :low), (((JR.get(l_item, :high) - JR.get(l_item, :low))) * max(0, min(1, l_fraction)))))
        else
            if !l_confirm do
            __MODULE__.jm_adjust(this, p_state, l_item, (JR.get(l_item, :value) + ((if l_previous, do: -JR.get(l_item, :step), else: JR.get(l_item, :step)))))
        end
        end
        end
        end
    end)
  end


  def jm_box(p_g, p_left, p_top, p_w, p_h, p_color) when is_integer(p_left) and is_integer(p_top) and is_integer(p_w) and is_integer(p_h) and is_integer(p_color) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if ((p_w <= 0) || (p_h <= 0)) do
            throw({:jreturn, nil})
        end
        JR.call(p_g, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), p_color)])
        if ((p_w < 12) || (p_h < 12)) do
            JR.call(p_g, :jm_fillRect, [p_left, p_top, p_w, p_h])
            throw({:jreturn, nil})
        end
        JR.call(p_g, :jm_fillRect, [p_left, JR.int32(p_top + 4), p_w, JR.int32(p_h - 8)])
        JR.call(p_g, :jm_fillRect, [JR.int32(p_left + 1), JR.int32(p_top + 2), JR.int32(p_w - 2), 2])
        JR.call(p_g, :jm_fillRect, [JR.int32(p_left + 1), JR.int32(JR.int32(p_top + p_h) - 4), JR.int32(p_w - 2), 2])
        JR.call(p_g, :jm_fillRect, [JR.int32(p_left + 2), JR.int32(p_top + 1), JR.int32(p_w - 4), 1])
        JR.call(p_g, :jm_fillRect, [JR.int32(p_left + 2), JR.int32(JR.int32(p_top + p_h) - 2), JR.int32(p_w - 4), 1])
        JR.call(p_g, :jm_fillRect, [JR.int32(p_left + 4), p_top, JR.int32(p_w - 8), 1])
        JR.call(p_g, :jm_fillRect, [JR.int32(p_left + 4), JR.int32(JR.int32(p_top + p_h) - 1), JR.int32(p_w - 8), 1])
    end)
  end


  def jm_text(p_g, p_label, p_left, p_middle, p_color) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_left) and is_integer(p_middle) and is_integer(p_color) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.call(p_g, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), p_color)])
        JR.call(p_g, :jm_drawString, [p_label, p_left, (p_middle - JR.divide(JR.call(JR.call(p_g, :jm_getFont, []), :jm_getHeight, []), 2)), JR.bit_or(Graphics.jstatic_TOP(), Graphics.jstatic_LEFT())])
    end)
  end


  def jm_center(p_g, p_label, p_x, p_middle) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_x) and is_integer(p_middle) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDSettingsDialog.jm_text(p_g, p_label, (p_x - JR.divide(JR.call(JR.call(p_g, :jm_getFont, []), :jm_stringWidth, [p_label]), 2)), p_middle, JR.int32(0xffffff))
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_original = JR.call(p_graphics, :jm_getFont, [])
        l_color = JR.call(p_graphics, :jm_getColor, [])
        l_width = JR.aget(JR.get(this, :bounds), 0)
        l_height = JR.aget(JR.get(this, :bounds), 1)
        l_accent = (if JR.get(this, :pause), do: JR.int32(0x9959ba), else: JR.int32(0x316eaf))
        try do
            GDSettingsDialog.jm_box(p_graphics, JR.int32(p_x + 16), JR.int32(p_y + 16), JR.int32(l_width - 32), JR.int32(l_height - 32), JR.int32(0x172640))
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 30)])
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :title), JR.int32(p_x + div(l_width, 2)), JR.int32(p_y + 58))
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 22)])
            if !JR.get(this, :pause) do
                GDSettingsDialog.jm_box(p_graphics, JR.int32(p_x + JR.aget(JR.get(this, :bounds), 11)), JR.int32(p_y + JR.aget(JR.get(this, :bounds), 12)), JR.aget(JR.get(this, :bounds), 13), JR.aget(JR.get(this, :bounds), 14), JR.int32(0x953a64))
                GDSettingsDialog.jm_center(p_graphics, "X", JR.int32(JR.int32(p_x + JR.aget(JR.get(this, :bounds), 11)) + div(JR.aget(JR.get(this, :bounds), 13), 2)), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), 12)) + div(JR.aget(JR.get(this, :bounds), 14), 2)))
                if (JR.call(JR.get(this, :categories), :jm_size, []) > 1) do
                    (jloop_n90946 = fn jloop_n90946, l_i ->
                      if (l_i < JR.call(JR.get(this, :categories), :jm_size, [])) do
                        JR.lset(f, :left, JR.int32(JR.int32(p_x + JR.aget(JR.get(this, :bounds), 7)) + JR.int32(l_i * (JR.int32(JR.aget(JR.get(this, :bounds), 9) + JR.aget(JR.get(this, :bounds), 2))))))
                        GDSettingsDialog.jm_box(p_graphics, JR.lget(f, :left), JR.int32(p_y + JR.aget(JR.get(this, :bounds), 8)), JR.aget(JR.get(this, :bounds), 9), JR.aget(JR.get(this, :bounds), 10), (if (l_i == JR.get(this, :page)), do: l_accent, else: JR.int32(0x324763)))
                        GDSettingsDialog.jm_center(p_graphics, JR.call(JR.get(this, :categories), :jm_get, [l_i]), JR.int32(JR.lget(f, :left) + div(JR.aget(JR.get(this, :bounds), 9), 2)), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), 8)) + div(JR.aget(JR.get(this, :bounds), 10), 2)))
                        jloop_n90946.(jloop_n90946, JR.int32(l_i + 1))
                      end
                    end
                    jloop_n90946.(jloop_n90946, 0))
                end
                GDSettingsDialog.jm_box(p_graphics, JR.int32(p_x + JR.aget(JR.get(this, :bounds), 15)), JR.int32(p_y + JR.aget(JR.get(this, :bounds), 16)), JR.aget(JR.get(this, :bounds), 17), JR.aget(JR.get(this, :bounds), 18), JR.int32(0x804666))
                GDSettingsDialog.jm_center(p_graphics, JR.get(this, :resetLabel), JR.int32(JR.int32(p_x + JR.aget(JR.get(this, :bounds), 15)) + div(JR.aget(JR.get(this, :bounds), 17), 2)), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), 16)) + div(JR.aget(JR.get(this, :bounds), 18), 2)))
                if (((__MODULE__.jm_count(this) > 0) && !JR.call(JR.get(__MODULE__.jm_row(this, JR.get(this, :selection)), :description), :jm_isEmpty, [])) && (l_width > 700)) do
                    JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), 18)])
                    GDSettingsDialog.jm_text(p_graphics, JR.get(__MODULE__.jm_row(this, JR.get(this, :selection)), :description), JR.int32(JR.int32(JR.int32(p_x + JR.aget(JR.get(this, :bounds), 15)) + JR.aget(JR.get(this, :bounds), 17)) + 14), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), 16)) + div(JR.aget(JR.get(this, :bounds), 18), 2)), JR.int32(0xbbcde4))
                    JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 22)])
                end
            end
            JR.lset(f, :left, JR.int32(p_x + JR.aget(JR.get(this, :bounds), 3)))
            l_w = JR.aget(JR.get(this, :bounds), 5)
            l_h = JR.aget(JR.get(this, :bounds), 6)
            (jloop_n92413 = fn jloop_n92413, l_i ->
              if (l_i < min(__MODULE__.jm_count(this), JR.int32(JR.get(this, :first) + __MODULE__.jm_capacity(this)))) do
                l_top = JR.int32(p_y + __MODULE__.jm_top(this, l_i))
                l_middle = JR.int32(l_top + div(l_h, 2))
                GDSettingsDialog.jm_box(p_graphics, JR.lget(f, :left), l_top, l_w, l_h, (if (l_i == JR.get(this, :selection)), do: l_accent, else: JR.int32(0x2a415e)))
                if JR.get(this, :pause) do
                    GDSettingsDialog.jm_center(p_graphics, JR.aget(JR.get(this, :buttons), l_i), JR.int32(JR.lget(f, :left) + div(l_w, 2)), l_middle)
                else
                    l_row = __MODULE__.jm_row(this, l_i)
                    l_item = JR.get(l_row, :item)
                    GDSettingsDialog.jm_text(p_graphics, JR.get(l_row, :caption), JR.int32(JR.lget(f, :left) + 16), l_middle, JR.int32(0xffffff))
                    if (JR.get(l_item, :kind) == GDSettingsDialog.jstatic_SLIDER()) do
                        l_track = JR.int32(JR.lget(f, :left) + div(l_w, 2))
                        l_range = JR.int32(div(l_w, 2) - 100)
                        l_fill = JR.int32(JR.jround(JR.fdiv(((l_range * 1.0) * ((JR.get(l_item, :value) - JR.get(l_item, :low)))), max(0.000001, (JR.get(l_item, :high) - JR.get(l_item, :low))))))
                        GDSettingsDialog.jm_box(p_graphics, l_track, JR.int32(l_middle - 4), l_range, 8, JR.int32(0x101c2b))
                        if (l_fill > 0) do
                            GDSettingsDialog.jm_box(p_graphics, l_track, JR.int32(l_middle - 4), l_fill, 8, JR.int32(0x88d9ed))
                        end
                        JR.call(p_graphics, :jm_setColor, [JR.int32(0xffffffff)])
                        JR.call(p_graphics, :jm_fillArc, [JR.int32(JR.int32(l_track + l_fill) - 8), JR.int32(l_middle - 8), 16, 16, 0, 360])
                        GDSettingsDialog.jm_center(p_graphics, JR.call(l_item, :jm_label, []), JR.int32(JR.int32(JR.lget(f, :left) + l_w) - 51), l_middle)
                    else
                        if (JR.get(l_item, :kind) == GDSettingsDialog.jstatic_TOGGLE()) do
                        GDSettingsDialog.jm_box(p_graphics, JR.int32(JR.int32(JR.lget(f, :left) + l_w) - 108), JR.int32(l_top + 14), 90, JR.int32(l_h - 28), (if (JR.get(l_item, :value) >= 0.5), do: JR.int32(0x267958), else: JR.int32(0x536079)))
                        GDSettingsDialog.jm_center(p_graphics, JR.call(l_item, :jm_label, []), JR.int32(JR.int32(JR.lget(f, :left) + l_w) - 63), l_middle)
                    else
                        GDSettingsDialog.jm_center(p_graphics, "<  " <> JR.str(JR.call(l_item, :jm_label, [])) <> "  >", JR.int32(JR.lget(f, :left) + div(JR.int32(3 * l_w), 4)), l_middle)
                    end
                    end
                end
                jloop_n92413.(jloop_n92413, JR.int32(l_i + 1))
              end
            end
            jloop_n92413.(jloop_n92413, JR.get(this, :first)))
        after
            JR.call(p_graphics, :jm_setFont, [l_original])
            JR.call(p_graphics, :jm_setColor, [l_color])
        end
    end)
  end
end


