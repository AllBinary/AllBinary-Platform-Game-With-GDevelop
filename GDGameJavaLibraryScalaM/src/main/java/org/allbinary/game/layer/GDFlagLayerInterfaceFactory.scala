/*  * To change this template, choose Tools | Templates  * and open the template in the editor.  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.animation.NullRotationAnimationFactory
import _root_.org.allbinary.game.identification.Group
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.graphics.RectangleFactory
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.layer.LayerInterfaceFactoryInterface
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.ABHashtable
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author user  */
class GDFlagLayerInterfaceFactory private() extends LayerInterfaceFactoryInterface {
    import _root_.org.allbinary.game.layer.GDFlagLayerInterfaceFactory.{*}

    val logUtil : LogUtil = LogUtil.getInstance()

    private var index : Int = 0

    override def getNextInstance(hashtable : ABHashtable[Object, Object], x : Int, y : Int, z : Int) : AllBinaryLayer = {
        //            x, y);
        val gameLayerList : BasicArrayList = new BasicArrayListD()
        val gameLayerDestroyedList : BasicArrayList = new BasicArrayListD()
        val behaviorList : BasicArrayList = new BasicArrayListD()
        val groupInterface : Array[Group] = Array[Group]()
        val animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface] = Array[AnimationInterfaceFactoryInterface](NullRotationAnimationFactory.getFactoryInstance())
        val proceduralAnimationInterfaceFactoryInterfaceArray : Array[BasicAnimationInterfaceFactoryInterface] = Array[BasicAnimationInterfaceFactoryInterface](NullRotationAnimationFactory.getFactoryInstance())
        val layerInfo : Rectangle = RectangleFactory.SINGLETON
        val rectangleArrayOfArrays : Array[Array[Rectangle]] = RectangleFactory.ARRAY_OF_ARRAYS
        val gameLayerFactory : GDGameLayerFactory = new GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false)
        val gdObject : GDObject = new GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING)
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z)
        val layer : GDGameLayer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0f, 0.0f, new GDConditionWithGroupActions())
        layer.setAllBinaryGameLayerManager(hashtable.get(AllBinaryGameLayerManager.ID).asInstanceOf[AllBinaryGameLayerManager])
        return layer
    }

}

object GDFlagLayerInterfaceFactory {
    private val instance : GDFlagLayerInterfaceFactory = new GDFlagLayerInterfaceFactory()

    def getInstance() : GDFlagLayerInterfaceFactory = {
        return GDFlagLayerInterfaceFactory.instance
    }

    private val NAME : String = "GDFlagLayerInterfaceFactory"

}


