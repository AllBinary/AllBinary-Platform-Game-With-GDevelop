/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.gd.input.GDGameGameInputMappingFactory
import _root_.org.allbinary.animation.AnimationInterface
import _root_.org.allbinary.game.paint.help.HelpPaintable
import _root_.org.allbinary.game.paint.help.InputMappingHelpPaintable
import _root_.org.allbinary.graphics.color.BasicColorFactory

class GDGameInputMappingHelpPaintable private() extends InputMappingHelpPaintable(GDGameGameInputMappingFactory.getInstance().get(), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().YELLOW) with AnimationInterface {
    import _root_.org.allbinary.game.canvas.GDGameInputMappingHelpPaintable.{*}

    //Remove hack after resource factory supports Paintable
    override def paintXY(graphics : Graphics, x : Int, y : Int) : Unit = {
    }

    override def paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Unit = {
    }

    override def nextFrame() : Unit = {
    }

}

object GDGameInputMappingHelpPaintable {
    export InputMappingHelpPaintable.{*}
    private var SINGLETON : HelpPaintable = new GDGameInputMappingHelpPaintable()

    def getInstance() : HelpPaintable = {
        return GDGameInputMappingHelpPaintable.SINGLETON
    }

}


