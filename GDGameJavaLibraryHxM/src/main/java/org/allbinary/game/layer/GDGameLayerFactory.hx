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
import org.allbinary.animation.NullAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.multiplayer.layer.RemoteInfo;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.view.ViewPosition;

class GDGameLayerFactory {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final behaviorList : BasicArrayList;
    public final groupInterface : haxe.ds.Vector<Group>;
    public final animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>;
    public final proceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector<BasicAnimationInterfaceFactoryInterface>;
    public final layerInfo : Rectangle;
    public final rectangleArrayOfArrays : haxe.ds.Vector<haxe.ds.Vector<Rectangle>>;
    public final animationBehaviorFactory : GDAnimationBehaviorBaseFactory;
    public final gameLayerList : BasicArrayList;
    public final gameLayerDestroyedList : BasicArrayList;
    public final resetAnimationBehavior : Bool;
    public function new(gameLayerList : BasicArrayList, gameLayerDestroyedList : BasicArrayList, groupInterface : haxe.ds.Vector<Group>, behaviorList : BasicArrayList, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>, proceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector<BasicAnimationInterfaceFactoryInterface>, layerInfo : Rectangle, rectangleArrayOfArrays : haxe.ds.Vector<haxe.ds.Vector<Rectangle>>, animationBehaviorFactory : GDAnimationBehaviorBaseFactory, resetAnimationBehavior : Bool) {
        this.groupInterface = groupInterface;
        this.behaviorList = behaviorList;
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray;
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray;
        this.layerInfo = layerInfo;
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.resetAnimationBehavior = resetAnimationBehavior;
    }

    public function create(...args : Dynamic) : Dynamic {
        if (args.length == 6) {
            return this.create_int_String_GDObject_float_float_GDConditionWithGroupActions(args[0], args[1], args[2], args[3], args[4], args[5]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: create");
    }

    // throws Exception
    public function create_int_String_GDObject_float_float_GDConditionWithGroupActions(layoutIndex : Int, name : String, gdObject : GDObject, scaleX : Float, scaleY : Float, collidableBehavior : GDConditionWithGroupActions) : GDGameLayer {
        if (!StringTools.startsWith(name, gdObject.name)) {
            final animationName : String = (this.animationInterfaceFactoryInterfaceArray.length > 0 ? Std.string(this.animationInterfaceFactoryInterfaceArray[0]) : "empty");
            this.logUtil.put(Std.string(new StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName)), this, "create", new jre.lang.JavaException());
        }
        final rectangle : Rectangle = new Rectangle(PointFactory.getInstance().ZERO_ZERO, jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(this.layerInfo.getWidth()) *scaleX)), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(this.layerInfo.getHeight()) *scaleY)));
        gdObject.updateScale(scaleX, scaleY);
        final gameLayer : GDGameLayer = new GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstanceFor(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, new VelocityProperties(9600, 9600), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        return gameLayer;
    }

}

