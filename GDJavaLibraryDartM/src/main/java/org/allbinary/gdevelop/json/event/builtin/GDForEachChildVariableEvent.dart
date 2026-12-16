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
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.dart';

class GDForEachChildVariableEvent extends GDStandardEvent {
    late String valueIteratorVariableName;
    late String keyIteratorVariableName;
    late String iterableVariableName;

    // Java field initializers run after the base constructor
    void initFieldsGDForEachChildVariableEvent() {
    
    
    
    }
    

    GDForEachChildVariableEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDForEachChildVariableEvent();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME);
        this.keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME);
        this.iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME);
    }
}

