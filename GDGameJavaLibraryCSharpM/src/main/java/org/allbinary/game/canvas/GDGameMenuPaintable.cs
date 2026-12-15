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
using GameScrollMenuPaintable = org.allbinary.game.paint.GameScrollMenuPaintable;
using MainGameDemoStatePaintable = org.allbinary.game.paint.MainGameDemoStatePaintable;
using OwnershipPaintable = org.allbinary.game.paint.OwnershipPaintable;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using Paintable = org.allbinary.graphics.paint.Paintable;

namespace org.allbinary.game.canvas;

public class GDGameMenuPaintable : GameScrollMenuPaintable
{
    public GDGameMenuPaintable(Paintable paintable) : base(new MainGameDemoStatePaintable(OwnershipPaintable.getInstance(), paintable), OwnershipPaintable.getInstance(), GDGameHelpPaintable.getInstance(), BasicColorFactory.getInstance().YELLOW)
    {
        // Constructor invocation emitted in the initializer.
    }

}

