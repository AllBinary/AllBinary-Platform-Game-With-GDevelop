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
using GDNativeDirectories = org.allbinary.game.canvas.GDNativeDirectories;
using GDNativePreview = org.allbinary.game.canvas.GDNativePreview;
using GDSwtClipboard = org.allbinary.game.init.GDSwtClipboard;
using GDSwtPointer = org.allbinary.game.init.GDSwtPointer;
using GDSwtScreenshot = org.allbinary.game.init.GDSwtScreenshot;
using GDSwtRichText = org.allbinary.game.init.GDSwtRichText;
using GDSwtWindow = org.allbinary.game.init.GDSwtWindow;
using GDRichText = org.allbinary.game.layer.GDRichText;
using GDScreenshot = org.allbinary.game.layout.GDScreenshot;
using GDSwtCameraProjection = org.allbinary.game.init.GDSwtCameraProjection;
using GDCameraProjection = org.allbinary.game.layer.GDCameraProjection;
using GDClipboard = org.allbinary.game.layout.GDClipboard;
using GDPointer = org.allbinary.game.layout.GDPointer;
using GDWindow = org.allbinary.game.layout.GDWindow;

namespace org.microemu.app;

public class NativeBareMain
{
    public static void main(string[] args)
    {
        GDNativeDirectories.installConfigured();
        GDNativePreview.installConfigured();
        NativeBareMain.installProjectEditor();
        GDPointer.install(new GDSwtPointer());
        GDClipboard.install(new GDSwtClipboard());
        GDWindow.install(new GDSwtWindow());
        GDScreenshot.install(new GDSwtScreenshot());
        GDRichText.install(new GDSwtRichText());
        GDCameraProjection.install(new GDSwtCameraProjection());
        int width = ((int) JavaOps.getInteger("allbinary.swt.width", 1280));
        int height = ((int) JavaOps.getInteger("allbinary.swt.height", 720));
        BareMain.main2(args, typeof(global::GDGameMIDlet).FullName, "/gd_icon.ico", (width > 0 ? width : 1280), (height > 0 ? height : 720), false, false);
    }

    private static void installProjectEditor()
    {
        Type editor = null;
        try {
            editor = global::System.JavaDesktopReflection.forName("org.allbinary.game.project.GDNativeProjectEditor");
        } catch (global::System.TypeLoadException unavailable) {
            return;
        }
        try {
            editor.getMethod("installConfigured").invoke(null);
        } catch (Exception e) when (e.isException()) {
            throw new InvalidOperationException("The project editor does not start", e);
        }
    }

    [global::System.STAThread]
    public static void Main(string[] args) => main(args);

}

