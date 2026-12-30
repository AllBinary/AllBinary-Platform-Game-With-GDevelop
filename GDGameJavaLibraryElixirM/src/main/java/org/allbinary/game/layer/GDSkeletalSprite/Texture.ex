# Generated Code Do Not Modify
# package org.allbinary.game.layer.GDSkeletalSprite

defmodule GDSkeletalSprite_Texture do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :pixels, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_asset) when (is_binary(p_asset) or is_nil(p_asset)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_asset)
    this
  end

  def jinit(this, p_asset) when (is_binary(p_asset) or is_nil(p_asset)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_source = GDWorldImage.jm_load(p_asset)
        JR.put(this, :width, JR.call(l_source, :jm_getWidth, []))
        JR.put(this, :height, JR.call(l_source, :jm_getHeight, []))
        JR.rput(this, :pixels, JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I"))
        JR.call(l_source, :jm_getRGB, [JR.get(this, :pixels), 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height)])
    end)
  end
end


