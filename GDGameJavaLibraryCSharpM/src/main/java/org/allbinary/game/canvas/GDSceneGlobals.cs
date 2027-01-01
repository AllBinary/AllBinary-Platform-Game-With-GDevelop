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

using System;
using System.Linq;
using GameInputProcessor = org.allbinary.game.input.GameInputProcessor;
using InputFactory = org.allbinary.game.input.InputFactory;

namespace org.allbinary.game.canvas;

public class GDSceneGlobals
{
    // Public field names match the named children in a GDevelop coordinate array. 
    public class VariablePoint
    {
        public double X;
        public double Y;
        public VariablePoint(double x, double y)
        {
            this.X = x;
            this.Y = y;
        }

    }
    private static readonly global::java.lang.ThreadLocal<GDSceneGlobals> ACTIVE = new global::java.lang.ThreadLocal<GDSceneGlobals>();
    public static bool hasCurrent()
    {
        return GDSceneGlobals.ACTIVE.get() != null;
    }

    public virtual void deactivate()
    {
        if (GDSceneGlobals.ACTIVE.get() == this) {
            GDSceneGlobals.ACTIVE.remove();
        }
    }

    public static GDSceneGlobals current()
    {
        GDSceneGlobals globals = GDSceneGlobals.ACTIVE.get();
        if (globals == null) {
            throw new InvalidOperationException("No active GDevelop scene");
        }
        return globals;
    }

    public virtual void activate()
    {
        GDSceneGlobals.ACTIVE.set(this);
    }

    public readonly GDInstructionState instructions = new GDInstructionState();
    public readonly GameInputProcessor[] anyKeyProcessorArray = new GameInputProcessor[1];
    public readonly GameInputProcessor[] inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
    public readonly GameInputProcessor[] unmappedInputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
}

