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
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDEvent.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.dart';

class GDEventFactory {
    static final GDEventFactory instance = GDEventFactory();
    

    static GDEventFactory getInstance() {
        return GDEventFactory.instance;
    }
    

    GDEvent create(dynamic jsonObject) {
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final GDEventTypeFactory eventTypeFactory = GDEventTypeFactory.getInstance();
        String type = jsonObject.getString(gdProjectStrings.TYPE);
        if (("BuiltinCommonInstructions::JsCode" == type)) {
            return GDEvent(type, jsonObject);
        }
        type = eventTypeFactory.get(type);
        if (type == eventTypeFactory.COMMENT) {
            return GDCommentEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH) {
            return GDForEachEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH_CHILD) {
            return GDForEachChildVariableEvent(type, jsonObject);
        } else if (type == eventTypeFactory.GROUP) {
            return GDGroupEvent(type, jsonObject);
        } else if (type == eventTypeFactory.LINK) {
            return GDLinkEvent(type, jsonObject);
        } else if (type == eventTypeFactory.REPEAT) {
            return GDRepeatEvent(type, jsonObject);
        } else if (type == eventTypeFactory.STANDARD) {
            return GDStandardEvent(type, jsonObject);
        } else if (type == eventTypeFactory.WHILE) {
            return GDWhileEvent(type, jsonObject);
        }
        return GDEvent.NULL_GDEVENT;
    }
}

