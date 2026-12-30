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
package org.allbinary.game.combat.destroy;

import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.logic.communication.log.LogUtil;

class GDDestroyableSimpleBehavior extends DestroyableSimpleBehavior {
    public final logUtil : LogUtil;
    public function new(ownerLayer : CollidableCompositeLayer) {
        super(ownerLayer);
        this.logUtil = LogUtil.getInstance();
    }

    public override function setDestroyed(destroyed : Bool) : Void {
        super.setDestroyed(destroyed);
    }

}

