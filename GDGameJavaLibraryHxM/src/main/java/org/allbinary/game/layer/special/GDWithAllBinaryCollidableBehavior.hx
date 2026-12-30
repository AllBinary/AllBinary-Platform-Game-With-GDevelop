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
package org.allbinary.game.layer.special;

import org.allbinary.game.collision.CollidableBaseBehavior;
import org.allbinary.game.collision.CollidableInterfaceCompositeInterface;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupInterface;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;

class GDWithAllBinaryCollidableBehavior extends CollidableBaseBehavior {
    public final conditionWIthGroupActions : GDConditionWithGroupActions;
    public function new(collidableBehavior : GDConditionWithGroupActions, collidable : Bool) {
        super(collidable);
        this.conditionWIthGroupActions = collidableBehavior;
    }

    private final IS_COLLISION : String = "isCollision";
    public override function isCollision(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer) : Bool {
        final gdWithAllBinaryCollidableBehavior : GDWithAllBinaryCollidableBehavior = ((cast collisionLayer.getCollidableInferface() : GDWithAllBinaryCollidableBehavior));
        if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                if (ownerLayer != collisionLayer) {
                    return super.isCollision(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }

    // throws Exception
    public override function collide(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer) : Void {
        if (((cast collisionLayer : CollidableDestroyableDamageableLayer)).isDestroyed()) {
            return;
        }
        if (((cast ownerLayer : CollidableDestroyableDamageableLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            final groupInterfaceArray : haxe.ds.Vector<Group> = collisionLayer.getGroupInterface();
            final size : Int = groupInterfaceArray.length;
            var indexOfGroup : Int = 0;
            var node : GDNode = null;
            for (index in 0...size) {
                indexOfGroup = jre.lang.JavaString.indexOfValue(this.conditionWIthGroupActions.groupWithActionsList, groupInterfaceArray[index]);
                if (indexOfGroup >= 0) {
                    node = ((cast this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup) : GDNode));
                    final tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance();
                    tempGameLayerUtil.clear();
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer;
                    tempGameLayerUtil.clear2();
                }
            }
        } else {
        }
    }

    public override function isCollisionInterface(ownerLayer : CollidableCompositeLayer, collidableInterfaceCompositeInterface : CollidableInterfaceCompositeInterface) : Bool {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }

    // throws Exception
    public override function collideInterface(ownerLayer : CollidableCompositeLayer, collidableInterfaceCompositeInterface : CollidableInterfaceCompositeInterface) : Void {
        ForcedLogUtil.log("No Longer Used", this);
    }

    public function toString(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer, stringBuilder : StringMaker) : String {
        final stringUtil : StringUtil = StringUtil.getInstance();
        var size : Int = ownerLayer.getGroupInterface().length;
        for (index in 0...size) {
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]));
        }
        stringBuilder.append(" != ");
        size = collisionLayer.getGroupInterface().length;
        for (index in 0...size) {
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index]));
        }
        return Std.string(stringBuilder);
    }

}

