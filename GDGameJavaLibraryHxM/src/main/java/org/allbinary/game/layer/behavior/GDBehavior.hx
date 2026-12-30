/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// Generated Code Do Not Modify
package org.allbinary.game.layer.behavior;

import javax.microedition.lcdui.Graphics;
import org.allbinary.util.BasicArrayList;

class GDBehavior {
    public function process(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            return this.process_BasicArrayList_int_Graphics(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: process");
    }

    public function process_BasicArrayList_int_Graphics(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Bool {
        return false;
    }

    public function new() {
    }
}

