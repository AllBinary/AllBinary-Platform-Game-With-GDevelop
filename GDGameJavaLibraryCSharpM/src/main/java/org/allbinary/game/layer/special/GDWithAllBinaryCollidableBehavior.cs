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

using System;
using System.Linq;
using CollidableBaseBehavior = org.allbinary.game.collision.CollidableBaseBehavior;
using CollidableInterfaceCompositeInterface = org.allbinary.game.collision.CollidableInterfaceCompositeInterface;
using Group = org.allbinary.game.identification.Group;
//using GroupInterface = org.allbinary.game.identification.GroupInterface;
using CollidableCompositeLayer = org.allbinary.game.layer.CollidableCompositeLayer;
using GDNode = org.allbinary.game.layout.GDNode;
using ForcedLogUtil = org.allbinary.logic.communication.log.ForcedLogUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using StringUtil = org.allbinary.logic.@string.StringUtil;

namespace org.allbinary.game.layer.special;

public class GDWithAllBinaryCollidableBehavior : CollidableBaseBehavior
{
    public readonly GDConditionWithGroupActions conditionWIthGroupActions;
    public GDWithAllBinaryCollidableBehavior(GDConditionWithGroupActions collidableBehavior, bool collidable) : base(collidable)
    {
        // Constructor invocation emitted in the initializer.
        this.conditionWIthGroupActions = collidableBehavior;
    }

    private readonly string IS_COLLISION = "isCollision";
    public override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        GDWithAllBinaryCollidableBehavior gdWithAllBinaryCollidableBehavior = (((GDWithAllBinaryCollidableBehavior) collisionLayer.getCollidableInferface()));
        if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                if (ownerLayer != collisionLayer) {
                    return base.isCollision(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }

    // throws Exception
    public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        if ((((CollidableDestroyableDamageableLayer) collisionLayer)).isDestroyed()) {
            return;
        }
        if ((((CollidableDestroyableDamageableLayer) ownerLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            Group[] groupInterfaceArray = collisionLayer.getGroupInterface();
            int size = groupInterfaceArray.Length;
            int indexOfGroup = 0;
            GDNode node = null;
            for (int index = 0; index < size; index++) {
                indexOfGroup = this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index]);
                if (indexOfGroup >= 0) {
                    node = (((GDNode) this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup)));
                    TempGameLayerUtil tempGameLayerUtil = TempGameLayerUtil.getInstance();
                    tempGameLayerUtil.clear();
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer;
                    tempGameLayerUtil.clear2();
                }
            }
        } else {
        }
    }

    public override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }

    // throws Exception
    public override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
    }

    public virtual string toString(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer, StringMaker stringBuilder)
    {
        StringUtil stringUtil = StringUtil.getInstance();
        int size = ownerLayer.getGroupInterface().Length;
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index_swtLocal0]));
        }
        stringBuilder.append(" != ");
        size = collisionLayer.getGroupInterface().Length;
        for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index_swtLocal1]));
        }
        return stringBuilder.ToString();
    }

}

