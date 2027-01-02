/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.game.layer.waypoint.FlagGameResources
import org.allbinary.logic.NullUtil

open class GDFlagResources : FlagGameResources {
    companion object {
        private var instance: Any? = NullUtil.getInstance().NULL_OBJECT

        fun getInstance(): FlagGameResources {
            if (GDFlagResources.instance === NullUtil.getInstance().NULL_OBJECT) {
                GDFlagResources.instance = GDFlagResources()
            }
            return (GDFlagResources.instance as GDFlagResources?)!!
        }

    }

    private constructor() : super() {
        val ROOT: String = "/gd_flag"
        val SMALL: String = "_64_by_64.png"
        val MEDIUM: String = SMALL
        val SIZE_FOUR: String = SMALL
        val SIZE_FIVE: String = SMALL
        val SIZE_SIX: String = SMALL
        val SIZE: Array<String?> = arrayOf<String?>(SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX)
        super.init(ROOT, SIZE)
        this.NAME = "Player Waypoint"
    }

}


