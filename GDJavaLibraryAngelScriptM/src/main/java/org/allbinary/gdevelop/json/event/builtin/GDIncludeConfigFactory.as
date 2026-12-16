/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDIncludeConfigFactory : JObjectBase
{
    int INCLUDE_ALL;
    int INCLUDE_EVENTS_GROUP;

    // Java field initializers run after the super constructor
    void jfields_GDIncludeConfigFactory()
    {
    this.INCLUDE_ALL = 0;
    this.INCLUDE_EVENTS_GROUP = 1;
    }

    GDIncludeConfigFactory@ jinit_GDIncludeConfigFactory()
    {
        this.jfields_GDIncludeConfigFactory();
        return this;
    }
}

namespace GDIncludeConfigFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDIncludeConfigFactory().jinit_GDIncludeConfigFactory();
    }

    GDIncludeConfigFactory@ jcell_instance;
    GDIncludeConfigFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDIncludeConfigFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDIncludeConfigFactory@ getInstance()
    {
        return GDIncludeConfigFactory::instance;
    }
}

