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


open class GDIndividualAnimationBehaviorFactory : GDAnimationBehaviorBaseFactory {
    companion object {
        private val instance: GDIndividualAnimationBehaviorFactory = GDIndividualAnimationBehaviorFactory()

        fun getInstance(): GDAnimationBehaviorBaseFactory {
            return GDIndividualAnimationBehaviorFactory.instance
        }

    }

    constructor() : super()

    public override fun create(): GDAnimationBehaviorBase {
        return GDIndividualAnimationBehavior()
    }

}


