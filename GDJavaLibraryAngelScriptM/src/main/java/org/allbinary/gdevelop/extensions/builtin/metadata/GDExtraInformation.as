/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDExtraInformation : JObjectBase
{
    string type;

    // Java field initializers run after the super constructor
    void jfields_GDExtraInformation()
    {
    this.type = StringUtil::getInstance().NULL_STRING;
    }

    GDExtraInformation@ jinit_GDExtraInformation()
    {
        this.jfields_GDExtraInformation();
        return this;
    }
    

    void setManipulatedType(string type)
    {
        this.type = type;
    }
}

