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
// package org.allbinary.game.layer.special

class GDConditionWithGroupActions : JObjectBase
{
    BasicArrayList@ groupWithActionsList;
    BasicArrayList@ actionForGroupsList;

    // Java field initializers run after the super constructor
    void jfields_GDConditionWithGroupActions()
    {
    @this.groupWithActionsList = BasicArrayListD().jinit_BasicArrayListD();
    @this.actionForGroupsList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDConditionWithGroupActions@ jinit_GDConditionWithGroupActions()
    {
        this.jfields_GDConditionWithGroupActions();
        return this;
    }
    

    void append(StringMaker@ stringBuilder)
    {
        stringBuilder.append("GDConditionWithGroupActions: ");
        int size = this.groupWithActionsList.size();
        stringBuilder.appendint(size);
        stringBuilder.append(CommonSeps::getInstance().SPACE);
        for (int index = 0; index < size; index++) {
            stringBuilder.append(this.groupWithActionsList.get(index).toString());
        }
    }
}

namespace GDConditionWithGroupActions
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions().jinit_GDConditionWithGroupActions();
    }

    GDConditionWithGroupActions@ jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS;
    GDConditionWithGroupActions@ get_NULL_GD_CONDITION_WITH_GROUP_ACTIONS() property { jclinit(); return jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS; }
    void set_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(GDConditionWithGroupActions@ value) property { jclinit(); @jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = value; }
}

