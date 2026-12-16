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
// package org.allbinary.game.gd.input

class GDGameGameInputMappingFactory : JObjectBase
{
    GameInputMapping@[]@ gameInputMappingArray_GDGameGameInputMappingFactory;

    // Java field initializers run after the super constructor
    void jfields_GDGameGameInputMappingFactory()
    {
    @this.gameInputMappingArray_GDGameGameInputMappingFactory = array<GameInputMapping@>(7);
    }
    

    GDGameGameInputMappingFactory@ jinit_GDGameGameInputMappingFactory()
    {
        this.jfields_GDGameGameInputMappingFactory();
        GameKeyFactory@ gameKeyFactory = GameKeyFactory::getInstance();
        @this.gameInputMappingArray_GDGameGameInputMappingFactory[0] = GameInputMapping().jinit_GameInputMapping("Fire", gameKeyFactory.KEY_NUM1);
        @this.gameInputMappingArray_GDGameGameInputMappingFactory[1] = GameInputMapping().jinit_GameInputMapping("Up", gameKeyFactory.UP);
        @this.gameInputMappingArray_GDGameGameInputMappingFactory[2] = GameInputMapping().jinit_GameInputMapping("Left", gameKeyFactory.LEFT);
        @this.gameInputMappingArray_GDGameGameInputMappingFactory[3] = GameInputMapping().jinit_GameInputMapping("Right", gameKeyFactory.RIGHT);
        @this.gameInputMappingArray_GDGameGameInputMappingFactory[4] = GameInputMapping().jinit_GameInputMapping("Down", gameKeyFactory.DOWN);
        @this.gameInputMappingArray_GDGameGameInputMappingFactory[5] = GameInputMapping().jinit_GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3);
        @this.gameInputMappingArray_GDGameGameInputMappingFactory[6] = GameInputMapping().jinit_GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0);
        return this;
    }
    

    GameInputMapping@[]@ get()
    {
        return this.gameInputMappingArray_GDGameGameInputMappingFactory;
    }
}

namespace GDGameGameInputMappingFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_SINGLETON = GDGameGameInputMappingFactory().jinit_GDGameGameInputMappingFactory();
    }

    GDGameGameInputMappingFactory@ jcell_SINGLETON;
    GDGameGameInputMappingFactory@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(GDGameGameInputMappingFactory@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    GDGameGameInputMappingFactory@ getInstance()
    {
        return GDGameGameInputMappingFactory::SINGLETON;
    }
}

