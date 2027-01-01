/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.logic.NullUtil;

/**  * Converts a value to the type of the variable that gets it. A number does not take a text.  */
@groovy.transform.CompileStatic
public class GDVariableNameUtil {
    private static final GDVariableNameUtil instance = new GDVariableNameUtil();

    public static GDVariableNameUtil getInstance() {
        return GDVariableNameUtil.instance;
    }

    public final Object NOT_FOUND = NullUtil.getInstance().@NULL_OBJECT;

    private GDVariableNameUtil() {
    }

    public int convert(final int old, final Object value) {
        return value instanceof Number ? (((Number) value)).intValue() : old;
    }

    public long convert(final long old, final Object value) {
        return value instanceof Number ? (((Number) value)).longValue() : old;
    }

    public float convert(final float old, final Object value) {
        return value instanceof Number ? (((Number) value)).floatValue() : old;
    }

    public double convert(final double old, final Object value) {
        return value instanceof Number ? (((Number) value)).doubleValue() : old;
    }

    public boolean convert(final boolean old, final Object value) {
        return value instanceof Boolean ? (((Boolean) value)).booleanValue() : old;
    }

    // The generated setter knows the field's component type even on platforms without reflection.
    @SuppressWarnings('unchecked')
    public <T> T arrayValue(final T current, final Object value) {
        if (value != null && current.getClass() == value.getClass()) {
            return ((T) value);
        }
        return current;
    }

    public String convert(final String old, final Object value) {
        return value.toString();
    }

}


