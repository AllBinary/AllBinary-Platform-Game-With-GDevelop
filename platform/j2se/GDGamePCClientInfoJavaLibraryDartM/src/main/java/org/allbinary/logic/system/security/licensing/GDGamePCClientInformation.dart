/*
 *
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
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.logic.system.security.licensing

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameSoftwareInfo.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformation.dart';

class GDGamePCClientInformation extends AbeClientInformation {
    static final GDGamePCClientInformation instance = GDGamePCClientInformation();
    static const String PC_DESC = "PC";
    

    GDGamePCClientInformation() : super(jstr(GDGameSoftwareInfo.getInstance().getName()) + jstr(GDGamePCClientInformation.PC_DESC), GDGameSoftwareInfo.getInstance().getVersion(), jstr(GDGameSoftwareInfo.getInstance().getName()) + jstr(GDGamePCClientInformation.PC_DESC) + jfieldstr(() => CommonSeps.getInstance().SPACE) + jstr(GDGameSoftwareInfo.getInstance().getVersion()), GDGameSoftwareInfo.getInstance().toShortString()) {
        
    }
}

