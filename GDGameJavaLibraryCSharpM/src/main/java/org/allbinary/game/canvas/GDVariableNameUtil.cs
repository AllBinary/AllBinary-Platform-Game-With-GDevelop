/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using NullUtil = org.allbinary.logic.NullUtil;

namespace org.allbinary.game.canvas;

public class GDVariableNameUtil
{
    private static readonly GDVariableNameUtil instance = new GDVariableNameUtil();
    public static GDVariableNameUtil getInstance()
    {
        return GDVariableNameUtil.instance;
    }

    public readonly object NOT_FOUND = NullUtil.getInstance().NULL_OBJECT;
    private GDVariableNameUtil()
    {
    }

    public virtual int convert(int old, object value)
    {
        return (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.intValue((((object) value))) : old);
    }

    public virtual long convert(long old, object value)
    {
        return (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.longValue((((object) value))) : old);
    }

    public virtual float convert(float old, object value)
    {
        return (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.floatValue((((object) value))) : old);
    }

    public virtual double convert(double old, object value)
    {
        return (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.doubleValue((((object) value))) : old);
    }

    public virtual bool convert(bool old, object value)
    {
        return (value is bool ? ((bool) ((((bool?) value)))) : old);
    }

    public virtual T arrayValue<T>(T current, object value)
    {
        if (value != null && current.GetType() == value.GetType()) {
            return ((T) value);
        }
        return current;
    }

    public virtual string convert(string old, object value)
    {
        return JavaText.toString(value);
    }

}

