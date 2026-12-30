# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDUpgradePicker

defmodule Card do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, nil)
    JR.put(this, :title, nil)
    JR.put(this, :description, nil)
    JR.put(this, :icon, nil)
    JR.put(this, :rarity, nil)
    JR.put(this, :badge, nil)
    JR.put(this, :stat, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_id, p_title, p_description, p_icon, p_rarity, p_badge, p_stat) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_rarity) or is_nil(p_rarity)) and (is_binary(p_badge) or is_nil(p_badge)) and (is_binary(p_stat) or is_nil(p_stat)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_title, p_description, p_icon, p_rarity, p_badge, p_stat)
    this
  end

  def jinit(this, p_id, p_title, p_description, p_icon, p_rarity, p_badge, p_stat) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_rarity) or is_nil(p_rarity)) and (is_binary(p_badge) or is_nil(p_badge)) and (is_binary(p_stat) or is_nil(p_stat)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, p_id)
        JR.rput(this, :title, p_title)
        JR.rput(this, :description, p_description)
        JR.rput(this, :icon, p_icon)
        JR.rput(this, :rarity, p_rarity)
        JR.rput(this, :badge, p_badge)
        JR.rput(this, :stat, p_stat)
    end)
  end


  def jm_color(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call("Legendary", :jm_equalsIgnoreCase, [JR.get(this, :rarity)]) do
            throw({:jreturn, JR.int32(0xffbd42)})
        end
        if JR.call("Epic", :jm_equalsIgnoreCase, [JR.get(this, :rarity)]) do
            throw({:jreturn, JR.int32(0xc48aff)})
        end
        if JR.call("Rare", :jm_equalsIgnoreCase, [JR.get(this, :rarity)]) do
            throw({:jreturn, JR.int32(0x61c9ff)})
        end
        throw({:jreturn, JR.int32(0x7be3b2)})
    end)
  end
end


