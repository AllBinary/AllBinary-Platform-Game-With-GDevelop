# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Shared state of the objective, inventory and pause panels in a scene. 
defmodule GDQuestUI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :items, nil)
    JR.put(this, :enabled, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :items, LinkedHashMap.jnew())
        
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


  def jm_panel(this, p_type, p_title, p_inventory, p_w, p_h) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_inventory) or is_nil(p_inventory)) and is_integer(p_w) and is_integer(p_h) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :enabled, true)
        throw({:jreturn, Panel.jnew(this, p_type, p_title, p_inventory, p_w, p_h)})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :items), :jm_clear, [])
        JR.put(this, :enabled, false)
    end)
  end


  def jm_quantity(this, p_data, p_inventory, p_id, p_count) when (is_binary(p_inventory) or is_nil(p_inventory)) and (is_binary(p_id) or is_nil(p_id)) and is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :items), :jm_containsKey, [p_id]) do
            JR.call(JR.get(this, :items), :jm_put, [p_id, GDQuestUI_Item.jnew(p_id, false)])
        end
        l_total = max(0, p_count)
        JR.put(JR.call(JR.get(this, :items), :jm_get, [p_id]), :count, l_total)
        JR.call(JR.get(p_data, :variables), :jm_set, [JR.get(p_data, :scene), "Inventories." <> JR.str(p_inventory) <> "." <> JR.str(p_id) <> ".Count", l_total])
    end)
  end


  def jm_process(this, p_data, p_instruction) when (is_binary(p_instruction) or is_nil(p_instruction)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ("InventoryUI::DefineItem" == p_instruction) do
            JR.call(JR.get(this, :items), :jm_put, [JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [1])]), GDQuestUI_Item.jnew(JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [2])]), ("Consumable" == JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [5])])))])
            throw({:jreturn, true})
        end
        if ("Inventories::SetItemCount" == p_instruction) do
            __MODULE__.jm_quantity(this, p_data, JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [3])]), JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [4])]), JR.int32(JR.d2i(JR.call(p_data, :jm_n, [2]))))
            throw({:jreturn, true})
        end
        if (("InventoryUI::AddItems" == p_instruction) || ("Inventories::RemoveItem" == p_instruction)) do
            l_id = JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [2])])
            l_current = (if JR.call(JR.get(this, :items), :jm_containsKey, [l_id]), do: JR.get(JR.call(JR.get(this, :items), :jm_get, [l_id]), :count), else: 0)
            __MODULE__.jm_quantity(this, p_data, JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [1])]), l_id, JR.int32(l_current + ((if String.ends_with?(p_instruction, "RemoveItem"), do: -1, else: JR.int32(JR.d2i(JR.call(p_data, :jm_n, [3])))))))
            throw({:jreturn, true})
        end
        if ("Inventories::SetIsItemEquipped" == p_instruction) do
            l_item = JR.call(JR.get(this, :items), :jm_get, [JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [2])])])
            if (l_item == nil) do
                throw({:jreturn, false})
            end
            JR.rput(l_item, :equipped, JR.call("yes", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [3])]))
            throw({:jreturn, true})
        end
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [0]), JR.get(p_data, :selection)])
        JR.lset(f, :accepted, false)
        l_operation = JR.substring(p_instruction, JR.add(JR.call(p_instruction, :jm_lastIndexOf, ["::"]), 2))
        JR.jforeach(JR.get(p_data, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if (JR.get(JR.lget(f, :layer), :questPanel) != Panel.jstatic_EMPTY()) do
                JR.lset(f, :accepted, JR.bit_or(JR.lget(f, :accepted), JR.call(JR.get(JR.lget(f, :layer), :questPanel), :jm_process, [p_data, JR.lget(f, :layer), l_operation])))
            end
        end)
        throw({:jreturn, JR.lget(f, :accepted)})
    end)
  end
end


