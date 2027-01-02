/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.util.ABHashtable
import org.allbinary.layer.AllBinaryLayer
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.game.layer.special.GDConditionWithGroupActions
import org.allbinary.game.layout.GDObject
import org.allbinary.game.identification.Group
import org.allbinary.layer.LayerInterfaceFactoryInterface
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.animation.NullRotationAnimationFactory
import org.allbinary.graphics.Rectangle
import org.allbinary.graphics.RectangleFactory
import org.allbinary.logic.string.StringUtil

open class GDFlagLayerInterfaceFactory : java.lang.Object, LayerInterfaceFactoryInterface {
    companion object {
        private val instance: GDFlagLayerInterfaceFactory = GDFlagLayerInterfaceFactory()

        fun getInstance(): GDFlagLayerInterfaceFactory {
            return GDFlagLayerInterfaceFactory.instance
        }

        private val NAME: String = "GDFlagLayerInterfaceFactory"

    }

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private var index: Int = 0

    private constructor() : super() {
    }

    public override fun getNextInstance(hashtable: ABHashtable<Any, Any>, x: Int, y: Int, z: Int): AllBinaryLayer {
        var hashtable: ABHashtable<Any?, Any?>? = hashtable as ABHashtable<Any?, Any?>
        val gameLayerList: BasicArrayList = BasicArrayListD()
        val gameLayerDestroyedList: BasicArrayList = BasicArrayListD()
        val behaviorList: BasicArrayList = BasicArrayListD()
        val groupInterface: Array<Group?> = arrayOf<Group?>()
        val animationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?> = arrayOf<AnimationInterfaceFactoryInterface?>(NullRotationAnimationFactory.getFactoryInstance())
        val proceduralAnimationInterfaceFactoryInterfaceArray: Array<BasicAnimationInterfaceFactoryInterface?> = arrayOf<BasicAnimationInterfaceFactoryInterface?>(NullRotationAnimationFactory.getFactoryInstance())
        val layerInfo: Rectangle = RectangleFactory.SINGLETON
        val rectangleArrayOfArrays: Array<Array<Rectangle?>?> = RectangleFactory.ARRAY_OF_ARRAYS
        val gameLayerFactory: GDGameLayerFactory = GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false)
        val gdObject: GDObject = GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING)
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z)
        val layer: GDGameLayer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0f, 0.0f, GDConditionWithGroupActions())
        layer.setAllBinaryGameLayerManager((hashtable!!.get(AllBinaryGameLayerManager.ID as Int) as AllBinaryGameLayerManager?)!!)
        return layer
    }

}


