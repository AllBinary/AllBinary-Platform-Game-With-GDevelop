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
module org_allbinary_game_gd_input_GDGameGameInputMappingFactory;

import jall;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_mapping_GameInputMapping;

class GDGameGameInputMappingFactory : JObjectBase
{
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias GameInputMapping = org_allbinary_game_input_mapping_GameInputMapping.GameInputMapping;
    private GameInputMapping[] gameInputMappingArray;
    private static __gshared GDGameGameInputMappingFactory jcell_SINGLETON;
    private static ref GDGameGameInputMappingFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new GDGameGameInputMappingFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameGameInputMappingFactory()
{
    this.gameInputMappingArray = new GameInputMapping[](7);
}
    

    static GDGameGameInputMappingFactory getInstance()
    {
        return GDGameGameInputMappingFactory.SINGLETON;
    }
    

    this()
    {
        this.jfields_GDGameGameInputMappingFactory();
        GameKeyFactory gameKeyFactory = GameKeyFactory.getInstance();
        this.gameInputMappingArray[0] = new GameInputMapping("Fire", gameKeyFactory.KEY_NUM1);
        this.gameInputMappingArray[1] = new GameInputMapping("Up", gameKeyFactory.UP);
        this.gameInputMappingArray[2] = new GameInputMapping("Left", gameKeyFactory.LEFT);
        this.gameInputMappingArray[3] = new GameInputMapping("Right", gameKeyFactory.RIGHT);
        this.gameInputMappingArray[4] = new GameInputMapping("Down", gameKeyFactory.DOWN);
        this.gameInputMappingArray[5] = new GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3);
        this.gameInputMappingArray[6] = new GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0);
    }
    

    GameInputMapping[] get()
    {
        return this.gameInputMappingArray;
    }
}

