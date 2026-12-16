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
// package org.allbinary.game.layout

class GDNodes : JObjectBase
{
    BasicArrayList@ runnableList;

    // Java field initializers run after the super constructor
    void jfields_GDNodes()
    {
    @this.runnableList = BasicArrayListD().jinit_BasicArrayListD();
    }

    GDNodes@ jinit_GDNodes()
    {
        this.jfields_GDNodes();
        return this;
    }
    

    void process()
    {
        GDNode@ gdNode;
        int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            @gdNode = cast<GDNode>(this.runnableList.get(index));
            gdNode.currentRunnable.run();
        }
    }
    

    void clear()
    {
        GDNode@ gdNode;
        int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            @gdNode = cast<GDNode>(this.runnableList.get(index));
            @gdNode.currentRunnable = NullRunnable::getInstance();
        }
    }
}

