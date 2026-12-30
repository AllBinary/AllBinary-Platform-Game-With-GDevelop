/*
 * 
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
// Generated Code Do Not Modify
package org.allbinary.game.layout;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

class GDNodes {
    public final runnableList : BasicArrayList = new BasicArrayListD();
    public function process() : Void {
        var gdNode : GDNode = null;
        final size2 : Int = this.runnableList.size();
        for (index in 0...size2) {
            gdNode = (cast this.runnableList.get(index) : GDNode);
            gdNode.currentRunnable.run();
        }
    }

    public function clear() : Void {
        var gdNode : GDNode = null;
        final size2 : Int = this.runnableList.size();
        for (index in 0...size2) {
            gdNode = (cast this.runnableList.get(index) : GDNode);
            gdNode.currentRunnable = NullRunnable.getInstance();
        }
    }

    public function new() {
    }
}

