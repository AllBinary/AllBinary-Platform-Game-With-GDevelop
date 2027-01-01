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

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDEventTypeFactory
{
    private static readonly GDEventTypeFactory instance = new GDEventTypeFactory();
    public static GDEventTypeFactory getInstance()
    {
        return GDEventTypeFactory.instance;
    }

    public readonly string COMMENT = "BuiltinCommonInstructions::Comment";
    public readonly string FOR_EACH = "BuiltinCommonInstructions::ForEach";
    public readonly string FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild";
    public readonly string GROUP = "BuiltinCommonInstructions::Group";
    public readonly string LINK = "BuiltinCommonInstructions::Link";
    public readonly string REPEAT = "BuiltinCommonInstructions::Repeat";
    public readonly string STANDARD = "BuiltinCommonInstructions::Standard";
    public readonly string WHILE = "BuiltinCommonInstructions::While";
    public virtual string get(string type)
    {
        if (type.compareTo(this.COMMENT) == 0) {
            return this.COMMENT;
        } else if (type.compareTo(this.FOR_EACH) == 0) {
            return this.FOR_EACH;
        } else if (this.FOR_EACH_CHILD.Equals(type) || "BuiltinCommonInstructions::ForEachChildVariable".Equals(type)) {
            return this.FOR_EACH_CHILD;
        } else if (type.compareTo(this.GROUP) == 0) {
            return this.GROUP;
        } else if (type.compareTo(this.LINK) == 0) {
            return this.LINK;
        } else if (type.compareTo(this.REPEAT) == 0) {
            return this.REPEAT;
        } else if (type.compareTo(this.STANDARD) == 0) {
            return this.STANDARD;
        } else if (type.compareTo(this.WHILE) == 0) {
            return this.WHILE;
        }
        return StringUtil.getInstance().NULL_STRING;
    }

}

