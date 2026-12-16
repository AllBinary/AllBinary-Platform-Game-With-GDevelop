/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.media.audio.music

import _root_.org.allbinary.media.audio.music.MusicManager
import _root_.org.allbinary.media.audio.music.MusicService
import _root_.org.allbinary.util.BasicArrayList

/**  *  * @author User  */
class MusicManagerFactory {
    import _root_.org.allbinary.media.audio.music.MusicManagerFactory.{*}

}

object MusicManagerFactory {
    /**      * @return the instance      */
    def createMusicManager(list : BasicArrayList) : MusicManager = {
        return new MusicManager(classOf[MusicService], list)
    }

}


