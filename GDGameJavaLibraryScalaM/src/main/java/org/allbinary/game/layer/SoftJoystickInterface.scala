/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.graphics.GPoint

/**  *  * @author User  */
trait SoftJoystickInterface {

    def setId(id : Int) : Unit

    def getId() : Int

    def setPoint(point : GPoint) : Unit

    def getPoint() : GPoint

    def setStickForceX(stickForceX : Float) : Unit

    def setStickForceY(stickForceY : Float) : Unit

    def StickForceX() : Float

    def StickForceY() : Float

}


