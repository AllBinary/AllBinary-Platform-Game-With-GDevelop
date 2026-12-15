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

namespace org.microemu.app;

public class NativeBareMain
{
    public static void main(string[] args)
    {
        BareMain.main2(args, typeof(global::GDGameMIDlet).FullName, "/gd_icon.ico", 1280, 720, false, false);
    }

    [global::System.STAThread]
    public static void Main(string[] args) => main(args);

}

