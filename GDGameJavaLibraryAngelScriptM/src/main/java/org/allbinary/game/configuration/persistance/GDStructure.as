/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.configuration.persistance

class GDStructure : JObjectBase
{
    int Size;

    // Java field initializers run after the super constructor
    void jfields_GDStructure()
    {
    this.Size = -1;
    }

    GDStructure@ jinit_GDStructure()
    {
        this.jfields_GDStructure();
        return this;
    }
    

    int getJSONType()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    string toJSONAsString()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
}

namespace GDStructure
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDStructure().jinit_GDStructure();
    }

    GDStructure@ jcell_instance;
    GDStructure@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDStructure@ value) property { jclinit(); @jcell_instance = value; }
    

    GDStructure@ getInstance()
    {
        return GDStructure::instance;
    }
}

