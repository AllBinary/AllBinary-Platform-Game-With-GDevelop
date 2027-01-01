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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';

class GDVariableNameUtil {
    static final GDVariableNameUtil instance = GDVariableNameUtil();
    late Object NOT_FOUND;

    // Java field initializers run after the base constructor
    void initFieldsGDVariableNameUtil() {
    this.NOT_FOUND = NullUtil.getInstance().NULL_OBJECT;
    }
    

    static GDVariableNameUtil getInstance() {
        return GDVariableNameUtil.instance;
    }
    

    GDVariableNameUtil() {
        this.initFieldsGDVariableNameUtil();
    }
    

    dynamic convert([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && p0 is int) {
            return this.convert$2$I_O(p0, p1);
        }
        if (!identical(p1, jnone) && p0 is double) {
            return this.convert$2$D_O(p0, p1);
        }
        if (!identical(p1, jnone) && p0 is bool) {
            return this.convert$2$B_O(p0, p1);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.convert$2$S_O(p0, p1);
        }
        throw JException('NoSuchMethodError', 'convert');
    }

    int convert$2$I_O(int old, dynamic value) {
        return ((value is num) ? JBox.intValue((((value as dynamic) as num))) : old);
    }
    

    int convert$2$I_O_2(int old, dynamic value) {
        return ((value is num) ? JBox.longValue((((value as dynamic) as num))) : old);
    }
    

    double convert$2$D_O(double old, dynamic value) {
        return ((value is num) ? JBox.floatValue((((value as dynamic) as num))) : old);
    }
    

    double convert$2$D_O_2(double old, dynamic value) {
        return ((value is num) ? JBox.doubleValue((((value as dynamic) as num))) : old);
    }
    

    bool convert$2$B_O(bool old, dynamic value) {
        return ((value is bool) ? (((value as dynamic) as bool)) : old);
    }
    

    Object arrayValue(dynamic current, dynamic value) {
        if (value != null && jClassName(current) == jClassName(value)) {
            return value;
        }
        return current;
    }
    

    String convert$2$S_O(dynamic old, dynamic value) {
        return jToString(value);
    }
}

