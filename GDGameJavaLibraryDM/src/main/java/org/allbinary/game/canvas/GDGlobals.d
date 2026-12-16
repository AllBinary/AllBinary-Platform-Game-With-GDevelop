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
module org_allbinary_game_canvas_GDGlobals;

import jall;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_ArrayUtil;

class GDGlobals : JObjectBase
{
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ArrayUtil = org_allbinary_util_ArrayUtil.ArrayUtil;
    NullUtil nullUtil;
    ArrayUtil arrayUtil;
    GroupFactory groupFactory;
    CommonStrings commonStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGlobals()
{
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.groupFactory = GroupFactory.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_GDGlobals();
}
}

