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

namespace org.allbinary.gdevelop.json;

public class GDTypeFactory
{
    private static readonly GDTypeFactory instance = new GDTypeFactory();
    public static GDTypeFactory getInstance()
    {
        return GDTypeFactory.instance;
    }

    public readonly string STRING = "String";
    public readonly string NUMBER = "Number";
    public readonly string BOOLEAN = "Boolean";
    public readonly string STRUCTURE = "Structure";
    public readonly string ARRAY = "Array";
    public virtual string get(string type)
    {
        if (this.STRING.compareTo(type) == 0) {
            return this.STRING;
        } else if (this.NUMBER.compareTo(type) == 0) {
            return this.NUMBER;
        } else if (this.BOOLEAN.compareTo(type) == 0) {
            return this.BOOLEAN;
        } else if (this.STRUCTURE.compareTo(type) == 0) {
            return this.STRUCTURE;
        } else if (this.ARRAY.compareTo(type) == 0) {
            return this.ARRAY;
        }
        return StringUtil.getInstance().NULL_STRING;
    }

    public virtual bool isPrimitive(string type)
    {
        if ((object) this.STRING == (object) type) {
            return true;
        } else if ((object) this.NUMBER == (object) type) {
            return true;
        } else if ((object) this.BOOLEAN == (object) type) {
            return true;
        }
        return false;
    }

}

