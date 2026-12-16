/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.extensions

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.dart';
import 'package:allbinary/org/allbinary/gdevelop/project/GDProjectBehavior.dart';
import 'package:allbinary/org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';

class GDPlatformExtension extends GDBehaviorMetadata {
    static final GDPlatformExtension instance = GDPlatformExtension();
    late String NAMESPACE_SEP;

    // Java field initializers run after the base constructor
    void initFieldsGDPlatformExtension() {
    this.NAMESPACE_SEP = "::";
    }
    

    static GDPlatformExtension getInstance() {
        return GDPlatformExtension.instance;
    }
    

    GDPlatformExtension() : super(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA) {
        this.initFieldsGDPlatformExtension();
        
    }
}

