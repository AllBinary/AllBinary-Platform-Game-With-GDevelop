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
import org.allbinary.game.init.GDSwtCameraProjection;
import org.allbinary.game.init.GDSwtClipboard;
import org.allbinary.game.init.GDSwtPointer;
import org.allbinary.game.init.GDSwtRichText;
import org.allbinary.game.init.GDJoglScreenshot;
import org.allbinary.game.init.GDSwtWindow;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layout.GDClipboard;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.game.layout.GDScreenshot;
import org.allbinary.game.layout.GDWindow;
import org.allbinary.game.scene3d.GDScene3DLauncher;

import java.nio.ByteOrder;

import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.device.OpenGLESGraphicsCompositeFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.microemu.opengles.device.PlatformOpenGLESGraphicsFactory;

/**
 *
 * @author User
 */
public class NativeBareMain {
    //protected final LogUtil logUtil = LogUtil.getInstance();


    public static void main(final String args[]) {
        if (GDScene3DLauncher.openIfEnabled()) {
            return;
        }
        
        if(ByteOrder.nativeOrder() == ByteOrder.BIG_ENDIAN) {
            System.out.println("ByteOrder:BIG_ENDIAN");
        } else {
            System.out.println("ByteOrder:LITTLE_ENDIAN");
        }        
        
        final Features features = Features.getInstance();

        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        
        try {
            
            features.addDefault(openGLFeatureFactory.OPENGL_2D);
            //features.addDefault(openGLFeatureFactory.OPENGL_SIMPLE_OBJECT3D_PROCESSOR);
            //features.addDefault(openGLFeatureFactory.OPENGL_SIMPLE_TEXTURE_PROCESSOR);

            OpenGLESGraphicsCompositeFactory.getInstance().set(new PlatformOpenGLESGraphicsFactory());
            //OpenGLESGraphicsFactory.getInstance().set(new PlatformDisplayMin3dGraphicsFactory());
            
        } catch(Exception e) {
            final LogUtil logUtil = LogUtil.getInstance();
            final CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, features, commonStrings.PROCESS, e);
        }
        
        //BareMain.main2(args, "GDGameMIDlet", "/gd_icon.ico", 1366, 768, false, false);
        GDNativeDirectories.installConfigured();
        GDNativePreview.installConfigured();
        NativeBareMain.installProjectEditor();
        NativeBareMain.installFont();
        GDPointer.install(new GDSwtPointer());
        GDClipboard.install(new GDSwtClipboard());
        GDWindow.install(new GDSwtWindow());
        GDScreenshot.install(new GDJoglScreenshot());
        GDRichText.install(new GDSwtRichText());
        GDCameraProjection.install(new GDSwtCameraProjection());
        final int width = Integer.getInteger("allbinary.swt.width",1280).intValue();
        final int height = Integer.getInteger("allbinary.swt.height",720).intValue();
        BareMain.main2(args, "GDGameMIDlet", "/gd_icon.ico", width > 0 ? width : 1280, height > 0 ? height : 720, false, false);
    }

    /**
     * The font texture of OpenGL has only one size. A game with the font file gd_font_ttf in its resources
     * and the optional library GDGameOpenGLFreeTypeJavaLibrary (generate with -Dgd.libraries=FreeTypeFont) has text in every size.
     */
    private static void installFont() {
        final String resource = "/gd_font_ttf";
        if (NativeBareMain.class.getResource(resource) == null) {
            return;
        }
        final Class<?> fonts;
        try {
            fonts = Class.forName("org.allbinary.game.layer.freetype.GDGameFreeTypeFonts");
        } catch (final ClassNotFoundException unavailable) {
            return;
        }
        try {
            ResourceUtil.getInstance().setClassLoader(NativeBareMain.class.getClassLoader());
            fonts.getMethod("install", String[].class, String[].class, int.class)
                .invoke(fonts.getMethod("getInstance").invoke(null), new String[] {"gd"}, new String[] {resource}, Integer.valueOf(100));
        } catch (final Exception e) {
            throw new IllegalStateException("The font does not load", e);
        }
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
