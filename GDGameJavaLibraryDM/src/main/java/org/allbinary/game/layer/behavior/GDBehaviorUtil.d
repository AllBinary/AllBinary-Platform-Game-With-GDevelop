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
module org_allbinary_game_layer_behavior_GDBehaviorUtil;

import jall;
static import org_allbinary_game_layer_behavior_DraggableBehavior;
static import org_allbinary_game_layer_behavior_PathFindingBehavior;
static import org_allbinary_game_layer_behavior_GDBehavior;

class GDBehaviorUtil : JObjectBase
{
    alias DraggableBehavior = org_allbinary_game_layer_behavior_DraggableBehavior.DraggableBehavior;
    alias PathFindingBehavior = org_allbinary_game_layer_behavior_PathFindingBehavior.PathFindingBehavior;
    alias GDBehavior = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior;
    int PATHFINDING_BEHAVIOR_INDEX = 0; alias PATHFINDING_BEHAVIOR_INDEX_jfield = PATHFINDING_BEHAVIOR_INDEX;
    int DRAGGABLE_BEHAVIOR_INDEX = 1; alias DRAGGABLE_BEHAVIOR_INDEX_jfield = DRAGGABLE_BEHAVIOR_INDEX;
    int PHYSICS2_BEHAVIOR_INDEX = 2; alias PHYSICS2_BEHAVIOR_INDEX_jfield = PHYSICS2_BEHAVIOR_INDEX;
    int TOPDOWNMOVEMENT_BEHAVIOR_INDEX; alias TOPDOWNMOVEMENT_BEHAVIOR_INDEX_jfield = TOPDOWNMOVEMENT_BEHAVIOR_INDEX;
    int SPRITEPROJECTION_BEHAVIOR_INDEX; alias SPRITEPROJECTION_BEHAVIOR_INDEX_jfield = SPRITEPROJECTION_BEHAVIOR_INDEX;
    int MAX; alias MAX_jfield = MAX;
    private static __gshared GDBehaviorUtil jcell_instance;
    private static ref GDBehaviorUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDBehaviorUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDBehaviorUtil()
{
    this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + 1;
    this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1;
    this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1;
}

this()
{
    this.jfields_GDBehaviorUtil();
}
    

    static GDBehaviorUtil getInstance_jstatic()
    {
        return GDBehaviorUtil.instance;
    }
    

    GDBehavior getInstance(int index)
    {
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior.getInstance();
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior.getInstance();
        } else {
            throw jthrowable(new JRuntimeException());
        }
        return null;
    }
}

