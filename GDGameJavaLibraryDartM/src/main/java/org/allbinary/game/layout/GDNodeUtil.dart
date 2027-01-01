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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNodes.dart';

class GDNodeUtil {
    static final GDNodeUtil instance = GDNodeUtil();
    late GDNode NULL_GDNODE;
    late BasicArrayList gdNodesList;

    // Java field initializers run after the base constructor
    void initFieldsGDNodeUtil() {
    this.NULL_GDNODE = GDNode(Integer.MIN_VALUE);
    this.gdNodesList = BasicArrayListD();
    }

    GDNodeUtil() {
        this.initFieldsGDNodeUtil();
    }
    

    static GDNodeUtil getInstance() {
        return GDNodeUtil.instance;
    }
    

    GDNodes getOrCreateInstance(int index) {
        while (index > jint(this.gdNodesList.size() - 1)) {
            this.gdNodesList.add(GDNodes());
        }
        return jJavaCast<GDNodes>(this.gdNodesList.get(index));
    }
}

