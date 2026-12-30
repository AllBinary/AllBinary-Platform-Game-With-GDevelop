/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDEventTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDEventTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDEventTypeFactory;
    private static function get_instance() : GDEventTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDEventTypeFactory
    #else
    private static final instance : GDEventTypeFactory = new GDEventTypeFactory()
    #end
    ;
    public static function getInstance() : GDEventTypeFactory {
        return GDEventTypeFactory.instance;
    }

    public final COMMENT : String = "BuiltinCommonInstructions::Comment";
    public final FOR_EACH : String = "BuiltinCommonInstructions::ForEach";
    public final FOR_EACH_CHILD : String = "BuiltinCommonInstructions::ForEachChild";
    public final GROUP : String = "BuiltinCommonInstructions::Group";
    public final LINK : String = "BuiltinCommonInstructions::Link";
    public final REPEAT : String = "BuiltinCommonInstructions::Repeat";
    public final STANDARD : String = "BuiltinCommonInstructions::Standard";
    public final WHILE : String = "BuiltinCommonInstructions::While";
    public function get(type : String) : String {
        if (Reflect.compare(type, this.COMMENT) == 0) {
            return this.COMMENT;
        } else if (Reflect.compare(type, this.FOR_EACH) == 0) {
            return this.FOR_EACH;
        } else if ((this.FOR_EACH_CHILD == type) || ("BuiltinCommonInstructions::ForEachChildVariable" == type)) {
            return this.FOR_EACH_CHILD;
        } else if (Reflect.compare(type, this.GROUP) == 0) {
            return this.GROUP;
        } else if (Reflect.compare(type, this.LINK) == 0) {
            return this.LINK;
        } else if (Reflect.compare(type, this.REPEAT) == 0) {
            return this.REPEAT;
        } else if (Reflect.compare(type, this.STANDARD) == 0) {
            return this.STANDARD;
        } else if (Reflect.compare(type, this.WHILE) == 0) {
            return this.WHILE;
        }
        return StringUtil.getInstance().NULL_STRING;
    }

    public function new() {
    }
}

