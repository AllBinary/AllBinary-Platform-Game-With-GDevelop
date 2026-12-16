/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.gd.input

import _root_.org.allbinary.game.input.GameKeyFactory
import _root_.org.allbinary.game.input.mapping.GameInputMapping

class GDGameGameInputMappingFactory() {
    import _root_.org.allbinary.game.gd.input.GDGameGameInputMappingFactory.{*}

    private var gameInputMappingArray : Array[GameInputMapping] = new Array[GameInputMapping](7)

    //Constructor
    {
        val gameKeyFactory : GameKeyFactory = GameKeyFactory.getInstance()
        //Enter, 1, or Y",
        this.gameInputMappingArray(0) = new GameInputMapping("Fire", gameKeyFactory.KEY_NUM1)
        //Forward= Up, 2, or U
        this.gameInputMappingArray(1) = new GameInputMapping("Up", gameKeyFactory.UP)
        //Turn= Left, 4, or H
        this.gameInputMappingArray(2) = new GameInputMapping("Left", gameKeyFactory.LEFT)
        //Turn= Right, 6, or K
        this.gameInputMappingArray(3) = new GameInputMapping("Right", gameKeyFactory.RIGHT)
        //Reverse= Down, 8, or M
        this.gameInputMappingArray(4) = new GameInputMapping("Down", gameKeyFactory.DOWN)
        //Test game
        this.gameInputMappingArray(5) = new GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3)
        this.gameInputMappingArray(6) = new GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0)
    }

    def get() : Array[GameInputMapping] = {
        return this.gameInputMappingArray
    }

}

object GDGameGameInputMappingFactory {
    private val SINGLETON : GDGameGameInputMappingFactory = new GDGameGameInputMappingFactory()

    def getInstance() : GDGameGameInputMappingFactory = {
        return GDGameGameInputMappingFactory.SINGLETON
    }

}


