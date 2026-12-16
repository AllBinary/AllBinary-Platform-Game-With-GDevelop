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

class GDNodeUtil : JObjectBase
{
    GDNode@ NULL_GDNODE;
    BasicArrayList@ gdNodesList;

    // Java field initializers run after the super constructor
    void jfields_GDNodeUtil()
    {
    @this.NULL_GDNODE = GDNode().jinit_GDNode(Integer::MIN_VALUE);
    @this.gdNodesList = BasicArrayListD().jinit_BasicArrayListD();
    }

    GDNodeUtil@ jinit_GDNodeUtil()
    {
        this.jfields_GDNodeUtil();
        return this;
    }
    

    GDNodes@ getOrCreateInstance(int index)
    {
        while (index > this.gdNodesList.size() - 1) {
            this.gdNodesList.add(GDNodes().jinit_GDNodes());
        }
        return cast<GDNodes>(this.gdNodesList.get(index));
    }
}

namespace GDNodeUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDNodeUtil().jinit_GDNodeUtil();
    }

    GDNodeUtil@ jcell_instance;
    GDNodeUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDNodeUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    GDNodeUtil@ getInstance()
    {
        return GDNodeUtil::instance;
    }
}

