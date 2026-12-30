/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDVariableNameUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDVariableNameUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDVariableNameUtil;
    private static function get_instance() : GDVariableNameUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDVariableNameUtil
    #else
    private static final instance : GDVariableNameUtil = new GDVariableNameUtil()
    #end
    ;
    public static function getInstance() : GDVariableNameUtil {
        return GDVariableNameUtil.instance;
    }

    public final NOT_FOUND : Any = NullUtil.getInstance().NULL_OBJECT;
    public function new() {
    }

    public function convert(...args : Dynamic) : Dynamic {
        if (args.length == 2 && Std.isOfType(args[0], Int)) {
            return this.convert_int_Any(args[0], args[1]);
        }
        if (args.length == 2 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.convert_long_Any(args[0], args[1]);
        }
        if (args.length == 2 && Std.isOfType(args[0], Float)) {
            return this.convert_float_Any(args[0], args[1]);
        }
        if (args.length == 2 && Std.isOfType(args[0], Float)) {
            return this.convert_double_Any(args[0], args[1]);
        }
        if (args.length == 2 && Std.isOfType(args[0], Bool)) {
            return this.convert_boolean_Any(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.convert_String_Any(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: convert");
    }

    public function convert_int_Any(old : Int, value : Any) : Int {
        return (jre.lang.JavaObject.isNumber(value) ? jre.lang.JavaObject.intValue(((cast value : Dynamic))) : old);
    }

    public function convert_long_Any(old : haxe.Int64, value : Any) : haxe.Int64 {
        return (jre.lang.JavaObject.isNumber(value) ? jre.lang.JavaObject.longValue(((cast value : Dynamic))) : old);
    }

    public function convert_float_Any(old : Float, value : Any) : Float {
        return (jre.lang.JavaObject.isNumber(value) ? jre.lang.JavaObject.floatValue(((cast value : Dynamic))) : old);
    }

    public function convert_double_Any(old : Float, value : Any) : Float {
        return (jre.lang.JavaObject.isNumber(value) ? jre.lang.JavaObject.doubleValue(((cast value : Dynamic))) : old);
    }

    public function convert_boolean_Any(old : Bool, value : Any) : Bool {
        return (Std.isOfType(value, Bool) ? jre.lang.JavaObject.booleanValue(((cast value : Null<Bool>))) : old);
    }

    public function arrayValue<T>(current : T, value : Any) : T {
        if (value != null && std.Type.getClass(current) == std.Type.getClass(value)) {
            return (cast value : T);
        }
        return current;
    }

    public function convert_String_Any(old : String, value : Any) : String {
        return Std.string(value);
    }

}

