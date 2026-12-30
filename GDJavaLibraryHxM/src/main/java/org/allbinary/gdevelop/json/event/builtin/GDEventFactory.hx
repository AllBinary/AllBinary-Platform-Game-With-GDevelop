/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.gdevelop.json.event.GDEvent;
import org.json.JSONObject;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDEventFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDEventFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDEventFactory;
    private static function get_instance() : GDEventFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDEventFactory
    #else
    private static final instance : GDEventFactory = new GDEventFactory()
    #end
    ;
    public static function getInstance() : GDEventFactory {
        return GDEventFactory.instance;
    }

    public function create(jsonObject : JSONObject) : GDEvent {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final eventTypeFactory : GDEventTypeFactory = GDEventTypeFactory.getInstance();
        var type : String = jsonObject.getString(gdProjectStrings.TYPE);
        if (("BuiltinCommonInstructions::JsCode" == type)) {
            return new GDEvent(type, jsonObject);
        }
        type = eventTypeFactory.get(type);
        if (type == eventTypeFactory.COMMENT) {
            return new GDCommentEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH) {
            return new GDForEachEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH_CHILD) {
            return new GDForEachChildVariableEvent(type, jsonObject);
        } else if (type == eventTypeFactory.GROUP) {
            return new GDGroupEvent(type, jsonObject);
        } else if (type == eventTypeFactory.LINK) {
            return new GDLinkEvent(type, jsonObject);
        } else if (type == eventTypeFactory.REPEAT) {
            return new GDRepeatEvent(type, jsonObject);
        } else if (type == eventTypeFactory.STANDARD) {
            return new GDStandardEvent(type, jsonObject);
        } else if (type == eventTypeFactory.WHILE) {
            return new GDWhileEvent(type, jsonObject);
        }
        return GDEvent.NULL_GDEVENT;
    }

    public function new() {
    }
}

