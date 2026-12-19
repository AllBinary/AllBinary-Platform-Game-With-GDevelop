/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDResourcesManager is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDResourcesManager" }

    static NULL_GDRESOURCEMANAGER {
    if (__NULL_GDRESOURCEMANAGER_set == null) {
      __NULL_GDRESOURCEMANAGER_set = true
      __NULL_GDRESOURCEMANAGER = GDResourcesManager.new(JSONObject.NULL_JSONOBJECT)
    }
    return __NULL_GDRESOURCEMANAGER
  }
  static NULL_GDRESOURCEMANAGER=(value) {
    __NULL_GDRESOURCEMANAGER_set = true
    __NULL_GDRESOURCEMANAGER = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  RESOURCES { _RESOURCES }
  RESOURCES=(value) { _RESOURCES = value }
  resourceList { _resourceList }
  resourceList=(value) { _resourceList = value }

  initZeroes_GDResourcesManager() {
    _logUtil = null
    _RESOURCES = null
    _resourceList = null
  }
  initFields_GDResourcesManager() {
        _logUtil = LogUtil.getInstance()
        _RESOURCES = "GDResources: "
        _resourceList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDResourcesManager()
        super()
        initFields_GDResourcesManager()
        if ((jsonObject == JSONObject.NULL_JSONOBJECT)) {
        } else {
            var commonStrings = CommonStrings.getInstance()
            var gdProjectStrings = GDProjectStrings.getInstance()
            var resourceFactory = GDResourceFactory.getInstance()
            var conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
            var size = JR.length(conditionJSONArray)
            var nextJSONObject = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                nextJSONObject = conditionJSONArray.getJSONObject(index)
                _resourceList.add(resourceFactory.create(nextJSONObject))
                }
            }
            _logUtil.putF(JR.str(_RESOURCES) + JR.str(_resourceList.size()), this, commonStrings.CONSTRUCTOR)
        }
    }
}

import "../../../../org/allbinary/gdevelop/json/resource/GDResourceFactory" for GDResourceFactory
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/json/JSONObject" for JSONObject
import "./GDProjectStrings" for GDProjectStrings

