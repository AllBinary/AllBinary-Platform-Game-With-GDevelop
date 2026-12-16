/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterMetadata;

import jall;
static import org_allbinary_logic_string_StringUtil;

class GDParameterMetadata : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string type;
    string supplementaryInformation;
    bool optional;
    string description;
    bool codeOnly;
    private string longDescription;
    private string defaultValue;
    private string name;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDParameterMetadata()
{
    this.longDescription = StringUtil.getInstance().EMPTY_STRING;
    this.defaultValue = StringUtil.getInstance().EMPTY_STRING;
    this.name = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string type, string supplementaryInformation, bool optional, string description, bool codeOnly)
    {
        this.jfields_GDParameterMetadata();
        this.type = type;
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
    }
    

    GDParameterMetadata setLongDescription(string longDescription)
    {
        this.longDescription = longDescription;
        return this;
    }
    

    GDParameterMetadata setDefaultValue(string defaultValue)
    {
        this.defaultValue = defaultValue;
        return this;
    }
}

