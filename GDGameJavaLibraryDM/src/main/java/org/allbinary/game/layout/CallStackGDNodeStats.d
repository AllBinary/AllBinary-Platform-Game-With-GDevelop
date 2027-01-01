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
module org_allbinary_game_layout_CallStackGDNodeStats;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;

class CallStackGDNodeStats : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private int SIZE = 16; alias SIZE_jfield = SIZE;
    private int[][] callStack; alias callStack_jfield = callStack;
    private int total = 0; alias total_jfield = total;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CallStackGDNodeStats()
{
    this.logUtil = LogUtil.getInstance();
    this.callStack = jnewArray!(int[][])(this.SIZE, 6000);
}

this()
{
    this.jfields_CallStackGDNodeStats();
}
    

    void reset()
    {
        for (int index2 = 0; index2 < this.SIZE; index2++) {
            for (int index = 0; index < this.total; index++) {
                this.callStack[index2][index] = 0;
            }
        }
        this.total = 0;
    }
    

    void push(int index, int name)
    {
        this.callStack[index][this.total++] = name;
    }
    

    void log(StringMaker stringBuilder, JObject anyType)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuilder.delete_(0, stringBuilder.length());
        for (int index2 = 0; index2 < this.total; index2++) {
            for (int index = 0; index < this.SIZE; index++) {
                if (this.callStack[index][index2] != 0) {
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(jprim!(int)(this.callStack[index][index2]));
                    stringBuilder.append(commonSeps.SEMICOLON);
                    if (stringBuilder.length() > 256) {
                        this.logUtil.putF(jstr(stringBuilder), anyType, commonStrings.PROCESS);
                        stringBuilder.delete_(0, stringBuilder.length());
                    }
                }
            }
        }
        if (stringBuilder.length() > 0) {
            this.logUtil.putF(jstr(stringBuilder), anyType, commonStrings.PROCESS);
        }
    }
}

