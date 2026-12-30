# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# CharacterSelector carousel. The selected item is distinct from the currently focused card. 
defmodule GDCharacterSelector do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_button, 6), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_find), do: String
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDCharacterSelector.jnew(JR.anew(0, nil), JR.anew(0, 0, "I"), JR.anew(0, nil))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :cards, nil)
    JR.put(this, :labels, nil)
    JR.put(this, :bounds, nil)
    JR.put(this, :animations, nil)
    JR.put(this, :focused, 0)
    JR.put(this, :selected, nil)
    JR.put(this, :lockedChoice, nil)
    JR.put(this, :selectedFrame, 0)
    JR.put(this, :lockedFrame, 0)
    JR.put(this, :inputFrame, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :cards, J.ArrayList.jnew())
        
        
        
        
        JR.rput(this, :selected, "")
        JR.rput(this, :lockedChoice, "")
        JR.put(this, :selectedFrame, -1)
        JR.put(this, :lockedFrame, -1)
        JR.put(this, :inputFrame, -1)
    nil
  end


  def jnew(p_labels, p_bounds, p_animations) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_labels, p_bounds, p_animations)
    this
  end

  def jinit(this, p_labels, p_bounds, p_animations) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :labels, p_labels)
        JR.rput(this, :bounds, p_bounds)
        JR.rput(this, :animations, p_animations)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cards), :jm_clear, [])
        JR.put(this, :focused, 0)
        JR.rput(this, :selected, "")
        JR.rput(this, :lockedChoice, "")
        JR.put(this, :selectedFrame, -1)
        JR.put(this, :lockedFrame, -1)
        JR.put(this, :inputFrame, -1)
    end)
  end


  def jm_find(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n82447 = fn jloop_n82447, l_index ->
          if (l_index < JR.call(JR.get(this, :cards), :jm_size, [])) do
            if (p_id == JR.get(JR.call(JR.get(this, :cards), :jm_get, [l_index]), :id)) do
                throw({:jreturn, l_index})
            end
            jloop_n82447.(jloop_n82447, JR.int32(l_index + 1))
          end
        end
        jloop_n82447.(jloop_n82447, 0))
        throw({:jreturn, -1})
    end)
  end


  def jm_add(this, p_state, p_card) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :animations), fn jitem -> JR.lset(f, :frames, jitem) end, fn ->
            if ((JR.alength(JR.lget(f, :frames)) > 1) && JR.call(JR.aget(JR.lget(f, :frames), 0), :jm_equals, [JR.get(p_card, :animation)])) do
                JR.rput(p_card, :images, JR.anew(JR.int32(JR.alength(JR.lget(f, :frames)) - 1), nil))
                (jloop_n82836 = fn jloop_n82836, l_i ->
                  if (l_i < JR.alength(JR.lget(f, :frames))) do
                    JR.aset(JR.get(p_card, :images), JR.int32(l_i - 1), JR.aget(JR.call(p_state, :jm_worldImage, [JR.aget(JR.lget(f, :frames), l_i)]), 0))
                    jloop_n82836.(jloop_n82836, JR.int32(l_i + 1))
                  end
                end
                jloop_n82836.(jloop_n82836, 1))
                throw(:jbreak)
            end
        end)
        l_index = __MODULE__.jm_find(this, JR.get(p_card, :id))
        if (l_index < 0) do
            JR.call(JR.get(this, :cards), :jm_add, [p_card])
        else
            JR.call(JR.get(this, :cards), :jm_set, [l_index, p_card])
        end
    end)
  end


  def jm_confirm(this, p_card, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(p_card, :locked) do
            JR.rput(this, :lockedChoice, JR.get(p_card, :id))
            JR.put(this, :lockedFrame, p_frame)
        else
            JR.rput(this, :selected, JR.get(p_card, :id))
            JR.put(this, :selectedFrame, p_frame)
        end
    end)
  end


  def jm_input(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frame = JR.call(p_state, :jm_frameIndex, [])
        if (((JR.get(this, :inputFrame) == l_frame) || JR.call(JR.get(this, :cards), :jm_isEmpty, [])) || !JR.call(p_layer, :jm_isVisible, [])) do
            throw({:jreturn, nil})
        end
        JR.put(this, :inputFrame, l_frame)
        l_hit = JR.call(p_state, :jm_titleHit, [p_layer, JR.get(this, :bounds)])
        if (((l_hit == 0) || JR.call(p_state, :jm_justPressed, ["Left"])) || JR.call(p_state, :jm_justPressed, ["a"])) do
            JR.put(this, :focused, rem((JR.int32(JR.int32(JR.get(this, :focused) + JR.call(JR.get(this, :cards), :jm_size, [])) - 1)), JR.call(JR.get(this, :cards), :jm_size, [])))
        else
            if (((l_hit == 1) || JR.call(p_state, :jm_justPressed, ["Right"])) || JR.call(p_state, :jm_justPressed, ["d"])) do
            JR.put(this, :focused, rem((JR.int32(JR.get(this, :focused) + 1)), JR.call(JR.get(this, :cards), :jm_size, [])))
        end
        end
        if ((((l_hit == 2) || JR.call(p_state, :jm_justPressed, ["Return"])) || JR.call(p_state, :jm_justPressed, ["Space"])) || JR.call(p_state, :jm_justPressed, ["NumpadReturn"])) do
            __MODULE__.jm_confirm(this, JR.call(JR.get(this, :cards), :jm_get, [JR.get(this, :focused)]), l_frame)
        end
    end)
  end


  def jm_process(this, p_data, p_layer, p_operation) when (is_binary(p_operation) or is_nil(p_operation)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frame = JR.call(JR.get(p_data, :state), :jm_frameIndex, [])
        if (("WasItemSelected" == p_operation) || ("WasLockedItemChosen" == p_operation)) do
            __MODULE__.jm_input(this, JR.get(p_data, :state), p_layer)
            throw({:jreturn, (if ("WasItemSelected" == p_operation), do: (JR.get(this, :selectedFrame) == l_frame), else: (JR.get(this, :lockedFrame) == l_frame))})
        end
        l_id = JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [1])])
        if ("AddItem" == p_operation) do
            __MODULE__.jm_add(this, JR.get(p_data, :state), Card.jnew(l_id, JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [2])]), JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [3])]), JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [4])])))
            throw({:jreturn, true})
        end
        l_index = __MODULE__.jm_find(this, l_id)
        if (l_index < 0) do
            throw({:jreturn, false})
        end
        l_card = JR.call(JR.get(this, :cards), :jm_get, [l_index])
        jswitch = p_operation
        cond do
            jswitch == "SetItemStats" ->
                (jloop_n85080 = fn jloop_n85080, l_i ->
                  if (l_i < JR.alength(JR.get(l_card, :stats))) do
                    JR.aset(JR.get(l_card, :stats), l_i, max(0, min(100, JR.int32(JR.jround(JR.call(p_data, :jm_n, [JR.int32(l_i + 2)]))))))
                    jloop_n85080.(jloop_n85080, JR.int32(l_i + 1))
                  end
                end
                jloop_n85080.(jloop_n85080, 0))
                nil
            jswitch == "LockItem" ->
                JR.put(l_card, :locked, (JR.call("yes", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [2])]) || JR.call("true", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [2])])))
                JR.put(l_card, :price, JR.int32(JR.d2i(JR.call(p_data, :jm_n, [3]))))
                nil
            jswitch == "SelectItem" ->
                JR.rput(this, :selected, l_id)
                JR.put(this, :focused, l_index)
                nil
            jswitch == "FocusItem" ->
                JR.put(this, :focused, l_index)
                nil
            jswitch == "ChooseItem" ->
                __MODULE__.jm_confirm(this, l_card, l_frame)
                nil
            jswitch == "IsItemLocked" ->
                throw({:jreturn, JR.get(l_card, :locked)})
            true ->
                throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_selected(this) do
    _ = this
    JR.get(this, :selected)
  end


  def jm_lockedChoice(this) do
    _ = this
    JR.get(this, :lockedChoice)
  end


  def jm_focused(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if JR.call(JR.get(this, :cards), :jm_isEmpty, []), do: "", else: JR.get(JR.call(JR.get(this, :cards), :jm_get, [JR.get(this, :focused)]), :id))})
    end)
  end


  def jm_button(p_g, p_bounds, p_index, p_x, p_y, p_label) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) and (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_start = JR.int32(2 + JR.int32(p_index * 4))
        l_left = JR.int32(p_x + JR.aget(p_bounds, l_start))
        l_top = JR.int32(p_y + JR.aget(p_bounds, JR.int32(l_start + 1)))
        l_width = JR.aget(p_bounds, JR.int32(l_start + 2))
        l_height = JR.aget(p_bounds, JR.int32(l_start + 3))
        GDSettingsDialog.jm_box(p_g, l_left, l_top, l_width, l_height, JR.int32(0x3967a0))
        GDSettingsDialog.jm_center(p_g, p_label, JR.int32(l_left + div(l_width, 2)), JR.int32(l_top + div(l_height, 2)))
    end)
  end


  def jm_paint(this, p_g, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(JR.get(this, :cards), :jm_isEmpty, []) do
            throw({:jreturn, nil})
        end
        l_original = JR.call(p_g, :jm_getFont, [])
        l_color = JR.call(p_g, :jm_getColor, [])
        try do
            l_center = JR.int32(p_x + div(JR.aget(JR.get(this, :bounds), 0), 2))
            GDSettingsDialog.jm_box(p_g, p_x, p_y, JR.aget(JR.get(this, :bounds), 0), JR.aget(JR.get(this, :bounds), 1), JR.int32(0x14263e))
            JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 32)])
            GDSettingsDialog.jm_center(p_g, JR.aget(JR.get(this, :labels), 0), l_center, JR.int32(p_y + 66))
            JR.lset(f, :delta, -1)
            JR.jfor(fn -> (JR.lget(f, :delta) <= 1) end, fn -> JR.lpostinc(f, :delta, 1, :int32) end, fn ->
                if (JR.jabs(JR.lget(f, :delta)) >= JR.call(JR.get(this, :cards), :jm_size, [])) do
                    throw(:jcontinue)
                end
                l_card = JR.call(JR.get(this, :cards), :jm_get, [Integer.mod(JR.int32(JR.get(this, :focused) + JR.lget(f, :delta)), JR.call(JR.get(this, :cards), :jm_size, []))])
                l_mid = JR.int32(l_center + JR.int32(JR.lget(f, :delta) * 258))
                l_top = JR.add(JR.int32(p_y + 128), (28 * JR.jabs(JR.lget(f, :delta))))
                l_width = (if (JR.lget(f, :delta) == 0), do: 268, else: 190)
                l_height = (if (JR.lget(f, :delta) == 0), do: 362, else: 304)
                GDSettingsDialog.jm_box(p_g, JR.int32(JR.int32(l_mid - div(l_width, 2)) - 3), JR.int32(l_top - 3), JR.int32(l_width + 6), JR.int32(l_height + 6), (if (JR.lget(f, :delta) == 0), do: JR.int32(0xe9c064), else: JR.int32(0x344869)))
                GDSettingsDialog.jm_box(p_g, JR.int32(l_mid - div(l_width, 2)), l_top, l_width, l_height, JR.int32(0x223957))
                if (JR.alength(JR.get(l_card, :images)) > 0) do
                    l_image = JR.aget(JR.get(l_card, :images), JR.int32((rem((div(:os.system_time(:millisecond), 120)), JR.alength(JR.get(l_card, :images))))))
                    l_size = (if (JR.lget(f, :delta) == 0), do: 128, else: 92)
                    l_imageWidth = JR.call(JR.call(l_image, :jm_getSource, []), :jm_getWidth, [])
                    l_imageHeight = JR.call(JR.call(l_image, :jm_getSource, []), :jm_getHeight, [])
                    l_largest = max(1, max(l_imageWidth, l_imageHeight))
                    l_w = JR.idiv(JR.int32(l_imageWidth * l_size), l_largest)
                    l_h = JR.idiv(JR.int32(l_imageHeight * l_size), l_largest)
                    JR.call(l_image, :jm_draw, [p_g, JR.int32(l_mid - div(l_w, 2)), JR.int32(JR.int32(l_top + 20) + div((JR.int32(l_size - l_h)), 2)), 0, l_w, l_h])
                end
                JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 21)])
                GDSettingsDialog.jm_center(p_g, JR.get(l_card, :name), l_mid, JR.int32(JR.int32(l_top + l_height) - 176))
                JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), 15)])
                GDSettingsDialog.jm_center(p_g, JR.get(l_card, :description), l_mid, JR.int32(JR.int32(l_top + l_height) - 148))
                (jloop_n88895 = fn jloop_n88895, l_i ->
                  if (l_i < JR.alength(JR.get(l_card, :stats))) do
                    l_row = JR.int32(JR.int32(JR.int32(l_top + l_height) - 112) + JR.int32(27 * l_i))
                    l_start = JR.int32(JR.int32(l_mid - div(l_width, 2)) + 82)
                    GDSettingsDialog.jm_center(p_g, JR.aget(JR.get(this, :labels), JR.int32(l_i + 1)), JR.int32(JR.int32(l_mid - div(l_width, 2)) + 44), l_row)
                    GDSettingsDialog.jm_box(p_g, l_start, JR.int32(l_row - 5), JR.int32(l_width - 100), 10, JR.int32(0x14263e))
                    GDSettingsDialog.jm_box(p_g, l_start, JR.int32(l_row - 5), JR.divide(((JR.int32(l_width - 100)) * JR.aget(JR.get(l_card, :stats), l_i)), 100), 10, JR.int32(0x50d6bc))
                    jloop_n88895.(jloop_n88895, JR.int32(l_i + 1))
                  end
                end
                jloop_n88895.(jloop_n88895, 0))
                if (JR.get(l_card, :locked) || (JR.get(this, :selected) == JR.get(l_card, :id))) do
                    GDSettingsDialog.jm_center(p_g, (if JR.get(l_card, :locked), do: JR.str(JR.aget(JR.get(this, :labels), 6)) <> " " <> JR.str(JR.get(l_card, :price)), else: JR.aget(JR.get(this, :labels), 5)), l_mid, JR.int32(JR.int32(l_top + l_height) - 24))
                end
            end)
            JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 23)])
            GDCharacterSelector.jm_button(p_g, JR.get(this, :bounds), 0, p_x, p_y, "<")
            GDCharacterSelector.jm_button(p_g, JR.get(this, :bounds), 1, p_x, p_y, ">")
            GDCharacterSelector.jm_button(p_g, JR.get(this, :bounds), 2, p_x, p_y, (if JR.get(JR.call(JR.get(this, :cards), :jm_get, [JR.get(this, :focused)]), :locked), do: JR.aget(JR.get(this, :labels), 6), else: JR.aget(JR.get(this, :labels), 4)))
        after
            JR.call(p_g, :jm_setFont, [l_original])
            JR.call(p_g, :jm_setColor, [l_color])
        end
    end)
  end
end


