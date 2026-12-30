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
package org.allbinary.game.layer;

import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullGDGameLayerFactory extends GDGameLayerFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GD_GAME_LAYER_FACTORY = new NullGDGameLayerFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GD_GAME_LAYER_FACTORY : NullGDGameLayerFactory;
    private static function get_NULL_GD_GAME_LAYER_FACTORY() : NullGDGameLayerFactory { ensureJavaStaticFields(); return jvalue_NULL_GD_GAME_LAYER_FACTORY; }
    public static var NULL_GD_GAME_LAYER_FACTORY(get, never) : NullGDGameLayerFactory
    #else
    public static final NULL_GD_GAME_LAYER_FACTORY : NullGDGameLayerFactory = new NullGDGameLayerFactory()
    #end
    ;
    public function new() {
        super(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), haxe.ds.Vector.fromArrayCopy(([NullRotationAnimationFactory.getFactoryInstance()] : Array<AnimationInterfaceFactoryInterface>)), haxe.ds.Vector.fromArrayCopy(([NullRotationAnimationFactory.getFactoryInstance()] : Array<BasicAnimationInterfaceFactoryInterface>)), RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false);
    }

    public override function create(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], GDObject))) {
            return this.create_GDObject(args[0]);
        }
        return super.create(...args);
    }

    public function create_GDObject(gdObject : GDObject) : GDGameLayer {
        throw new jre.lang.JavaException();
    }

}

