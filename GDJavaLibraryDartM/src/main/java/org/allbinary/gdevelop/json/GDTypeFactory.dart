/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';

class GDTypeFactory {
    static final GDTypeFactory instance = GDTypeFactory();
    dynamic STRING;
    dynamic NUMBER;
    dynamic BOOLEAN;
    late String STRUCTURE;
    late String ARRAY;

    // Java field initializers run after the base constructor
    void initFieldsGDTypeFactory() {
    this.STRING = "String";
    this.NUMBER = "Number";
    this.BOOLEAN = "Boolean";
    this.STRUCTURE = "Structure";
    this.ARRAY = "Array";
    }

    GDTypeFactory() {
        this.initFieldsGDTypeFactory();
    }
    

    static GDTypeFactory getInstance() {
        return GDTypeFactory.instance;
    }
    

    String get(dynamic type) {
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
        return StringUtil.getInstance().NULL_STRING;
    }
    

    bool isPrimitive(String type) {
        if (this.STRING == type) {
            return true;
        } else if (this.NUMBER == type) {
            return true;
        } else if (this.BOOLEAN == type) {
            return true;
        }
        return false;
    }
}

