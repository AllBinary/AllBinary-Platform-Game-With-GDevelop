/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import org.allbinary.animation.RotationAnimation;
import org.allbinary.game.layout.GDObject;
import org.allbinary.logic.string.StringMaker;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDThreedBehavior extends GDTwodBehavior {
    private final RotationAnimation[] rotationAnimationInterfaceArray;

    private float rotationRemainderZ;

    public GDThreedBehavior(final GDAnimationBehaviorBase animationBehavior, RotationAnimation[] rotationAnimationInterfaceArray) {
        super(animationBehavior);
        this.@rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
    }

    @Override
    public void reset(final GDGameLayer gameLayer, final GDObject gdObject) throws Exception {
        super.reset(gameLayer, gdObject);
        this.@rotationRemainderZ = 0;
    }

    @Override
    public void updateRotation(final GDGameLayer gameLayer, final long timeDelta) {
        super.updateRotation(gameLayer, timeDelta);
        final GDObject gdObject = gameLayer.@gdObject;
        //logUtil.put(stringBuilder.append("prior rotationRemainder: ").append(rotationRemainder).toString(), this, "updateRotation");
        final float newPortion = (((float) (((float) (gdObject.@rotationZP * timeDelta)) / 1000f)));
        //logUtil.put(stringBuilder.append("newPortion : ").append(newPortion).toString(), this, "updateRotation");
        this.@rotationRemainderZ = ((float) (this.rotationRemainderZ + newPortion));
        //logUtil.put(stringBuilder.append("rotationRemainder: ").append(rotationRemainder).toString(), this, "updateRotation");
        final short angleAdjustment = ((short) this.rotationRemainderZ);
        if (angleAdjustment != 0) {
            //logUtil.put(stringBuilder.append("angleAdjustment: ").append(angleAdjustment).toString(), this, "updateRotation");
            gdObject.@angleP = ((short) (gdObject.@angleP + angleAdjustment));
            this.setRotationZ(gdObject, angleAdjustment);
            this.@rotationRemainderZ = ((float) (this.@rotationRemainderZ - angleAdjustment));
        } else {
        }
    }

    public void setRotationZ(final GDObject gdObject, final short angleAdjustment) {
        final RotationAnimation rotationAnimation = this.rotationAnimationInterfaceArray[gdObject.@animation];
        if (angleAdjustment > 0) {
            short value = angleAdjustment;
            while (value > 0) {
                rotationAnimation.nextRotationZ();
                value--;
            }
        } else {
            short value = angleAdjustment;
            while (value < 0) {
                rotationAnimation.previousRotationZ();
                value++;
            }
        }
    }

}


