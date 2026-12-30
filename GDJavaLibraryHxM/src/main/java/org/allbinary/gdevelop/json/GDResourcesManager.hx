/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.gdevelop.json.resource.GDResourceFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDResourcesManager {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GDRESOURCEMANAGER = new GDResourcesManager(JSONObject.NULL_JSONOBJECT);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GDRESOURCEMANAGER : GDResourcesManager;
    private static function get_NULL_GDRESOURCEMANAGER() : GDResourcesManager { ensureJavaStaticFields(); return jvalue_NULL_GDRESOURCEMANAGER; }
    public static var NULL_GDRESOURCEMANAGER(get, never) : GDResourcesManager
    #else
    public static final NULL_GDRESOURCEMANAGER : GDResourcesManager = new GDResourcesManager(JSONObject.NULL_JSONOBJECT)
    #end
    ;
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final RESOURCES : String = "GDResources: ";
    public final resourceList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        if ((cast jsonObject : Dynamic) == JSONObject.NULL_JSONOBJECT) {
        } else {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
            final resourceFactory : GDResourceFactory = GDResourceFactory.getInstance();
            final conditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
            var size : Int = conditionJSONArray.length();
            var nextJSONObject : JSONObject = null;
            for (index in 0...size) {
                nextJSONObject = conditionJSONArray.getJSONObject(index);
                this.resourceList.add(resourceFactory.create(nextJSONObject));
            }
            this.logUtil.putF(this.RESOURCES + this.resourceList.size(), this, commonStrings.CONSTRUCTOR);
        }
    }

}

