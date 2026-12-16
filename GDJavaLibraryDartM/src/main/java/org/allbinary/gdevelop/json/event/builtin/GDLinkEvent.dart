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
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.dart';

class GDLinkEvent extends GDEvent {
    late LogUtil logUtil;
    late String target;
    int includeConfig = 0;
    late String eventsGroupName;
    int includeStart = 0;
    int includeEnd = 0;
    bool linkWasInvalid = false;

    // Java field initializers run after the base constructor
    void initFieldsGDLinkEvent() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    
    
    
    }
    

    GDLinkEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDLinkEvent();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final GDIncludeConfigFactory includeConfigFactory = GDIncludeConfigFactory.getInstance();
        final JSONObject includeJSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE);
        this.includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG);
        this.target = jsonObject.getString(gdProjectStrings.TARGET);
        if (this.includeConfig == includeConfigFactory.INCLUDE_ALL) {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING;
        } else if (this.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP) {
            this.eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP);
        } else {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, JException('Exception', ''));
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
    }
}

