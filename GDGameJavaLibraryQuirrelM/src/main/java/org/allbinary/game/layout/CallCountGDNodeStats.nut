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

::CallCountGDNodeStats <- class(::JObject) {
    static jclassname = "CallCountGDNodeStats";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    logUtil = null;
    TOTAL_CALLS = null;
    SIZE = 0;
    totalCalls = null;

    function initFields_CallCountGDNodeStats() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.TOTAL_CALLS = "total calls: ";
        this.SIZE = 16;
        this.totalCalls = ::jnewarray2(this.SIZE, 15000, 0);
    }

    function jinit_CallCountGDNodeStats_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CallCountGDNodeStats();
        return this;
    }
    

    function reset_0() {
        for (local index2 = 0; (index2 < this.SIZE); index2++) {
            for (local index = 0; (index < 15000); index++) {
                this.totalCalls[index2][index] = 0;
            }
        }
    }
    

    function push_2(index, name) {
        this.totalCalls[index][name]++;
    }
    

    function log_1(stringBuilder) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
        stringBuilder.append_1(this.TOTAL_CALLS);
        for (local index = 0; (index < this.SIZE); index++) {
            for (local index2 = 0; (index2 < 15000); index2++) {
                if ((this.totalCalls[index][index2] > 20)) {
                    stringBuilder.appendint_1(index);
                    stringBuilder.append_1(commonSeps.COLON);
                    stringBuilder.appendint_1(index2);
                    stringBuilder.append_1(commonSeps.COLON);
                    stringBuilder.appendlong_1(this.totalCalls[index][index2]);
                }
            }
        }
        stringBuilder.append_1(commonSeps.NEW_LINE);
        if ((::jcall(stringBuilder, "length_0") > ::jint(::jcall(this.TOTAL_CALLS, "length_0") + 1))) {
            this.logUtil.putF_3(::jcall(stringBuilder, "toString_0"), this, commonStrings.PROCESS);
        }
    }
}


