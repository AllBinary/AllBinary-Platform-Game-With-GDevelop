# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDShopDialog

defmodule GDShopDialog_Item do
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
    JR.put(this, :category, nil)
    JR.put(this, :base, 0)
    JR.put(this, :currency, nil)
    JR.put(this, :lockReason, nil)
    JR.put(this, :multiplier, 0.0)
    JR.put(this, :level, 0)
    JR.put(this, :max, 0)
    JR.put(this, :equip, false)
    JR.put(this, :locked, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        JR.rput(this, :currency, "Coins")
        JR.rput(this, :lockReason, "")
        JR.put(this, :multiplier, 1.0)
        
        JR.put(this, :max, 1)
        
        
    nil
  end


  def jnew(p_id, p_title, p_description, p_price, p_icon, p_category) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_description) or is_nil(p_description)) and is_integer(p_price) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_category) or is_nil(p_category)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_title, p_description, p_price, p_icon, p_category)
    this
  end

  def jinit(this, p_id, p_title, p_description, p_price, p_icon, p_category) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_description) or is_nil(p_description)) and is_integer(p_price) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_category) or is_nil(p_category)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, p_id)
        JR.rput(this, :title, p_title)
        JR.rput(this, :description, p_description)
        JR.put(this, :base, max(0, p_price))
        JR.rput(this, :icon, p_icon)
        JR.rput(this, :category, p_category)
    end)
  end


  def jm_price(this) do
    _ = this
    JR.int32(min(J.Integer.jstatic_MAX_VALUE(), JR.jround(((JR.get(this, :base) * 1.0) * :math.pow(JR.get(this, :multiplier), JR.get(this, :level))))))
  end


  def jm_maxed(this) do
    _ = this
    ((JR.get(this, :max) > 0) && (JR.get(this, :level) >= JR.get(this, :max)))
  end
end


