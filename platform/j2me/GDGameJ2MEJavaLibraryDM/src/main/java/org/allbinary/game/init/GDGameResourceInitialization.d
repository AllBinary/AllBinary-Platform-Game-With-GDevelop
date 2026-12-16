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
module org_allbinary_game_init_GDGameResourceInitialization;

import jall;
static import org_allbinary_game_resource_ResourceInitialization;

class GDGameResourceInitialization : org_allbinary_game_resource_ResourceInitialization.ResourceInitialization
{
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    static if (__traits(hasMember, org_allbinary_game_resource_ResourceInitialization.ResourceInitialization, "init_") && __traits(getOverloads, org_allbinary_game_resource_ResourceInitialization.ResourceInitialization, "init_").length > 0) alias init_ = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization.init_;
    

    this()
    {
    }
    

    override void init_()
    {
        super.init_();
    }
}

