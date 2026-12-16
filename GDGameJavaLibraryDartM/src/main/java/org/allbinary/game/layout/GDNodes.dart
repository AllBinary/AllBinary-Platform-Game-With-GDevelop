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
import 'package:allbinary/org/allbinary/thread/NullRunnable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';

class GDNodes {
    late BasicArrayList runnableList;

    // Java field initializers run after the base constructor
    void initFieldsGDNodes() {
    this.runnableList = BasicArrayListD();
    }

    GDNodes() {
        this.initFieldsGDNodes();
    }
    

    void process() {
        late GDNode gdNode;
        final int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            gdNode = jJavaCast<GDNode>(this.runnableList.get(index));
            gdNode.currentRunnable.run();
        }
    }
    

    void clear() {
        late GDNode gdNode;
        final int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            gdNode = jJavaCast<GDNode>(this.runnableList.get(index));
            gdNode.currentRunnable = NullRunnable.getInstance();
        }
    }
}

