/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
using StringMaker = org.allbinary.logic.@string.StringMaker;
using CommonSeps = org.allbinary.@string.CommonSeps;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.layer.special;

public class GDConditionWithGroupActions
{
    public static readonly GDConditionWithGroupActions NULL_GD_CONDITION_WITH_GROUP_ACTIONS = new GDConditionWithGroupActions();
    public readonly BasicArrayList groupWithActionsList = new BasicArrayListD();
    public readonly BasicArrayList actionForGroupsList = new BasicArrayListD();
    public GDConditionWithGroupActions()
    {
    }

    public virtual void append(StringMaker stringBuilder)
    {
        stringBuilder.append("GDConditionWithGroupActions: ");
        int size = this.groupWithActionsList.size();
        stringBuilder.appendint(size);
        stringBuilder.append(CommonSeps.getInstance().SPACE);
        for (int index = 0; index < size; index++) {
            stringBuilder.append(JavaText.toString(this.groupWithActionsList.get(index)));
        }
    }

}

