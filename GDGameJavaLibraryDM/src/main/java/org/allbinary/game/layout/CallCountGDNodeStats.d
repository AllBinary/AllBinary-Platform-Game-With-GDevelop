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
module org_allbinary_game_layout_CallCountGDNodeStats;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;

class CallCountGDNodeStats : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private string TOTAL_CALLS = "total calls: "; alias TOTAL_CALLS_jfield = TOTAL_CALLS;
    private int SIZE = 16; alias SIZE_jfield = SIZE;
    private long[][] totalCalls; alias totalCalls_jfield = totalCalls;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CallCountGDNodeStats()
{
    this.logUtil = LogUtil.getInstance();
    this.totalCalls = jnewArray!(long[][])(this.SIZE, 15000);
}

this()
{
    this.jfields_CallCountGDNodeStats();
}
    

    void reset()
    {
        for (int index2 = 0; index2 < this.SIZE; index2++) {
            for (int index = 0; index < 15000; index++) {
                this.totalCalls[index2][index] = 0;
            }
        }
    }
    

    void push(int index, int name)
    {
        this.totalCalls[index][name]++;
    }
    

    void log(StringMaker stringBuilder)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuilder.delete_(0, stringBuilder.length());
        stringBuilder.append(this.TOTAL_CALLS);
        for (int index = 0; index < this.SIZE; index++) {
            for (int index2 = 0; index2 < 15000; index2++) {
                if (this.totalCalls[index][index2] > 20) {
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendlong(jprim!(long)(this.totalCalls[index][index2]));
                }
            }
        }
        stringBuilder.append(commonSeps.NEW_LINE);
        if (stringBuilder.length() > jlength(this.TOTAL_CALLS) + 1) {
            this.logUtil.putF(jstr(stringBuilder), this, commonStrings.PROCESS);
        }
    }
}

