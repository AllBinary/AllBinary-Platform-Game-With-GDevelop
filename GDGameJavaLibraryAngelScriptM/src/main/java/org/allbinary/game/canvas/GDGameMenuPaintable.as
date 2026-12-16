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

class GDGameMenuPaintable : GameScrollMenuPaintable
{
    

    GDGameMenuPaintable@ jinit_GDGameMenuPaintable(Paintable@ paintable)
    {
        this.jinit_GameScrollMenuPaintable(MainGameDemoStatePaintable().jinit_MainGameDemoStatePaintable(OwnershipPaintable::getInstance(), paintable), OwnershipPaintable::getInstance(), GDGameHelpPaintable::getInstance(), BasicColorFactory::getInstance().YELLOW);
        return this;
    }
}

