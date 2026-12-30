# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_create), do: JSONObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDObjectFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SPRITE, nil)
    JR.put(this, :TILE_MAP, nil)
    JR.put(this, :PARTICLE_SYSTEM_PARTICLE_EMITTER, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :SPRITE, "Sprite")
        JR.rput(this, :TILE_MAP, "TileMap::TileMap")
        JR.rput(this, :PARTICLE_SYSTEM_PARTICLE_EMITTER, "ParticleSystem::ParticleEmitter")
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
    GDObjectFactory.jstatic_instance()
  end


  def jm_create(this, p_jsonObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        l_type = JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :TYPE)])
        if (JR.call(l_type, :jm_compareTo, [JR.get(this, :SPRITE)]) == 0) do
            throw({:jreturn, GDSpriteObject.jnew(JR.get(this, :SPRITE), p_jsonObject)})
        else
            if (JR.call(l_type, :jm_compareTo, [JR.get(this, :PARTICLE_SYSTEM_PARTICLE_EMITTER)]) == 0) do
            throw({:jreturn, GDParticleSystemParticleEmitterObject.jnew(JR.get(this, :PARTICLE_SYSTEM_PARTICLE_EMITTER), p_jsonObject)})
        else
            if (JR.call(l_type, :jm_compareTo, [JR.get(this, :TILE_MAP)]) == 0) do
            throw({:jreturn, GDTileMapObject.jnew(JR.get(this, :TILE_MAP), p_jsonObject)})
        else
            throw({:jreturn, GDObject.jnew(l_type, p_jsonObject)})
        end
        end
        end
    end)
  end
end


