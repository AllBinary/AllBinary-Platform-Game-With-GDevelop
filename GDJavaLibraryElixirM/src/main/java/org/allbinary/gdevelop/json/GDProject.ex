# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDProject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_load), do: JSONObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :LOAD, nil)
    JR.put(this, :OBJECTS, nil)
    JR.put(this, :VARIABLES, nil)
    JR.put(this, :LAYOUTS, nil)
    JR.put(this, :EXTERNAL_LAYOUT, nil)
    JR.put(this, :gdIde, nil)
    JR.put(this, :packageName, nil)
    JR.put(this, :name, nil)
    JR.put(this, :version, nil)
    JR.put(this, :gameResolutionSize, nil)
    JR.put(this, :maxFPS, 0)
    JR.put(this, :minFPS, 0)
    JR.put(this, :verticalSyncActivatedByDefault, false)
    JR.put(this, :scaleMode, nil)
    JR.put(this, :adaptGameResolutionAtRuntime, false)
    JR.put(this, :sizeOnStartupMode, nil)
    JR.put(this, :projectUuid, nil)
    JR.put(this, :resourcesManager, nil)
    JR.put(this, :objectList, nil)
    JR.put(this, :variableList, nil)
    JR.put(this, :layoutList, nil)
    JR.put(this, :externalLayoutList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :LOAD, "load")
        JR.rput(this, :OBJECTS, "GDObjects: ")
        JR.rput(this, :VARIABLES, "GDVariables: ")
        JR.rput(this, :LAYOUTS, "GDLayouts: ")
        JR.rput(this, :EXTERNAL_LAYOUT, "GDExternalLayouts: ")
        JR.rput(this, :gdIde, GDIde.jnew())
        JR.rput(this, :packageName, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :version, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :gameResolutionSize, RectangleFactory.jstatic_SINGLETON())
        
        
        
        JR.rput(this, :scaleMode, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        
        JR.rput(this, :sizeOnStartupMode, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :projectUuid, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :resourcesManager, GDResourcesManager.jstatic_NULL_GDRESOURCEMANAGER())
        JR.rput(this, :objectList, BasicArrayListD.jnew())
        JR.rput(this, :variableList, BasicArrayListD.jnew())
        JR.rput(this, :layoutList, BasicArrayListD.jnew())
        JR.rput(this, :externalLayoutList, BasicArrayListD.jnew())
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


  def jm_load(this, p_gameAsConfiguration) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.call(JR.get(this, :gdIde), :jm_load, [p_gameAsConfiguration])
        l_properties = JR.call(p_gameAsConfiguration, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :PROPERTIES)])
        JR.rput(this, :packageName, JR.call(l_properties, :jm_getString, [JR.get(l_gdProjectStrings, :PACKAGE_NAME)]))
        JR.rput(this, :name, JR.call(l_properties, :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
        JR.rput(this, :version, JR.call(l_properties, :jm_getString, [JR.get(l_gdProjectStrings, :VERSION)]))
        l_width = JR.call(l_properties, :jm_getInt, [JR.get(l_gdProjectStrings, :WINDOW_WIDTH)])
        l_height = JR.call(l_properties, :jm_getInt, [JR.get(l_gdProjectStrings, :WINDOW_HEIGHT)])
        JR.rput(this, :gameResolutionSize, GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), l_width, l_height))
        JR.put(this, :maxFPS, JR.call(l_properties, :jm_getInt, [JR.get(l_gdProjectStrings, :MAX_FPS)]))
        JR.put(this, :minFPS, JR.call(l_properties, :jm_getInt, [JR.get(l_gdProjectStrings, :MIN_FPS)]))
        JR.put(this, :verticalSyncActivatedByDefault, JR.call(l_properties, :jm_getBoolean, [JR.get(l_gdProjectStrings, :VERTICAL_SYNC)]))
        JR.rput(this, :scaleMode, JR.call(l_properties, :jm_getString, [JR.get(l_gdProjectStrings, :SCALE_MODE)]))
        JR.put(this, :adaptGameResolutionAtRuntime, (JR.call(l_properties, :jm_has, [JR.get(l_gdProjectStrings, :ADAPT_GAME_RESOLUTION_AT_RUNTIME)]) && JR.call(l_properties, :jm_getBoolean, [JR.get(l_gdProjectStrings, :ADAPT_GAME_RESOLUTION_AT_RUNTIME)])))
        JR.rput(this, :sizeOnStartupMode, JR.call(l_properties, :jm_getString, [JR.get(l_gdProjectStrings, :SIZE_ON_STARTUP_MODE)]))
        JR.rput(this, :projectUuid, (if JR.call(l_properties, :jm_has, [JR.get(l_gdProjectStrings, :PROJECT_UUID)]), do: JR.call(l_properties, :jm_getString, [JR.get(l_gdProjectStrings, :PROJECT_UUID)]), else: JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        l_resourceJSONObject = JR.call(p_gameAsConfiguration, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :RESOURCES)])
        JR.rput(this, :resourcesManager, GDResourcesManager.jnew(l_resourceJSONObject))
        l_objectFactory = GDObjectFactory.jm_getInstance()
        l_objectJSONArray = JR.call(p_gameAsConfiguration, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :OBJECTS)])
        JR.lset(f, :size, JR.call(l_objectJSONArray, :jm_length, []))
        JR.lset(f, :objectJSONObject, nil)
        (jloop_n69653 = fn jloop_n69653, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :objectJSONObject, JR.call(l_objectJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :objectList), :jm_add, [JR.call(l_objectFactory, :jm_create, [JR.lget(f, :objectJSONObject)])])
            jloop_n69653.(jloop_n69653, JR.int32(l_index + 1))
          end
        end
        jloop_n69653.(jloop_n69653, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :OBJECTS)) <> JR.str(JR.call(JR.get(this, :objectList), :jm_size, [])), this, JR.get(this, :LOAD)])
        l_variableJSONArray = JR.call(p_gameAsConfiguration, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :VARIABLES)])
        JR.lset(f, :size, JR.call(l_variableJSONArray, :jm_length, []))
        (jloop_n70001 = fn jloop_n70001, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(JR.get(this, :variableList), :jm_add, [GDVariable.jnew(JR.call(l_variableJSONArray, :jm_getJSONObject, [l_index]))])
            jloop_n70001.(jloop_n70001, JR.int32(l_index + 1))
          end
        end
        jloop_n70001.(jloop_n70001, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :VARIABLES)) <> JR.str(JR.call(JR.get(this, :variableList), :jm_size, [])), this, JR.get(this, :LOAD)])
        l_layoutsJSONArray = JR.call(p_gameAsConfiguration, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :LAYOUTS)])
        JR.lset(f, :size, JR.call(l_layoutsJSONArray, :jm_length, []))
        (jloop_n70320 = fn jloop_n70320, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :objectJSONObject, JR.call(l_layoutsJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :layoutList), :jm_add, [GDLayout.jnew(JR.lget(f, :objectJSONObject))])
            jloop_n70320.(jloop_n70320, JR.int32(l_index + 1))
          end
        end
        jloop_n70320.(jloop_n70320, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :LAYOUTS)) <> JR.str(JR.call(JR.get(this, :layoutList), :jm_size, [])), this, JR.get(this, :LOAD)])
        l_externalLayoutsJSONArray = JR.call(p_gameAsConfiguration, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EXTERNAL_LAYOUTS)])
        JR.lset(f, :size, JR.call(l_externalLayoutsJSONArray, :jm_length, []))
        (jloop_n70664 = fn jloop_n70664, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :objectJSONObject, JR.call(l_externalLayoutsJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :externalLayoutList), :jm_add, [GDExternalLayout.jnew(JR.lget(f, :objectJSONObject))])
            jloop_n70664.(jloop_n70664, JR.int32(l_index + 1))
          end
        end
        jloop_n70664.(jloop_n70664, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :EXTERNAL_LAYOUT)) <> JR.str(JR.call(JR.get(this, :externalLayoutList), :jm_size, [])), this, JR.get(this, :LOAD)])
    end)
  end
end


