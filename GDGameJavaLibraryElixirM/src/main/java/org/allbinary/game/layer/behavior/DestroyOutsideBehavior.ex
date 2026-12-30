#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer.behavior

defmodule DestroyOutsideBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    GDBehavior.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_process(this, p_gameLayerList, p_index, p_graphics) when is_integer(p_index) do
    _ = this
    JR.call(this, :jm_process, [p_gameLayerList, p_index, p_graphics, 0])
  end

  def jm_process(this, a1, a2, a3), do: JR.scall(GDBehavior, :jm_process, [this, a1, a2, a3])


  def jm_process(this, p_gameLayerList, p_index, p_graphics, p_border) when is_integer(p_index) and is_number(p_border) do
    p_border = p_border * 1.0
    _ = this
    JR.call(this, :jm_process, [p_gameLayerList, p_index, p_graphics, p_border, JR.call(this, :jm_SceneWindowWidth, []), JR.call(this, :jm_SceneWindowHeight, [])])
  end

  def jm_process(this, a1, a2, a3, a4), do: JR.scall(GDBehavior, :jm_process, [this, a1, a2, a3, a4])


  def jm_process(this, p_gameLayerList, p_index, p_graphics, p_border, p_sceneWidth, p_sceneHeight) when is_integer(p_index) and is_number(p_border) and is_integer(p_sceneWidth) and is_integer(p_sceneHeight) do
    p_border = p_border * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameLayer = JR.call(p_gameLayerList, :jm_get, [p_index])
        l_gdObject = JR.get(l_gameLayer, :gdObject)
        if (l_gdObject == nil) do
            throw({:jreturn, false})
        end
        if ((JR.get(l_gdObject, :xP) * 1.0) > ((JR.int32(p_sceneWidth + JR.call(l_gdObject, :jm_Width, [p_graphics])) * 1.0) + p_border)) do
            throw({:jreturn, true})
        end
        if ((JR.get(l_gdObject, :yP) * 1.0) > ((JR.int32(p_sceneHeight + JR.call(l_gdObject, :jm_Height, [p_graphics])) * 1.0) + p_border)) do
            throw({:jreturn, true})
        end
        if ((JR.int32(JR.get(l_gdObject, :yP) + JR.call(l_gdObject, :jm_Height, [p_graphics])) * 1.0) < -p_border) do
            throw({:jreturn, true})
        end
        if ((JR.int32(JR.get(l_gdObject, :xP) + JR.call(l_gdObject, :jm_Width, [p_graphics])) * 1.0) < -p_border) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_process(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GDBehavior, :jm_process, [this, a1, a2, a3, a4, a5, a6])


  def jm_SceneWindowWidth(this) do
    _ = this
    JR.call(JR.get(this, :gdUtil), :jm_SceneWindowWidth, [])
  end


  def jm_SceneWindowHeight(this) do
    _ = this
    JR.call(JR.get(this, :gdUtil), :jm_SceneWindowHeight, [])
  end
end


