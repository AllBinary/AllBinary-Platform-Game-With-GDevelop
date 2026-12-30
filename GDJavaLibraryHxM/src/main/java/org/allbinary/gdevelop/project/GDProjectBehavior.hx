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
class GDProjectBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GDBEHAVIOR = new GDProjectBehavior(StringUtil.getInstance().NULL_STRING);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GDBEHAVIOR : GDProjectBehavior;
    private static function get_NULL_GDBEHAVIOR() : GDProjectBehavior { ensureJavaStaticFields(); return jvalue_NULL_GDBEHAVIOR; }
    public static var NULL_GDBEHAVIOR(get, never) : GDProjectBehavior
    #else
    public static final NULL_GDBEHAVIOR : GDProjectBehavior = new GDProjectBehavior(StringUtil.getInstance().NULL_STRING)
    #end
    ;
    public final type : String;
    public function new(type : String) {
        this.type = type;
    }

}

