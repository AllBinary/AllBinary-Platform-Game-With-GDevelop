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
import 'package:allbinary/org/allbinary/game/collision/CollidableBaseBehavior.dart';
import 'package:allbinary/org/allbinary/game/collision/CollidableInterfaceCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDConditionWithGroupActions.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/special/TempGameLayerUtil.dart';

class GDWithAllBinaryCollidableBehavior extends CollidableBaseBehavior {
    late GDConditionWithGroupActions conditionWIthGroupActions;
    late String IS_COLLISION;

    // Java field initializers run after the base constructor
    void initFieldsGDWithAllBinaryCollidableBehavior() {
    
    this.IS_COLLISION = "isCollision";
    }
    

    GDWithAllBinaryCollidableBehavior(GDConditionWithGroupActions collidableBehavior, bool collidable) : super(collidable) {
        this.initFieldsGDWithAllBinaryCollidableBehavior();
        
        this.conditionWIthGroupActions = collidableBehavior;
    }
    

    @override
    bool isCollision(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collisionLayer) {
        final GDWithAllBinaryCollidableBehavior gdWithAllBinaryCollidableBehavior = (jJavaCast<GDWithAllBinaryCollidableBehavior>(collisionLayer.getCollidableInferface()));
        if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            if (ownerLayer.getGroupInterface()[0]! != collisionLayer.getGroupInterface()[0]!) {
                if (!identical(ownerLayer, collisionLayer)) {
                    return super.isCollision(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }
    

    @override
    void collide(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collisionLayer) {
        if ((((collisionLayer as dynamic) as CollidableDestroyableDamageableLayer)).isDestroyed()) {
            return;
        }
        if ((((ownerLayer as dynamic) as CollidableDestroyableDamageableLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            final List<Group?> groupInterfaceArray = collisionLayer.getGroupInterface();
            final int size = groupInterfaceArray.length;
            int indexOfGroup = 0;
            late GDNode node;
            for (int index = 0; index < size; index++) {
                indexOfGroup = this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index]!);
                if (indexOfGroup >= 0) {
                    node = (jJavaCast<GDNode>(this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup)));
                    final TempGameLayerUtil tempGameLayerUtil = TempGameLayerUtil.getInstance();
                    tempGameLayerUtil.clear();
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer;
                    tempGameLayerUtil.clear2();
                }
            }
        } else {
        }
    }
    

    @override
    bool isCollisionInterface(covariant CollidableCompositeLayer ownerLayer, covariant CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }
    

    @override
    void collideInterface(covariant CollidableCompositeLayer ownerLayer, covariant CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log("No Longer Used", this);
    }
    

    String toString3(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer, StringMaker stringBuilder) {
        final StringUtil stringUtil = StringUtil.getInstance();
        int size = ownerLayer.getGroupInterface().length;
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString1(ownerLayer.getGroupInterface()[index]!));
        }
        stringBuilder.append(" != ");
        size = collisionLayer.getGroupInterface().length;
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString1(collisionLayer.getGroupInterface()[index]!));
        }
        return stringBuilder.toString();
    }
}

