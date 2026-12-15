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
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.layout;

public class GDNodeUtil
{
    private static readonly GDNodeUtil instance = new GDNodeUtil();
    public static GDNodeUtil getInstance()
    {
        return GDNodeUtil.instance;
    }

    public readonly GDNode NULL_GDNODE = new GDNode(int.MinValue);
    public readonly BasicArrayList gdNodesList = new BasicArrayListD();
    public virtual GDNodes getOrCreateInstance(int index)
    {
        while (index > this.gdNodesList.size() - 1) {
            this.gdNodesList.add(new GDNodes());
        }
        return ((GDNodes) this.gdNodesList.get(index));
    }

}

