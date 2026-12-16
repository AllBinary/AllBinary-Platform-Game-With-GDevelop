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
// package org.allbinary.game.combat.destroy

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.dart';

class GDDestroyableSimpleBehavior extends DestroyableSimpleBehavior {
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsGDDestroyableSimpleBehavior() {
    this.logUtil = LogUtil.getInstance();
    }
    

    GDDestroyableSimpleBehavior(CollidableCompositeLayer ownerLayer) : super(ownerLayer) {
        this.initFieldsGDDestroyableSimpleBehavior();
        
    }
    

    @override
    void setDestroyed(bool destroyed) {
        super.setDestroyed(destroyed);
    }
}

