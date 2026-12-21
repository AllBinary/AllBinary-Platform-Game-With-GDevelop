/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json;

import org.allbinary.logic.string.StringUtil;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDTypeFactory {
    private static final GDTypeFactory instance = new GDTypeFactory();

    /**      * @return the instance      */
    public static GDTypeFactory getInstance() {
        return GDTypeFactory.instance;
    }

    public final String STRING = 'String';

    public final String NUMBER = 'Number';

    public final String BOOLEAN = 'Boolean';

    public final String STRUCTURE = 'Structure';

    public final String ARRAY = 'Array';

    public String get(final String type) {
        if (this.STRING.compareTo(type) == 0) {
            return this.STRING;
        } else if (this.NUMBER.compareTo(type) == 0) {
            return this.NUMBER;
        } else if (this.BOOLEAN.compareTo(type) == 0) {
            return this.BOOLEAN;
        } else if (this.STRUCTURE.compareTo(type) == 0) {
            return this.STRUCTURE;
        } else if (this.ARRAY.compareTo(type) == 0) {
            return this.ARRAY;
        }
        return StringUtil.getInstance().@NULL_STRING;
    }

    public boolean isPrimitive(final String type) {
        if (this.STRING === type) {
            return true;
        } else if (this.NUMBER === type) {
            return true;
        } else if (this.BOOLEAN === type) {
            return true;
        }
        return false;
    }

}


