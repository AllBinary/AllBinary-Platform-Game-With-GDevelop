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

using System;
using System.Linq;
//using LogUtil = org.allbinary.logic.communication.log.LogUtil;
//using StringMaker = org.allbinary.logic.@string.StringMaker;
//using CommonStrings = org.allbinary.@string.CommonStrings;
using NullRunnable = org.allbinary.thread.NullRunnable;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.layout;

public class GDNodes
{
    public readonly BasicArrayList runnableList = new BasicArrayListD();
    public virtual void process()
    {
        GDNode gdNode = null;
        int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            gdNode = ((GDNode) this.runnableList.get(index));
            gdNode.currentRunnable.run();
        }
    }

    public virtual void clear()
    {
        GDNode gdNode = null;
        int size2 = this.runnableList.size();
        for (int index = 0; index < size2; index++) {
            gdNode = ((GDNode) this.runnableList.get(index));
            gdNode.currentRunnable = NullRunnable.getInstance();
        }
    }

}

