/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDIncludeConfigFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDIncludeConfigFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDIncludeConfigFactory;
    private static function get_instance() : GDIncludeConfigFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDIncludeConfigFactory
    #else
    private static final instance : GDIncludeConfigFactory = new GDIncludeConfigFactory()
    #end
    ;
    public static function getInstance() : GDIncludeConfigFactory {
        return GDIncludeConfigFactory.instance;
    }

    public final INCLUDE_ALL : Int = 0;
    public final INCLUDE_EVENTS_GROUP : Int = 1;
    public function new() {
    }
}

