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
// package org.allbinary.game.layer.behavior

class GDBehaviorUtil : JObjectBase
{
    int PATHFINDING_BEHAVIOR_INDEX;
    int DRAGGABLE_BEHAVIOR_INDEX;
    int PHYSICS2_BEHAVIOR_INDEX;
    int TOPDOWNMOVEMENT_BEHAVIOR_INDEX;
    int SPRITEPROJECTION_BEHAVIOR_INDEX;
    int MAX;

    // Java field initializers run after the super constructor
    void jfields_GDBehaviorUtil()
    {
    this.PATHFINDING_BEHAVIOR_INDEX = 0;
    this.DRAGGABLE_BEHAVIOR_INDEX = 1;
    this.PHYSICS2_BEHAVIOR_INDEX = 2;
    this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + 1;
    this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1;
    this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1;
    }

    GDBehaviorUtil@ jinit_GDBehaviorUtil()
    {
        this.jfields_GDBehaviorUtil();
        return this;
    }
    

    GDBehavior@ getInstance(int index)
    {
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior::getInstance();
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior::getInstance();
        } else {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        return null;
    }
}

namespace GDBehaviorUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDBehaviorUtil().jinit_GDBehaviorUtil();
    }

    GDBehaviorUtil@ jcell_instance;
    GDBehaviorUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDBehaviorUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    GDBehaviorUtil@ getInstance_jstatic()
    {
        return GDBehaviorUtil::instance;
    }
}

