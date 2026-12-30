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
package org.allbinary.input.motion.gesture.observer;

import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.graphics.GPoint;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

class GDGameMotionGestureListener implements MotionGestureEventListener {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final rectangleCollisionUtil : RectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    private var gameLayerDraggedList : BasicArrayList = new BasicArrayListD();
    public function new() {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
    }

    public function onEvent(eventObject : AllBinaryEventObject) : Void {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }

    public function onUpMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onDownMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onLeftMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onRightMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onDiagonalDownRightMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onDiagonalDownLeftMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onDiagonalUpRightMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onDiagonalUpLeftMotionGestureEvent(ev : MotionGestureEvent) : Void {
        this.onMotionGestureEvent(ev);
    }

    public function onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
    }

    public function onPressedMotionGestureEvent(ev : MotionGestureEvent) : Void {
        final abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance();
        final allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        final point : GPoint = ev.getCurrentPoint();
        final size : Int = allBinaryGameLayerManager.getSize();
        var draggableGameLayer : CollidableDestroyableDamageableLayer = null;
        for (index in 0...size) {
            if (!(Std.isOfType(allBinaryGameLayerManager.getLayerAt(index), CollidableDestroyableDamageableLayer))) {
                continue;
            }
            draggableGameLayer = (cast allBinaryGameLayerManager.getLayerAt(index) : CollidableDestroyableDamageableLayer);
            if (this.gameLayerDraggedList.size() == 0) {
                if (draggableGameLayer.isDraggable) {
                    if (this.rectangleCollisionUtil.isInside(draggableGameLayer.getXP(), draggableGameLayer.getYP(), draggableGameLayer.getX2(), draggableGameLayer.getY2(), point.getX(), point.getY())) {
                        draggableGameLayer.isDropped = false;
                        draggableGameLayer.isDragged = true;
                        this.gameLayerDraggedList.add(draggableGameLayer);
                    }
                }
            }
        }
    }

    public function released(ev : MotionGestureEvent) : Void {
        try {
            final size : Int = this.gameLayerDraggedList.size();
            var draggableGameLayer : CollidableDestroyableDamageableLayer = null;
            for (index in 0...size) {
                draggableGameLayer = (cast this.gameLayerDraggedList.get(index) : CollidableDestroyableDamageableLayer);
                draggableGameLayer.isDragged = false;
                draggableGameLayer.isDropped = true;
            }
            this.gameLayerDraggedList.clear();
        } catch (e : haxe.Exception) {
            final stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(Std.string(stringBuffer), this, "release", e);
        }
    }

    public function onMotionGestureEvent(ev : MotionGestureEvent) : Void {
        try {
            final motionGestureInput : MotionGestureInput = ev.getMotionGesture();
            if (motionGestureInput == TouchMotionGestureFactory.getInstance().PRESSED) {
                this.onPressedMotionGestureEvent(ev);
            } else if (motionGestureInput == TouchMotionGestureFactory.getInstance().RELEASED) {
                this.released(ev);
            }
        } catch (e : haxe.Exception) {
            final stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(Std.string(stringBuffer), this, "onMotionGestureEvent", e);
        }
    }

}

