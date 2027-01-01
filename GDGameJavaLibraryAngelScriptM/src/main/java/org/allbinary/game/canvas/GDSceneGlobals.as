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
// package org.allbinary.game.canvas

class GDSceneGlobals : JObjectBase
{
    GDInstructionState@ instructions;
    GameInputProcessor@[]@ anyKeyProcessorArray;
    GameInputProcessor@[]@ inputProcessorArray;
    GameInputProcessor@[]@ unmappedInputProcessorArray;

    // Java field initializers run after the super constructor
    void jfields_GDSceneGlobals()
    {
    @this.instructions = GDInstructionState().jinit_GDInstructionState();
    @this.anyKeyProcessorArray = array<GameInputProcessor@>(1);
    @this.inputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    @this.unmappedInputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    }

    GDSceneGlobals@ jinit_GDSceneGlobals()
    {
        this.jfields_GDSceneGlobals();
        return this;
    }
    

    void deactivate()
    {
        if ((cast<GDSceneGlobals>(GDSceneGlobals::ACTIVE.get())) is this) {
            GDSceneGlobals::ACTIVE.remove();
        }
    }
    

    void activate()
    {
        GDSceneGlobals::ACTIVE.set(this);
    }
}

namespace GDSceneGlobals
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_ACTIVE = ThreadLocal().jinit_ThreadLocal();
    }

    ThreadLocal@ jcell_ACTIVE;
    ThreadLocal@ get_ACTIVE() property { jclinit(); return jcell_ACTIVE; }
    void set_ACTIVE(ThreadLocal@ value) property { jclinit(); @jcell_ACTIVE = value; }
    

    bool hasCurrent()
    {
        return (cast<GDSceneGlobals>(GDSceneGlobals::ACTIVE.get())) !is null;
    }
    

    GDSceneGlobals@ current()
    {
        GDSceneGlobals@ globals = cast<GDSceneGlobals>(GDSceneGlobals::ACTIVE.get());
        if (globals is null) {
            jthrow(IllegalStateException().jinit_IllegalStateException("No active GDevelop scene"));
        }
        return globals;
    }
}

// Public field names match the named children in a GDevelop coordinate array. 
class GDSceneGlobals_VariablePoint : JObjectBase
{
    double X;
    double Y;
        

        GDSceneGlobals_VariablePoint@ jinit_GDSceneGlobals_VariablePoint(double x, double y)
        {
            this.X = x;
            this.Y = y;
            return this;
        }
}

