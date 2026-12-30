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
package org.allbinary.game.layer.special;

import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDConditionWithGroupActions {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = new GDConditionWithGroupActions();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GD_CONDITION_WITH_GROUP_ACTIONS : GDConditionWithGroupActions;
    private static function get_NULL_GD_CONDITION_WITH_GROUP_ACTIONS() : GDConditionWithGroupActions { ensureJavaStaticFields(); return jvalue_NULL_GD_CONDITION_WITH_GROUP_ACTIONS; }
    public static var NULL_GD_CONDITION_WITH_GROUP_ACTIONS(get, never) : GDConditionWithGroupActions
    #else
    public static final NULL_GD_CONDITION_WITH_GROUP_ACTIONS : GDConditionWithGroupActions = new GDConditionWithGroupActions()
    #end
    ;
    public final groupWithActionsList : BasicArrayList = new BasicArrayListD();
    public final actionForGroupsList : BasicArrayList = new BasicArrayListD();
    public function new() {
    }

    public function append(stringBuilder : StringMaker) : Void {
        stringBuilder.append("GDConditionWithGroupActions: ");
        final size : Int = this.groupWithActionsList.size();
        stringBuilder.appendint(size);
        stringBuilder.append(CommonSeps.getInstance().SPACE);
        for (index in 0...size) {
            stringBuilder.append(Std.string(this.groupWithActionsList.get(index)));
        }
    }

}

