/* Generated Code Do Not Modify */
package org.allbinary.game.layer.form;

import org.allbinary.game.input.event.DownKeyEventListenerInterface;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.input.event.RawKeyEventListener;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.util.event.AllBinaryEventObject;

@groovy.transform.CompileStatic
public class GDForm implements RawKeyEventListener, DownKeyEventListenerInterface {
    public GDForm() {
    }

    @Override
    public void onEventRaw(final int keyCode, final int deviceId, final boolean repeated) {
    }

    public void submit() {
    }

    public void open() {
    }

    public void close() throws Exception {
    }

    //@Override
    public void onMotionGestureEvent(final MotionGestureEvent motionGestureEvent) {
    }

    //@Override
    public void onPressGameKeyEvent(GameKeyEvent gameKeyEvent) {
    }

    //@Override
    public void onDownGameKeyEvent(GameKeyEvent gameKeyEvent) {
    }

    @Override
    public void onDownKeyEvent(final GameKeyEvent keyInteger) throws Exception {
    }

    @Override
    public void onDownKey(final Integer keyInteger) throws Exception {
    }

    //@Override
    public void onUpGameKeyEvent(GameKeyEvent gameKeyEvent) {
    }

    @Override
    public void onEvent(AllBinaryEventObject eventObject) {
    }

    public int append(GDGameLayer gameLayerAsItem) {
        return -1;
    }

    public void delete(int itemNum) {
    }

    public void deleteAll() {
    }

    public GDGameLayer get(int itemNum) {
        throw new RuntimeException();
    }

    public int getHeight() {
        return -1;
    }

    public int getWidth() {
        return -1;
    }

    public void insert(int itemNum, GDGameLayer gameLayerAsItem) {
    }

    public void set(int itemNum, GDGameLayer gameLayerAsItem) {
    }

    public void setItemStateListener(GDGameLayerItemStateListener iListener) {
    }

    public int size() {
        return 0;
    }

    @groovy.transform.PackageScope void fireItemStateListener(GDGameLayer gameLayerAsItem) {
    }

    @groovy.transform.PackageScope void fireItemStateListener() {
    }

    public void hideNotify() {
    }

    public void keyPressed(int keyCode) {
    }

    //@Override
    public void keyReleased(int keyCode) {
    }

    //@Override
    public void keyRepeated(int keyCode) {
    }

    //@Override
    public void keyPressedByDevice(int keyCode, int deviceId) {
    }

    //@Override
    public void keyReleasedByDevice(int keyCode, int deviceId) {
    }

    public void showNotify() {
    }

    @groovy.transform.PackageScope int traverse(int keyCode, int top, int bottom) {
        return -1;
    }

    private int getTopVisibleIndex(int top) {
        return -1;
    }

    private int getBottomVisibleIndex(int bottom) {
        return -1;
    }

    private int getHeightToItem(int itemIndex) {
        return -1;
    }

    public void reset() {
    }

}


