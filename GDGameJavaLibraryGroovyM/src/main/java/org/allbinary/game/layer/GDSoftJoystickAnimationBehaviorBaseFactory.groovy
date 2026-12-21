/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;


/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDSoftJoystickAnimationBehaviorBaseFactory extends GDAnimationBehaviorBaseFactory {
    private static final GDSoftJoystickAnimationBehaviorBaseFactory instance = new GDSoftJoystickAnimationBehaviorBaseFactory();

    /**      * @return the instance      */
    public static GDAnimationBehaviorBaseFactory getInstance() {
        return GDSoftJoystickAnimationBehaviorBaseFactory.instance;
    }

    @Override
    public GDAnimationBehaviorBase create() {
        return new GDSoftJoystickAnimationBehavior();
    }

}


