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
package org.allbinary.game.layer.behavior;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDBehaviorUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDBehaviorUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDBehaviorUtil;
    private static function get_instance() : GDBehaviorUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDBehaviorUtil
    #else
    private static final instance : GDBehaviorUtil = new GDBehaviorUtil()
    #end
    ;
    public static function getInstance() : GDBehaviorUtil {
        return GDBehaviorUtil.instance;
    }

    public final PATHFINDING_BEHAVIOR_INDEX : Int = 0;
    public final DRAGGABLE_BEHAVIOR_INDEX : Int = 1;
    public final PHYSICS2_BEHAVIOR_INDEX : Int = 2;
    public final TOPDOWNMOVEMENT_BEHAVIOR_INDEX : Int;
    public final SPRITEPROJECTION_BEHAVIOR_INDEX : Int;
    public final MAX : Int;
    public function getInstanceFor(index : Int) : GDBehavior {
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior.getInstance();
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior.getInstance();
        } else {
            throw new jre.lang.JavaException();
        }
    }

    public function new() {
        this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + 1;
        this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1;
        this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1;
    }
}

