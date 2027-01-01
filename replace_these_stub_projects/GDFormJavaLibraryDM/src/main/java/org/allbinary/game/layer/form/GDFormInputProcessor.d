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
module org_allbinary_game_layer_form_GDFormInputProcessor;

import jall;
static import org_allbinary_game_layer_form_GDForm;
static import org_allbinary_game_layer_form_GDFormInput;

class GDFormInputProcessor : JObjectBase
{
    alias GDForm = org_allbinary_game_layer_form_GDForm.GDForm;
    alias GDFormInput = org_allbinary_game_layer_form_GDFormInput.GDFormInput;
    private static __gshared GDFormInputProcessor jcell_instance;
    private static ref GDFormInputProcessor instance() { jclinit(); return jcell_instance; }
    private static __gshared GDForm jcell_gdForm;
    static ref GDForm gdForm() { jclinit(); return jcell_gdForm; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDFormInputProcessor();
    jcell_gdForm = new GDForm();
}
    

    static GDFormInputProcessor getInstance()
    {
        return GDFormInputProcessor.instance;
    }
    

    void append(GDFormInput gdFormInput)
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

