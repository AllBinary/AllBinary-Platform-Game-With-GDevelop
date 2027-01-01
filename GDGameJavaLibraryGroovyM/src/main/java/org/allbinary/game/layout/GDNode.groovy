/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout;

import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.NullRunnable;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDNode {
    protected final LogUtil logUtil = LogUtil.getInstance();

    protected final CommonStrings commonStrings = CommonStrings.getInstance();

    private final BaseGDNodeStats nodeStatsFactory = GDNodeStatsFactory.getInstance();

    protected Runnable currentRunnable = NullRunnable.getInstance();

    // The next Else observes this result before evaluating its own conditions.
    public boolean matchedForElse;

    private final int name;

    public GDNode(final int name) {
        //logUtil.put(commonStrings.START + name, this, commonStrings.CONSTRUCTOR);
        this.@name = name;
        this.init();
    }

    public void init() {
    }

    public void reset() {
        this.@currentRunnable = NullRunnable.getInstance();
    }

    public boolean process() throws Exception {
        return true;
    }

    //This call is for mapping extension params to normal params - currently for each event/condition/action type
    public boolean processExtensionParams(final Object[] objecArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
        return true;
    }

    protected void processStats() {
        this.nodeStatsFactory.push(2, this.name);
    }

    protected void processStatsE() {
        this.nodeStatsFactory.push(3, this.name);
    }

    public boolean processReleased() throws Exception {
        this.processReleasedStats();
        return true;
    }

    protected void processReleasedStats() {
        this.nodeStatsFactory.push(4, this.name);
    }

    public boolean processGameKey(final GameKeyEvent gameKeyEvent) throws Exception {
        return false;
    }

    public boolean processReleased(final GameKeyEvent gameKeyEvent) throws Exception {
        return false;
    }

    public boolean processKeyAsInteger(final Integer keyAsInteger) throws Exception {
        return false;
    }

    public boolean processReleased(final Integer keyAsInteger) throws Exception {
        return false;
    }

    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
        return false;
    }

    public boolean processScrolling(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
        return false;
    }

    protected void processMotionStats(final MotionGestureEvent motionGestureEvent) {
        this.nodeStatsFactory.push(5, this.name);
    }

    public boolean processIndex(final int index) throws Exception {
        return false;
    }

    protected void processIndexStats(final int index) throws Exception {
        this.nodeStatsFactory.push(6, this.name);
    }

    public void processEnd() throws Exception {
    }

    public void processIndexEnd(final int index, final int createIndex) throws Exception {
    }

    protected void processEndStats() throws Exception {
        this.nodeStatsFactory.push(7, this.name);
    }

    public boolean processCreate() throws Exception {
        if (true) {
            throw new RuntimeException();
        }
        return true;
    }

    public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
        if (true) {
            throw new RuntimeException();
        }
        return true;
    }

    public boolean processCreateByName(final GDObject gdObject, final String createString, final int createIndex) throws Exception {
        if (true) {
            throw new RuntimeException();
        }
        return true;
    }

    public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
        if (true) {
            throw new RuntimeException();
        }
        return true;
    }

    protected void processCreateStats(final GDObject gdObject) {
        this.nodeStatsFactory.push(10, this.name);
    }

    protected void processReleasedStats(final GDObject gdObject) {
        this.nodeStatsFactory.push(11, this.name);
    }

    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
        this.processGDStats(gameLayerArray);
        return false;
    }

    protected void processGDStats(final GDGameLayer[] gameLayerArray) {
        this.nodeStatsFactory.push(14, this.name);
    }

    //Overridden by generated nodes so Kotlin has a method to override
    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
        throw new RuntimeException();
    }

    public void processGDObject(final GDObject gdObject, final int x, final int y) {
        throw new RuntimeException();
    }

    public void processSub() throws Exception {
        throw new RuntimeException();
    }

    public void processMotionSub(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
        throw new RuntimeException();
    }

    public void processArraySub(final GDGameLayer[] gameLayerArray) throws Exception {
        throw new RuntimeException();
    }

    public boolean processC() throws Exception {
        throw new RuntimeException();
    }

    //This is used by functions
    public Object getReturnValue() {
        return NullUtil.getInstance().@NULL_OBJECT;
    }

    public long getName() {
        return this.name;
    }

}


