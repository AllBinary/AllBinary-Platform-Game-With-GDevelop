/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_metadata_GDExtraInformation;

import jall;
static import org_allbinary_logic_string_StringUtil;

class GDExtraInformation : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string type;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDExtraInformation()
{
    this.type = StringUtil.getInstance().NULL_STRING;
}

this()
{
    this.jfields_GDExtraInformation();
}
    

    void setManipulatedType(string type)
    {
        this.type = type;
    }
}

