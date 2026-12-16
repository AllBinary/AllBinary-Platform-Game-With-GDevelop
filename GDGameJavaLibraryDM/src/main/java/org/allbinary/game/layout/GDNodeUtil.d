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
module org_allbinary_game_layout_GDNodeUtil;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_game_layout_GDNodes;

class GDNodeUtil : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias GDNodes = org_allbinary_game_layout_GDNodes.GDNodes;
    GDNode NULL_GDNODE;
    BasicArrayList gdNodesList;
    private static __gshared GDNodeUtil jcell_instance;
    private static ref GDNodeUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDNodeUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDNodeUtil()
{
    this.NULL_GDNODE = new GDNode(Integer.MIN_VALUE);
    this.gdNodesList = new BasicArrayListD();
}

this()
{
    this.jfields_GDNodeUtil();
}
    

    static GDNodeUtil getInstance()
    {
        return GDNodeUtil.instance;
    }
    

    GDNodes getOrCreateInstance(int index)
    {
        while (index > this.gdNodesList.size() - 1) {
            this.gdNodesList.add(new GDNodes());
        }
        return jcast!(GDNodes)(this.gdNodesList.get(index));
    }
}

