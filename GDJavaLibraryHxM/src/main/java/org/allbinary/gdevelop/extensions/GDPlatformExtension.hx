/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions;

import org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata;
import org.allbinary.gdevelop.project.GDProjectBehavior;
import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDPlatformExtension extends GDBehaviorMetadata {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDPlatformExtension();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDPlatformExtension;
    private static function get_instance() : GDPlatformExtension { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDPlatformExtension
    #else
    private static final instance : GDPlatformExtension = new GDPlatformExtension()
    #end
    ;
    public static function getInstance() : GDPlatformExtension {
        return GDPlatformExtension.instance;
    }

    public final NAMESPACE_SEP : String = "::";
    public function new() {
        super(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA);
    }

}

