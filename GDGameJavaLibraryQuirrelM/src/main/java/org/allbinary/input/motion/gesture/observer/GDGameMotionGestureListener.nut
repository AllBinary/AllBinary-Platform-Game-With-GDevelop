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

::GDGameMotionGestureListener <- class(::JObject) {
    static jclassname = "GDGameMotionGestureListener";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " MotionGestureEventListener ";
    logUtil = null;
    commonStrings = null;
    rectangleCollisionUtil = null;
    gameLayerDraggedList = null;

    function initFields_GDGameMotionGestureListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.gameLayerDraggedList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDGameMotionGestureListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameMotionGestureListener();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    function onUpMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDownMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onLeftMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onRightMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalDownRightMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalDownLeftMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalUpRightMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalUpLeftMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onScrolledMotionGestureEvent_1(motionGestureEvent) {
    }
    

    function onPressedMotionGestureEvent_1(ev) {
        local abToGBUtil = ::ABToGBUtil.getInstance_0();
        local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        local point = ev.getCurrentPoint_0();
        local size = allBinaryGameLayerManager.getSize_0();
        local draggableGameLayer = null;
        for (local index = 0; (index < size); index++) {
            if (!(::jinstanceof(allBinaryGameLayerManager.getLayerAt_1(index), "CollidableDestroyableDamageableLayer"))) {
                continue;
            }
            draggableGameLayer = allBinaryGameLayerManager.getLayerAt_1(index);
            if ((this.gameLayerDraggedList.size_0() == 0)) {
                if (draggableGameLayer.isDraggable) {
                    if (this.rectangleCollisionUtil.isInside_6(draggableGameLayer.getXP_0(), draggableGameLayer.getYP_0(), draggableGameLayer.getX2_0(), draggableGameLayer.getY2_0(), point.getX_0(), point.getY_0())) {
                        draggableGameLayer.isDropped = false;
                        draggableGameLayer.isDragged = true;
                        this.gameLayerDraggedList.add_1(draggableGameLayer);
                    }
                }
            }
        }
    }
    

    function released_1(ev) {
        try {
            local size = this.gameLayerDraggedList.size_0();
            local draggableGameLayer = null;
            for (local index = 0; (index < size); index++) {
                draggableGameLayer = this.gameLayerDraggedList.get_1(index);
                draggableGameLayer.isDragged = false;
                draggableGameLayer.isDropped = true;
            }
            this.gameLayerDraggedList.clear_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", ev.getMotionGesture_0()));
            this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "release", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function onMotionGestureEvent_1(ev) {
        try {
            local motionGestureInput = ev.getMotionGesture_0();
            if ((motionGestureInput == ::TouchMotionGestureFactory.getInstance_0().PRESSED)) {
                this.onPressedMotionGestureEvent_1(ev);
            } else if ((motionGestureInput == ::TouchMotionGestureFactory.getInstance_0().RELEASED)) {
                this.released_1(ev);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", ev.getMotionGesture_0()));
            this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "onMotionGestureEvent", e);
            } else {
                throw jcaught1;
            }
        }
    }
}


