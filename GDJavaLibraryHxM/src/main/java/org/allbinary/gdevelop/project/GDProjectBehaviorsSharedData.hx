/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.project;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDProjectBehaviorsSharedData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GDBEHAVIORSHAREDDATA = new GDProjectBehaviorsSharedData(StringUtil.getInstance().NULL_STRING);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GDBEHAVIORSHAREDDATA : GDProjectBehaviorsSharedData;
    private static function get_NULL_GDBEHAVIORSHAREDDATA() : GDProjectBehaviorsSharedData { ensureJavaStaticFields(); return jvalue_NULL_GDBEHAVIORSHAREDDATA; }
    public static var NULL_GDBEHAVIORSHAREDDATA(get, never) : GDProjectBehaviorsSharedData
    #else
    public static final NULL_GDBEHAVIORSHAREDDATA : GDProjectBehaviorsSharedData = new GDProjectBehaviorsSharedData(StringUtil.getInstance().NULL_STRING)
    #end
    ;
    public final type : String;
    public function new(type : String) {
        this.type = type;
    }

}

