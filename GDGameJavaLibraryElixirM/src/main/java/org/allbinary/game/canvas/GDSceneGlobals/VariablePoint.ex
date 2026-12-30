# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.canvas.GDSceneGlobals

# Public field names match the named children in a GDevelop coordinate array. 
defmodule VariablePoint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :X, 0.0)
    JR.put(this, :Y, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_x, p_y) when is_number(p_x) and is_number(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_x, p_y)
    this
  end

  def jinit(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :X, p_x)
        JR.put(this, :Y, p_y)
    end)
  end
end


