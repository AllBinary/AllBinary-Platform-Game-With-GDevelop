# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDQuestUI

defmodule Panel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(Panel.jnew(GDQuestUI.jnew(), "", "", "", 0, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :ui, nil)
    JR.put(this, :type, nil)
    JR.put(this, :title, nil)
    JR.put(this, :inventory, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :tasks, nil)
    JR.put(this, :opened, false)
    JR.put(this, :interactive, false)
    JR.put(this, :closed, 0)
    JR.put(this, :used, 0)
    JR.put(this, :claimed, 0)
    JR.put(this, :sampled, 0)
    JR.put(this, :banner, nil)
    JR.put(this, :until, 0)
    JR.put(this, :previousScale, 0.0)
    JR.put(this, :markerX, 0)
    JR.put(this, :markerY, 0)
    JR.put(this, :pointing, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        JR.rput(this, :tasks, LinkedHashMap.jnew())
        
        JR.put(this, :interactive, true)
        JR.put(this, :closed, -1)
        JR.put(this, :used, -1)
        JR.put(this, :claimed, -1)
        JR.put(this, :sampled, -1)
        JR.rput(this, :banner, "")
        
        JR.put(this, :previousScale, 1.0)
        
        
        
    nil
  end


  def jnew(p_ui, p_type, p_title, p_inventory, p_width, p_height) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_inventory) or is_nil(p_inventory)) and is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ui, p_type, p_title, p_inventory, p_width, p_height)
    this
  end

  def jinit(this, p_ui, p_type, p_title, p_inventory, p_width, p_height) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_inventory) or is_nil(p_inventory)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :ui, p_ui)
        JR.rput(this, :type, p_type)
        JR.rput(this, :title, p_title)
        JR.rput(this, :inventory, p_inventory)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
    end)
  end


  def jm_show(this, p_state, p_open) when is_boolean(p_open) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :opened) == p_open) do
            throw({:jreturn, nil})
        end
        if ("PauseDialog" == JR.get(this, :type)) do
            if p_open do
                JR.put(this, :previousScale, JR.get(p_state, :timeScale))
            end
            JR.put(p_state, :timeScale, (if p_open, do: (0 * 1.0), else: JR.get(this, :previousScale)))
        end
        JR.put(this, :opened, p_open)
        if !p_open do
            JR.put(this, :closed, JR.call(p_state, :jm_frameIndex, []))
        end
    end)
  end


  def jm_input(this, p_data, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_state = JR.get(p_data, :state)
        l_frame = JR.call(l_state, :jm_frameIndex, [])
        if (l_frame == JR.get(this, :sampled)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :sampled, l_frame)
        if ((JR.get(this, :opened) && JR.call(l_state, :jm_justPressed, ["Escape"])) && !("PauseDialog" == JR.get(this, :type))) do
            __MODULE__.jm_show(this, l_state, false)
        end
        if (!JR.get(this, :opened) && !("InventoryBar" == JR.get(this, :type))) do
            throw({:jreturn, nil})
        end
        if ("MissionsDialog" == JR.get(this, :type)) do
            JR.lset(f, :row, 0)
            JR.jforeach(JR.call(JR.get(this, :tasks), :jm_values, []), fn jitem -> JR.lset(f, :task, jitem) end, fn ->
                if ((!JR.get(JR.lget(f, :task), :claimed) && (JR.get(JR.lget(f, :task), :progress) >= JR.get(JR.lget(f, :task), :target))) && (JR.call(l_state, :jm_titleHit, [p_layer, JR.afrom([JR.get(this, :width), JR.get(this, :height), 12, JR.int32(54 + JR.int32(JR.lget(f, :row) * 44)), JR.int32(JR.get(this, :width) - 24), 40])]) == 0)) do
                    JR.put(this, :claimed, l_frame)
                    JR.put(JR.lget(f, :task), :claimed, true)
                    JR.call(JR.get(p_data, :variables), :jm_set, [JR.get(p_layer, :gdObject), "ClaimedAmount", JR.get(JR.lget(f, :task), :reward)])
                end
                JR.lpostinc(f, :row, 1, :int32)
            end)
        else
            if ("PauseDialog" == JR.get(this, :type)) do
            if (JR.call(l_state, :jm_titleHit, [p_layer, JR.afrom([JR.get(this, :width), JR.get(this, :height), 0, 50, JR.get(this, :width), JR.int32(JR.get(this, :height) - 50)])]) == 0) do
                __MODULE__.jm_show(this, l_state, false)
            end
        else
            if JR.get(this, :interactive) do
            JR.lset(f, :slot, 0)
            JR.jforeach(JR.call(JR.get(JR.get(this, :ui), :items), :jm_keySet, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
                l_item = JR.call(JR.get(JR.get(this, :ui), :items), :jm_get, [JR.lget(f, :key)])
                if (JR.get(l_item, :count) < 1) do
                    throw(:jcontinue)
                end
                l_bar = ("InventoryBar" == JR.get(this, :type))
                l_x = (if l_bar, do: JR.int32(JR.lget(f, :slot) * 84), else: 12)
                l_y = (if l_bar, do: 8, else: JR.int32(54 + JR.int32(JR.lget(f, :slot) * 44)))
                l_w = (if l_bar, do: 80, else: JR.int32(JR.get(this, :width) - 24))
                if (JR.get(l_item, :consumable) && ((JR.call(l_state, :jm_justPressed, ["Num" <> JR.str((JR.int32(JR.lget(f, :slot) + 1)))]) || (JR.call(l_state, :jm_titleHit, [p_layer, JR.afrom([JR.get(this, :width), JR.get(this, :height), l_x, l_y, l_w, (if l_bar, do: 88, else: 40)])]) == 0)))) do
                    JR.call(JR.get(this, :ui), :jm_quantity, [p_data, JR.get(this, :inventory), JR.lget(f, :key), JR.int32(JR.get(l_item, :count) - 1)])
                    JR.put(this, :used, l_frame)
                    throw(:jbreak)
                end
                JR.lpostinc(f, :slot, 1, :int32)
            end)
        end
        end
        end
    end)
  end


  def jm_process(this, p_data, p_layer, p_op) when (is_binary(p_op) or is_nil(p_op)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_state = JR.get(p_data, :state)
        __MODULE__.jm_input(this, p_data, p_layer)
        jswitch = p_op
        cond do
            jswitch == "IsOpen" ->
                throw({:jreturn, JR.get(this, :opened)})
            jswitch == "WasClosed" ->
                throw({:jreturn, (JR.get(this, :closed) == JR.call(l_state, :jm_frameIndex, []))})
            jswitch == "WasItemUsed" ->
                throw({:jreturn, (JR.get(this, :used) == JR.call(l_state, :jm_frameIndex, []))})
            jswitch == "WasRewardClaimed" ->
                throw({:jreturn, (JR.get(this, :claimed) == JR.call(l_state, :jm_frameIndex, []))})
            jswitch == "Toggle" ->
                __MODULE__.jm_show(this, l_state, !JR.get(this, :opened))
                nil
            jswitch == "Open" ->
                __MODULE__.jm_show(this, l_state, true)
                nil
            jswitch == "Close" ->
                __MODULE__.jm_show(this, l_state, false)
                nil
            jswitch == "SetInteractive" ->
                JR.put(this, :interactive, JR.call("yes", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [1])]))
                nil
            jswitch == "StartMission" ->
                JR.rput(this, :banner, JR.str(JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [1])])) <> "  -  " <> JR.str(JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [2])])))
                JR.put(this, :until, JR.int64(:os.system_time(:millisecond) + 4000))
                nil
            jswitch == "CompleteMission" ->
                JR.rput(this, :banner, "Mission complete!")
                JR.put(this, :until, JR.int64(:os.system_time(:millisecond) + 4000))
                nil
            jswitch == "AddMission" or jswitch == "AddObjective" ->
                JR.lset(f, :mission, (p_op == "AddMission"))
                JR.call(JR.get(this, :tasks), :jm_put, [JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [1])]), GDQuestUI_Task.jnew(JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [2])]), JR.int32(JR.d2i(JR.call(p_data, :jm_n, [(if JR.lget(f, :mission), do: 4, else: 3)]))), (if JR.lget(f, :mission), do: JR.int32(JR.d2i(JR.call(p_data, :jm_n, [5]))), else: 0))])
                nil
            jswitch == "AddObjectiveProgress" or jswitch == "CompleteObjective" or jswitch == "SetMissionProgress" or jswitch == "AddMissionProgress" ->
                JR.lset(f, :task, JR.call(JR.get(this, :tasks), :jm_get, [JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [1])])]))
                if (JR.lget(f, :task) == nil) do
                    throw({:jreturn, false})
                end
                if (p_op == "CompleteObjective") do
                    JR.put(JR.lget(f, :task), :progress, JR.get(JR.lget(f, :task), :target))
                else
                    if (p_op == "SetMissionProgress") do
                    JR.put(JR.lget(f, :task), :progress, (JR.int32(JR.d2i(JR.call(p_data, :jm_n, [2]))) * 1.0))
                else
                    JR.put(JR.lget(f, :task), :progress, (JR.get(JR.lget(f, :task), :progress) + (JR.int32(JR.d2i(JR.call(p_data, :jm_n, [2]))) * 1.0)))
                end
                end
                nil
            jswitch == "PointToObject" ->
                JR.lset(f, :targets, J.ArrayList.jnew())
                JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [2]), JR.lget(f, :targets)])
                JR.put(this, :pointing, !JR.call(JR.lget(f, :targets), :jm_isEmpty, []))
                if JR.get(this, :pointing) do
                    JR.put(this, :markerX, JR.call(JR.get(JR.call(JR.lget(f, :targets), :jm_get, [0]), :gdObject), :jm_CenterX, []))
                    JR.put(this, :markerY, JR.int32(JR.call(JR.get(JR.call(JR.lget(f, :targets), :jm_get, [0]), :gdObject), :jm_Y, []) - 16))
                end
                nil
            jswitch == "ClearTarget" ->
                JR.put(this, :pointing, false)
                nil
            true ->
                throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (String.ends_with?(JR.get(this, :type), "Dialog") && !JR.get(this, :opened)) do
            throw({:jreturn, nil})
        end
        l_oldFont = JR.call(p_graphics, :jm_getFont, [])
        l_oldColor = JR.call(p_graphics, :jm_getColor, [])
        try do
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 16)])
            if (JR.get(this, :type) == "ObjectiveMarker") do
                if JR.get(this, :pointing) do
                    GDSettingsDialog.jm_center(p_graphics, "V", JR.get(this, :markerX), JR.get(this, :markerY))
                end
                throw({:jreturn, nil})
            end
            if (JR.get(this, :type) == "MissionBanner") do
                if (:os.system_time(:millisecond) < JR.get(this, :until)) do
                    GDSettingsDialog.jm_box(p_graphics, p_x, p_y, JR.get(this, :width), 46, JR.int32(0x263e5b))
                    GDSettingsDialog.jm_center(p_graphics, JR.get(this, :banner), JR.int32(p_x + div(JR.get(this, :width), 2)), JR.int32(p_y + 23))
                end
                throw({:jreturn, nil})
            end
            GDSettingsDialog.jm_box(p_graphics, p_x, p_y, JR.get(this, :width), JR.get(this, :height), JR.int32(0x162840))
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :title), JR.int32(p_x + div(JR.get(this, :width), 2)), JR.int32(p_y + 18))
            if (JR.get(this, :type) == "PauseDialog") do
                GDSettingsDialog.jm_center(p_graphics, "Resume", JR.int32(p_x + div(JR.get(this, :width), 2)), JR.int32(p_y + div(JR.get(this, :height), 2)))
            else
                if String.starts_with?(JR.get(this, :type), "Inventory") do
                JR.lset(f, :slot, 0)
                JR.jforeach(JR.call(JR.get(JR.get(this, :ui), :items), :jm_values, []), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
                    if (JR.get(JR.lget(f, :item), :count) < 1) do
                        throw(:jcontinue)
                    end
                    l_bar = (JR.get(this, :type) == "InventoryBar")
                    l_left = (if l_bar, do: JR.int32(JR.int32(p_x + JR.int32(JR.lget(f, :slot) * 84)) + 2), else: JR.int32(p_x + 12))
                    l_top = (if l_bar, do: JR.int32(p_y + 10), else: JR.int32(JR.int32(p_y + 54) + JR.int32(JR.lget(f, :slot) * 44)))
                    l_w = (if l_bar, do: 80, else: JR.int32(JR.get(this, :width) - 24))
                    GDSettingsDialog.jm_box(p_graphics, l_left, l_top, l_w, (if l_bar, do: 86, else: 40), (if JR.get(JR.lget(f, :item), :equipped), do: JR.int32(0x236e72), else: JR.int32(0x34516c)))
                    GDSettingsDialog.jm_center(p_graphics, JR.get(JR.lget(f, :item), :name), JR.int32(l_left + div(l_w, 2)), JR.int32(l_top + ((if l_bar, do: 26, else: 20))))
                    if l_bar do
                        GDSettingsDialog.jm_center(p_graphics, "x" <> JR.str(JR.get(JR.lget(f, :item), :count)), JR.int32(l_left + div(l_w, 2)), JR.int32(l_top + 60))
                    end
                    JR.lpostinc(f, :slot, 1, :int32)
                end)
            else
                JR.lset(f, :row, 0)
                JR.jforeach(JR.call(JR.get(this, :tasks), :jm_values, []), fn jitem -> JR.lset(f, :task, jitem) end, fn ->
                    l_progress = JR.str(min(JR.get(JR.lget(f, :task), :progress), JR.get(JR.lget(f, :task), :target))) <> " / " <> JR.str(JR.get(JR.lget(f, :task), :target))
                    l_done = (JR.get(JR.lget(f, :task), :progress) >= JR.get(JR.lget(f, :task), :target))
                    l_claim = ((!JR.get(JR.lget(f, :task), :claimed) && l_done) && (JR.get(JR.lget(f, :task), :reward) > 0))
                    GDSettingsDialog.jm_text(p_graphics, JR.str(JR.get(JR.lget(f, :task), :title)) <> "   " <> JR.str(((if l_claim, do: "Claim " <> JR.str(JR.get(JR.lget(f, :task), :reward)), else: l_progress))), JR.int32(p_x + 15), JR.int32(p_y + ((if JR.get(this, :opened), do: JR.int32(74 + JR.int32(44 * JR.lget(f, :row))), else: JR.int32(45 + JR.int32(25 * JR.lget(f, :row)))))), (if l_done, do: JR.int32(0x8ce6aa), else: JR.int32(0xe4edf4)))
                    JR.lpostinc(f, :row, 1, :int32)
                end)
            end
            end
        after
            JR.call(p_graphics, :jm_setFont, [l_oldFont])
            JR.call(p_graphics, :jm_setColor, [l_oldColor])
        end
    end)
  end
end


