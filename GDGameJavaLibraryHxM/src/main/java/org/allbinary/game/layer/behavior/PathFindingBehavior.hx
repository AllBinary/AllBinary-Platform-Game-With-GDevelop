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

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PathFindingBehavior extends GDBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PathFindingBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PathFindingBehavior;
    private static function get_instance() : PathFindingBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PathFindingBehavior
    #else
    private static final instance : PathFindingBehavior = new PathFindingBehavior()
    #end
    ;
    public static function getInstance() : PathFindingBehavior {
        return PathFindingBehavior.instance;
    }

    public function new() {
        super();
    }

    public override function process_BasicArrayList_int_Graphics(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Bool {
        final gameLayer : GDGameLayer = (cast gameLayerList.get(index) : GDGameLayer);
        final gdObject : GDObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        return false;
    }

    // throws Exception
    public function setTarget(sourceGameLayer : GDGameLayer, targetGameLayer : GDGameLayer, x : Int, y : Int) : Void {
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP);
        final pathFindingLayerInterface : PathFindingLayerInterface = ((cast sourceGameLayer : PathFindingLayerInterface));
        pathFindingLayerInterface.setTarget((cast targetGameLayer : PathFindingLayerInterface));
    }

}

