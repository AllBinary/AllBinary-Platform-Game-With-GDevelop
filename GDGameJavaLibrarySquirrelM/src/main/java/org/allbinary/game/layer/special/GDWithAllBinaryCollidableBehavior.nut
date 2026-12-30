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
// package org.allbinary.game.layer.special

class GDWithAllBinaryCollidableBehavior extends ::CollidableBaseBehavior {
    static jclassname = "GDWithAllBinaryCollidableBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    conditionWIthGroupActions = null;
    IS_COLLISION = null;

    function initFields_GDWithAllBinaryCollidableBehavior() {
        ;
        this.IS_COLLISION = "isCollision";
    }
    

    function jinit_GDWithAllBinaryCollidableBehavior_2(collidableBehavior, collidable) {
        base.jinit_CollidableBaseBehavior_1(collidable);
        this.initFields_GDWithAllBinaryCollidableBehavior();
        this.conditionWIthGroupActions = collidableBehavior;
        return this;
    }
    

    function isCollision_2(ownerLayer, collisionLayer) {
        local gdWithAllBinaryCollidableBehavior = (collisionLayer.getCollidableInferface_0());
        if ((gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size_0() > 0)) {
            if ((ownerLayer.getGroupInterface_0()[0] != collisionLayer.getGroupInterface_0()[0])) {
                if ((ownerLayer != collisionLayer)) {
                    return base.isCollision_2(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }
    

    function collide_2(ownerLayer, collisionLayer) {
        if ((collisionLayer).isDestroyed_0()) {
            return;
        }
        if ((ownerLayer).isDestroyed_0()) {
            return;
        }
        if ((this.conditionWIthGroupActions.groupWithActionsList.size_0() > 0)) {
            local groupInterfaceArray = collisionLayer.getGroupInterface_0();
            local size = groupInterfaceArray.len();
            local indexOfGroup = 0;
            local node = null;
            for (local index = 0; (index < size); index++) {
                indexOfGroup = this.conditionWIthGroupActions.groupWithActionsList.indexOf_1(groupInterfaceArray[index]);
                if ((indexOfGroup >= 0)) {
                    node = (this.conditionWIthGroupActions.actionForGroupsList.get_1(indexOfGroup));
                    local tempGameLayerUtil = ::TempGameLayerUtil.getInstance_0();
                    tempGameLayerUtil.clear_0();
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer;
                    tempGameLayerUtil.clear2_0();
                }
            }
        } else {
        }
    }
    

    function isCollisionInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2("No Longer Used", this);
        return false;
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2("No Longer Used", this);
    }
    

    function toString_3(ownerLayer, collisionLayer, stringBuilder) {
        local stringUtil = ::StringUtil.getInstance_0();
        local size = ownerLayer.getGroupInterface_0().len();
        for (local index = 0; (index < size); index++) {
            stringBuilder.append_1(stringUtil.toString_1(ownerLayer.getGroupInterface_0()[index]));
        }
        stringBuilder.append_1(" != ");
        size = collisionLayer.getGroupInterface_0().len();
        for (local index = 0; (index < size); index++) {
            stringBuilder.append_1(stringUtil.toString_1(collisionLayer.getGroupInterface_0()[index]));
        }
        return stringBuilder.toString_0();
    }
}


