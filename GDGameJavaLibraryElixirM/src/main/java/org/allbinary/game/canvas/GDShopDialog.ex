# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# An in-memory inventory and dialog for game tokens, with no payment or network API. 
defmodule GDShopDialog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_paintNotice, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_money), do: String
  def jparam_type(:jm_level), do: String
  def jparam_type(:jm_image), do: String
  def jparam_type(:jm_equipped), do: String
  def jparam_type(:jm_known), do: String
  def jparam_type(:jm_item), do: String
  def jparam_type(:jm_reset), do: GDGameLayer
  def jparam_type(:jm_equip), do: GDShopDialog_Item
  def jparam_type(:jm_load), do: String
  def jparam_type(:jm_spendTokens), do: GDShopDialog_Item
  def jparam_type(:jm_current), do: GDShopDialog_Item
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDShopDialog.jnew("", false, false, JR.anew(0, 0, "I"))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :items, nil)
    JR.put(this, :groups, nil)
    JR.put(this, :byId, nil)
    JR.put(this, :equipped, nil)
    JR.put(this, :balances, nil)
    JR.put(this, :icons, nil)
    JR.put(this, :bounds, nil)
    JR.put(this, :title, nil)
    JR.put(this, :counter, false)
    JR.put(this, :autoEquip, false)
    JR.put(this, :page, 0)
    JR.put(this, :offset, 0)
    JR.put(this, :amount, 0)
    JR.put(this, :last, 0)
    JR.put(this, :closed, 0)
    JR.put(this, :bought, nil)
    JR.put(this, :failure, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :items, J.ArrayList.jnew())
        JR.rput(this, :groups, J.ArrayList.jnew())
        JR.rput(this, :byId, J.HashMap.jnew())
        JR.rput(this, :equipped, J.HashMap.jnew())
        JR.rput(this, :balances, J.HashMap.jnew())
        JR.rput(this, :icons, J.HashMap.jnew())
        
        
        
        
        
        
        
        JR.put(this, :last, -1)
        JR.put(this, :closed, -1)
        JR.rput(this, :bought, "")
        JR.rput(this, :failure, "")
    nil
  end


  def jnew(p_title, p_counter, p_autoEquip, p_bounds) when (is_binary(p_title) or is_nil(p_title)) and is_boolean(p_counter) and is_boolean(p_autoEquip) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_counter, p_autoEquip, p_bounds)
    this
  end

  def jinit(this, p_title, p_counter, p_autoEquip, p_bounds) when (is_binary(p_title) or is_nil(p_title)) and is_boolean(p_counter) and is_boolean(p_autoEquip) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :title, p_title)
        JR.put(this, :counter, p_counter)
        JR.put(this, :autoEquip, p_autoEquip)
        JR.rput(this, :bounds, p_bounds)
    end)
  end


  def jm_icon(this, p_key, p_texture) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :icons), :jm_put, [p_key, p_texture])
    end)
  end


  def jm_money(this, p_currency) when (is_binary(p_currency) or is_nil(p_currency)) do
    _ = this
    JR.call(JR.get(this, :balances), :jm_getOrDefault, [p_currency, 0])
  end


  def jm_amount(this) do
    _ = this
    JR.get(this, :amount)
  end


  def jm_count(this) do
    _ = this
    JR.call(JR.get(this, :items), :jm_size, [])
  end


  def jm_level(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    (if JR.call(JR.get(this, :byId), :jm_containsKey, [p_id]), do: JR.get(JR.call(JR.get(this, :byId), :jm_get, [p_id]), :level), else: 0)
  end


  def jm_image(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if JR.call(JR.get(this, :byId), :jm_containsKey, [p_id]), do: JR.get(JR.call(JR.get(this, :byId), :jm_get, [p_id]), :icon), else: "")})
    end)
  end


  def jm_equipped(this, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.get(this, :equipped), :jm_getOrDefault, [p_group, ""])})
    end)
  end


  def jm_failure(this) do
    _ = this
    JR.get(this, :failure)
  end


  def jm_bought(this) do
    _ = this
    JR.get(this, :bought)
  end


  def jm_closed(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :closed) == p_frame)
  end


  def jm_known(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    JR.call(JR.get(this, :byId), :jm_containsKey, [p_id])
  end


  def jm_item(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    _ = this
    JR.call(JR.get(this, :byId), :jm_get, [p_id])
  end


  def jm_money(this, p_currency, p_total) when (is_binary(p_currency) or is_nil(p_currency)) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :balances), :jm_put, [p_currency, max(0, p_total)])
    end)
  end


  def jm_amount(this, p_total) when is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :amount, max(0, p_total))
    end)
  end


  def jm_reset(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :items), :jm_clear, [])
        JR.call(JR.get(this, :groups), :jm_clear, [])
        JR.call(JR.get(this, :byId), :jm_clear, [])
        JR.call(JR.get(this, :equipped), :jm_clear, [])
        JR.call(JR.get(this, :balances), :jm_clear, [])
        JR.put(this, :amount, 0)
        JR.put(this, :closed, -1)
        JR.put(this, :last, -1)
        JR.rput(this, :bought, "")
        JR.rput(this, :failure, "")
        JR.call(p_layer, :jm_setVisible, [JR.get(this, :counter)])
    end)
  end


  def jm_add(this, p_id, p_title, p_description, p_price, p_icon, p_category) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_description) or is_nil(p_description)) and is_integer(p_price) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_category) or is_nil(p_category)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_id == "") || JR.call(JR.get(this, :byId), :jm_containsKey, [p_id])) do
            throw({:jreturn, nil})
        end
        l_item = GDShopDialog_Item.jnew(p_id, p_title, p_description, p_price, p_icon, p_category)
        JR.call(JR.get(this, :items), :jm_add, [l_item])
        JR.call(JR.get(this, :byId), :jm_put, [p_id, l_item])
        if !JR.call(JR.get(this, :groups), :jm_contains, [p_category]) do
            JR.call(JR.get(this, :groups), :jm_add, [p_category])
        end
    end)
  end


  def jm_equip(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(p_item, :equip) && (JR.get(p_item, :level) > 0)) do
            JR.call(JR.get(this, :equipped), :jm_put, [JR.get(p_item, :category), JR.get(p_item, :id)])
        end
    end)
  end


  def jm_save(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_data = JSONObject.jnew()
        JR.jforeach(JR.get(this, :items), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
            if (JR.get(JR.lget(f, :item), :level) <= 0) do
                throw(:jcontinue)
            end
            l_state = JSONObject.jnew()
            JR.call(l_state, :jm_put, ["level", JR.get(JR.lget(f, :item), :level)])
            JR.call(l_state, :jm_put, ["equipped", JR.call(JR.get(JR.lget(f, :item), :id), :jm_equals, [__MODULE__.jm_equipped(this, JR.get(JR.lget(f, :item), :category))])])
            JR.call(l_data, :jm_put, [JR.get(JR.lget(f, :item), :id), l_state])
        end)
        throw({:jreturn, JR.call(l_data, :jm_toString, [])})
    end)
  end


  def jm_load(this, p_saved) when (is_binary(p_saved) or is_nil(p_saved)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_saved == "") do
            throw({:jreturn, nil})
        end
        l_data = JSONObject.jnew(p_saved)
        JR.jforeach(JR.get(this, :items), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
            if !JR.call(l_data, :jm_has, [JR.get(JR.lget(f, :item), :id)]) do
                throw(:jcontinue)
            end
            l_fields = JR.call(l_data, :jm_getJSONObject, [JR.get(JR.lget(f, :item), :id)])
            JR.rput(JR.lget(f, :item), :level, max(0, JR.call(l_fields, :jm_getInt, ["level"])))
            if JR.call(l_fields, :jm_getBoolean, ["equipped"]) do
                __MODULE__.jm_equip(this, JR.lget(f, :item))
            end
        end)
    end)
  end


  def jm_open(this, p_layer, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :page, 0)
        JR.put(this, :offset, 0)
        JR.rput(this, :bought, "")
        JR.rput(this, :failure, "")
        JR.put(this, :last, p_frame)
        JR.put(this, :closed, -1)
        JR.call(p_layer, :jm_setVisible, [true])
    end)
  end


  def jm_spendTokens(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(p_item, :locked) do
            JR.rput(this, :failure, "Locked")
            throw({:jreturn, nil})
        end
        if JR.call(p_item, :jm_maxed, []) do
            if JR.get(p_item, :equip) do
                __MODULE__.jm_equip(this, p_item)
            else
                JR.rput(this, :failure, "MaxLevel")
            end
            throw({:jreturn, nil})
        end
        l_funds = __MODULE__.jm_money(this, JR.get(p_item, :currency))
        l_price = JR.call(p_item, :jm_price, [])
        if (l_funds < l_price) do
            JR.rput(this, :failure, "NotEnoughMoney")
            throw({:jreturn, nil})
        end
        __MODULE__.jm_money(this, JR.get(p_item, :currency), JR.int32(l_funds - l_price))
        JR.postinc(p_item, :level, 1, :auto)
        if JR.get(this, :autoEquip) do
            __MODULE__.jm_equip(this, p_item)
        end
        JR.rput(this, :bought, JR.get(p_item, :id))
    end)
  end


  def jm_current(this, p_item) do
    _ = this
    (JR.call(JR.get(this, :groups), :jm_isEmpty, []) || JR.call(JR.call(JR.get(this, :groups), :jm_get, [JR.get(this, :page)]), :jm_equals, [JR.get(p_item, :category)]))
  end


  def jm_columns(this) do
    _ = this
    max(1, JR.aget(JR.get(this, :bounds), 2))
  end


  def jm_rowHeight(this) do
    _ = this
    (if (__MODULE__.jm_columns(this) > 1), do: min(JR.aget(JR.get(this, :bounds), 8), div((JR.int32(JR.aget(JR.get(this, :bounds), 20) - JR.aget(JR.get(this, :bounds), 3))), 2)), else: JR.aget(JR.get(this, :bounds), 8))
  end


  def jm_capacity(this) do
    _ = this
    (__MODULE__.jm_columns(this) * max(1, JR.idiv((JR.int32(JR.aget(JR.get(this, :bounds), 20) + JR.aget(JR.get(this, :bounds), 3))), (JR.int32(__MODULE__.jm_rowHeight(this) + JR.aget(JR.get(this, :bounds), 3))))))
  end


  def jm_left(this, p_index) when is_integer(p_index) do
    _ = this
    JR.int32(JR.aget(JR.get(this, :bounds), 5) + JR.int32(rem(p_index, __MODULE__.jm_columns(this)) * (JR.int32(JR.aget(JR.get(this, :bounds), 7) + JR.aget(JR.get(this, :bounds), 4)))))
  end


  def jm_top(this, p_index) when is_integer(p_index) do
    _ = this
    JR.int32(JR.aget(JR.get(this, :bounds), 6) + JR.int32(JR.idiv(p_index, __MODULE__.jm_columns(this)) * (JR.int32(__MODULE__.jm_rowHeight(this) + JR.aget(JR.get(this, :bounds), 3)))))
  end


  def jm_visibleCount(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :size, 0)
        JR.jforeach(JR.get(this, :items), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
            if __MODULE__.jm_current(this, JR.lget(f, :item)) do
                JR.lpostinc(f, :size, 1, :int32)
            end
        end)
        throw({:jreturn, JR.lget(f, :size)})
    end)
  end


  def jm_input(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :counter) || (JR.get(this, :last) == JR.call(p_state, :jm_frameIndex, []))) do
            throw({:jreturn, nil})
        end
        JR.put(this, :last, JR.call(p_state, :jm_frameIndex, []))
        JR.rput(this, :bought, "")
        JR.rput(this, :failure, "")
        if !JR.call(p_layer, :jm_isVisible, []) do
            throw({:jreturn, nil})
        end
        l_x = JR.call(p_state, :jm_dialogCoordinate, [p_layer, true])
        l_y = JR.call(p_state, :jm_dialogCoordinate, [p_layer, false])
        if (JR.call(p_state, :jm_justPressed, ["Escape"]) || (((((l_x >= JR.aget(JR.get(this, :bounds), 13)) && (l_x < JR.int32(JR.aget(JR.get(this, :bounds), 13) + JR.aget(JR.get(this, :bounds), 15)))) && (l_y >= JR.aget(JR.get(this, :bounds), 14))) && (l_y < JR.int32(JR.aget(JR.get(this, :bounds), 14) + JR.aget(JR.get(this, :bounds), 16)))))) do
            JR.put(this, :closed, JR.get(this, :last))
            JR.call(p_layer, :jm_setVisible, [false])
            throw({:jreturn, nil})
        end
        if ((((JR.call(JR.get(this, :groups), :jm_size, []) > 1) && (l_x >= JR.aget(JR.get(this, :bounds), 9))) && (l_y >= JR.aget(JR.get(this, :bounds), 10))) && (l_y < JR.int32(JR.aget(JR.get(this, :bounds), 10) + JR.aget(JR.get(this, :bounds), 12)))) do
            l_tab = JR.idiv((JR.int32(l_x - JR.aget(JR.get(this, :bounds), 9))), (JR.int32(JR.aget(JR.get(this, :bounds), 11) + JR.aget(JR.get(this, :bounds), 4))))
            if (l_tab < JR.call(JR.get(this, :groups), :jm_size, [])) do
                JR.put(this, :page, l_tab)
                JR.put(this, :offset, 0)
            end
            throw({:jreturn, nil})
        end
        l_size = __MODULE__.jm_visibleCount(this)
        if (l_size > __MODULE__.jm_capacity(this)) do
            l_edge = (((l_x >= JR.int32(JR.aget(JR.get(this, :bounds), 0) - 66)) && (l_x < JR.aget(JR.get(this, :bounds), 0))) && (l_y >= JR.aget(JR.get(this, :bounds), 6)))
            if (JR.call(p_state, :jm_justPressed, ["Up"]) || ((l_edge && (l_y < div(JR.aget(JR.get(this, :bounds), 1), 2))))) do
                JR.put(this, :offset, max(0, JR.int32(JR.get(this, :offset) - __MODULE__.jm_columns(this))))
                throw({:jreturn, nil})
            end
            if (JR.call(p_state, :jm_justPressed, ["Down"]) || l_edge) do
                if (JR.int32(JR.get(this, :offset) + __MODULE__.jm_capacity(this)) < l_size) do
                    JR.put(this, :offset, JR.int32(JR.get(this, :offset) + __MODULE__.jm_columns(this)))
                end
                throw({:jreturn, nil})
            end
        end
        if ((l_x < 0) || (l_y < 0)) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :available, 0)
        JR.jforeach(JR.get(this, :items), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
            if !__MODULE__.jm_current(this, JR.lget(f, :item)) do
                throw(:jcontinue)
            end
            l_index = JR.int32(JR.lpostinc(f, :available, 1, :int32) - JR.get(this, :offset))
            if (l_index < 0) do
                throw(:jcontinue)
            end
            if (l_index >= __MODULE__.jm_capacity(this)) do
                throw(:jbreak)
            end
            l_left = __MODULE__.jm_left(this, l_index)
            l_top = __MODULE__.jm_top(this, l_index)
            if ((((l_x >= l_left) && (l_x < JR.int32(l_left + JR.aget(JR.get(this, :bounds), 7)))) && (l_y >= l_top)) && (l_y < JR.int32(l_top + __MODULE__.jm_rowHeight(this)))) do
                __MODULE__.jm_spendTokens(this, JR.lget(f, :item))
                throw({:jreturn, nil})
            end
        end)
    end)
  end


  def jm_glyph(this, p_g, p_key, p_x, p_y, p_size) when (is_binary(p_key) or is_nil(p_key)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :icons), :jm_containsKey, [p_key]) do
            JR.call(JR.aget(JR.call(JR.get(this, :icons), :jm_get, [p_key]), 0), :jm_draw, [p_g, p_x, p_y, 0, p_size, p_size])
        end
    end)
  end


  def jm_paintRow(this, p_g, p_item, p_left, p_top) when is_integer(p_left) and is_integer(p_top) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_w = JR.aget(JR.get(this, :bounds), 7)
        l_h = __MODULE__.jm_rowHeight(this)
        GDSettingsDialog.jm_box(p_g, p_left, p_top, l_w, l_h, (if JR.get(p_item, :locked), do: JR.int32(0x503b54), else: JR.int32(0x283f5e)))
        l_state = (if JR.get(p_item, :locked), do: JR.get(p_item, :lockReason), else: (if JR.call(p_item, :jm_maxed, []), do: ((if JR.call(JR.get(p_item, :id), :jm_equals, [__MODULE__.jm_equipped(this, JR.get(p_item, :category))]), do: "Equipped", else: (if JR.get(p_item, :equip), do: "Equip", else: "Owned"))), else: JR.str(JR.call(p_item, :jm_price, [])) <> " " <> JR.str(JR.get(p_item, :currency))))
        if (__MODULE__.jm_columns(this) == 1) do
            __MODULE__.jm_glyph(this, p_g, JR.get(p_item, :icon), JR.int32(p_left + 14), JR.int32(p_top + div((JR.int32(l_h - 54)), 2)), 54)
            GDSettingsDialog.jm_text(p_g, JR.str(JR.get(p_item, :title)) <> JR.str(((if (JR.get(p_item, :max) > 1), do: "   " <> JR.str(JR.get(p_item, :level)) <> "/" <> JR.str(JR.get(p_item, :max)), else: ""))), JR.int32(p_left + 86), JR.int32(p_top + div(l_h, 3)), JR.int32(0xffffff))
            GDSettingsDialog.jm_text(p_g, JR.get(p_item, :description), JR.int32(p_left + 86), JR.int32(p_top + div(JR.int32(2 * l_h), 3)), JR.int32(0x99c4ef))
            GDSettingsDialog.jm_box(p_g, JR.int32(JR.int32(p_left + l_w) - 177), JR.int32(p_top + 16), 158, JR.int32(l_h - 32), (if JR.get(p_item, :locked), do: JR.int32(0x7e4863), else: JR.int32(0x1b7260)))
            GDSettingsDialog.jm_center(p_g, l_state, JR.int32(JR.int32(p_left + l_w) - 98), JR.int32(p_top + div(l_h, 2)))
        else
            l_center = JR.int32(p_left + div(l_w, 2))
            __MODULE__.jm_glyph(this, p_g, JR.get(p_item, :icon), JR.int32(l_center - 40), JR.int32(p_top + 22), 80)
            GDSettingsDialog.jm_center(p_g, JR.get(p_item, :title), l_center, JR.int32(p_top + 122))
            GDSettingsDialog.jm_box(p_g, JR.int32(p_left + 8), JR.int32(JR.int32(p_top + l_h) - 63), JR.int32(l_w - 16), 50, JR.int32(0x1b7260))
            GDSettingsDialog.jm_center(p_g, l_state, l_center, JR.int32(JR.int32(p_top + l_h) - 38))
        end
    end)
  end


  def jm_paintNotice(p_g, p_x, p_y, p_message) when is_integer(p_x) and is_integer(p_y) and (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_font = JR.call(p_g, :jm_getFont, [])
        l_color = JR.call(p_g, :jm_getColor, [])
        try do
            JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 26)])
            l_w = JR.add(JR.call(JR.call(p_g, :jm_getFont, []), :jm_stringWidth, [p_message]), 22)
            GDSettingsDialog.jm_box(p_g, JR.int32(p_x - div(l_w, 2)), JR.int32(p_y - 20), l_w, 40, JR.int32(0x18354e))
            GDSettingsDialog.jm_center(p_g, p_message, p_x, p_y)
        after
            JR.call(p_g, :jm_setFont, [l_font])
            JR.call(p_g, :jm_setColor, [l_color])
        end
    end)
  end


  def jm_paint(this, p_g, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_original = JR.call(p_g, :jm_getFont, [])
        l_color = JR.call(p_g, :jm_getColor, [])
        l_width = JR.aget(JR.get(this, :bounds), 0)
        l_height = JR.aget(JR.get(this, :bounds), 1)
        try do
            JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 22)])
            if JR.get(this, :counter) do
                GDSettingsDialog.jm_box(p_g, JR.int32(p_x + 5), JR.int32(p_y + 5), JR.int32(l_width - 10), JR.int32(l_height - 10), JR.int32(0x162944))
                __MODULE__.jm_glyph(this, p_g, JR.get(this, :title), JR.int32(p_x + 13), JR.int32(p_y + 7), 32)
                GDSettingsDialog.jm_text(p_g, JR.str(JR.get(this, :amount)), JR.int32(p_x + 51), JR.int32(p_y + div(l_height, 2)), JR.int32(0xffffff))
                throw({:jreturn, nil})
            end
            GDSettingsDialog.jm_box(p_g, JR.int32(p_x + 15), JR.int32(p_y + 15), JR.int32(l_width - 30), JR.int32(l_height - 30), JR.int32(0x18263a))
            JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 30)])
            GDSettingsDialog.jm_text(p_g, JR.get(this, :title), JR.int32(p_x + JR.aget(JR.get(this, :bounds), 5)), JR.int32(p_y + 64), JR.int32(0xffffff))
            JR.call(p_g, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), 22)])
            GDSettingsDialog.jm_text(p_g, "Coins " <> JR.str(__MODULE__.jm_money(this, "Coins")) <> "     Gems " <> JR.str(__MODULE__.jm_money(this, "Gems")), JR.int32(p_x + div(l_width, 2)), JR.int32(p_y + 64), JR.int32(0xfadb77))
            GDSettingsDialog.jm_box(p_g, JR.int32(p_x + JR.aget(JR.get(this, :bounds), 13)), JR.int32(p_y + JR.aget(JR.get(this, :bounds), 14)), JR.aget(JR.get(this, :bounds), 15), JR.aget(JR.get(this, :bounds), 16), JR.int32(0x9b4564))
            GDSettingsDialog.jm_center(p_g, "X", JR.int32(JR.int32(p_x + JR.aget(JR.get(this, :bounds), 13)) + div(JR.aget(JR.get(this, :bounds), 15), 2)), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), 14)) + div(JR.aget(JR.get(this, :bounds), 16), 2)))
            if (JR.call(JR.get(this, :groups), :jm_size, []) > 1) do
                (jloop_n90444 = fn jloop_n90444, l_i ->
                  if (l_i < JR.call(JR.get(this, :groups), :jm_size, [])) do
                    l_tab = JR.int32(JR.int32(p_x + JR.aget(JR.get(this, :bounds), 9)) + JR.int32(l_i * (JR.int32(JR.aget(JR.get(this, :bounds), 11) + JR.aget(JR.get(this, :bounds), 4)))))
                    GDSettingsDialog.jm_box(p_g, l_tab, JR.int32(p_y + JR.aget(JR.get(this, :bounds), 10)), JR.aget(JR.get(this, :bounds), 11), JR.aget(JR.get(this, :bounds), 12), (if (JR.get(this, :page) == l_i), do: JR.int32(0x3574aa), else: JR.int32(0x324763)))
                    GDSettingsDialog.jm_center(p_g, JR.call(JR.get(this, :groups), :jm_get, [l_i]), JR.int32(l_tab + div(JR.aget(JR.get(this, :bounds), 11), 2)), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), 10)) + div(JR.aget(JR.get(this, :bounds), 12), 2)))
                    jloop_n90444.(jloop_n90444, JR.int32(l_i + 1))
                  end
                end
                jloop_n90444.(jloop_n90444, 0))
            end
            JR.lset(f, :available, 0)
            JR.jforeach(JR.get(this, :items), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
                if !__MODULE__.jm_current(this, JR.lget(f, :item)) do
                    throw(:jcontinue)
                end
                l_index = JR.int32(JR.lpostinc(f, :available, 1, :int32) - JR.get(this, :offset))
                if (l_index < 0) do
                    throw(:jcontinue)
                end
                if (l_index >= __MODULE__.jm_capacity(this)) do
                    throw(:jbreak)
                end
                __MODULE__.jm_paintRow(this, p_g, JR.lget(f, :item), JR.int32(p_x + __MODULE__.jm_left(this, l_index)), JR.int32(p_y + __MODULE__.jm_top(this, l_index)))
            end)
            l_count = __MODULE__.jm_visibleCount(this)
            if (l_count > __MODULE__.jm_capacity(this)) do
                l_edge = JR.int32(JR.int32(p_x + l_width) - 61)
                GDSettingsDialog.jm_box(p_g, l_edge, JR.int32(p_y + JR.aget(JR.get(this, :bounds), 6)), 39, 50, JR.int32(0x316eaf))
                GDSettingsDialog.jm_center(p_g, "^", JR.int32(l_edge + 20), JR.int32(JR.int32(p_y + JR.aget(JR.get(this, :bounds), 6)) + 25))
                GDSettingsDialog.jm_box(p_g, l_edge, JR.int32(JR.int32(p_y + l_height) - 89), 39, 50, JR.int32(0x316eaf))
                GDSettingsDialog.jm_center(p_g, "v", JR.int32(l_edge + 20), JR.int32(JR.int32(p_y + l_height) - 64))
                GDSettingsDialog.jm_text(p_g, JR.str((JR.int32(JR.get(this, :offset) + 1))) <> " - " <> JR.str(min(l_count, JR.int32(JR.get(this, :offset) + __MODULE__.jm_capacity(this)))) <> " / " <> JR.str(l_count), JR.int32(p_x + JR.aget(JR.get(this, :bounds), 5)), JR.int32(p_y + 139), JR.int32(0xb5deff))
            end
        after
            JR.call(p_g, :jm_setFont, [l_original])
            JR.call(p_g, :jm_setColor, [l_color])
        end
    end)
  end
end


