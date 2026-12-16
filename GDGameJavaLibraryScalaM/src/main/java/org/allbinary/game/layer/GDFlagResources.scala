/*  * To change this template, choose Tools | Templates  * and open the template in the editor.  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.game.layer.waypoint.FlagGameResources
import _root_.org.allbinary.logic.NullUtil

/**  *  * @author user  */
class GDFlagResources private() extends FlagGameResources {
    import _root_.org.allbinary.game.layer.GDFlagResources.{*}

    //Constructor
    {
        val ROOT : String = "/gd_flag"
        val SMALL : String = "_64_by_64.png"
        val MEDIUM : String = SMALL
        val SIZE_FOUR : String = SMALL
        val SIZE_FIVE : String = SMALL
        val SIZE_SIX : String = SMALL
        val SIZE : Array[String] = Array[String](SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX)
        super.init(ROOT, SIZE)
        this.NAME = "Player Waypoint"
    }

}

object GDFlagResources {
    export FlagGameResources.{*}
    private var instance : Object = NullUtil.getInstance().NULL_OBJECT

    def getInstance() : FlagGameResources = {
        if (GDFlagResources.instance eq NullUtil.getInstance().NULL_OBJECT) {
            GDFlagResources.instance = new GDFlagResources()
        }
        return GDFlagResources.instance.asInstanceOf[GDFlagResources]
    }

}


