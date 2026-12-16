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
// package org.allbinary.game.layer.special

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';

class GDConditionWithGroupActions {
    static final GDConditionWithGroupActions NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions();
    late BasicArrayList groupWithActionsList;
    late BasicArrayList actionForGroupsList;

    // Java field initializers run after the base constructor
    void initFieldsGDConditionWithGroupActions() {
    this.groupWithActionsList = BasicArrayListD();
    this.actionForGroupsList = BasicArrayListD();
    }
    

    GDConditionWithGroupActions() {
        this.initFieldsGDConditionWithGroupActions();
    }
    

    void append(dynamic stringBuilder) {
        stringBuilder.append("GDConditionWithGroupActions: ");
        final int size = this.groupWithActionsList.size();
        stringBuilder.appendint(size);
        stringBuilder.append(CommonSeps.getInstance().SPACE);
        for (int index = 0; index < size; index++) {
            stringBuilder.append(this.groupWithActionsList.get(index).toString());
        }
    }
}

