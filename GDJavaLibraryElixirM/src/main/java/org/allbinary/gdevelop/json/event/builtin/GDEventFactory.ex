# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDEventFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDEventFactory.jnew()) end)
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
    GDEventFactory.jstatic_instance()
  end


  def jm_create(this, p_jsonObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        l_eventTypeFactory = GDEventTypeFactory.jm_getInstance()
        JR.lset(f, :type, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :TYPE)]))
        if ("BuiltinCommonInstructions::JsCode" == JR.lget(f, :type)) do
            throw({:jreturn, GDEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        end
        JR.lset(f, :type, JR.call(l_eventTypeFactory, :jm_get, [JR.lget(f, :type)]))
        if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :COMMENT)) do
            throw({:jreturn, GDCommentEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        else
            if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :FOR_EACH)) do
            throw({:jreturn, GDForEachEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        else
            if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :FOR_EACH_CHILD)) do
            throw({:jreturn, GDForEachChildVariableEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        else
            if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :GROUP)) do
            throw({:jreturn, GDGroupEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        else
            if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :LINK)) do
            throw({:jreturn, GDLinkEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        else
            if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :REPEAT)) do
            throw({:jreturn, GDRepeatEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        else
            if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :STANDARD)) do
            throw({:jreturn, GDStandardEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        else
            if (JR.lget(f, :type) == JR.get(l_eventTypeFactory, :WHILE)) do
            throw({:jreturn, GDWhileEvent.jnew(JR.lget(f, :type), p_jsonObject)})
        end
        end
        end
        end
        end
        end
        end
        end
        throw({:jreturn, GDEvent.jstatic_NULL_GDEVENT()})
    end)
  end
end


