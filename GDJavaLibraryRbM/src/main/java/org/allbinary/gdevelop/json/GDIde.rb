# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json

class GDIde
    attr_accessor :major, :minor, :build, :revision, :author, :packageName, :orientation, :folderProject, :latestCompilationDirectory, :platformSpecificAssets, :loadingScreen, :extensionProperties, :currentPlatformName, :platforms, :objectsGroups, :externalEvents, :eventsFunctionsExtensions

    def jfields_org_allbinary_gdevelop_json_GDIde
        @major = 0 unless instance_variable_defined?(:@major)
        @minor = 0 unless instance_variable_defined?(:@minor)
        @build = 0 unless instance_variable_defined?(:@build)
        @revision = 0 unless instance_variable_defined?(:@revision)
        @author = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @packageName = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @orientation = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @folderProject = false unless instance_variable_defined?(:@folderProject)
        @latestCompilationDirectory = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @platformSpecificAssets = ::Org::Json::JSONObject::NULL_JSONOBJECT
        @loadingScreen = ::Org::Json::JSONObject::NULL_JSONOBJECT
        @extensionProperties = ::Org::Json::JSONArray::NULL_JSONARRAY
        @currentPlatformName = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @platforms = ::Org::Json::JSONArray::NULL_JSONARRAY
        @objectsGroups = ::Org::Json::JSONArray::NULL_JSONARRAY
        @externalEvents = ::Org::Json::JSONArray::NULL_JSONARRAY
        @eventsFunctionsExtensions = ::Org::Json::JSONArray::NULL_JSONARRAY
    end

    def initialize
        jfields_org_allbinary_gdevelop_json_GDIde
    end
    

    # throws JSONException
    def load(gameAsConfiguration)
        gdProjectStrings = GDProjectStrings.getInstance()
        versionJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION)
        @major = versionJSONObject.getInt(gdProjectStrings.MAJOR)
        @minor = versionJSONObject.getInt(gdProjectStrings.MINOR)
        @build = versionJSONObject.getInt(gdProjectStrings.BUILD)
        @revision = versionJSONObject.getInt(gdProjectStrings.REVISION)
        propertiesJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        @author = propertiesJSONObject.getString(gdProjectStrings.AUTHOR)
        @packageName = propertiesJSONObject.getString(gdProjectStrings.PACKAGE_NAME)
        @orientation = propertiesJSONObject.getString(gdProjectStrings.ORIENTATION)
        @folderProject = propertiesJSONObject.getBoolean(gdProjectStrings.FOLDER_PROJECT)
        @latestCompilationDirectory = propertiesJSONObject.getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
        @platformSpecificAssets = propertiesJSONObject.getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
        @loadingScreen = propertiesJSONObject.getJSONObject(gdProjectStrings.LOADING_SCREEN)
        @extensionProperties = (propertiesJSONObject.has(gdProjectStrings.EXTENSION_PROPERTIES) ? propertiesJSONObject.getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) : ::Org::Json::JSONArray::NULL_JSONARRAY)
        @currentPlatformName = propertiesJSONObject.getString(gdProjectStrings.CURRENT_PLATFORM)
        @platforms = propertiesJSONObject.getJSONArray(gdProjectStrings.PLATFORMS)
        @objectsGroups = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
        @externalEvents = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_EVENTS)
        @eventsFunctionsExtensions = gameAsConfiguration.getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONException, "org/json/JSONException" unless const_defined?(:JSONException, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

end; end; end; end

