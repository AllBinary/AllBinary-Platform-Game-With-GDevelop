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

public class CallCountGDNodeStats
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly string TOTAL_CALLS = "total calls: ";
    private readonly int SIZE = 16;
    private readonly long[][] totalCalls;
    public virtual void reset()
    {
        for (int index2 = 0; index2 < this.SIZE; index2++) {
            for (int index = 0; index < 15000; index++) {
                this.totalCalls[index2][index] = 0;
            }
        }
    }

    public virtual void push(int index, int name)
    {
        this.totalCalls[index][name]++;
    }

    public virtual void log(StringMaker stringBuilder)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        stringBuilder.append(this.TOTAL_CALLS);
        for (int index = 0; index < this.SIZE; index++) {
            for (int index2 = 0; index2 < 15000; index2++) {
                if (this.totalCalls[index][index2] > 20) {
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendlong(((long) this.totalCalls[index][index2]));
                }
            }
        }
        stringBuilder.append(commonSeps.NEW_LINE);
        if (stringBuilder.length() > this.TOTAL_CALLS.Length + 1) {
            this.logUtil.putF(stringBuilder.ToString(), this, commonStrings.PROCESS);
        }
    }

    public CallCountGDNodeStats()
    {
        this.totalCalls = System.Linq.Enumerable.Range(0, this.SIZE).Select(_ => new long[15000]).ToArray();
    }

}

