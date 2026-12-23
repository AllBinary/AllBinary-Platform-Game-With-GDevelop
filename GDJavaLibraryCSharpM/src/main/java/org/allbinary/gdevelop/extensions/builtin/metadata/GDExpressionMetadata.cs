/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.gdevelop.extensions.builtin.metadata;

public class GDExpressionMetadata
{
    private readonly StringUtil stringUtil = StringUtil.getInstance();
    private readonly GDParameterFactory parameterFactory = GDParameterFactory.getInstance();
    public readonly string returnType;
    public readonly string fullname;
    public readonly string description;
    public readonly string group;
    public readonly string smallIconFilename;
    public readonly string extensionNamespace;
    public readonly bool isPrivate;
    public readonly BasicArrayList parameterMetadataList = new BasicArrayListD();
    public bool shown;
    public string helpPath = StringUtil.getInstance().EMPTY_STRING;
    public GDExpressionMetadata(string returnType, string extensionNamespace, string name, string fullname, string description, string group, string smallicon)
    {
        this.returnType = returnType;
        this.extensionNamespace = extensionNamespace;
        this.fullname = fullname;
        this.description = description;
        this.group = group;
        this.shown = true;
        this.smallIconFilename = smallicon;
        this.isPrivate = false;
    }

    public virtual GDExpressionMetadata addParameter(string type, string description, string optionalObjectType, bool parameterIsOptional)
    {
        string supplementaryInformation = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? (((optionalObjectType.Length == 0) ? this.stringUtil.EMPTY_STRING : JavaText.of(this.extensionNamespace) + JavaText.of(optionalObjectType))) : optionalObjectType);
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }

    public virtual GDExpressionMetadata addCodeOnlyParameter(string type, string supplementaryInformation)
    {
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, true);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }

    public virtual GDExpressionMetadata setHidden()
    {
        this.shown = false;
        return this;
    }

}

