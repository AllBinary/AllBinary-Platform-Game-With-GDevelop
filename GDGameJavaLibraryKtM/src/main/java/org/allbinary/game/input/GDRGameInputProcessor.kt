/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
package org.allbinary.game.input

import org.allbinary.layer.AllBinaryLayerManager
import org.allbinary.game.input.event.GameKeyEvent

open class GDRGameInputProcessor : GameInputProcessor {
    constructor() : super()

    @JvmField var releasedGameInputProcessor: GameInputProcessor = GameInputProcessor.getInstance()

    public override fun processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) {
    }

}


