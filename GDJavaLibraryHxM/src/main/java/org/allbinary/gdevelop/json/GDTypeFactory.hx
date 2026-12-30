/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDTypeFactory;
    private static function get_instance() : GDTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDTypeFactory
    #else
    private static final instance : GDTypeFactory = new GDTypeFactory()
    #end
    ;
    public static function getInstance() : GDTypeFactory {
        return GDTypeFactory.instance;
    }

    public final STRING : String = "String";
    public final NUMBER : String = "Number";
    public final BOOLEAN : String = "Boolean";
    public final STRUCTURE : String = "Structure";
    public final ARRAY : String = "Array";
    public function get(type : String) : String {
        if (Reflect.compare(this.STRING, type) == 0) {
            return this.STRING;
        } else if (Reflect.compare(this.NUMBER, type) == 0) {
            return this.NUMBER;
        } else if (Reflect.compare(this.BOOLEAN, type) == 0) {
            return this.BOOLEAN;
        } else if (Reflect.compare(this.STRUCTURE, type) == 0) {
            return this.STRUCTURE;
        } else if (Reflect.compare(this.ARRAY, type) == 0) {
            return this.ARRAY;
        }
        return StringUtil.getInstance().NULL_STRING;
    }

    public function isPrimitive(type : String) : Bool {
        if (this.STRING == type) {
            return true;
        } else if (this.NUMBER == type) {
            return true;
        } else if (this.BOOLEAN == type) {
            return true;
        }
        return false;
    }

    public function new() {
    }
}

