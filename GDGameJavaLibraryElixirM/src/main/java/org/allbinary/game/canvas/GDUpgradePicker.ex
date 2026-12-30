# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
defmodule GDUpgradePicker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_description, 5), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_open), do: GDInstructionState
  def jparam_type(:jm_close), do: GDInstructionState
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDUpgradePicker.jnew("", "", "", 0, 0, false, false, false)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :cards, nil)
    JR.put(this, :originalTitle, nil)
    JR.put(this, :originalSubtitle, nil)
    JR.put(this, :originalRerollText, nil)
    JR.put(this, :originalCount, 0)
    JR.put(this, :spacing, 0)
    JR.put(this, :pause, false)
    JR.put(this, :darken, false)
    JR.put(this, :escape, false)
    JR.put(this, :lastFrame, 0)
    JR.put(this, :pickedFrame, 0)
    JR.put(this, :rerollFrame, 0)
    JR.put(this, :picked, nil)
    JR.put(this, :focused, 0)
    JR.put(this, :bounds, nil)
    JR.put(this, :opened, false)
    JR.put(this, :previousScale, 0.0)
    JR.put(this, :title, nil)
    JR.put(this, :subtitle, nil)
    JR.put(this, :rerollText, nil)
    JR.put(this, :rerolls, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :cards, J.ArrayList.jnew())
        
        
        
        
        
        
        
        
        JR.put(this, :lastFrame, -1)
        JR.put(this, :pickedFrame, -1)
        JR.put(this, :rerollFrame, -1)
        JR.rput(this, :picked, "")
        
        JR.rput(this, :bounds, JR.anew(0, 0, "I"))
        
        JR.put(this, :previousScale, 1.0)
        
        
        
        
    nil
  end


  def jnew(p_title, p_subtitle, p_rerollText, p_rerolls, p_spacing, p_pause, p_darken, p_escape) when (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_subtitle) or is_nil(p_subtitle)) and (is_binary(p_rerollText) or is_nil(p_rerollText)) and is_integer(p_rerolls) and is_integer(p_spacing) and is_boolean(p_pause) and is_boolean(p_darken) and is_boolean(p_escape) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_subtitle, p_rerollText, p_rerolls, p_spacing, p_pause, p_darken, p_escape)
    this
  end

  def jinit(this, p_title, p_subtitle, p_rerollText, p_rerolls, p_spacing, p_pause, p_darken, p_escape) when (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_subtitle) or is_nil(p_subtitle)) and (is_binary(p_rerollText) or is_nil(p_rerollText)) and is_integer(p_rerolls) and is_integer(p_spacing) and is_boolean(p_pause) and is_boolean(p_darken) and is_boolean(p_escape) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :originalTitle, p_title)
        JR.rput(this, :originalSubtitle, p_subtitle)
        JR.rput(this, :originalRerollText, p_rerollText)
        JR.put(this, :originalCount, max(0, p_rerolls))
        JR.put(this, :spacing, max(0, p_spacing))
        JR.put(this, :pause, p_pause)
        JR.put(this, :darken, p_darken)
        JR.put(this, :escape, p_escape)
        __MODULE__.jm_reset(this)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_clear(this)
        JR.rput(this, :title, JR.get(this, :originalTitle))
        JR.rput(this, :subtitle, JR.get(this, :originalSubtitle))
        JR.rput(this, :rerollText, JR.get(this, :originalRerollText))
        JR.put(this, :rerolls, JR.get(this, :originalCount))
        JR.put(this, :opened, false)
        JR.put(this, :lastFrame, -1)
        JR.put(this, :pickedFrame, -1)
        JR.put(this, :rerollFrame, -1)
        JR.rput(this, :picked, "")
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cards), :jm_clear, [])
        JR.put(this, :focused, 0)
        JR.rput(this, :bounds, JR.anew(0, 0, "I"))
    end)
  end


  def jm_add(this, p_id, p_title, p_description, p_icon, p_rarity, p_badge, p_stat) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_rarity) or is_nil(p_rarity)) and (is_binary(p_badge) or is_nil(p_badge)) and (is_binary(p_stat) or is_nil(p_stat)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cards), :jm_add, [Card.jnew(p_id, p_title, p_description, p_icon, p_rarity, p_badge, p_stat)])
    end)
  end


  def jm_count(this) do
    _ = this
    JR.call(JR.get(this, :cards), :jm_size, [])
  end


  def jm_isOpen(this) do
    _ = this
    JR.get(this, :opened)
  end


  def jm_rerolled(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :rerollFrame) == p_frame)
  end


  def jm_wasPicked(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :pickedFrame) == p_frame)
  end


  def jm_picked(this, p_frame, p_id) when is_integer(p_frame) and (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    (__MODULE__.jm_wasPicked(this, p_frame) && (JR.get(this, :picked) == p_id))
  end


  def jm_open(this, p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :opened) && JR.get(this, :pause)) do
            JR.put(this, :previousScale, JR.get(p_state, :timeScale))
            JR.put(p_state, :timeScale, 0.0)
        end
        JR.put(this, :opened, true)
        JR.put(this, :lastFrame, JR.call(p_state, :jm_frameIndex, []))
        JR.put(this, :focused, 0)
    end)
  end


  def jm_close(this, p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :opened) && JR.get(this, :pause)) do
            JR.put(p_state, :timeScale, JR.get(this, :previousScale))
        end
        JR.put(this, :opened, false)
    end)
  end


  def jm_layout(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_count = JR.call(JR.get(this, :cards), :jm_size, [])
        l_length = JR.int32(2 + JR.int32(4 * (JR.int32(l_count + 1))))
        if (((JR.alength(JR.get(this, :bounds)) == l_length) && (JR.aget(JR.get(this, :bounds), 0) == p_width)) && (JR.aget(JR.get(this, :bounds), 1) == p_height)) do
            throw({:jreturn, nil})
        end
        JR.rput(this, :bounds, JR.anew(l_length, 0, "I"))
        JR.aset(JR.get(this, :bounds), 0, p_width)
        JR.aset(JR.get(this, :bounds), 1, p_height)
        l_gap = min(JR.get(this, :spacing), JR.idiv(p_width, (JR.int32(3 * (JR.int32(l_count + 1))))))
        l_cardWidth = JR.divide((JR.int32(p_width - JR.int32((JR.int32(l_count + 1)) * l_gap))), max(1, l_count))
        (jloop_n81462 = fn jloop_n81462, l_i ->
          if (l_i < l_count) do
            l_start = JR.int32(2 + JR.int32(4 * l_i))
            JR.aset(JR.get(this, :bounds), l_start, JR.int32(l_gap + JR.int32(l_i * (JR.int32(l_cardWidth + l_gap)))))
            JR.aset(JR.get(this, :bounds), JR.int32(l_start + 1), div(p_height, 5))
            JR.aset(JR.get(this, :bounds), JR.int32(l_start + 2), l_cardWidth)
            JR.aset(JR.get(this, :bounds), JR.int32(l_start + 3), div(JR.int32(p_height * 3), 5))
            jloop_n81462.(jloop_n81462, JR.int32(l_i + 1))
          end
        end
        jloop_n81462.(jloop_n81462, 0))
        JR.aset(JR.get(this, :bounds), JR.int32(l_length - 4), div(p_width, 3))
        JR.aset(JR.get(this, :bounds), JR.int32(l_length - 3), div(JR.int32(p_height * 5), 6))
        JR.aset(JR.get(this, :bounds), JR.int32(l_length - 2), div(p_width, 3))
        JR.aset(JR.get(this, :bounds), JR.int32(l_length - 1), div(p_height, 8))
    end)
  end


  def jm_input(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_frame = JR.call(p_state, :jm_frameIndex, [])
        if (((!JR.get(this, :opened) || (JR.get(this, :lastFrame) == l_frame)) || JR.call(JR.get(this, :cards), :jm_isEmpty, [])) || !JR.call(p_layer, :jm_isVisible, [])) do
            throw({:jreturn, nil})
        end
        JR.put(this, :lastFrame, l_frame)
        __MODULE__.jm_layout(this, JR.get(JR.get(p_layer, :gdObject), :width), JR.get(JR.get(p_layer, :gdObject), :height))
        l_hit = JR.call(p_state, :jm_titleHit, [p_layer, JR.get(this, :bounds)])
        l_count = JR.call(JR.get(this, :cards), :jm_size, [])
        if (JR.get(this, :escape) && JR.call(p_state, :jm_justPressed, ["Escape"])) do
            __MODULE__.jm_close(this, p_state)
            throw({:jreturn, nil})
        end
        JR.lset(f, :selection, l_hit)
        if (JR.lget(f, :selection) < 0) do
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < min(4, l_count)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                if JR.call(p_state, :jm_justPressed, ["Num" <> JR.str((JR.int32(JR.lget(f, :i) + 1)))]) do
                    JR.lset(f, :selection, JR.lget(f, :i))
                    throw(:jbreak)
                end
            end)
        end
        if ((JR.get(this, :rerolls) > 0) && (((l_hit == l_count) || (((JR.lget(f, :selection) < 0) && JR.call(p_state, :jm_justPressed, ["r"])))))) do
            JR.postinc(this, :rerolls, -1, :int32)
            JR.put(this, :rerollFrame, l_frame)
            throw({:jreturn, nil})
        end
        if (JR.lget(f, :selection) < 0) do
            if (JR.call(p_state, :jm_justPressed, ["Right"]) || JR.call(p_state, :jm_justPressed, ["d"])) do
                JR.put(this, :focused, rem((JR.int32(JR.get(this, :focused) + 1)), l_count))
            else
                if (JR.call(p_state, :jm_justPressed, ["Left"]) || JR.call(p_state, :jm_justPressed, ["a"])) do
                JR.put(this, :focused, rem((JR.int32(JR.int32(JR.get(this, :focused) + l_count) - 1)), l_count))
            end
            end
            if (JR.call(p_state, :jm_justPressed, ["Space"]) || JR.call(p_state, :jm_justPressed, ["Return"])) do
                JR.lset(f, :selection, JR.get(this, :focused))
            end
        end
        if ((JR.lget(f, :selection) >= 0) && (JR.lget(f, :selection) < l_count)) do
            JR.rput(this, :picked, JR.get(JR.call(JR.get(this, :cards), :jm_get, [JR.lget(f, :selection)]), :id))
            JR.put(this, :pickedFrame, l_frame)
            __MODULE__.jm_close(this, p_state)
        end
    end)
  end


  def jm_description(p_graphics, p_text, p_center, p_y, p_width) when (is_binary(p_text) or is_nil(p_text)) and is_integer(p_center) and is_integer(p_y) and is_integer(p_width) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.lset(f, :start, 0)
        (jloop_n83695 = fn jloop_n83695, l_row ->
          if ((l_row < 3) && (JR.lget(f, :start) < JR.string_length(p_text))) do
            JR.lset(f, :end, JR.string_length(p_text))
            JR.jwhile(fn -> ((JR.lget(f, :end) > JR.int32(JR.lget(f, :start) + 1)) && (JR.call(l_font, :jm_stringWidth, [JR.substring(p_text, JR.lget(f, :start), JR.lget(f, :end))]) > p_width)) end, fn ->
                JR.lpostinc(f, :end, -1, :int32)
            end)
            if (JR.lget(f, :end) < JR.string_length(p_text)) do
                l_space = JR.call(p_text, :jm_lastIndexOf, [?\s, JR.lget(f, :end)])
                if (l_space > JR.lget(f, :start)) do
                    JR.lset(f, :end, l_space)
                end
            end
            GDSettingsDialog.jm_center(p_graphics, JR.substring(p_text, JR.lget(f, :start), JR.lget(f, :end)), p_center, JR.add(p_y, (l_row * JR.call(l_font, :jm_getHeight, []))))
            JR.lset(f, :start, JR.lget(f, :end))
            JR.jwhile(fn -> ((JR.lget(f, :start) < JR.string_length(p_text)) && (JR.char_at(p_text, JR.lget(f, :start)) == ?\s)) end, fn ->
                JR.lpostinc(f, :start, 1, :int32)
            end)
            jloop_n83695.(jloop_n83695, JR.int32(l_row + 1))
          end
        end
        jloop_n83695.(jloop_n83695, 0))
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((!JR.get(this, :opened) || (p_width <= 0)) || (p_height <= 0)) do
            throw({:jreturn, nil})
        end
        __MODULE__.jm_layout(this, p_width, p_height)
        l_font = JR.call(p_graphics, :jm_getFont, [])
        l_color = JR.call(p_graphics, :jm_getColor, [])
        try do
            if JR.get(this, :darken) do
                GDSettingsDialog.jm_box(p_graphics, p_x, p_y, p_width, p_height, JR.int32(0x141a30))
            end
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), max(12, div(p_height, 16)))])
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :title), JR.int32(p_x + div(p_width, 2)), JR.int32(p_y + div(p_height, 15)))
            l_regular = MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), max(10, div(p_height, 30)))
            JR.call(p_graphics, :jm_setFont, [l_regular])
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :subtitle), JR.int32(p_x + div(p_width, 2)), JR.int32(p_y + div(p_height, 7)))
            (jloop_n85357 = fn jloop_n85357, l_i ->
              if (l_i < JR.call(JR.get(this, :cards), :jm_size, [])) do
                l_card = JR.call(JR.get(this, :cards), :jm_get, [l_i])
                l_offset = JR.int32(2 + JR.int32(4 * l_i))
                l_left = JR.int32(p_x + JR.aget(JR.get(this, :bounds), l_offset))
                l_top = JR.int32(p_y + JR.aget(JR.get(this, :bounds), JR.int32(l_offset + 1)))
                l_w = JR.aget(JR.get(this, :bounds), JR.int32(l_offset + 2))
                l_h = JR.aget(JR.get(this, :bounds), JR.int32(l_offset + 3))
                l_center = JR.int32(l_left + div(l_w, 2))
                GDSettingsDialog.jm_box(p_graphics, l_left, l_top, l_w, l_h, (if (l_i == JR.get(this, :focused)), do: JR.int32(0xffffff), else: JR.call(l_card, :jm_color, [])))
                GDSettingsDialog.jm_box(p_graphics, JR.int32(l_left + 4), JR.int32(l_top + 4), JR.int32(l_w - 8), JR.int32(l_h - 8), (if (l_i == JR.get(this, :focused)), do: JR.int32(0x394575), else: JR.int32(0x283253)))
                GDSettingsDialog.jm_text(p_graphics, JR.str((JR.int32(l_i + 1))) <> "  " <> JR.str(JR.get(l_card, :rarity)), JR.int32(l_left + 14), JR.int32(l_top + div(l_h, 10)), JR.call(l_card, :jm_color, []))
                GDSettingsDialog.jm_center(p_graphics, JR.get(l_card, :badge), l_center, JR.int32(l_top + div(l_h, 4)))
                JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), max(11, min(div(l_w, 10), div(l_h, 13))))])
                GDSettingsDialog.jm_center(p_graphics, JR.get(l_card, :title), l_center, JR.int32(l_top + div(JR.int32(l_h * 2), 5)))
                JR.call(p_graphics, :jm_setFont, [l_regular])
                GDUpgradePicker.jm_description(p_graphics, JR.get(l_card, :description), l_center, JR.int32(l_top + div(JR.int32(l_h * 11), 20)), JR.int32(l_w - 26))
                GDSettingsDialog.jm_center(p_graphics, JR.get(l_card, :stat), l_center, JR.int32(l_top + div(JR.int32(l_h * 7), 8)))
                jloop_n85357.(jloop_n85357, JR.int32(l_i + 1))
              end
            end
            jloop_n85357.(jloop_n85357, 0))
            l_button = JR.int32(JR.alength(JR.get(this, :bounds)) - 4)
            GDSettingsDialog.jm_box(p_graphics, JR.int32(p_x + JR.aget(JR.get(this, :bounds), l_button)), JR.int32(p_y + JR.aget(JR.get(this, :bounds), JR.int32(l_button + 1))), JR.aget(JR.get(this, :bounds), JR.int32(l_button + 2)), JR.aget(JR.get(this, :bounds), JR.int32(l_button + 3)), (if (JR.get(this, :rerolls) > 0), do: JR.int32(0x395d90), else: JR.int32(0x3e4353)))
            GDSettingsDialog.jm_center(p_graphics, JR.str(JR.get(this, :rerollText)) <> " (" <> JR.str(JR.get(this, :rerolls)) <> ")", JR.int32(p_x + div(p_width, 2)), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), JR.int32(l_button + 1))) + div(JR.aget(JR.get(this, :bounds), JR.int32(l_button + 3)), 2)))
        after
            JR.call(p_graphics, :jm_setFont, [l_font])
            JR.call(p_graphics, :jm_setColor, [l_color])
        end
    end)
  end
end


