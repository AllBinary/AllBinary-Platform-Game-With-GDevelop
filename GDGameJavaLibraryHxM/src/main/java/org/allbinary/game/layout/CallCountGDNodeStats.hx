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

class CallCountGDNodeStats {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final TOTAL_CALLS : String = "total calls: ";
    private final SIZE : Int = 16;
    private final totalCalls : haxe.ds.Vector<haxe.ds.Vector<haxe.Int64>>;
    public function reset() : Void {
        for (index2 in 0...this.SIZE) {
            for (index in 0...15000) {
                this.totalCalls[index2][index] = 0;
            }
        }
    }

    public function push(index : Int, name : Int) : Void {
        this.totalCalls[index][name]++;
    }

    public function log(stringBuilder : StringMaker) : Void {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        stringBuilder.append(this.TOTAL_CALLS);
        for (index in 0...this.SIZE) {
            for (index2 in 0...15000) {
                if (this.totalCalls[index][index2] > 20) {
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendlong(jre.lang.JavaNumber.toInt64(this.totalCalls[index][index2]));
                }
            }
        }
        stringBuilder.append(commonSeps.NEW_LINE);
        if (stringBuilder.length() > this.TOTAL_CALLS.length + 1) {
            this.logUtil.putF(Std.string(stringBuilder), this, commonStrings.PROCESS);
        }
    }

    public function new() {
        this.totalCalls = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.SIZE) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...15000) haxe.Int64.ofInt(0)])]);
    }
}

