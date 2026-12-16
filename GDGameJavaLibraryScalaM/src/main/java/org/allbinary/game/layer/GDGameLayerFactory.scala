/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.NullAnimationFactory
import _root_.org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.identification.Group
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.game.multiplayer.layer.RemoteInfo
import _root_.org.allbinary.game.physics.velocity.VelocityProperties
import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.view.ViewPosition

/**  *  * @author User  */
class GDGameLayerFactory(param_gameLayerList : BasicArrayList, param_gameLayerDestroyedList : BasicArrayList, param_groupInterface : Array[Group], param_behaviorList : BasicArrayList, param_animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface], param_proceduralAnimationInterfaceFactoryInterfaceArray : Array[BasicAnimationInterfaceFactoryInterface], param_layerInfo : Rectangle, param_rectangleArrayOfArrays : Array[Array[Rectangle]], param_animationBehaviorFactory : GDAnimationBehaviorBaseFactory, param_resetAnimationBehavior : Boolean) {

    val logUtil : LogUtil = LogUtil.getInstance()

    var behaviorList : BasicArrayList = scala.compiletime.uninitialized

    var groupInterface : Array[Group] = scala.compiletime.uninitialized

    var animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface] = scala.compiletime.uninitialized

    var proceduralAnimationInterfaceFactoryInterfaceArray : Array[BasicAnimationInterfaceFactoryInterface] = scala.compiletime.uninitialized

    var layerInfo : Rectangle = scala.compiletime.uninitialized

    var rectangleArrayOfArrays : Array[Array[Rectangle]] = scala.compiletime.uninitialized

    var animationBehaviorFactory : GDAnimationBehaviorBaseFactory = scala.compiletime.uninitialized

    var gameLayerList : BasicArrayList = scala.compiletime.uninitialized

    var gameLayerDestroyedList : BasicArrayList = scala.compiletime.uninitialized

    var resetAnimationBehavior : Boolean = scala.compiletime.uninitialized

    //    }
    //Constructor
    {
        val gameLayerList : BasicArrayList = param_gameLayerList
        val gameLayerDestroyedList : BasicArrayList = param_gameLayerDestroyedList
        val groupInterface : Array[Group] = param_groupInterface
        val behaviorList : BasicArrayList = param_behaviorList
        val animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface] = param_animationInterfaceFactoryInterfaceArray
        val proceduralAnimationInterfaceFactoryInterfaceArray : Array[BasicAnimationInterfaceFactoryInterface] = param_proceduralAnimationInterfaceFactoryInterfaceArray
        val layerInfo : Rectangle = param_layerInfo
        val rectangleArrayOfArrays : Array[Array[Rectangle]] = param_rectangleArrayOfArrays
        val animationBehaviorFactory : GDAnimationBehaviorBaseFactory = param_animationBehaviorFactory
        val resetAnimationBehavior : Boolean = param_resetAnimationBehavior
        this.groupInterface = groupInterface
        this.behaviorList = behaviorList
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
        this.layerInfo = layerInfo
        this.rectangleArrayOfArrays = rectangleArrayOfArrays
        this.animationBehaviorFactory = animationBehaviorFactory
        this.gameLayerList = gameLayerList
        this.gameLayerDestroyedList = gameLayerDestroyedList
        this.resetAnimationBehavior = resetAnimationBehavior
    }

    def create(layoutIndex : Int, name : String, gdObject : GDObject, scaleX : Float, scaleY : Float, collidableBehavior : GDConditionWithGroupActions) : GDGameLayer = {
        if (!name.startsWith(gdObject.name)) {
            val animationName : String = (if (this.animationInterfaceFactoryInterfaceArray.length > 0) this.animationInterfaceFactoryInterfaceArray(0).toString() else "empty")
            this.logUtil.put(new StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName).toString(), this, "create", new Exception())
        }
        val rectangle : Rectangle = new Rectangle(PointFactory.getInstance().ZERO_ZERO, (this.layerInfo.getWidth() * scaleX).toInt, (this.layerInfo.getHeight() * scaleY).toInt)
        gdObject.updateScale(scaleX, scaleY)
        val gameLayer : GDGameLayer = new GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, new VelocityProperties(9600, 9600), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior)
        //logUtil.put(new StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" w/h/d: ").append(gameLayer.getWidth()).append('/').append(gameLayer.getHeight()).append('/').append(gameLayer.getDepth()).toString(), this, "create");
        return gameLayer
    }

}

object GDGameLayerFactory {
}


