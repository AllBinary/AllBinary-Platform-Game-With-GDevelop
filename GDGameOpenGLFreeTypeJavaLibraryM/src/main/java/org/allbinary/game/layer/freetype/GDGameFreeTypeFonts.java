/*
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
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
package org.allbinary.game.layer.freetype;

import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.graphics.font.freetype.FreeTypeFont;
import org.allbinary.graphics.font.freetype.FreeTypeFontFactory;
import org.allbinary.graphics.opengles.freetype.OpenGLESFreeType;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

/**
 * Turns on the fonts of properties/freeType in game.json. The generated GDGameMIDlet calls it.
 */
public class GDGameFreeTypeFonts
{
    private static final GDGameFreeTypeFonts instance = new GDGameFreeTypeFonts();

    /**
     * @return the instance
     */
    public static GDGameFreeTypeFonts getInstance() {
        return GDGameFreeTypeFonts.instance;
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final String INSTALL = "install";

    private GDGameFreeTypeFonts() {
    }

    /**
     * The first font is used for all names that are not in the list. The game keeps the font of the platform when a file can not be read.
     */
    public void install(final String[] nameArray, final String[] resourceArray, final int sizePercent) {
        try {
            final FreeTypeFontFactory freeTypeFontFactory = FreeTypeFontFactory.getInstance();
            final ResourceUtil resourceUtil = ResourceUtil.getInstance();
            final int size = nameArray.length;
            for (int index = 0; index < size; index++) {
                freeTypeFontFactory.register(nameArray[index], FreeTypeFont.STYLE_PLAIN, resourceUtil.getResourceAsStream(resourceArray[index]));
            }
            freeTypeFontFactory.setSizePercent(sizePercent);
            OpenGLESFreeType.install();
            GDConfig.getInstance().setExactText(true);
            GDFreeTypeRichText.install();
        } catch (Exception e) {
            this.logUtil.put(CommonStrings.getInstance().EXCEPTION, this, this.INSTALL, e);
        }
    }
}
