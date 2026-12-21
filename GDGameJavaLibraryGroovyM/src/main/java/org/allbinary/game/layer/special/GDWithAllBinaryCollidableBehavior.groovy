/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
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

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDWithAllBinaryCollidableBehavior extends CollidableBaseBehavior {
    //protected final LogUtil logUtil = LogUtil.getInstance();
    public final GDConditionWithGroupActions conditionWIthGroupActions;

    public GDWithAllBinaryCollidableBehavior(final GDConditionWithGroupActions collidableBehavior, final boolean collidable) {
        super(collidable);
        this.@conditionWIthGroupActions = collidableBehavior;
    }

    private final String IS_COLLISION = 'isCollision';

    // TODO TWB Special Super Efficient Collision Processing
    @Override
    public boolean isCollision(final CollidableCompositeLayer ownerLayer, final CollidableCompositeLayer collisionLayer) {
        //        }
        final GDWithAllBinaryCollidableBehavior gdWithAllBinaryCollidableBehavior = (((GDWithAllBinaryCollidableBehavior) collisionLayer.getCollidableInferface()));
        //if(this.collidableBehavior.groupCollisionList.size() > 0) {
        if (gdWithAllBinaryCollidableBehavior.@conditionWIthGroupActions.@groupWithActionsList.size() > 0) {
            //logUtil.put(stringBuilder.append(this.ownerLayer.getGroupInterface()[0]).append(" != ").append(collisionLayer.getGroupInterface()[0]).toString(), this, IS_COLLISION);
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                //logUtil.put(this.toString(collisionLayer, stringBuilder), this, "isCollision - super");
                if (ownerLayer !== collisionLayer) {
                    return super.isCollision(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }

    //public void collide(CollidableDestroyableDamageableTeamLayer collisionLayer)
    @Override
    public void collide(final CollidableCompositeLayer ownerLayer, final CollidableCompositeLayer collisionLayer) throws Exception {
        if ((((CollidableDestroyableDamageableLayer) collisionLayer)).isDestroyed()) {
            return;
        }
        if ((((CollidableDestroyableDamageableLayer) ownerLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.@groupWithActionsList.size() > 0) {
            //logUtil.put(stringBuilder.append(COLLIDE).append(commonSeps.COLON).append(this.ownerLayer.getName()).append(commonSeps.COLON).append(collisionLayer.getName()).toString(), this, COLLIDE);
            final Group[] groupInterfaceArray = collisionLayer.getGroupInterface();
            //final GroupInterface[] groupInterfaceArray = this.ownerLayer.getGroupInterface();
            final int size = groupInterfaceArray.length;
            int indexOfGroup;
            GDNode node;
            for (int index = 0; index < size; index++) {
                indexOfGroup = this.conditionWIthGroupActions.@groupWithActionsList.indexOf(groupInterfaceArray[index]);
                //                logUtil.put(this.toString(collisionLayer, stringBuilder), this, COLLIDE);
                if (indexOfGroup >= 0) {
                    //logUtil.put("groupIndex: " + indexOfGroup, this, COLLIDE);
                    node = (((GDNode) this.conditionWIthGroupActions.@actionForGroupsList.get(indexOfGroup)));
                    final TempGameLayerUtil tempGameLayerUtil = TempGameLayerUtil.getInstance();
                    tempGameLayerUtil.clear();
                    tempGameLayerUtil.@gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.@gameLayerArray[1] = collisionLayer;
                    //node.processGD(ownerLayer, collisionLayer);
                    tempGameLayerUtil.clear2();
                }
            }
        } else {
        }
    }

    @Override
    public boolean isCollisionInterface(final CollidableCompositeLayer ownerLayer, final CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log('No Longer Used', this);
        return false;
    }

    @Override
    public void collideInterface(final CollidableCompositeLayer ownerLayer, final CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface) throws Exception {
        ForcedLogUtil.log('No Longer Used', this);
    }

    public String toString(final CollidableCompositeLayer ownerLayer, final CollidableCompositeLayer collisionLayer, final StringMaker stringBuilder) {
        final StringUtil stringUtil = StringUtil.getInstance();
        int size = ownerLayer.getGroupInterface().length;
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]));
        }
        stringBuilder.append(' != ');
        size = collisionLayer.getGroupInterface().length;
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index]));
        }
        return stringBuilder.toString();
    }

}


