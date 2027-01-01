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
module org_allbinary_game_layout_GDNodes;

import jall;
static import org_allbinary_thread_NullRunnable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layout_GDNode;

class GDNodes : JObjectBase
{
    alias NullRunnable = org_allbinary_thread_NullRunnable.NullRunnable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    BasicArrayList runnableList; alias runnableList_jfield = runnableList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDNodes()
{
    this.runnableList = new BasicArrayListD();
}

this()
{
    this.jfields_GDNodes();
}
    

    void process()
    {
        GDNode gdNode;
        int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            gdNode = jcast!(GDNode)(this.runnableList.get(index));
            gdNode.currentRunnable.run();
        }
    }
    

    void clear()
    {
        GDNode gdNode;
        int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            gdNode = jcast!(GDNode)(this.runnableList.get(index));
            gdNode.currentRunnable = NullRunnable.getInstance();
        }
    }
}

