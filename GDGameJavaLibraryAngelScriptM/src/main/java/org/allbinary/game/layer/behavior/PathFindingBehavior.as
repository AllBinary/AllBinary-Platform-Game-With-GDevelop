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

class PathFindingBehavior : GDBehavior
{
    

    PathFindingBehavior@ jinit_PathFindingBehavior()
    {
        this.jinit_GDBehavior();
        return this;
    }
    

    bool process(BasicArrayList@ gameLayerList, int index, Graphics@ graphics)
    {
        GDGameLayer@ gameLayer = cast<GDGameLayer>(gameLayerList.get(index));
        GDObject@ gdObject = gameLayer.gdObject;
        if (gdObject is null) {
            return false;
        }
        return false;
    }
    

    void setTarget(GDGameLayer@ sourceGameLayer, GDGameLayer@ targetGameLayer, int x, int y)
    {
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP);
        PathFindingLayerInterface@ pathFindingLayerInterface = (cast<PathFindingLayerInterface>(sourceGameLayer));
        pathFindingLayerInterface.setTarget(cast<PathFindingLayerInterface>(targetGameLayer));
    }
}

namespace PathFindingBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = PathFindingBehavior().jinit_PathFindingBehavior();
    }

    PathFindingBehavior@ jcell_instance;
    PathFindingBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PathFindingBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    PathFindingBehavior@ getInstance()
    {
        return PathFindingBehavior::instance;
    }
}

