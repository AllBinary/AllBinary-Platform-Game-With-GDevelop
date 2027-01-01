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
module org_allbinary_input_motion_gesture_observer_GDGameMotionGestureListener;

import jall;
static import org_allbinary_game_canvas_ABToGBUtil;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_math_RectangleCollisionUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class GDGameMotionGestureListener : JObjectBase, org_allbinary_input_motion_gesture_observer_MotionGestureEventListener.MotionGestureEventListener
{
    alias ABToGBUtil = org_allbinary_game_canvas_ABToGBUtil.ABToGBUtil;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias RectangleCollisionUtil = org_allbinary_math_RectangleCollisionUtil.RectangleCollisionUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias MotionGestureEventListener = org_allbinary_input_motion_gesture_observer_MotionGestureEventListener.MotionGestureEventListener;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private CommonStrings commonStrings; alias commonStrings_jfield = commonStrings;
    private RectangleCollisionUtil rectangleCollisionUtil; alias rectangleCollisionUtil_jfield = rectangleCollisionUtil;
    private BasicArrayList gameLayerDraggedList; alias gameLayerDraggedList_jfield = gameLayerDraggedList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameMotionGestureListener()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.gameLayerDraggedList = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_GDGameMotionGestureListener();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    void onUpMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDownMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onLeftMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onRightMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    void onPressedMotionGestureEvent(MotionGestureEvent ev)
    {
        ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        GPoint point = ev.getCurrentPoint();
        int size = allBinaryGameLayerManager.getSize();
        CollidableDestroyableDamageableLayer draggableGameLayer;
        for (int index = 0; index < size; index++) {
            if (!((jcast!(CollidableDestroyableDamageableLayer)(allBinaryGameLayerManager.getLayerAt(index)) !is null))) {
                continue;
            }
            draggableGameLayer = jcast!(CollidableDestroyableDamageableLayer)(allBinaryGameLayerManager.getLayerAt(index));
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
    

    void released(MotionGestureEvent ev)
    {
        try { try {
            int size = this.gameLayerDraggedList.size();
            CollidableDestroyableDamageableLayer draggableGameLayer;
            for (int index = 0; index < size; index++) {
                draggableGameLayer = jcast!(CollidableDestroyableDamageableLayer)(this.gameLayerDraggedList.get(index));
                draggableGameLayer.isDragged = false;
                draggableGameLayer.isDropped = true;
            }
            this.gameLayerDraggedList.clear();
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(jstr(stringBuffer), this, "release", e);
        }
    }
    

    void onMotionGestureEvent(MotionGestureEvent ev)
    {
        try { try {
            MotionGestureInput motionGestureInput = ev.getMotionGesture();
            if (motionGestureInput is TouchMotionGestureFactory.getInstance().PRESSED) {
                this.onPressedMotionGestureEvent(ev);
            } else if (motionGestureInput is TouchMotionGestureFactory.getInstance().RELEASED) {
                this.released(ev);
            }
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(jstr(stringBuffer), this, "onMotionGestureEvent", e);
        }
    }
}

