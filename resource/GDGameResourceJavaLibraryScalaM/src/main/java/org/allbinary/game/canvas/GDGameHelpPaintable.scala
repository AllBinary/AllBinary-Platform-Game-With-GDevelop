/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.game.paint.help.HelpPaintable
import _root_.org.allbinary.graphics.color.BasicColorFactory

class GDGameHelpPaintable private() extends HelpPaintable("Help Screen", BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().RED) {
    import _root_.org.allbinary.game.canvas.GDGameHelpPaintable.{*}

    //Constructor
    {
        this.setInputInfoP(Array[String]("Line 1", "Line 2"))
    }

}

object GDGameHelpPaintable {
    private var SINGLETON : HelpPaintable = new GDGameHelpPaintable()

    def getInstance() : HelpPaintable = {
        return GDGameHelpPaintable.SINGLETON
    }

}


