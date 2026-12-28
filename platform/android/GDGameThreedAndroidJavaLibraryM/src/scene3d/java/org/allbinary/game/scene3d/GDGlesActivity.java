package org.allbinary.game.scene3d;

import android.app.Activity;
import android.graphics.PixelFormat;
import android.content.pm.ActivityInfo;
import java.util.ArrayList;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;
import android.opengl.GLSurfaceView;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.WindowManager;

/** Android surface host for a generated scene. Input and gameplay run on the GL thread. */
public class GDGlesActivity extends Activity implements GLSurfaceView.Renderer {
    private final ArrayList<GDGlesScene> stack=new ArrayList<>();
    private EGLConfig config;
    private int width;
    private int height;
    private boolean fullscreen=true;

    @Override
    public void onSurfaceCreated(final GL10 gl,final EGLConfig config) {
        this.config=config;
        this.renderer.onSurfaceCreated(gl,config);
    }

    @Override
    public void onSurfaceChanged(final GL10 gl,final int width,final int height) {
        this.width=width;
        this.height=height;
        this.renderer.onSurfaceChanged(gl,width,height);
    }

    @Override
    public void onDrawFrame(final GL10 gl) {
        this.renderer.onDrawFrame(gl);
        if (this.fullscreen!=this.renderer.fullscreen) {
            this.fullscreen=this.renderer.fullscreen;
            final int mask=WindowManager.LayoutParams.FLAG_FULLSCREEN;
            final int value=this.fullscreen ? mask : 0;
            this.runOnUiThread(() -> this.getWindow().setFlags(value,mask));
        }
        if (this.renderer.pendingScene==-1 && !this.renderer.pop) { return; }
        final GDGlesScene old=this.renderer;
        if (old.pop && this.stack.isEmpty()) { old.pop=false; return; }
        try {
            final GDGlesScene next=old.pop ? this.stack.remove(this.stack.size()-1) : old.pendingScene==-2 ? this.scene() : old.nextScene(old.pendingScene);
            if (!old.pop && old.pendingScene>=0) { old.placements.transfer(next); }
            old.freeTextures(gl);
            if (old.push) { this.stack.add(old); }
            else { old.release(); }
            old.pendingScene=-1;
            old.push=false;
            old.pop=false;
            this.renderer=next;
            next.globalVolume=old.globalVolume;
            this.bindStorage(next);
            this.renderer.bottomInset=old.bottomInset;
            this.renderer.assets=this.getAssets();
            this.renderer.onSurfaceCreated(gl,this.config);
            this.renderer.onSurfaceChanged(gl,this.width,this.height);
        } catch (final Exception failure) {
            throw new IllegalStateException("Scene3D layout change failed",failure);
        }
    }
    protected GDGlesScene scene() throws Exception {
        throw new IllegalStateException("No generated Scene3D project");
    }

    @Override
    protected void onCreate(final Bundle state) {
        super.onCreate(state);
        this.requestWindowFeature(Window.FEATURE_NO_TITLE);
        this.getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        final GDGlesScene renderer;
        try {
            renderer=this.scene();
        } catch (final Exception failure) {
            throw new IllegalStateException("Scene3D could not start",failure);
        }
        this.bindStorage(renderer);
        renderer.assets=this.getAssets();
        final GLSurfaceView view=new GLSurfaceView(this);
        view.getHolder().setFormat(PixelFormat.RGBA_8888);
        if (renderer.litBoxes) { view.setEGLContextClientVersion(3); }
        view.setEGLConfigChooser(8,8,8,8,16,0);
        this.renderer=renderer;
        this.setRequestedOrientation(renderer.width>renderer.height ? ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
                : ActivityInfo.SCREEN_ORIENTATION_SENSOR_PORTRAIT);
        view.setRenderer(this);
        final int slop = ViewConfiguration.get(this).getScaledTouchSlop();
        view.setOnTouchListener((surface,event) -> {
            final int masked=event.getActionMasked();
            final boolean secondary=event.isButtonPressed(MotionEvent.BUTTON_SECONDARY);
            if (masked == MotionEvent.ACTION_DOWN) {
                this.secondaryButton = secondary;
                this.downX = event.getX();
                this.downY = event.getY();
                this.stationary = event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER;
            }
            if (event.getPointerCount() > 1 || Math.abs(event.getX() - this.downX) > slop
                    || Math.abs(event.getY() - this.downY) > slop) {
                this.stationary = false;
            }
            final boolean longPress = this.stationary
                    && event.getEventTime() - event.getDownTime() >= ViewConfiguration.getLongPressTimeout();
            final boolean button = this.secondaryButton;
            view.queueEvent(() -> {
                this.renderer.rightHeld = secondary;
                this.renderer.secondaryRelease = masked == MotionEvent.ACTION_UP
                        && (button || (longPress && this.renderer.secondaryTouch));
            });
            final int action=masked==MotionEvent.ACTION_POINTER_DOWN ? MotionEvent.ACTION_DOWN
                    : masked==MotionEvent.ACTION_POINTER_UP ? MotionEvent.ACTION_UP : masked;
            if (this.renderer.pinchEnabled) {
                final boolean pair=event.getPointerCount()>=2 && action!=MotionEvent.ACTION_UP && action!=MotionEvent.ACTION_CANCEL;
                final float pairX=pair ? (event.getX(0)+event.getX(1))/2 : 0;
                final float pairY=pair ? (event.getY(0)+event.getY(1))/2 : 0;
                view.queueEvent(() -> this.renderer.touchPair(pair,pairX,pairY));
            }
            for (int i=0;i<event.getPointerCount();i++) {
                if (i!=event.getActionIndex() && action!=MotionEvent.ACTION_MOVE && action!=MotionEvent.ACTION_CANCEL) { continue; }
                final float x=event.getX(i);
                final float y=event.getY(i);
                final int id=event.getPointerId(i);
                view.queueEvent(() -> {
                    this.renderer.pointer(id,action,x,y);
                });
            }
            return true;
        });
        view.setOnApplyWindowInsetsListener((surface,insets) -> {
            this.renderer.bottomInset=insets.getSystemWindowInsetBottom();
            return insets;
        });
        this.setContentView(view);
        this.view=view;
    }

    private GLSurfaceView view;
    private float downX;
    private float downY;
    private boolean stationary;
    private boolean secondaryButton;
    private void bindStorage(final GDGlesScene scene) {
        scene.bindStorage(scene.title,
                key -> this.getSharedPreferences("scene3d",MODE_PRIVATE).getString(key,""),
                (key,value) -> this.getSharedPreferences("scene3d",MODE_PRIVATE).edit().putString(key,value).apply());
    }

    private GDGlesScene renderer;

    @Override
    public boolean dispatchGenericMotionEvent(final MotionEvent event) {
        if (event.getAction()==MotionEvent.ACTION_SCROLL) {
            final float scroll=event.getAxisValue(MotionEvent.AXIS_VSCROLL);
            if (scroll!=0) {
                this.view.queueEvent(() -> this.renderer.wheel+=scroll);
                return true;
            }
        }
        return super.dispatchGenericMotionEvent(event);
    }

    @Override
    public boolean dispatchKeyEvent(final KeyEvent event) {
        final String name;
        switch (event.getKeyCode()) {
            case KeyEvent.KEYCODE_SHIFT_LEFT: name="LShift"; break;
            case KeyEvent.KEYCODE_SHIFT_RIGHT: name="RShift"; break;
            case KeyEvent.KEYCODE_NUMPAD_0: name="Numpad0"; break;
            case KeyEvent.KEYCODE_NUMPAD_4: name="Numpad4"; break;
            case KeyEvent.KEYCODE_NUMPAD_5: name="Numpad5"; break;
            case KeyEvent.KEYCODE_NUMPAD_6: name="Numpad6"; break;
            case KeyEvent.KEYCODE_NUMPAD_8: name="Numpad8"; break;
            case KeyEvent.KEYCODE_ESCAPE: name="Escape"; break;
            case KeyEvent.KEYCODE_SPACE: name="Space"; break;
            case KeyEvent.KEYCODE_DPAD_LEFT: name="Left"; break;
            case KeyEvent.KEYCODE_DPAD_RIGHT: name="Right"; break;
            case KeyEvent.KEYCODE_DPAD_UP: name="Up"; break;
            case KeyEvent.KEYCODE_DPAD_DOWN: name="Down"; break;
            default:
                final int letter=event.getUnicodeChar();
                if (!Character.isLetterOrDigit(letter)) { return super.dispatchKeyEvent(event); }
                name=String.valueOf((char)Character.toLowerCase(letter));
        }
        final boolean down=event.getAction()==KeyEvent.ACTION_DOWN;
        this.view.queueEvent(() -> this.renderer.keyboard(name,down));
        return true;
    }

    @Override
    protected void onResume() {
        super.onResume();
        this.view.onResume();
    }

    @Override
    protected void onPause() {
        this.view.onPause();
        super.onPause();
    }

    @Override
    protected void onDestroy() {
        this.renderer.release();
        for (final GDGlesScene scene:this.stack) { scene.release(); }
        super.onDestroy();
    }
}
