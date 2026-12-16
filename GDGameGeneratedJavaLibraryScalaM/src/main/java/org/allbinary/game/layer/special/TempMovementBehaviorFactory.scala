/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.special


/**  *  * @author User  */
class TempMovementBehaviorFactory {
    import _root_.org.allbinary.game.layer.special.TempMovementBehaviorFactory.{*}

    var movementBehavior : TempMovementBehavior = TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR

}

object TempMovementBehaviorFactory {
    private val instance : TempMovementBehaviorFactory = new TempMovementBehaviorFactory()

    /**      * @return the instance      */
    def getInstance() : TempMovementBehaviorFactory = {
        return TempMovementBehaviorFactory.instance
    }

}


