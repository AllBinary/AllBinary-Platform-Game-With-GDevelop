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

import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;

class CallStackGDNodeStats {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final SIZE : Int = 16;
    private final callStack : haxe.ds.Vector<haxe.ds.Vector<Int>>;
    private var total : Int = 0;
    public function reset() : Void {
        for (index2 in 0...this.SIZE) {
            for (index in 0...this.total) {
                this.callStack[index2][index] = 0;
            }
        }
        this.total = 0;
    }

    public function push(index : Int, name : Int) : Void {
        this.callStack[index][this.total++] = name;
    }

    public function log(stringBuilder : StringMaker, anyType : Any) : Void {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        for (index2 in 0...this.total) {
            for (index in 0...this.SIZE) {
                if (this.callStack[index][index2] != 0) {
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(jre.lang.JavaNumber.toInt(this.callStack[index][index2]));
                    stringBuilder.append(commonSeps.SEMICOLON);
                    if (stringBuilder.length() > 256) {
                        this.logUtil.putF(Std.string(stringBuilder), anyType, commonStrings.PROCESS);
                        stringBuilder.delete(0, stringBuilder.length());
                    }
                }
            }
        }
        if (stringBuilder.length() > 0) {
            this.logUtil.putF(Std.string(stringBuilder), anyType, commonStrings.PROCESS);
        }
    }

    public function new() {
        this.callStack = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.SIZE) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...6000) 0])]);
    }
}

