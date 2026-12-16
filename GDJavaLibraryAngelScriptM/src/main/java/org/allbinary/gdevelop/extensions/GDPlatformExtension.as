/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions

class GDPlatformExtension : GDBehaviorMetadata
{
    string NAMESPACE_SEP;

    // Java field initializers run after the super constructor
    void jfields_GDPlatformExtension()
    {
    this.NAMESPACE_SEP = "::";
    }
    

    GDPlatformExtension@ jinit_GDPlatformExtension()
    {
        this.jinit_GDBehaviorMetadata(StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, GDProjectBehavior::NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData::NULL_GDBEHAVIORSHAREDDATA);
        this.jfields_GDPlatformExtension();
        return this;
    }
}

namespace GDPlatformExtension
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDPlatformExtension().jinit_GDPlatformExtension();
    }

    GDPlatformExtension@ jcell_instance;
    GDPlatformExtension@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDPlatformExtension@ value) property { jclinit(); @jcell_instance = value; }
    

    GDPlatformExtension@ getInstance()
    {
        return GDPlatformExtension::instance;
    }
}

