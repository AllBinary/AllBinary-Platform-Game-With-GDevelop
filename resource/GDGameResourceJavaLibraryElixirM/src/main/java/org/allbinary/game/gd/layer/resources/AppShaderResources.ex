# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.gd.layer.resources

defmodule AppShaderResources do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AppShaderResources.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER, nil)
    JR.put(this, :LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER, nil)
    JR.put(this, :VERTEX_ARRAY, nil)
    JR.put(this, :FRAGMENT_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER, "like2_fixed_pipeline_lighting_vertex_shader_glsl")
        JR.rput(this, :LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER, "like2_fixed_pipeline_lighting_fragment_shader_glsl")
        JR.rput(this, :VERTEX_ARRAY, JR.afrom([JR.get(this, :LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER)]))
        JR.rput(this, :FRAGMENT_ARRAY, JR.afrom([JR.get(this, :LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER)]))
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
    AppShaderResources.jstatic_instance()
  end


  def jm_getVertexShader(this, p_shaderIndex) when is_integer(p_shaderIndex) do
    _ = this
    JR.aget(JR.get(this, :VERTEX_ARRAY), p_shaderIndex)
  end


  def jm_getFragmentShader(this, p_shaderIndex) when is_integer(p_shaderIndex) do
    _ = this
    JR.aget(JR.get(this, :FRAGMENT_ARRAY), p_shaderIndex)
  end
end


