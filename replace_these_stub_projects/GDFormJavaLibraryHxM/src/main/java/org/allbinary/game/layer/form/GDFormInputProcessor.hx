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
package org.allbinary.game.layer.form;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDFormInputProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDFormInputProcessor();
            jvalue_gdForm = new GDForm();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDFormInputProcessor;
    private static function get_instance() : GDFormInputProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDFormInputProcessor
    #else
    private static final instance : GDFormInputProcessor = new GDFormInputProcessor()
    #end
    ;
    #if cpp
    private static var jvalue_gdForm : GDForm;
    private static function get_gdForm() : GDForm { ensureJavaStaticFields(); return jvalue_gdForm; }
    public static var gdForm(get, never) : GDForm
    #else
    public static final gdForm : GDForm = new GDForm()
    #end
    ;
    public static function getInstance() : GDFormInputProcessor {
        return GDFormInputProcessor.instance;
    }

    public function append(gdFormInput : GDFormInput) : Void {
    }

    public function open() : Void {
    }

    public function close() : Void {
    }

    public function reset() : Void {
    }

    public function new() {
    }
}

