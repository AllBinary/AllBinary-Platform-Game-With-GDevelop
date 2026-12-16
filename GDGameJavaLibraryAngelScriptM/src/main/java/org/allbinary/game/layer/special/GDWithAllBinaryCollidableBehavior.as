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

class GDWithAllBinaryCollidableBehavior : CollidableBaseBehavior
{
    GDConditionWithGroupActions@ conditionWIthGroupActions;
    string IS_COLLISION_GDWithAllBinaryCollidableBehavior;

    // Java field initializers run after the super constructor
    void jfields_GDWithAllBinaryCollidableBehavior()
    {
    
    this.IS_COLLISION_GDWithAllBinaryCollidableBehavior = "isCollision";
    }
    

    GDWithAllBinaryCollidableBehavior@ jinit_GDWithAllBinaryCollidableBehavior(GDConditionWithGroupActions@ collidableBehavior, bool collidable)
    {
        this.jinit_CollidableBaseBehavior(collidable);
        this.jfields_GDWithAllBinaryCollidableBehavior();
        @this.conditionWIthGroupActions = collidableBehavior;
        return this;
    }
    

    bool isCollision(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collisionLayer)
    {
        GDWithAllBinaryCollidableBehavior@ gdWithAllBinaryCollidableBehavior = (cast<GDWithAllBinaryCollidableBehavior>(collisionLayer.getCollidableInferface()));
        if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            if (ownerLayer.getGroupInterface()[0] !is collisionLayer.getGroupInterface()[0]) {
                if (ownerLayer !is collisionLayer) {
                    return CollidableBaseBehavior::isCollision(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }
    

    void collide(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collisionLayer)
    {
        if ((cast<CollidableDestroyableDamageableLayer>(collisionLayer)).isDestroyed()) {
            return;
        }
        if ((cast<CollidableDestroyableDamageableLayer>(ownerLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            Group@[]@ groupInterfaceArray = collisionLayer.getGroupInterface();
            int size = int(groupInterfaceArray.length());
            int indexOfGroup = 0;
            GDNode@ node;
            for (int index = 0; index < size; index++) {
                indexOfGroup = this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index]);
                if (indexOfGroup >= 0) {
                    @node = (cast<GDNode>(this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup)));
                    TempGameLayerUtil@ tempGameLayerUtil = TempGameLayerUtil::getInstance();
                    tempGameLayerUtil.clear();
                    @tempGameLayerUtil.gameLayerArray[0] = ownerLayer;
                    @tempGameLayerUtil.gameLayerArray[1] = collisionLayer;
                    tempGameLayerUtil.clear2();
                }
            }
        } else {
        }
    }
    

    bool isCollisionInterface(CollidableCompositeLayer@ ownerLayer, CollidableInterfaceCompositeInterface@ collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil::log("No Longer Used", this);
        return false;
    }
    

    void collideInterface(CollidableCompositeLayer@ ownerLayer, CollidableInterfaceCompositeInterface@ collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil::log("No Longer Used", this);
    }
    

    string toString(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collisionLayer, StringMaker@ stringBuilder)
    {
        StringUtil@ stringUtil = StringUtil::getInstance();
        int size = int(ownerLayer.getGroupInterface().length());
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]));
        }
        stringBuilder.append(" != ");
        size = int(collisionLayer.getGroupInterface().length());
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index]));
        }
        return stringBuilder.toString();
    }
}

