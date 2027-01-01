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
// package org.allbinary.game.layer.form

class GDFormInputProcessor : JObjectBase
{

    GDFormInputProcessor@ jinit_GDFormInputProcessor()
    {
        return this;
    }
    

    void append(GDFormInput@ gdFormInput)
    {
    }
    

    void open()
    {
    }
    

    void close()
    {
    }
    

    void reset()
    {
    }
}

namespace GDFormInputProcessor
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDFormInputProcessor().jinit_GDFormInputProcessor();
        @jcell_gdForm = GDForm().jinit_GDForm();
    }

    GDFormInputProcessor@ jcell_instance;
    GDFormInputProcessor@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDFormInputProcessor@ value) property { jclinit(); @jcell_instance = value; }

    GDForm@ jcell_gdForm;
    GDForm@ get_gdForm() property { jclinit(); return jcell_gdForm; }
    void set_gdForm(GDForm@ value) property { jclinit(); @jcell_gdForm = value; }
    

    GDFormInputProcessor@ getInstance()
    {
        return GDFormInputProcessor::instance;
    }
}

