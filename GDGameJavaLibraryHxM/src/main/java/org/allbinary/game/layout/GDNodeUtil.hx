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

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDNodeUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDNodeUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDNodeUtil;
    private static function get_instance() : GDNodeUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDNodeUtil
    #else
    private static final instance : GDNodeUtil = new GDNodeUtil()
    #end
    ;
    public static function getInstance() : GDNodeUtil {
        return GDNodeUtil.instance;
    }

    public final NULL_GDNODE : GDNode = new GDNode(Integer.MIN_VALUE);
    public final gdNodesList : BasicArrayList = new BasicArrayListD();
    public function getOrCreateInstance(index : Int) : GDNodes {
        while (index > this.gdNodesList.size() - 1) {
            this.gdNodesList.add(new GDNodes());
        }
        return (cast this.gdNodesList.get(index) : GDNodes);
    }

    public function new() {
    }
}

