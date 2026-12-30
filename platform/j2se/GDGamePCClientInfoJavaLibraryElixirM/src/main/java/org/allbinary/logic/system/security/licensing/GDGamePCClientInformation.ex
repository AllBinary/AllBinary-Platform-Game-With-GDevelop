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
# package org.allbinary.logic.system.security.licensing

defmodule GDGamePCClientInformation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbeClientInformation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_PC_DESC(), do: "PC"
  def jstatic_set_PC_DESC(value), do: JR.static_put(__MODULE__, :PC_DESC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDGamePCClientInformation.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbeClientInformation.jinit(this, JR.str(JR.call(GDGameSoftwareInfo.jm_getInstance(), :jm_getName, [])) <> JR.str(GDGamePCClientInformation.jstatic_PC_DESC()), JR.call(GDGameSoftwareInfo.jm_getInstance(), :jm_getVersion, []), JR.str(JR.call(GDGameSoftwareInfo.jm_getInstance(), :jm_getName, [])) <> JR.str(GDGamePCClientInformation.jstatic_PC_DESC()) <> JR.str(JR.get(CommonSeps.jm_getInstance(), :SPACE)) <> JR.str(JR.call(GDGameSoftwareInfo.jm_getInstance(), :jm_getVersion, [])), JR.call(GDGameSoftwareInfo.jm_getInstance(), :jm_toShortString, []))
        GDGamePCClientInformation.jinitfields(this)
    end)
  end
end


