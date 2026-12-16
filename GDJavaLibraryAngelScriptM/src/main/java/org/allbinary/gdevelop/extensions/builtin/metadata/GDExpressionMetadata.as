/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDExpressionMetadata : JObjectBase
{
    StringUtil@ stringUtil_GDExpressionMetadata;
    GDParameterFactory@ parameterFactory_GDExpressionMetadata;
    string returnType;
    string fullname;
    string description;
    string group;
    string smallIconFilename;
    string extensionNamespace;
    bool isPrivate;
    BasicArrayList@ parameterMetadataList;
    bool shown;
    string helpPath;

    // Java field initializers run after the super constructor
    void jfields_GDExpressionMetadata()
    {
    @this.stringUtil_GDExpressionMetadata = StringUtil::getInstance();
    @this.parameterFactory_GDExpressionMetadata = GDParameterFactory::getInstance();
    
    
    
    
    
    
    
    @this.parameterMetadataList = BasicArrayListD().jinit_BasicArrayListD();
    
    this.helpPath = StringUtil::getInstance().EMPTY_STRING;
    }
    

    GDExpressionMetadata@ jinit_GDExpressionMetadata(string returnType, string extensionNamespace, string name, string fullname, string description, string group, string smallicon)
    {
        this.jfields_GDExpressionMetadata();
        this.returnType = returnType;
        this.extensionNamespace = extensionNamespace;
        this.fullname = fullname;
        this.description = description;
        this.group = group;
        this.shown = true;
        this.smallIconFilename = smallicon;
        this.isPrivate = false;
        return this;
    }
    

    GDExpressionMetadata@ addParameter(string type, string description, string optionalObjectType, bool parameterIsOptional)
    {
        string supplementaryInformation = ((this.parameterFactory_GDExpressionMetadata.isObject(type) || this.parameterFactory_GDExpressionMetadata.isBehavior(type)) ? ((optionalObjectType.isEmpty() ? this.stringUtil_GDExpressionMetadata.EMPTY_STRING : this.extensionNamespace + optionalObjectType)) : optionalObjectType);
        GDParameterMetadata@ parameterMetadata = GDParameterMetadata().jinit_GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }
    

    GDExpressionMetadata@ addCodeOnlyParameter(string type, string supplementaryInformation)
    {
        GDParameterMetadata@ parameterMetadata = GDParameterMetadata().jinit_GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil_GDExpressionMetadata.EMPTY_STRING, true);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }
    

    GDExpressionMetadata@ setHidden()
    {
        this.shown = false;
        return this;
    }
}

