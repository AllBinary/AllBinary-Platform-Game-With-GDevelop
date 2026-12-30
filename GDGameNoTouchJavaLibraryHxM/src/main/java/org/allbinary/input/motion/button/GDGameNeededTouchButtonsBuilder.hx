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
package org.allbinary.input.motion.button;

import org.allbinary.input.motion.button.BaseTouchInput;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.input.gyro.SensorGameUpdateProcessor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDGameNeededTouchButtonsBuilder extends BaseTouchInput {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDGameNeededTouchButtonsBuilder();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instance : GDGameNeededTouchButtonsBuilder;
    private static function get_instance() : GDGameNeededTouchButtonsBuilder { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDGameNeededTouchButtonsBuilder
    #else
    private static final instance : GDGameNeededTouchButtonsBuilder = new GDGameNeededTouchButtonsBuilder()
    #end
    ;
    public static function getInstance(sensorGameUpdateProcessor : SensorGameUpdateProcessor) : BaseTouchInput {
        return GDGameNeededTouchButtonsBuilder.instance;
    }

    public function build() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "build");
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }
}

