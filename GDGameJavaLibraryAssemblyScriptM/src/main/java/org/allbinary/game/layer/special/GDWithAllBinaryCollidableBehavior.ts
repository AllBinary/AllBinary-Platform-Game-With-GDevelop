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
// import org.allbinary.game.collision.CollidableBaseBehavior
// import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
// import org.allbinary.game.identification.Group
// import org.allbinary.game.identification.GroupInterface
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.logic.communication.log.ForcedLogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil

@global export class GDWithAllBinaryCollidableBehavior extends CollidableBaseBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior";
    }
    conditionWIthGroupActions: GDConditionWithGroupActions | null = null;
    IS_COLLISION: string | null = null;

    jfields_GDWithAllBinaryCollidableBehavior(): void {
    
    this.IS_COLLISION = "isCollision";
    }
    

    jinit_GDWithAllBinaryCollidableBehavior_2(collidableBehavior: GDConditionWithGroupActions | null, collidable: bool): GDWithAllBinaryCollidableBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_CollidableBaseBehavior_1(collidable);
        this.jfields_GDWithAllBinaryCollidableBehavior();
        this.conditionWIthGroupActions = collidableBehavior;
        return this;
    }
    

    isCollision(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let gdWithAllBinaryCollidableBehavior: GDWithAllBinaryCollidableBehavior | null = (changetype<GDWithAllBinaryCollidableBehavior | null>(collisionLayer!.getCollidableInferface())); if (JThrowable.pending !== null) return false;
        if (gdWithAllBinaryCollidableBehavior!.conditionWIthGroupActions!.groupWithActionsList!.size() > 0) { if (JThrowable.pending !== null) return false;
            if (JArrays.get(ownerLayer!.getGroupInterface(), 0) != JArrays.get(collisionLayer!.getGroupInterface(), 0)) { if (JThrowable.pending !== null) return false;
                if (ownerLayer != collisionLayer) {
                    return super.isCollision(ownerLayer, collisionLayer);
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    collide(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null): void {
        if (JThrowable.pending !== null) return;
        if ((changetype<CollidableDestroyableDamageableLayer | null>(collisionLayer))!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if ((changetype<CollidableDestroyableDamageableLayer | null>(ownerLayer))!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.conditionWIthGroupActions!.groupWithActionsList!.size() > 0) { if (JThrowable.pending !== null) return;
            let groupInterfaceArray: StaticArray<Group | null> | null = collisionLayer!.getGroupInterface(); if (JThrowable.pending !== null) return;
            let size: i32 = groupInterfaceArray!.length;
            let indexOfGroup: i32 = 0;
            let node: GDNode | null = null;
            for (let index: i32 = 0; index < size; index++) {
                { const jt = this.conditionWIthGroupActions!.groupWithActionsList!.indexOf(JArrays.get(groupInterfaceArray, index)); if (JThrowable.pending !== null) return; indexOfGroup = jt; }; if (JThrowable.pending !== null) return;
                if (indexOfGroup >= 0) {
                    { const jt = (changetype<GDNode | null>(this.conditionWIthGroupActions!.actionForGroupsList!.get(indexOfGroup))); if (JThrowable.pending !== null) return; node = jt; }; if (JThrowable.pending !== null) return;
                    let tempGameLayerUtil: TempGameLayerUtil | null = TempGameLayerUtil.getInstance(); if (JThrowable.pending !== null) return;
                    tempGameLayerUtil!.clear(); if (JThrowable.pending !== null) return;
                    JArrays.put(tempGameLayerUtil!.gameLayerArray, 0, ownerLayer); if (JThrowable.pending !== null) return;
                    JArrays.put(tempGameLayerUtil!.gameLayerArray, 1, collisionLayer); if (JThrowable.pending !== null) return;
                    tempGameLayerUtil!.clear2(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    isCollisionInterface(ownerLayer: CollidableCompositeLayer | null, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface | null): bool {
        if (JThrowable.pending !== null) return false;
        ForcedLogUtil.log("No Longer Used", this); if (JThrowable.pending !== null) return false;
        return false;
    }
    

    collideInterface(ownerLayer: CollidableCompositeLayer | null, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface | null): void {
        if (JThrowable.pending !== null) return;
        ForcedLogUtil.log("No Longer Used", this); if (JThrowable.pending !== null) return;
    }
    

    toString3(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null, stringBuilder: StringMaker | null): string | null {
        if (JThrowable.pending !== null) return null;
        let stringUtil: StringUtil | null = StringUtil.getInstance(); if (JThrowable.pending !== null) return null;
        let size: i32 = JArrays.lenp(ownerLayer!.getGroupInterface()); if (JThrowable.pending !== null) return null;
        for (let index: i32 = 0; index < size; index++) {
            stringBuilder!.append(stringUtil!.toString1(JArrays.get(ownerLayer!.getGroupInterface(), index))); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        stringBuilder!.append(" != "); if (JThrowable.pending !== null) return null;
        { const jt = JArrays.lenp(collisionLayer!.getGroupInterface()); if (JThrowable.pending !== null) return null; size = jt; }; if (JThrowable.pending !== null) return null;
        for (let index: i32 = 0; index < size; index++) {
            stringBuilder!.append(stringUtil!.toString1(JArrays.get(collisionLayer!.getGroupInterface(), index))); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(stringBuilder);
    }
}

