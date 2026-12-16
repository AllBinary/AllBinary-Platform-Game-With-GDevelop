/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.game.paint.GameScrollMenuPaintable
import _root_.org.allbinary.game.paint.MainGameDemoStatePaintable
import _root_.org.allbinary.game.paint.OwnershipPaintable
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.paint.Paintable

/**  *  * @author Berthelot, Travis  * @version 1.0  */
class GDGameMenuPaintable(param_paintable : Paintable) extends GameScrollMenuPaintable(new MainGameDemoStatePaintable(OwnershipPaintable.getInstance(), param_paintable), OwnershipPaintable.getInstance(), GDGameHelpPaintable.getInstance(), BasicColorFactory.getInstance().YELLOW) {

    //BasicGameDemoPaintable
    //Constructor
    {
        val paintable : Paintable = param_paintable
    }

}

object GDGameMenuPaintable {
}


