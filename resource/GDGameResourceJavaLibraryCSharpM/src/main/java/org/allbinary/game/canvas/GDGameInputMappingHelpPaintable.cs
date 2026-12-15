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
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameGameInputMappingFactory = org.allbinary.game.gd.input.GDGameGameInputMappingFactory;
using AnimationInterface = org.allbinary.animation.AnimationInterface;
using HelpPaintable = org.allbinary.game.paint.help.HelpPaintable;
using InputMappingHelpPaintable = org.allbinary.game.paint.help.InputMappingHelpPaintable;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;

namespace org.allbinary.game.canvas;

public class GDGameInputMappingHelpPaintable : InputMappingHelpPaintable, AnimationInterface
{
    private static HelpPaintable SINGLETON = new GDGameInputMappingHelpPaintable();
    public static HelpPaintable getInstance()
    {
        return GDGameInputMappingHelpPaintable.SINGLETON;
    }

    private GDGameInputMappingHelpPaintable() : base(GDGameGameInputMappingFactory.getInstance().get(), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().YELLOW)
    {
        // Constructor invocation emitted in the initializer.
    }

    public virtual void paintXY(Graphics graphics, int x, int y)
    {
    }

    public virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
    }

    // throws Exception
    public virtual void nextFrame()
    {
    }

}

