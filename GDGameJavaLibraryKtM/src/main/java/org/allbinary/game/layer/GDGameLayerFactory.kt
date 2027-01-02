/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.special.GDConditionWithGroupActions
import org.allbinary.game.layout.GDObject
import org.allbinary.graphics.GPoint
import org.allbinary.game.identification.Group
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.animation.NullAnimationFactory
import org.allbinary.graphics.PointFactory
import org.allbinary.graphics.Rectangle
import org.allbinary.game.multiplayer.layer.RemoteInfo
import org.allbinary.logic.string.StringMaker
import org.allbinary.game.physics.velocity.VelocityProperties
import org.allbinary.view.ViewPosition

open class GDGameLayerFactory : java.lang.Object {
    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    @get:JvmName("behaviorList_get") @set:JvmName("behaviorList_set") lateinit var behaviorList: BasicArrayList

    @get:JvmName("groupInterface_get") @set:JvmName("groupInterface_set") lateinit var groupInterface: Array<Group?>

    @get:JvmName("animationInterfaceFactoryInterfaceArray_get") @set:JvmName("animationInterfaceFactoryInterfaceArray_set") lateinit var animationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?>

    @get:JvmName("proceduralAnimationInterfaceFactoryInterfaceArray_get") @set:JvmName("proceduralAnimationInterfaceFactoryInterfaceArray_set") lateinit var proceduralAnimationInterfaceFactoryInterfaceArray: Array<BasicAnimationInterfaceFactoryInterface?>

    @get:JvmName("layerInfo_get") @set:JvmName("layerInfo_set") lateinit var layerInfo: Rectangle

    @get:JvmName("rectangleArrayOfArrays_get") @set:JvmName("rectangleArrayOfArrays_set") lateinit var rectangleArrayOfArrays: Array<Array<Rectangle?>?>

    @get:JvmName("animationBehaviorFactory_get") @set:JvmName("animationBehaviorFactory_set") lateinit var animationBehaviorFactory: GDAnimationBehaviorBaseFactory

    @get:JvmName("gameLayerList_get") @set:JvmName("gameLayerList_set") lateinit var gameLayerList: BasicArrayList

    @get:JvmName("gameLayerDestroyedList_get") @set:JvmName("gameLayerDestroyedList_set") lateinit var gameLayerDestroyedList: BasicArrayList

    @JvmField var resetAnimationBehavior: Boolean = false

    constructor(gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, groupInterface: Array<Group?>, behaviorList: BasicArrayList, animationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?>, proceduralAnimationInterfaceFactoryInterfaceArray: Array<BasicAnimationInterfaceFactoryInterface?>, layerInfo: Rectangle, rectangleArrayOfArrays: Array<Array<Rectangle?>?>, animationBehaviorFactory: GDAnimationBehaviorBaseFactory, resetAnimationBehavior: Boolean) : super() {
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

    open fun create(layoutIndex: Int, name: String, gdObject: GDObject, scaleX: Float, scaleY: Float, collidableBehavior: GDConditionWithGroupActions): GDGameLayer {
        if (!name.startsWith(gdObject.name)) {
            val animationName: String = if (this.animationInterfaceFactoryInterfaceArray.size > 0) this.animationInterfaceFactoryInterfaceArray[0]!!.toString() else "empty"
            this.logUtil.put(StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.size).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName).toString(), this, "create", Exception())
        }
        val rectangle: Rectangle = Rectangle(PointFactory.getInstance().ZERO_ZERO, (this.layerInfo.getWidth().toFloat() * scaleX).toInt(), (this.layerInfo.getHeight().toFloat() * scaleY).toInt())
        gdObject.updateScale(scaleX, scaleY)
        val gameLayer: GDGameLayer = GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, VelocityProperties(9600, 9600), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior)
        return gameLayer
    }

}


