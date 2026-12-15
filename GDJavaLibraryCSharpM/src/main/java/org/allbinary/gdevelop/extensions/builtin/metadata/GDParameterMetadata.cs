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

namespace org.allbinary.gdevelop.extensions.builtin.metadata;

public class GDParameterMetadata
{
    public readonly string type;
    public readonly string supplementaryInformation;
    public readonly bool optional;
    public readonly string description;
    public readonly bool codeOnly;
    private string longDescription = StringUtil.getInstance().EMPTY_STRING;
    private string defaultValue = StringUtil.getInstance().EMPTY_STRING;
    private string name = StringUtil.getInstance().EMPTY_STRING;
    public GDParameterMetadata(string type, string supplementaryInformation, bool optional, string description, bool codeOnly)
    {
        this.type = type;
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
    }

    public virtual GDParameterMetadata setLongDescription(string longDescription)
    {
        this.longDescription = longDescription;
        return this;
    }

    public virtual GDParameterMetadata setDefaultValue(string defaultValue)
    {
        this.defaultValue = defaultValue;
        return this;
    }

}

