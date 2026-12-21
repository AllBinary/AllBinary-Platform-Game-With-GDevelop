/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import org.allbinary.animation.IndexedAnimation;
import org.allbinary.game.layout.GDObject;
import org.allbinary.string.CommonStrings;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDSingleAnimationBehavior extends GDAnimationBehaviorBase {
    private static final GDSingleAnimationBehavior instance = new GDSingleAnimationBehavior();

    /**      * @return the instance      */
    public static GDSingleAnimationBehavior getInstance() {
        return GDSingleAnimationBehavior.instance;
    }

    private long elapsedTime = 0;

    @Override
    public void animate(final GDObject gdObject, final IndexedAnimation[] initIndexedAnimationInterfaceArray, final long timeDelta) {
        try {
            this.@elapsedTime += timeDelta;
            //animations/directions/timeBetweenFrames
            if (this.elapsedTime > 200) {
                this.@elapsedTime = this.elapsedTime - 200;
                initIndexedAnimationInterfaceArray[gdObject.@animation].nextFrame();
            }
        } catch (Exception e) {
            final CommonStrings commonStrings = CommonStrings.getInstance();
            //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "animate");
            this.@logUtil.put(commonStrings.@EXCEPTION, this, 'animate', e);
        }
    }

}


