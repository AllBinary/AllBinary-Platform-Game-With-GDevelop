/*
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
package org.microemu.app;

import org.allbinary.game.canvas.GDNativeDirectories;
import org.allbinary.game.canvas.GDNativePreview;
import org.allbinary.game.init.GDSwtClipboard;
import org.allbinary.game.init.GDSwtPointer;
import org.allbinary.game.init.GDSwtScreenshot;
import org.allbinary.game.init.GDSwtRichText;
import org.allbinary.game.init.GDSwtWindow;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layout.GDScreenshot;
import org.allbinary.game.init.GDSwtCameraProjection;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layout.GDClipboard;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.game.layout.GDWindow;

/**
 *
 * @author User
 */
public class NativeBareMain {

    public static void main(final String args[]) {
        //BareMain.main2(args, "GDGameMIDlet", "/gd_icon.ico", 1366, 768, false, false);
        GDNativeDirectories.installConfigured();
        GDNativePreview.installConfigured();
        NativeBareMain.installProjectEditor();
        GDPointer.install(new GDSwtPointer());
        GDClipboard.install(new GDSwtClipboard());
        GDWindow.install(new GDSwtWindow());
        GDScreenshot.install(new GDSwtScreenshot());
        GDRichText.install(new GDSwtRichText());
        GDCameraProjection.install(new GDSwtCameraProjection());
        final int width = Integer.getInteger("allbinary.swt.width",1280);
        final int height = Integer.getInteger("allbinary.swt.height",720);
        BareMain.main2(args, "GDGameMIDlet", "/gd_icon.ico", width > 0 ? width : 1280, height > 0 ? height : 720, false, false);
    }

    /** The editor is an optional library (gdGameLibraries in game.json), so only a game that asks for it has the class. */
    private static void installProjectEditor() {
        final Class<?> editor;
        try {
            editor = Class.forName("org.allbinary.game.project.GDNativeProjectEditor");
        } catch (final ClassNotFoundException unavailable) {
            return;
        }
        try {
            editor.getMethod("installConfigured").invoke(null);
        } catch (final Exception e) {
            throw new IllegalStateException("The project editor does not start", e);
        }
    }

}
