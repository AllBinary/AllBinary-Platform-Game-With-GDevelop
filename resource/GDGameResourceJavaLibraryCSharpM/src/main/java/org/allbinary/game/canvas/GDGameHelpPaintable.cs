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
using HelpPaintable = org.allbinary.game.paint.help.HelpPaintable;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;

namespace org.allbinary.game.canvas;

public class GDGameHelpPaintable : HelpPaintable
{
    private static HelpPaintable SINGLETON = new GDGameHelpPaintable();
    public static HelpPaintable getInstance()
    {
        return GDGameHelpPaintable.SINGLETON;
    }

    private GDGameHelpPaintable() : base("Help Screen", BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().RED)
    {
        // Constructor invocation emitted in the initializer.
        this.setInputInfoP(new string[] { "Line 1", "Line 2" });
    }

}

