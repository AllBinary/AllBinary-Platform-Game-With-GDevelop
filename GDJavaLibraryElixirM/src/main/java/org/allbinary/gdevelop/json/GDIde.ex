# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDIde do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_load), do: JSONObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :major, 0)
    JR.put(this, :minor, 0)
    JR.put(this, :build, 0)
    JR.put(this, :revision, 0)
    JR.put(this, :author, nil)
    JR.put(this, :packageName, nil)
    JR.put(this, :orientation, nil)
    JR.put(this, :folderProject, false)
    JR.put(this, :latestCompilationDirectory, nil)
    JR.put(this, :platformSpecificAssets, nil)
    JR.put(this, :loadingScreen, nil)
    JR.put(this, :extensionProperties, nil)
    JR.put(this, :currentPlatformName, nil)
    JR.put(this, :platforms, nil)
    JR.put(this, :objectsGroups, nil)
    JR.put(this, :externalEvents, nil)
    JR.put(this, :eventsFunctionsExtensions, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :author, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :packageName, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :orientation, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        
        JR.rput(this, :latestCompilationDirectory, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :platformSpecificAssets, JSONObject.jstatic_NULL_JSONOBJECT())
        JR.rput(this, :loadingScreen, JSONObject.jstatic_NULL_JSONOBJECT())
        JR.rput(this, :extensionProperties, JSONArray.jstatic_NULL_JSONARRAY())
        JR.rput(this, :currentPlatformName, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :platforms, JSONArray.jstatic_NULL_JSONARRAY())
        JR.rput(this, :objectsGroups, JSONArray.jstatic_NULL_JSONARRAY())
        JR.rput(this, :externalEvents, JSONArray.jstatic_NULL_JSONARRAY())
        JR.rput(this, :eventsFunctionsExtensions, JSONArray.jstatic_NULL_JSONARRAY())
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
      _ = nil
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        l_versionJSONObject = JR.call(p_gameAsConfiguration, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :GD_VERSION)])
        JR.put(this, :major, JR.call(l_versionJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :MAJOR)]))
        JR.put(this, :minor, JR.call(l_versionJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :MINOR)]))
        JR.put(this, :build, JR.call(l_versionJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :BUILD)]))
        JR.put(this, :revision, JR.call(l_versionJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :REVISION)]))
        l_propertiesJSONObject = JR.call(p_gameAsConfiguration, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :PROPERTIES)])
        JR.rput(this, :author, JR.call(l_propertiesJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :AUTHOR)]))
        JR.rput(this, :packageName, JR.call(l_propertiesJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :PACKAGE_NAME)]))
        JR.rput(this, :orientation, JR.call(l_propertiesJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :ORIENTATION)]))
        JR.put(this, :folderProject, JR.call(l_propertiesJSONObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :FOLDER_PROJECT)]))
        JR.rput(this, :latestCompilationDirectory, JR.call(l_propertiesJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :LATEST_COMPILATION_DIRECTORY)]))
        JR.rput(this, :platformSpecificAssets, JR.call(l_propertiesJSONObject, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :PLATFORM_SPECIFIC_ASSETS)]))
        JR.rput(this, :loadingScreen, JR.call(l_propertiesJSONObject, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :LOADING_SCREEN)]))
        JR.rput(this, :extensionProperties, (if JR.call(l_propertiesJSONObject, :jm_has, [JR.get(l_gdProjectStrings, :EXTENSION_PROPERTIES)]), do: JR.call(l_propertiesJSONObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EXTENSION_PROPERTIES)]), else: JSONArray.jstatic_NULL_JSONARRAY()))
        JR.rput(this, :currentPlatformName, JR.call(l_propertiesJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :CURRENT_PLATFORM)]))
        JR.rput(this, :platforms, JR.call(l_propertiesJSONObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :PLATFORMS)]))
        JR.rput(this, :objectsGroups, JR.call(p_gameAsConfiguration, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :OBJECT_GROUPS)]))
        JR.rput(this, :externalEvents, JR.call(p_gameAsConfiguration, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EXTERNAL_EVENTS)]))
        JR.rput(this, :eventsFunctionsExtensions, JR.call(p_gameAsConfiguration, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EVENTS_FUNCTIONS_EXTENSIONS)]))
    end)
  end
end


