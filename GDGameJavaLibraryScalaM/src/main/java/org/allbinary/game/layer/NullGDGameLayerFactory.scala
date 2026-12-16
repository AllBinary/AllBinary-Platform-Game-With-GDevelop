/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.NullRotationAnimationFactory
import _root_.org.allbinary.game.identification.GroupFactory
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.graphics.RectangleFactory
import _root_.org.allbinary.util.BasicArrayListUtil

/**  *  * @author User  */
class NullGDGameLayerFactory private() extends GDGameLayerFactory(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), Array[AnimationInterfaceFactoryInterface](NullRotationAnimationFactory.getFactoryInstance()), Array[BasicAnimationInterfaceFactoryInterface](NullRotationAnimationFactory.getFactoryInstance()), RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false) {
    import _root_.org.allbinary.game.layer.NullGDGameLayerFactory.{NULL_GD_GAME_LAYER_FACTORY as _, *}
    def NULL_GD_GAME_LAYER_FACTORY : NullGDGameLayerFactory = _root_.org.allbinary.game.layer.NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY

    def create(gdObject : GDObject) : GDGameLayer = {
        throw new RuntimeException()
    }

}

object NullGDGameLayerFactory {
    val NULL_GD_GAME_LAYER_FACTORY : NullGDGameLayerFactory = new NullGDGameLayerFactory()

}


