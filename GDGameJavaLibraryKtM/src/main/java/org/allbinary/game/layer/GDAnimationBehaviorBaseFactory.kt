/*
 * AllBinary Open License Version 1
 * Copyright (c) 2025 AllBinary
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


open class GDAnimationBehaviorBaseFactory : java.lang.Object {
    companion object {
        private val instance: GDAnimationBehaviorBaseFactory = GDAnimationBehaviorBaseFactory()

        fun getInstance(): GDAnimationBehaviorBaseFactory {
            return GDAnimationBehaviorBaseFactory.instance
        }

    }

    constructor() : super()

    open fun create(): GDAnimationBehaviorBase {
        return GDAnimationBehaviorBase.getInstance()
    }

}


