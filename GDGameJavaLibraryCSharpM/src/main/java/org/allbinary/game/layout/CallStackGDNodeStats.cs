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

using System;
using System.Linq;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using CommonSeps = org.allbinary.@string.CommonSeps;

namespace org.allbinary.game.layout;

public class CallStackGDNodeStats
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly int SIZE = 16;
    private readonly int[][] callStack;
    private int total = 0;
    public virtual void reset()
    {
        for (int index2 = 0; index2 < this.SIZE; index2++) {
            for (int index = 0; index < this.total; index++) {
                this.callStack[index2][index] = 0;
            }
        }
        this.total = 0;
    }

    public virtual void push(int index, int name)
    {
        this.callStack[index][this.total++] = name;
    }

    public virtual void log(StringMaker stringBuilder, object anyType)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        for (int index2 = 0; index2 < this.total; index2++) {
            for (int index = 0; index < this.SIZE; index++) {
                if (this.callStack[index][index2] != 0) {
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(((int) this.callStack[index][index2]));
                    stringBuilder.append(commonSeps.SEMICOLON);
                    if (stringBuilder.length() > 256) {
                        this.logUtil.putF(stringBuilder.ToString(), anyType, commonStrings.PROCESS);
                        stringBuilder.delete(0, stringBuilder.length());
                    }
                }
            }
        }
        if (stringBuilder.length() > 0) {
            this.logUtil.putF(stringBuilder.ToString(), anyType, commonStrings.PROCESS);
        }
    }

    public CallStackGDNodeStats()
    {
        this.callStack = System.Linq.Enumerable.Range(0, this.SIZE).Select(_ => new int[6000]).ToArray();
    }

}

