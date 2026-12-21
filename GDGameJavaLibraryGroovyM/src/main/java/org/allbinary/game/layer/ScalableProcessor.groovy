/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import org.allbinary.animation.IndexedAnimation;
import org.allbinary.game.layout.GDObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class ScalableProcessor extends ScalableBaseProcessor {
    private static final ScalableProcessor instance = new ScalableProcessor();

    /**      * @return the instance      */
    public static ScalableProcessor getInstance() {
        return ScalableProcessor.instance;
    }

    @Override
    public void process(final GDGameLayer gameLayer, final IndexedAnimation initIndexedAnimationInterface) {
        final GDObject gdObject = gameLayer.@gdObject;
        initIndexedAnimationInterface.setScale(gdObject.@scaleX, gdObject.@scaleY);
    }

}


