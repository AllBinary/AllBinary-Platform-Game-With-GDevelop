/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer;

import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.LayerInterfaceFactoryInterface;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDFlagLayerInterfaceFactory implements LayerInterfaceFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDFlagLayerInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDFlagLayerInterfaceFactory;
    private static function get_instance() : GDFlagLayerInterfaceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDFlagLayerInterfaceFactory
    #else
    private static final instance : GDFlagLayerInterfaceFactory = new GDFlagLayerInterfaceFactory()
    #end
    ;
    public static function getInstance() : GDFlagLayerInterfaceFactory {
        return GDFlagLayerInterfaceFactory.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private var index : Int = 0;
    public function new() {
    }

    private static final NAME : String = "GDFlagLayerInterfaceFactory";
    // throws Exception
    public function getNextInstance(hashtable : ABHashtable<Any, Any>, x : Int, y : Int, z : Int) : AllBinaryLayer {
        final gameLayerList : BasicArrayList = new BasicArrayListD();
        final gameLayerDestroyedList : BasicArrayList = new BasicArrayListD();
        final behaviorList : BasicArrayList = new BasicArrayListD();
        final groupInterface : haxe.ds.Vector<Group> = haxe.ds.Vector.fromArrayCopy(([] : Array<Group>));
        final animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface> = haxe.ds.Vector.fromArrayCopy(([NullRotationAnimationFactory.getFactoryInstance()] : Array<AnimationInterfaceFactoryInterface>));
        final proceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector<BasicAnimationInterfaceFactoryInterface> = haxe.ds.Vector.fromArrayCopy(([NullRotationAnimationFactory.getFactoryInstance()] : Array<BasicAnimationInterfaceFactoryInterface>));
        final layerInfo : Rectangle = RectangleFactory.SINGLETON;
        final rectangleArrayOfArrays : haxe.ds.Vector<haxe.ds.Vector<Rectangle>> = RectangleFactory.ARRAY_OF_ARRAYS;
        final gameLayerFactory : GDGameLayerFactory = new GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false);
        final gdObject : GDObject = new GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING);
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z);
        final layer : GDGameLayer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0, 0.0, new GDConditionWithGroupActions());
        layer.setAllBinaryGameLayerManager((cast hashtable.get(AllBinaryGameLayerManager.ID) : AllBinaryGameLayerManager));
        return layer;
    }

}

