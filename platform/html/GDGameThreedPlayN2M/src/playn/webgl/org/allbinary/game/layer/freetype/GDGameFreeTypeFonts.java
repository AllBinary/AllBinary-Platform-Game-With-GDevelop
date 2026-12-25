package org.allbinary.game.layer.freetype;

import com.google.gwt.core.client.GWT;
import org.allbinary.animation.text.TextAnimation;
import org.allbinary.graphics.webgl.WebGLResources;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.microemu.device.playn.PlaynHtmlFont;

/**
 * The browser itself draws the font file of the game.
 */
public class GDGameFreeTypeFonts
{
    private static final GDGameFreeTypeFonts instance = new GDGameFreeTypeFonts();

    /**
     * @return the instance
     */
    public static GDGameFreeTypeFonts getInstance()
    {
        return GDGameFreeTypeFonts.instance;
    }

    private final LogUtil logUtil = LogUtil.getInstance();
    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private GDGameFreeTypeFonts()
    {
    }

    /**
     * The first font is used for all text
     */
    public void install(final String[] nameArray, final String[] resourceArray, final int sizePercent)
    {
        TextAnimation.setFontTextureOffset(false);
        PlaynHtmlFont.setFaceName(nameArray[0]);
        WebGLResources.getInstance().loadFont(nameArray[0], GWT.getModuleBaseForStaticFiles() + "res" + resourceArray[0], new WebGLResources.Listener()
        {
            @Override
            public void onReady()
            {
                //Text is measured again with the font itself
                PlaynHtmlFont.setFaceName(nameArray[0]);
            }

            @Override
            public void onError(final String name)
            {
                logUtil.putF(name, this, commonStrings.EXCEPTION);
            }
        });
    }
}
