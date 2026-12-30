/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.logic.string.StringUtil;
import org.json.JSONObject;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDEvent {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GDEVENT = new GDEvent(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GDEVENT : GDEvent;
    private static function get_NULL_GDEVENT() : GDEvent { ensureJavaStaticFields(); return jvalue_NULL_GDEVENT; }
    public static var NULL_GDEVENT(get, never) : GDEvent
    #else
    public static final NULL_GDEVENT : GDEvent = new GDEvent(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT)
    #end
    ;
    public final type : String;
    public function new(type : String, jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.type = type;
    }

}

