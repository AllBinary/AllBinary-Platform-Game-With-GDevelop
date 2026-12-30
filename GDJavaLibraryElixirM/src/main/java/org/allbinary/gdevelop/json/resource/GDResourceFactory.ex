# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

defmodule GDResourceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_create), do: JSONObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDResourceFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :KIND, nil)
    JR.put(this, :IMAGE, nil)
    JR.put(this, :AUDIO, nil)
    JR.put(this, :ATLAS, nil)
    JR.put(this, :SPINE, nil)
    JR.put(this, :MODEL_3D, nil)
    JR.put(this, :FONT, nil)
    JR.put(this, :VIDEO, nil)
    JR.put(this, :JSON, nil)
    JR.put(this, :BITMAP_FONT, nil)
    JR.put(this, :TILE_MAP, nil)
    JR.put(this, :TILE_SET, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :KIND, "kind")
        JR.rput(this, :IMAGE, "image")
        JR.rput(this, :AUDIO, "audio")
        JR.rput(this, :ATLAS, "atlas")
        JR.rput(this, :SPINE, "spine")
        JR.rput(this, :MODEL_3D, "model3D")
        JR.rput(this, :FONT, "font")
        JR.rput(this, :VIDEO, "video")
        JR.rput(this, :JSON, "json")
        JR.rput(this, :BITMAP_FONT, "bitmapFont")
        JR.rput(this, :TILE_MAP, "tilemap")
        JR.rput(this, :TILE_SET, "tileset")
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDResourceFactory.jstatic_instance()
  end


  def jm_get(this, p_kind) when (is_binary(p_kind) or is_nil(p_kind)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :ATLAS) == p_kind) do
            throw({:jreturn, JR.get(this, :ATLAS)})
        end
        if (JR.get(this, :SPINE) == p_kind) do
            throw({:jreturn, JR.get(this, :SPINE)})
        end
        if (JR.get(this, :MODEL_3D) == p_kind) do
            throw({:jreturn, JR.get(this, :MODEL_3D)})
        end
        if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :IMAGE)]) == 0) do
            throw({:jreturn, JR.get(this, :IMAGE)})
        else
            if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :AUDIO)]) == 0) do
            throw({:jreturn, JR.get(this, :AUDIO)})
        else
            if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :FONT)]) == 0) do
            throw({:jreturn, JR.get(this, :FONT)})
        else
            if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :VIDEO)]) == 0) do
            throw({:jreturn, JR.get(this, :VIDEO)})
        else
            if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :JSON)]) == 0) do
            throw({:jreturn, JR.get(this, :JSON)})
        else
            if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :TILE_MAP)]) == 0) do
            throw({:jreturn, JR.get(this, :TILE_MAP)})
        else
            if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :TILE_SET)]) == 0) do
            throw({:jreturn, JR.get(this, :TILE_SET)})
        else
            if (JR.call(p_kind, :jm_compareTo, [JR.get(this, :BITMAP_FONT)]) == 0) do
            throw({:jreturn, JR.get(this, :BITMAP_FONT)})
        else
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [p_kind, this, JR.get(l_commonStrings, :CONSTRUCTOR)])
            throw({:jexception, JR.exception("RuntimeException", p_kind)})
        end
        end
        end
        end
        end
        end
        end
        end
    end)
  end


  def jm_create(this, p_jsonObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_kind = JR.call(this, :jm_get, [JR.call(p_jsonObject, :jm_getString, [JR.get(this, :KIND)])])
        if (((l_kind == JR.get(this, :ATLAS)) || (l_kind == JR.get(this, :SPINE))) || (l_kind == JR.get(this, :MODEL_3D))) do
            throw({:jreturn, GDResource.jnew(l_kind, p_jsonObject)})
        end
        if (l_kind == JR.get(this, :IMAGE)) do
            throw({:jreturn, GDImageResource.jnew(l_kind, p_jsonObject)})
        else
            if (l_kind == JR.get(this, :AUDIO)) do
            throw({:jreturn, GDAudioResource.jnew(l_kind, p_jsonObject)})
        else
            if (l_kind == JR.get(this, :FONT)) do
            throw({:jreturn, GDFontResource.jnew(l_kind, p_jsonObject)})
        else
            if (l_kind == JR.get(this, :VIDEO)) do
            throw({:jreturn, GDVideoResource.jnew(l_kind, p_jsonObject)})
        else
            if (l_kind == JR.get(this, :JSON)) do
            throw({:jreturn, GDJsonResource.jnew(l_kind, p_jsonObject)})
        else
            if (l_kind == JR.get(this, :TILE_MAP)) do
            throw({:jreturn, GDJsonResource.jnew(l_kind, p_jsonObject)})
        else
            if (l_kind == JR.get(this, :TILE_SET)) do
            throw({:jreturn, GDJsonResource.jnew(l_kind, p_jsonObject)})
        else
            if (l_kind == JR.get(this, :BITMAP_FONT)) do
            throw({:jreturn, GDBitmapFontResource.jnew(l_kind, p_jsonObject)})
        else
            throw({:jexception, JR.exception("RuntimeException", l_kind)})
        end
        end
        end
        end
        end
        end
        end
        end
    end)
  end
end


