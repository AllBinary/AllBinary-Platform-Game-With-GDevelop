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
module org_allbinary_game_canvas_GDSceneGlobals;

import jall;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_canvas_GDInstructionState;

class GDSceneGlobals : JObjectBase
{
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    GDInstructionState instructions; alias instructions_jfield = instructions;
    GameInputProcessor[] anyKeyProcessorArray; alias anyKeyProcessorArray_jfield = anyKeyProcessorArray;
    GameInputProcessor[] inputProcessorArray; alias inputProcessorArray_jfield = inputProcessorArray;
    GameInputProcessor[] unmappedInputProcessorArray; alias unmappedInputProcessorArray_jfield = unmappedInputProcessorArray;
    private static __gshared ThreadLocal jcell_ACTIVE;
    private static ref ThreadLocal ACTIVE() { jclinit(); return jcell_ACTIVE; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_ACTIVE = new ThreadLocal();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSceneGlobals()
{
    this.instructions = new GDInstructionState();
    this.anyKeyProcessorArray = new GameInputProcessor[](1);
    this.inputProcessorArray = jnewArray!(GameInputProcessor[])(InputFactory.getInstance().MAX);
    this.unmappedInputProcessorArray = jnewArray!(GameInputProcessor[])(InputFactory.getInstance().MAX);
}

this()
{
    this.jfields_GDSceneGlobals();
}
    

    static bool hasCurrent()
    {
        return (jcast!(GDSceneGlobals)(GDSceneGlobals.ACTIVE.get())) !is null;
    }
    

    void deactivate()
    {
        if ((jcast!(GDSceneGlobals)(GDSceneGlobals.ACTIVE.get())) is this) {
            GDSceneGlobals.ACTIVE.remove();
        }
    }
    

    static GDSceneGlobals current()
    {
        GDSceneGlobals globals = jcast!(GDSceneGlobals)(GDSceneGlobals.ACTIVE.get());
        if (globals is null) {
            throw jthrowable(new JIllegalStateException("No active GDevelop scene"));
        }
        return globals;
    }
    

    void activate()
    {
        GDSceneGlobals.ACTIVE.set(this);
    }

    //Public field names match the named children in a GDevelop coordinate array.
    static final class VariablePoint : JObjectBase
    {
        double X = 0; alias X_jfield = X;
        double Y = 0; alias Y_jfield = Y;
        

        this(double x, double y)
        {
            this.X = x;
            this.Y = y;
        }
    }
}

