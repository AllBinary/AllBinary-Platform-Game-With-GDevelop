/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
package org.allbinary.logic.system.security.licensing;

import org.allbinary.string.CommonSeps;
import org.allbinary.game.canvas.GDGameSoftwareInfo;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDGamePCClientInformation extends AbeClientInformation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDGamePCClientInformation();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDGamePCClientInformation;
    private static function get_instance() : GDGamePCClientInformation { ensureJavaStaticFields(); return jvalue_instance; }
    public static var instance(get, never) : GDGamePCClientInformation
    #else
    public static final instance : GDGamePCClientInformation = new GDGamePCClientInformation()
    #end
    ;
    private static final PC_DESC : String = "PC";
    public function new() {
        super(GDGameSoftwareInfo.getInstance().getName() + jre.lang.JavaField.text(GDGamePCClientInformation.PC_DESC), GDGameSoftwareInfo.getInstance().getVersion(), GDGameSoftwareInfo.getInstance().getName() + jre.lang.JavaField.text(GDGamePCClientInformation.PC_DESC) + jre.lang.JavaField.text(CommonSeps.getInstance().SPACE) + GDGameSoftwareInfo.getInstance().getVersion(), GDGameSoftwareInfo.getInstance().toShortString());
    }

}

