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
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/game/layout/BaseGDNodeStats.dart';
import 'package:allbinary/org/allbinary/game/layout/CallCountGDNodeStats.dart';
import 'package:allbinary/org/allbinary/game/layout/CallStackGDNodeStats.dart';

class GDNodeStatsFactory extends BaseGDNodeStats {
    static final BaseGDNodeStats instance = BaseGDNodeStats();
    late CallCountGDNodeStats callCountGDNodeStats;
    late CallStackGDNodeStats callStackGDNodeStats;

    // Java field initializers run after the base constructor
    void initFieldsGDNodeStatsFactory() {
    this.callCountGDNodeStats = CallCountGDNodeStats();
    this.callStackGDNodeStats = CallStackGDNodeStats();
    }

    GDNodeStatsFactory() {
        this.initFieldsGDNodeStatsFactory();
    }
    

    static BaseGDNodeStats getInstance() {
        return GDNodeStatsFactory.instance;
    }
    

    @override
    void reset() {
        this.callCountGDNodeStats.reset();
        this.callStackGDNodeStats.reset();
    }
    

    @override
    void push(int index, int name) {
        this.callCountGDNodeStats.push(index, name);
        this.callStackGDNodeStats.push(index, name);
    }
    

    @override
    void log(dynamic stringBuilder, dynamic anyType) {
        this.callCountGDNodeStats.log(stringBuilder);
        this.callStackGDNodeStats.log(stringBuilder, anyType);
    }
}

