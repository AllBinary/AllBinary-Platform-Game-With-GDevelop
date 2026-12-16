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

class CallStackGDNodeStats : JObjectBase
{
    LogUtil@ logUtil;
    int SIZE_CallStackGDNodeStats;
    int[]@[]@ callStack_CallStackGDNodeStats;
    int total_CallStackGDNodeStats;

    // Java field initializers run after the super constructor
    void jfields_CallStackGDNodeStats()
    {
    @this.logUtil = LogUtil::getInstance();
    this.SIZE_CallStackGDNodeStats = 16;
    @this.callStack_CallStackGDNodeStats = jnewArray2_Int(this.SIZE_CallStackGDNodeStats, 6000);
    this.total_CallStackGDNodeStats = 0;
    }

    CallStackGDNodeStats@ jinit_CallStackGDNodeStats()
    {
        this.jfields_CallStackGDNodeStats();
        return this;
    }
    

    void reset()
    {
        for (int index2 = 0; index2 < this.SIZE_CallStackGDNodeStats; index2++) {
            for (int index = 0; index < this.total_CallStackGDNodeStats; index++) {
                this.callStack_CallStackGDNodeStats[index2][index] = 0;
            }
        }
        this.total_CallStackGDNodeStats = 0;
    }
    

    void push(int index, int name)
    {
        this.callStack_CallStackGDNodeStats[index][this.total_CallStackGDNodeStats++] = name;
    }
    

    void log(StringMaker@ stringBuilder, JObject@ anyType)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        CommonSeps@ commonSeps = CommonSeps::getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        for (int index2 = 0; index2 < this.total_CallStackGDNodeStats; index2++) {
            for (int index = 0; index < this.SIZE_CallStackGDNodeStats; index++) {
                if (this.callStack_CallStackGDNodeStats[index][index2] != 0) {
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(int(this.callStack_CallStackGDNodeStats[index][index2]));
                    stringBuilder.append(commonSeps.SEMICOLON);
                    if (stringBuilder.length() > 256) {
                        this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS);
                        stringBuilder.delete(0, stringBuilder.length());
                    }
                }
            }
        }
        if (stringBuilder.length() > 0) {
            this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS);
        }
    }
}

