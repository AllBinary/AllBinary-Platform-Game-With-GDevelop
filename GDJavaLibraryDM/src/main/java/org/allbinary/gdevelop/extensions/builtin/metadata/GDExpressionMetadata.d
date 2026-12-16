/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_metadata_GDExpressionMetadata;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterMetadata;

class GDExpressionMetadata : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDParameterFactory = org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory.GDParameterFactory;
    alias GDParameterMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterMetadata.GDParameterMetadata;
    private StringUtil stringUtil;
    private GDParameterFactory parameterFactory;
    string returnType;
    string fullname;
    string description;
    string group;
    string smallIconFilename;
    string extensionNamespace;
    bool isPrivate;
    BasicArrayList parameterMetadataList;
    bool shown;
    string helpPath;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDExpressionMetadata()
{
    this.stringUtil = StringUtil.getInstance();
    this.parameterFactory = GDParameterFactory.getInstance();
    this.parameterMetadataList = new BasicArrayListD();
    this.helpPath = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string returnType, string extensionNamespace, string name, string fullname, string description, string group, string smallicon)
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
    }
    

    GDExpressionMetadata addParameter(string type, string description, string optionalObjectType, bool parameterIsOptional)
    {
        string supplementaryInformation = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? ((jstring_isEmpty(optionalObjectType) ? this.stringUtil.EMPTY_STRING : this.extensionNamespace ~ optionalObjectType)) : optionalObjectType);
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }
    

    GDExpressionMetadata addCodeOnlyParameter(string type, string supplementaryInformation)
    {
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, true);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }
    

    GDExpressionMetadata setHidden()
    {
        this.shown = false;
        return this;
    }
}

