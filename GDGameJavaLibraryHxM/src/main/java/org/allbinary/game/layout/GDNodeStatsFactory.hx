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
package org.allbinary.game.layout;

import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDNodeStatsFactory extends BaseGDNodeStats {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BaseGDNodeStats();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BaseGDNodeStats;
    private static function get_instance() : BaseGDNodeStats { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BaseGDNodeStats
    #else
    private static final instance : BaseGDNodeStats = new BaseGDNodeStats()
    #end
    ;
    public static function getInstance() : BaseGDNodeStats {
        return GDNodeStatsFactory.instance;
    }

    private final callCountGDNodeStats : CallCountGDNodeStats;
    private final callStackGDNodeStats : CallStackGDNodeStats;
    public override function reset() : Void {
        this.callCountGDNodeStats.reset();
        this.callStackGDNodeStats.reset();
    }

    public override function push(index : Int, name : Int) : Void {
        this.callCountGDNodeStats.push(index, name);
        this.callStackGDNodeStats.push(index, name);
    }

    public override function log(stringBuilder : StringMaker, anyType : Any) : Void {
        this.callCountGDNodeStats.log(stringBuilder);
        this.callStackGDNodeStats.log(stringBuilder, anyType);
    }

    public function new() {
        super();
        this.callCountGDNodeStats = new CallCountGDNodeStats();
        this.callStackGDNodeStats = new CallStackGDNodeStats();
    }
}

