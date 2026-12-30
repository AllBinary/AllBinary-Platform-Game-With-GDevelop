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
// package org.allbinary.game.combat.destroy
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.logic.communication.log.LogUtil

@global export class GDDestroyableSimpleBehavior extends DestroyableSimpleBehavior {

    jclassName(): string {
        return "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior";
    }
    logUtil: LogUtil | null = null;

    jfields_GDDestroyableSimpleBehavior(): void {
    this.logUtil = LogUtil.getInstance();
    }
    

    jinit_GDDestroyableSimpleBehavior_1(ownerLayer: CollidableCompositeLayer | null): GDDestroyableSimpleBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_DestroyableSimpleBehavior_1(ownerLayer);
        this.jfields_GDDestroyableSimpleBehavior();
        return this;
    }
    

    setDestroyed(destroyed: bool): void {
        if (JThrowable.pending !== null) return;
        super.setDestroyed(destroyed); if (JThrowable.pending !== null) return;
    }
}

