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

::CallStackGDNodeStats <- class(::JObject) {
    static jclassname = "CallStackGDNodeStats";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    logUtil = null;
    SIZE = 0;
    callStack = null;
    total = 0;

    function initFields_CallStackGDNodeStats() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.SIZE = 16;
        this.callStack = ::jnewarray2(this.SIZE, 6000, 0);
        this.total = 0;
    }

    function jinit_CallStackGDNodeStats_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CallStackGDNodeStats();
        return this;
    }
    

    function reset_0() {
        for (local index2 = 0; (index2 < this.SIZE); index2++) {
            for (local index = 0; (index < this.total); index++) {
                this.callStack[index2][index] = 0;
            }
        }
        this.total = 0;
    }
    

    function push_2(index, name) {
        this.callStack[index][this.total++] = name;
    }
    

    function log_2(stringBuilder, anyType) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
        for (local index2 = 0; (index2 < this.total); index2++) {
            for (local index = 0; (index < this.SIZE); index++) {
                if ((this.callStack[index][index2] != 0)) {
                    stringBuilder.appendint_1(index2);
                    stringBuilder.append_1(commonSeps.COLON);
                    stringBuilder.appendint_1(index);
                    stringBuilder.append_1(commonSeps.COLON);
                    stringBuilder.appendint_1(this.callStack[index][index2]);
                    stringBuilder.append_1(commonSeps.SEMICOLON);
                    if ((::jcall(stringBuilder, "length_0") > 256)) {
                        this.logUtil.putF_3(::jcall(stringBuilder, "toString_0"), anyType, commonStrings.PROCESS);
                        stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
                    }
                }
            }
        }
        if ((::jcall(stringBuilder, "length_0") > 0)) {
            this.logUtil.putF_3(::jcall(stringBuilder, "toString_0"), anyType, commonStrings.PROCESS);
        }
    }
}


