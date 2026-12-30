# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Local weapon HUD. The firing behavior remains the source of ammunition counts. 
defmodule GDWeaponHud do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_ammo, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)
def jstatic_PANEL(), do: JR.int32(0x142231)
  def jstatic_set_PANEL(value), do: JR.static_put(__MODULE__, :PANEL, value)
def jstatic_TEXT(), do: JR.int32(0xf3f6ff)
  def jstatic_set_TEXT(value), do: JR.static_put(__MODULE__, :TEXT, value)
def jstatic_ACTIVE(), do: JR.int32(0x52dcff)
  def jstatic_set_ACTIVE(value), do: JR.static_put(__MODULE__, :ACTIVE, value)
def jstatic_LOW(), do: JR.int32(0xff9455)
  def jstatic_set_LOW(value), do: JR.static_put(__MODULE__, :LOW, value)
def jstatic_DISABLED(), do: JR.int32(0x405063)
  def jstatic_set_DISABLED(value), do: JR.static_put(__MODULE__, :DISABLED, value)
def jstatic_FLASH_MILLIS(), do: 120
  def jstatic_set_FLASH_MILLIS(value), do: JR.static_put(__MODULE__, :FLASH_MILLIS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDWeaponHud.jnew(0, 0, false)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :slots, nil)
    JR.put(this, :hotkeys, false)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :bounds, nil)
    JR.put(this, :selected, 0)
    JR.put(this, :changedFrame, 0)
    JR.put(this, :lastInput, 0)
    JR.put(this, :flashUntil, 0)
    JR.put(this, :flashColor, 0)
    JR.put(this, :remaining, 0.0)
    JR.put(this, :duration, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :slots, J.ArrayList.jnew())
        
        
        
        JR.rput(this, :bounds, JR.anew(2, 0, "I"))
        
        JR.put(this, :changedFrame, -1)
        JR.put(this, :lastInput, -1)
        
        
        
        
    nil
  end


  def jnew(p_width, p_height, p_hotkeys) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_hotkeys) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_hotkeys)
    this
  end

  def jinit(this, p_width, p_height, p_hotkeys) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_hotkeys) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :hotkeys, p_hotkeys)
    end)
  end


  def jm_setSlot(this, p_index, p_name, p_magazine, p_capacity, p_reserve, p_locked) when is_integer(p_index) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_magazine) and is_integer(p_capacity) and is_integer(p_reserve) and is_boolean(p_locked) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_index < 1) || (p_index > 64)) do
            throw({:jreturn, nil})
        end
        JR.jwhile(fn -> (JR.call(JR.get(this, :slots), :jm_size, []) < p_index) end, fn ->
            JR.call(JR.get(this, :slots), :jm_add, [Slot.jnew()])
        end)
        l_slot = JR.call(JR.get(this, :slots), :jm_get, [JR.int32(p_index - 1)])
        JR.rput(l_slot, :name, p_name)
        JR.put(l_slot, :locked, p_locked)
        GDWeaponHud.jm_ammo(l_slot, p_magazine, p_capacity, p_reserve)
        if ((JR.get(this, :selected) == 0) && !p_locked) do
            JR.put(this, :selected, p_index)
        end
        JR.rput(this, :bounds, JR.anew(JR.int32(2 + JR.int32(JR.call(JR.get(this, :slots), :jm_size, []) * 4)), 0, "I"))
        l_step = JR.idiv(JR.get(this, :width), JR.call(JR.get(this, :slots), :jm_size, []))
        (jloop_n79561 = fn jloop_n79561, l_i ->
          if (l_i < JR.call(JR.get(this, :slots), :jm_size, [])) do
            l_at = JR.int32(2 + JR.int32(4 * l_i))
            JR.aset(JR.get(this, :bounds), l_at, JR.int32(l_step * l_i))
            JR.aset(JR.get(this, :bounds), JR.int32(l_at + 1), div(JR.int32(JR.get(this, :height) * 2), 3))
            JR.aset(JR.get(this, :bounds), JR.int32(l_at + 2), JR.int32(l_step - 2))
            JR.aset(JR.get(this, :bounds), JR.int32(l_at + 3), div(JR.get(this, :height), 3))
            jloop_n79561.(jloop_n79561, JR.int32(l_i + 1))
          end
        end
        jloop_n79561.(jloop_n79561, 0))
    end)
  end


  def jm_ammo(p_slot, p_magazine, p_capacity, p_reserve) when is_integer(p_magazine) and is_integer(p_capacity) and is_integer(p_reserve) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.put(p_slot, :capacity, max(1, p_capacity))
        JR.put(p_slot, :magazine, min(JR.get(p_slot, :capacity), p_magazine))
        JR.put(p_slot, :reserve, p_reserve)
    end)
  end

  def jm_ammo(this, p_magazine, p_capacity, p_reserve) when is_integer(p_magazine) and is_integer(p_capacity) and is_integer(p_reserve) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :selected) > 0) do
            GDWeaponHud.jm_ammo(JR.call(JR.get(this, :slots), :jm_get, [JR.int32(JR.get(this, :selected) - 1)]), p_magazine, p_capacity, p_reserve)
        end
    end)
  end


  def jm_select(this, p_index, p_frame) when is_integer(p_index) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_index < 1) || (p_index > JR.call(JR.get(this, :slots), :jm_size, []))) || (JR.get(this, :selected) == p_index)) || JR.get(JR.call(JR.get(this, :slots), :jm_get, [JR.int32(p_index - 1)]), :locked)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :selected, p_index)
        JR.put(this, :changedFrame, p_frame)
    end)
  end


  def jm_selected(this) do
    _ = this
    JR.get(this, :selected)
  end


  def jm_changed(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frame = JR.call(p_state, :jm_frameIndex, [])
        if ((JR.get(this, :lastInput) != l_frame) && JR.call(p_state, :jm_layerVisible, [JR.get(JR.get(p_layer, :gdObject), :gdLayerName)])) do
            JR.put(this, :lastInput, l_frame)
            l_hit = JR.call(p_state, :jm_titleHit, [p_layer, JR.get(this, :bounds)])
            if (l_hit >= 0) do
                __MODULE__.jm_select(this, JR.int32(l_hit + 1), l_frame)
            else
                if JR.get(this, :hotkeys) do
                if (JR.call(p_state, :jm_justPressed, ["q"]) && !JR.call(JR.get(this, :slots), :jm_isEmpty, [])) do
                    __MODULE__.jm_select(this, JR.int32(rem(JR.get(this, :selected), JR.call(JR.get(this, :slots), :jm_size, [])) + 1), l_frame)
                end
                (jloop_n81056 = fn jloop_n81056, l_i ->
                  if (l_i <= JR.call(JR.get(this, :slots), :jm_size, [])) do
                    if JR.call(p_state, :jm_justPressed, ["Num" <> JR.str(l_i)]) do
                        __MODULE__.jm_select(this, l_i, l_frame)
                    end
                    jloop_n81056.(jloop_n81056, JR.int32(l_i + 1))
                  end
                end
                jloop_n81056.(jloop_n81056, 1))
            end
            end
        end
        throw({:jreturn, (JR.get(this, :changedFrame) == l_frame)})
    end)
  end



  def jm_reload(this, p_remaining, p_duration) when is_number(p_remaining) and is_number(p_duration) do
    p_remaining = p_remaining * 1.0
    p_duration = p_duration * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :remaining, max(0, p_remaining))
        JR.put(this, :duration, max(0, p_duration))
    end)
  end


  def jm_flash(this, p_now, p_empty) when is_integer(p_now) and is_boolean(p_empty) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :flashUntil, JR.int64(p_now + GDWeaponHud.jstatic_FLASH_MILLIS()))
        JR.put(this, :flashColor, (if p_empty, do: GDWeaponHud.jstatic_LOW(), else: GDWeaponHud.jstatic_TEXT()))
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y, p_now) when is_integer(p_x) and is_integer(p_y) and is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :selected) == 0) do
            throw({:jreturn, nil})
        end
        l_slot = JR.call(JR.get(this, :slots), :jm_get, [JR.int32(JR.get(this, :selected) - 1)])
        l_color = JR.call(p_graphics, :jm_getColor, [])
        l_accent = (if (p_now < JR.get(this, :flashUntil)), do: JR.get(this, :flashColor), else: (if ((JR.get(l_slot, :magazine) >= 0) && (JR.int32(JR.get(l_slot, :magazine) * 4) <= JR.get(l_slot, :capacity))), do: GDWeaponHud.jstatic_LOW(), else: GDWeaponHud.jstatic_ACTIVE()))
        GDSettingsDialog.jm_box(p_graphics, p_x, p_y, JR.get(this, :width), JR.get(this, :height), GDWeaponHud.jstatic_PANEL())
        l_label = (if (JR.get(l_slot, :magazine) < 0), do: "Unlimited", else: JR.str(JR.get(l_slot, :magazine)) <> " / " <> JR.str(((if (JR.get(l_slot, :reserve) < 0), do: "Unlimited", else: JR.get(l_slot, :reserve)))))
        GDSettingsDialog.jm_text(p_graphics, JR.get(l_slot, :name), JR.int32(p_x + 8), JR.int32(p_y + div(JR.get(this, :height), 6)), GDWeaponHud.jstatic_TEXT())
        GDSettingsDialog.jm_text(p_graphics, l_label, JR.int32(p_x + 8), JR.int32(p_y + div(JR.int32(JR.get(this, :height) * 2), 5)), l_accent)
        l_fill = (if ((JR.get(this, :remaining) > 0.0) && (JR.get(this, :duration) > 0.0)), do: max(0, (1.0 - JR.fdiv(JR.get(this, :remaining), JR.get(this, :duration)))), else: (if (JR.get(l_slot, :magazine) < 0), do: (1 * 1.0), else: JR.fdiv((JR.get(l_slot, :magazine) * 1.0), (JR.get(l_slot, :capacity) * 1.0))))
        JR.call(p_graphics, :jm_setColor, [Bitwise.bor(JR.int32(0xff000000), l_accent)])
        JR.call(p_graphics, :jm_fillRect, [JR.int32(p_x + 8), JR.int32(p_y + div(JR.int32(JR.get(this, :height) * 11), 20)), JR.int32(JR.d2i(((((JR.int32(JR.get(this, :width) - 16)) * 1.0) * l_fill)))), 4])
        (jloop_n83097 = fn jloop_n83097, l_i ->
          if (l_i < JR.call(JR.get(this, :slots), :jm_size, [])) do
            l_at = JR.int32(2 + JR.int32(4 * l_i))
            l_left = JR.int32(p_x + JR.aget(JR.get(this, :bounds), l_at))
            l_top = JR.int32(p_y + JR.aget(JR.get(this, :bounds), JR.int32(l_at + 1)))
            l_w = JR.aget(JR.get(this, :bounds), JR.int32(l_at + 2))
            l_h = JR.aget(JR.get(this, :bounds), JR.int32(l_at + 3))
            GDSettingsDialog.jm_box(p_graphics, l_left, l_top, l_w, l_h, (if (JR.get(this, :selected) == JR.int32(l_i + 1)), do: l_accent, else: GDWeaponHud.jstatic_DISABLED()))
            GDSettingsDialog.jm_text(p_graphics, (if JR.get(JR.call(JR.get(this, :slots), :jm_get, [l_i]), :locked), do: "-", else: JR.str(JR.int32(l_i + 1))), JR.int32(JR.int32(l_left + div(l_w, 2)) - 4), JR.int32(l_top + div(l_h, 2)), (if (JR.get(this, :selected) == JR.int32(l_i + 1)), do: GDWeaponHud.jstatic_PANEL(), else: GDWeaponHud.jstatic_TEXT()))
            jloop_n83097.(jloop_n83097, JR.int32(l_i + 1))
          end
        end
        jloop_n83097.(jloop_n83097, 0))
        JR.call(p_graphics, :jm_setColor, [l_color])
    end)
  end
end


