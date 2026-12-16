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
module org_allbinary_game_layer_special_GDConditionWithGroupActions;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class GDConditionWithGroupActions : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList groupWithActionsList;
    BasicArrayList actionForGroupsList;
    private static __gshared GDConditionWithGroupActions jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS;
    static ref GDConditionWithGroupActions NULL_GD_CONDITION_WITH_GROUP_ACTIONS() { jclinit(); return jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = new GDConditionWithGroupActions();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDConditionWithGroupActions()
{
    this.groupWithActionsList = new BasicArrayListD();
    this.actionForGroupsList = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_GDConditionWithGroupActions();
    }
    

    void append(StringMaker stringBuilder)
    {
        stringBuilder.append("GDConditionWithGroupActions: ");
        int size = this.groupWithActionsList.size();
        stringBuilder.appendint(size);
        stringBuilder.append(CommonSeps.getInstance().SPACE);
        for (int index = 0; index < size; index++) {
            stringBuilder.append(jstr(this.groupWithActionsList.get(index)));
        }
    }
}

