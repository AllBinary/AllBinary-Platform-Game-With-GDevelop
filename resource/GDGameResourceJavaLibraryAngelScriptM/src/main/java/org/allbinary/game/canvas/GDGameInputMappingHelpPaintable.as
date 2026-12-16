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
// package org.allbinary.game.canvas

class GDGameInputMappingHelpPaintable : InputMappingHelpPaintable, AnimationInterface
{
    

    GDGameInputMappingHelpPaintable@ jinit_GDGameInputMappingHelpPaintable()
    {
        this.jinit_InputMappingHelpPaintable(GDGameGameInputMappingFactory::getInstance().get(), BasicColorFactory::getInstance().BLACK, BasicColorFactory::getInstance().YELLOW);
        return this;
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
    }
    

    void paintThreedXYZ(Graphics@ graphics, int x, int y, int z)
    {
    }
    

    void nextFrame()
    {
    }
}

namespace GDGameInputMappingHelpPaintable
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_SINGLETON = GDGameInputMappingHelpPaintable().jinit_GDGameInputMappingHelpPaintable();
    }

    HelpPaintable@ jcell_SINGLETON;
    HelpPaintable@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(HelpPaintable@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    HelpPaintable@ getInstance()
    {
        return GDGameInputMappingHelpPaintable::SINGLETON;
    }
}

