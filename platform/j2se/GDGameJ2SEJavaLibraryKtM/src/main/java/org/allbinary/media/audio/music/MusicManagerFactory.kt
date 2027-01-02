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
package org.allbinary.media.audio.music

import org.allbinary.util.BasicArrayList

open class MusicManagerFactory : java.lang.Object {
    companion object {
        fun createMusicManager(list: BasicArrayList): MusicManager {
            return MusicManager(MusicService::class.java as Class<*>, list)
        }

    }

    constructor() : super()

}


