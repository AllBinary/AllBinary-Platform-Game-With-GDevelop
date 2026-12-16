/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDParameterMetadata : JObjectBase
{
    string type;
    string supplementaryInformation;
    bool optional;
    string description;
    bool codeOnly;
    string longDescription_GDParameterMetadata;
    string defaultValue_GDParameterMetadata;
    string name_GDParameterMetadata;

    // Java field initializers run after the super constructor
    void jfields_GDParameterMetadata()
    {
    
    
    
    
    
    this.longDescription_GDParameterMetadata = StringUtil::getInstance().EMPTY_STRING;
    this.defaultValue_GDParameterMetadata = StringUtil::getInstance().EMPTY_STRING;
    this.name_GDParameterMetadata = StringUtil::getInstance().EMPTY_STRING;
    }
    

    GDParameterMetadata@ jinit_GDParameterMetadata(string type, string supplementaryInformation, bool optional, string description, bool codeOnly)
    {
        this.jfields_GDParameterMetadata();
        this.type = type;
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
        return this;
    }
    

    GDParameterMetadata@ setLongDescription(string longDescription)
    {
        this.longDescription_GDParameterMetadata = longDescription;
        return this;
    }
    

    GDParameterMetadata@ setDefaultValue(string defaultValue)
    {
        this.defaultValue_GDParameterMetadata = defaultValue;
        return this;
    }
}

