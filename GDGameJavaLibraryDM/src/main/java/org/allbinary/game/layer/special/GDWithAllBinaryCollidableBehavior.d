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
module org_allbinary_game_layer_special_GDWithAllBinaryCollidableBehavior;

import jall;
static import org_allbinary_game_collision_CollidableBaseBehavior;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_layer_special_GDConditionWithGroupActions;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_special_TempGameLayerUtil;

class GDWithAllBinaryCollidableBehavior : org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior
{
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GDConditionWithGroupActions = org_allbinary_game_layer_special_GDConditionWithGroupActions.GDConditionWithGroupActions;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias TempGameLayerUtil = org_allbinary_game_layer_special_TempGameLayerUtil.TempGameLayerUtil;
    GDConditionWithGroupActions conditionWIthGroupActions; alias conditionWIthGroupActions_jfield = conditionWIthGroupActions;
    private string IS_COLLISION = "isCollision"; alias IS_COLLISION_jfield = IS_COLLISION;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollision") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollision").length > 0) alias isCollision = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.isCollision;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collide") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collide").length > 0) alias collide = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.collide;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollisionInterface") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollisionInterface").length > 0) alias isCollisionInterface = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.isCollisionInterface;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collideInterface") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collideInterface").length > 0) alias collideInterface = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.collideInterface;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "toString") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "toString").length > 0) alias toString = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.toString;
    

    this(GDConditionWithGroupActions collidableBehavior, bool collidable)
    {
        super(collidable);
        this.conditionWIthGroupActions = collidableBehavior;
    }
    

    override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        GDWithAllBinaryCollidableBehavior gdWithAllBinaryCollidableBehavior = (jcast!(GDWithAllBinaryCollidableBehavior)(collisionLayer.getCollidableInferface()));
        if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                if (ownerLayer !is collisionLayer) {
                    return super.isCollision(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }
    

    override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        if ((jcast!(CollidableDestroyableDamageableLayer)(collisionLayer)).isDestroyed()) {
            return;
        }
        if ((jcast!(CollidableDestroyableDamageableLayer)(ownerLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            Group[] groupInterfaceArray = collisionLayer.getGroupInterface();
            int size = cast(int) groupInterfaceArray.length;
            int indexOfGroup;
            GDNode node;
            for (int index = 0; index < size; index++) {
                indexOfGroup = this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index]);
                if (indexOfGroup >= 0) {
                    node = (jcast!(GDNode)(this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup)));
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
    

    override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }
    

    override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
    }
    

    string toString(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer, StringMaker stringBuilder)
    {
        StringUtil stringUtil = StringUtil.getInstance();
        int size = cast(int) ownerLayer.getGroupInterface().length;
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]));
        }
        stringBuilder.append(" != ");
        size = cast(int) collisionLayer.getGroupInterface().length;
        for (int index = 0; index < size; index++) {
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index]));
        }
        return jstr(stringBuilder);
    }
}

