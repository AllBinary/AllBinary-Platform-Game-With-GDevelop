/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.media.ScaleProperties;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDPrimitiveDrawingAnimationFactory implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface {
    private final boolean clearBetweenFrames;

    private final boolean absolute;

    private final boolean filled;

    private final int outlineSize;

    private final int outlineColor;

    private final int fillColor;

    public GDPrimitiveDrawingAnimationFactory() {
        this(false, true, 1, 0, 0xffffff);
    }

    public GDPrimitiveDrawingAnimationFactory(final boolean absolute, final boolean filled, final int outlineSize, final int outlineColor, final int fillColor) {
        this(absolute, filled, outlineSize, outlineColor, fillColor, true);
    }

    public GDPrimitiveDrawingAnimationFactory(final boolean absolute, final boolean filled, final int outlineSize, final int outlineColor, final int fillColor, final boolean clearBetweenFrames) {
        this.@clearBetweenFrames = clearBetweenFrames;
        this.@absolute = absolute;
        this.@filled = filled;
        this.@outlineSize = Math.max(0, outlineSize);
        this.@outlineColor = outlineColor;
        this.@fillColor = fillColor;
    }

    private GDPrimitiveDrawing drawing() {
        final GDPrimitiveDrawing drawing = new GDPrimitiveDrawing();
        drawing.@clearBetweenFrames = this.clearBetweenFrames;
        drawing.@absolute = this.absolute;
        drawing.@filled = this.filled;
        drawing.@outlineSize = this.outlineSize;
        drawing.color(false, this.outlineColor);
        drawing.color(true, this.fillColor);
        return drawing;
    }

    @Override
    public Animation getInstance(final int instanceId) throws Exception {
        return this.drawing();
    }

    @Override
    public Animation getInstanceAnimation(Animation animationInterface) throws Exception {
        return this.drawing();
    }

    @Override
    public void setInitialScale(final ScaleProperties scaleProperties) {
    }

}


