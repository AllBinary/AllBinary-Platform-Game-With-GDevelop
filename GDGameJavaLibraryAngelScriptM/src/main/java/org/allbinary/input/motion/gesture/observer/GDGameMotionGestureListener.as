/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer

class GDGameMotionGestureListener : JObjectBase, MotionGestureEventListener
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_GDGameMotionGestureListener;
    RectangleCollisionUtil@ rectangleCollisionUtil_GDGameMotionGestureListener;
    BasicArrayList@ gameLayerDraggedList_GDGameMotionGestureListener;

    // Java field initializers run after the super constructor
    void jfields_GDGameMotionGestureListener()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_GDGameMotionGestureListener = CommonStrings::getInstance();
    @this.rectangleCollisionUtil_GDGameMotionGestureListener = RectangleCollisionUtil::getInstance();
    @this.gameLayerDraggedList_GDGameMotionGestureListener = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDGameMotionGestureListener@ jinit_GDGameMotionGestureListener()
    {
        this.jfields_GDGameMotionGestureListener();
        this.logUtil.putF(this.commonStrings_GDGameMotionGestureListener.START, this, this.commonStrings_GDGameMotionGestureListener.CONSTRUCTOR);
        return this;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(this.commonStrings_GDGameMotionGestureListener.NOT_IMPLEMENTED, this);
    }
    

    void onUpMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDownMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onLeftMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onRightMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent@ ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent@ motionGestureEvent)
    {
    }
    

    void onPressedMotionGestureEvent(MotionGestureEvent@ ev)
    {
        ABToGBUtil@ abToGBUtil = ABToGBUtil::getInstance();
        AllBinaryGameLayerManager@ allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        GPoint@ point = ev.getCurrentPoint();
        int size = allBinaryGameLayerManager.getSize();
        CollidableDestroyableDamageableLayer@ draggableGameLayer;
        for (int index = 0; index < size; index++) {
            if (!((cast<CollidableDestroyableDamageableLayer>(allBinaryGameLayerManager.getLayerAt(index)) !is null))) {
                continue;
            }
            @draggableGameLayer = cast<CollidableDestroyableDamageableLayer>(allBinaryGameLayerManager.getLayerAt(index));
            if (this.gameLayerDraggedList_GDGameMotionGestureListener.size() == 0) {
                if (draggableGameLayer.isDraggable) {
                    auto jo1 = draggableGameLayer.getXP(); auto jo2 = draggableGameLayer.getYP(); auto jo3 = draggableGameLayer.getX2(); auto jo4 = draggableGameLayer.getY2(); auto jo5 = point.getX(); if (this.rectangleCollisionUtil_GDGameMotionGestureListener.isInside(jo1, jo2, jo3, jo4, jo5, point.getY())) {
                        draggableGameLayer.isDropped = false;
                        draggableGameLayer.isDragged = true;
                        this.gameLayerDraggedList_GDGameMotionGestureListener.add(draggableGameLayer);
                    }
                }
            }
        }
    }
    

    void released(MotionGestureEvent@ ev)
    {
        try {
            int size = this.gameLayerDraggedList_GDGameMotionGestureListener.size();
            CollidableDestroyableDamageableLayer@ draggableGameLayer;
            for (int index = 0; index < size; index++) {
                @draggableGameLayer = cast<CollidableDestroyableDamageableLayer>(this.gameLayerDraggedList_GDGameMotionGestureListener.get(index));
                draggableGameLayer.isDragged = false;
                draggableGameLayer.isDropped = true;
            }
            this.gameLayerDraggedList_GDGameMotionGestureListener.clear();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            stringBuffer.append(this.commonStrings_GDGameMotionGestureListener.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil::getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(stringBuffer.toString(), this, "release", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void onMotionGestureEvent(MotionGestureEvent@ ev)
    {
        try {
            MotionGestureInput@ motionGestureInput = ev.getMotionGesture();
            if (motionGestureInput is TouchMotionGestureFactory::getInstance().PRESSED) {
                this.onPressedMotionGestureEvent(ev);
            } else if (motionGestureInput is TouchMotionGestureFactory::getInstance().RELEASED) {
                this.released(ev);
            }
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            stringBuffer.append(this.commonStrings_GDGameMotionGestureListener.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil::getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(stringBuffer.toString(), this, "onMotionGestureEvent", e);
            }
            else { jthrow(jex1); }
        }
    }
}

