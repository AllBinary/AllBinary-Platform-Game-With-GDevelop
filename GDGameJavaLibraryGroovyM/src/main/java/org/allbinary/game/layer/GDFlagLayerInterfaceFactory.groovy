/*  * To change this template, choose Tools | Templates  * and open the template in the editor.  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.LayerInterfaceFactoryInterface;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/**  *  * @author user  */
@groovy.transform.CompileStatic
public class GDFlagLayerInterfaceFactory implements LayerInterfaceFactoryInterface {
    private static final GDFlagLayerInterfaceFactory instance = new GDFlagLayerInterfaceFactory();

    public static GDFlagLayerInterfaceFactory getInstance() {
        return GDFlagLayerInterfaceFactory.instance;
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private int index = 0;

    private GDFlagLayerInterfaceFactory() {
    }

    private static final String NAME = 'GDFlagLayerInterfaceFactory';

    @Override
    public AllBinaryLayer getNextInstance(final ABHashtable<Object, Object> hashtable, final int x, final int y, final int z) throws Exception {
        //            x, y);
        final BasicArrayList gameLayerList = new BasicArrayListD();
        final BasicArrayList gameLayerDestroyedList = new BasicArrayListD();
        final BasicArrayList behaviorList = new BasicArrayListD();
        final Group[] groupInterface = new Group[] {};
        final AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {NullRotationAnimationFactory.getFactoryInstance()};
        final BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[] {NullRotationAnimationFactory.getFactoryInstance()};
        final Rectangle layerInfo = RectangleFactory.SINGLETON;
        final Rectangle[][] rectangleArrayOfArrays = RectangleFactory.ARRAY_OF_ARRAYS;
        final GDGameLayerFactory gameLayerFactory = new GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false);
        final GDObject gdObject = new GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().@EMPTY_STRING);
        gdObject.set(StringUtil.getInstance().@EMPTY_STRING, x, y, z);
        final GDGameLayer layer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0f, 0.0f, new GDConditionWithGroupActions());
        layer.setAllBinaryGameLayerManager(((AllBinaryGameLayerManager) hashtable.get(AllBinaryGameLayerManager.ID)));
        return layer;
    }

}


