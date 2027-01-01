/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json.event.builtin

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';

class GDEventTypeFactory {
    static final GDEventTypeFactory instance = GDEventTypeFactory();
    late String COMMENT;
    late String FOR_EACH;
    late String FOR_EACH_CHILD;
    late String GROUP;
    late String LINK;
    late String REPEAT;
    late String STANDARD;
    late String WHILE;

    // Java field initializers run after the base constructor
    void initFieldsGDEventTypeFactory() {
    this.COMMENT = "BuiltinCommonInstructions::Comment";
    this.FOR_EACH = "BuiltinCommonInstructions::ForEach";
    this.FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild";
    this.GROUP = "BuiltinCommonInstructions::Group";
    this.LINK = "BuiltinCommonInstructions::Link";
    this.REPEAT = "BuiltinCommonInstructions::Repeat";
    this.STANDARD = "BuiltinCommonInstructions::Standard";
    this.WHILE = "BuiltinCommonInstructions::While";
    }

    GDEventTypeFactory() {
        this.initFieldsGDEventTypeFactory();
    }
    

    static GDEventTypeFactory getInstance() {
        return GDEventTypeFactory.instance;
    }
    

    String get(dynamic type) {
        if (type.compareTo(this.COMMENT) == 0) {
            return this.COMMENT;
        } else if (type.compareTo(this.FOR_EACH) == 0) {
            return this.FOR_EACH;
        } else if ((this.FOR_EACH_CHILD == type) || ("BuiltinCommonInstructions::ForEachChildVariable" == type)) {
            return this.FOR_EACH_CHILD;
        } else if (type.compareTo(this.GROUP) == 0) {
            return this.GROUP;
        } else if (type.compareTo(this.LINK) == 0) {
            return this.LINK;
        } else if (type.compareTo(this.REPEAT) == 0) {
            return this.REPEAT;
        } else if (type.compareTo(this.STANDARD) == 0) {
            return this.STANDARD;
        } else if (type.compareTo(this.WHILE) == 0) {
            return this.WHILE;
        }
        return StringUtil.getInstance().NULL_STRING;
    }
}

