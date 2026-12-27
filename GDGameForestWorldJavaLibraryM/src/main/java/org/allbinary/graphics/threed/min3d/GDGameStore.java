

/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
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
package org.allbinary.graphics.threed.min3d;

import javax.microedition.rms.RecordStore;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;

/**
 * One short text that is kept between two visits
 */
public class GDGameStore
{
    private static final int RECORD = 1;

    private final LogUtil logUtil = LogUtil.getInstance();
    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final String name;
    private boolean isStored;

    public GDGameStore(final String name)
    {
        this.name = name;
    }

    /**
     * @return an empty text when nothing was written yet
     */
    public String read() throws Exception
    {
        final RecordStore recordStore = RecordStore.openRecordStore(this.name, true);
        this.isStored = true;
        try {
            if (recordStore.getNumRecords() > 0) {
                //Android has only this way to read a record
                final byte[] byteArray = new byte[Math.max(1, recordStore.getRecordSize(RECORD))];
                final int length = recordStore.getRecord(RECORD, byteArray, 0);
                final char[] charArray = new char[length];
                for (int index = 0; index < length; index++) {
                    charArray[index] = (char) byteArray[index];
                }
                return new String(charArray);
            }
        } finally {
            recordStore.closeRecordStore();
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }

    /**
     * @param text only letters of one byte
     */
    public void write(final String text)
    {
        final byte[] byteArray = new byte[text.length()];
        for (int index = 0; index < byteArray.length; index++) {
            byteArray[index] = (byte) text.charAt(index);
        }
        this.delete();
        try {
            final RecordStore recordStore = RecordStore.openRecordStore(this.name, true);
            this.isStored = true;
            try {
                recordStore.addRecord(byteArray, 0, byteArray.length);
            } finally {
                recordStore.closeRecordStore();
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
        }
    }

    /**
     * The browser can not change a record, and the numbers of records only go up. In a new store it always is the first one
     */
    private void delete()
    {
        if (!this.isStored) {
            return;
        }
        this.isStored = false;
        try {
            RecordStore.deleteRecordStore(this.name);
        } catch (Exception e) {
            //The browser has no store before the first record
        }
    }
}
