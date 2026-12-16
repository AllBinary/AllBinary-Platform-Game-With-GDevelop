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
// package org.allbinary.game.layout

class CallCountGDNodeStats : JObjectBase
{
    LogUtil@ logUtil;
    string TOTAL_CALLS_CallCountGDNodeStats;
    int SIZE_CallCountGDNodeStats;
    int64[]@[]@ totalCalls_CallCountGDNodeStats;

    // Java field initializers run after the super constructor
    void jfields_CallCountGDNodeStats()
    {
    @this.logUtil = LogUtil::getInstance();
    this.TOTAL_CALLS_CallCountGDNodeStats = "total calls: ";
    this.SIZE_CallCountGDNodeStats = 16;
    @this.totalCalls_CallCountGDNodeStats = jnewArray2_Long(this.SIZE_CallCountGDNodeStats, 15000);
    }

    CallCountGDNodeStats@ jinit_CallCountGDNodeStats()
    {
        this.jfields_CallCountGDNodeStats();
        return this;
    }
    

    void reset()
    {
        for (int index2 = 0; index2 < this.SIZE_CallCountGDNodeStats; index2++) {
            for (int index = 0; index < 15000; index++) {
                this.totalCalls_CallCountGDNodeStats[index2][index] = 0;
            }
        }
    }
    

    void push(int index, int name)
    {
        this.totalCalls_CallCountGDNodeStats[index][name]++;
    }
    

    void log(StringMaker@ stringBuilder)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        CommonSeps@ commonSeps = CommonSeps::getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        stringBuilder.append(this.TOTAL_CALLS_CallCountGDNodeStats);
        for (int index = 0; index < this.SIZE_CallCountGDNodeStats; index++) {
            for (int index2 = 0; index2 < 15000; index2++) {
                if (this.totalCalls_CallCountGDNodeStats[index][index2] > 20) {
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendlong(int64(this.totalCalls_CallCountGDNodeStats[index][index2]));
                }
            }
        }
        stringBuilder.append(commonSeps.NEW_LINE);
        if (stringBuilder.length() > int(this.TOTAL_CALLS_CallCountGDNodeStats.length()) + 1) {
            this.logUtil.putF(stringBuilder.toString(), this, commonStrings.PROCESS);
        }
    }
}

