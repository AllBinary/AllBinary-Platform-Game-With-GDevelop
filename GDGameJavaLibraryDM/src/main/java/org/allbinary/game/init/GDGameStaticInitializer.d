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
module org_allbinary_game_init_GDGameStaticInitializer;

import jall;
static import org_allbinary_game_resource_ResourceInitialization;
static import org_allbinary_game_init_CommonGameInitialization;

class GDGameStaticInitializer : org_allbinary_game_init_CommonGameInitialization.CommonGameInitialization
{
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    alias CommonGameInitialization = org_allbinary_game_init_CommonGameInitialization.CommonGameInitialization;
    static if (__traits(hasMember, org_allbinary_game_init_CommonGameInitialization.CommonGameInitialization, "initGame") && __traits(getOverloads, org_allbinary_game_init_CommonGameInitialization.CommonGameInitialization, "initGame").length > 0) alias initGame = org_allbinary_game_init_CommonGameInitialization.CommonGameInitialization.initGame;
    

    this(ResourceInitialization[] resourceInitializationArray, int portion)
    {
        super(resourceInitializationArray, portion);
    }
    

    override void initGame()
    {
    }
}

