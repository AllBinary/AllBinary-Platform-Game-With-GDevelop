/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout;

import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class CallCountGDNodeStats {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final String TOTAL_CALLS = 'total calls: ';

    private final int SIZE = 16;

    private final long[][] totalCalls = new long[this.SIZE][15000];

    public void reset() {
        for (int index2 = 0; index2 < this.SIZE; index2++) {
            for (int index = 0; index < 15000; index++) {
                this.totalCalls[index2][index] = 0;
            }
        }
    }

    public void push(int index, int name) {
        this.totalCalls[index][name] = this.totalCalls[index][name] + 1L;
    }

    public void log(final StringMaker stringBuilder) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        final CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        stringBuilder.append(this.TOTAL_CALLS);
        for (int index = 0; index < this.SIZE; index++) {
            for (int index2 = 0; index2 < 15000; index2++) {
                if (this.totalCalls[index][index2] > 20) {
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.@COLON);
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.@COLON);
                    stringBuilder.appendlong(this.totalCalls[index][index2]);
                }
            }
        }
        stringBuilder.append(commonSeps.@NEW_LINE);
        if (stringBuilder.length() > this.TOTAL_CALLS.length() + 1) {
            this.logUtil.putF(stringBuilder.toString(), this, commonStrings.@PROCESS);
        }
    }

}


