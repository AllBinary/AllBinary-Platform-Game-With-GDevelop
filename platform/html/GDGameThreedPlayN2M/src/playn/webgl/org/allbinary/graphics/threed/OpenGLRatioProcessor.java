package org.allbinary.graphics.threed;

import org.allbinary.graphics.displayable.DisplayInfoSingleton;

public class OpenGLRatioProcessor extends RatioProcessor
{
    private static final OpenGLRatioProcessor instance = new OpenGLRatioProcessor();

    public static OpenGLRatioProcessor getInstance()
    {
        return OpenGLRatioProcessor.instance;
    }

    @Override
    public void setCustom(final int width, final int height, final float ratio)
    {
        DisplayInfoSingleton.getInstance().setCustom(width, height);
    }
}
