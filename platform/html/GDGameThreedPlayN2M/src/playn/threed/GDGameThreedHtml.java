package playn.threed;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import javax.microedition.midlet.MIDlet;

import com.google.gwt.core.client.EntryPoint;
import com.google.gwt.core.client.GWT;
import com.google.gwt.dom.client.Document;
import com.google.gwt.dom.client.Style.Unit;
import com.google.gwt.dom.client.Style.Display;
import com.google.gwt.user.client.Window;

import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.scene3d.GDWebScene;
import org.allbinary.game.resource.GDThreedEarlyResourceInitializationFactory;
import org.allbinary.game.resource.ResourceInitialization;
import org.allbinary.game.GDGameAllBinarySceneControllerFactory;
import org.allbinary.graphics.threed.min3d.renderer.PlayNScene;
import org.allbinary.graphics.webgl.WebGL2Context;
import org.allbinary.graphics.webgl.WebGL2ModernGL;
import org.allbinary.graphics.webgl.WebGLResources;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.input.motion.button.TouchScreenTypeFactory;
import org.allbinary.input.motion.button.TouchScreenTypesFactory;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.midlet.MidletFactoryInterface;
import org.allbinary.playn.AllBinaryPlayNGame;
import org.allbinary.playn.AllBinaryPlayNGameRunnable;
import org.allbinary.playn.processors.GameHtmlHasLoadedResourcesProcessor;
import org.allbinary.playn.processors.GameHtmlLoadResourcesProcessor;
import org.allbinary.playn.processors.MidletStartupProcessor;
import org.allbinary.playn.processors.StringArrayFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.platform.ThreedObjResources;

import playn.core.Clock;
import playn.core.CoreGL20;
import playn.core.PlayN;
import playn.core.QuadBatch;
import playn.core.TriangleBatch;
import playn.html.HtmlPlatform;

/**
 * Page of a 3D game: the scene is WebGL and the canvas of the game lies over it.
 */
public final class GDGameThreedHtml implements EntryPoint
{
    private static final String FILES = "files.txt";
    //The part of the progress bar before the game starts
    private static final int FILES_PERCENT = 20;
    //What the page shows from the start
    private static final int START_PERCENT = 2;
    //Milliseconds that the size of the window has to stay the same before the game takes it
    private static final int SIZE_WAIT = 150;

    private List<String> files;
    private PlayNScene scene;
    private int percent;

    /**
     * The build writes the names of all files of the 3D world into one text. They are loaded before the game starts.
     */
    @Override
    public void onModuleLoad()
    {
        if (this.isWebGL2())
        {
            this.load(new String[] {GDGameThreedHtml.FILES}, false);
        }
        else
        {
            Document.get().getElementById("loading").setInnerText("This game needs WebGL 2. This browser does not have it, or it is turned off.");
        }
    }

    private native boolean isWebGL2() /*-{
        return !!$doc.createElement("canvas").getContext("webgl2");
    }-*/;

    private void showLoadingArt() {
        final String base = GWT.getModuleBaseForStaticFiles() + "res/";
        if (this.files.contains("loading_tip.png")) {
            Document.get().getElementById("tip").setAttribute("src", base + "loading_tip.png");
            Document.get().getElementById("tip").getStyle().clearDisplay();
        }
        final List<String> choices = new ArrayList<String>();
        for (int index = 1; index <= 5; index++) {
            final String name = "loading_" + index + ".jpg";
            if (this.files.contains(name)) { choices.add(name); }
        }
        if (choices.isEmpty() && this.files.contains("loading.jpg")) { choices.add("loading.jpg"); }
        if (!choices.isEmpty()) {
            final String name = choices.get((int)(Math.random() * choices.size()));
            Document.get().getElementById("loading").getStyle().setBackgroundImage("url(" + base + name + ")");
        }
    }

    private void load(final String[] nameArray, final boolean all)
    {
        final WebGLResources webGLResources = WebGLResources.getInstance();
        webGLResources.load(GWT.getModuleBaseForStaticFiles() + "res/", nameArray, new WebGLResources.Listener()
        {
            @Override
            public void onReady()
            {
                try
                {
                    if (all)
                    {
                        showProgress(FILES_PERCENT);
                        start();
                    }
                    else
                    {
                        final String manifest = webGLResources.getText(GDGameThreedHtml.FILES).trim();
                        final String[] fileArray = manifest.isEmpty() ? new String[0] : manifest.split("[\\r\\n]+");
                        GDGameThreedHtml.this.files = Arrays.asList(fileArray);
                        GDGameThreedHtml.this.showLoadingArt();
                        addModels();
                        load(fileArray, true);
                    }
                }
                catch (Exception e)
                {
                    throw new IllegalStateException(e);
                }
            }

            @Override
            public void onProgress(final int loaded, final int total)
            {
                if (all)
                {
                    showProgress(START_PERCENT + (FILES_PERCENT - START_PERCENT) * loaded / total);
                }
            }

            @Override
            public void onError(final String name)
            {
                Document.get().getElementById("loading").setInnerText("Could not load " + name);
            }
        });
    }

    /**
     * The model of the resource name.png is the file name_obj
     */
    private void addModels()
    {
        final ThreedObjResources threedObjResources = ThreedObjResources.getInstance();
        for (final String name : GDResources.getInstance().resourceStringArray)
        {
            final int dot = name.lastIndexOf('.');
            final String model = (dot < 0 ? name : name.substring(0, dot)) + "_obj";
            if (this.files.contains(model))
            {
                threedObjResources.hashtable.put(name, model);
            }
        }
    }

    private void showProgress(final int percent)
    {
        if (percent != this.percent)
        {
            this.percent = percent;
            Document.get().getElementById("bar").getStyle().setWidth(percent, Unit.PCT);
        }
    }

    /** A page runs with a mouse or on a touch screen: only the browser knows. */
    private native boolean isTouch() /*-{
        return $wnd.navigator.maxTouchPoints > 0 || 'ontouchstart' in $wnd;
    }-*/;

    /**
     * A browser can take the 3D context away, for example when the graphics card had too much to do. The page loads again then, but not more than twice in a minute.
     */
    private native void watchContext() /*-{
        $doc.addEventListener("webglcontextlost", function () {
            var now = Date.now();
            var times = ($wnd.sessionStorage.getItem("contextLost") || "").split(",").filter(function (time) {
                return time && now - time < 60000;
            });
            $wnd.console.log("Error: the WebGL context was lost, times: " + (times.length + 1));
            if (times.length < 2) {
                times.push(now);
                $wnd.sessionStorage.setItem("contextLost", times.join(","));
                $wnd.setTimeout(function () {
                    $wnd.location.reload();
                }, 500);
            } else {
                var loading = $doc.getElementById("loading");
                loading.style.display = "";
                loading.innerText = "The browser stopped the 3D graphics. Close other pages with 3D graphics and load this page again.";
            }
        }, true);
    }-*/;

    private void start()
    {
        final HtmlPlatform.Config config = new HtmlPlatform.Config();
        config.mode = HtmlPlatform.Mode.WEBGL;
        config.scaleFactor = 1;
        config.frameBufferPixelRatio = 1;
        WebGL2Context.prefer();
        final HtmlPlatform platform = new HtmlPlatform(config);
        WebGL2ModernGL.install();
        PlayN.create(platform);
        this.watchContext();
        platform.assets().setPathPrefix(GWT.getModuleBaseForStaticFiles() + "res/");
        final GDWebScene generated = GWT.create(GDWebScene.class);
        if (generated.launch(platform)) {
            Document.get().getElementById("loading").getStyle().setDisplay(Display.NONE);
            platform.start();
            return;
        }
        try
        {
            SmallIntegerSingletonFactory.getInstance().init();
            TouchScreenTypeFactory.getInstance();
            final TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();
            touchScreenFactory.setTouch(this.isTouch());
            if (touchScreenFactory.isTouch())
            {
                touchScreenFactory.setTouchScreenType(TouchScreenTypesFactory.getInstance().FINGER);
            }
            GDThreedEarlyResourceInitializationFactory.getInstance().list.add(new ResourceInitialization());
        }
        catch (Exception e)
        {
            throw new IllegalStateException(e);
        }

        final StringArrayFactory images = new StringArrayFactory()
        {
            @Override
            public String[] getOrCreate()
            {
                //A resource that is only a model has no picture
                final List<String> list = new ArrayList<String>();
                for (final String name : GDResources.getInstance().resourceStringArray)
                {
                    if (files.contains(name))
                    {
                        list.add(name);
                    }
                }
                return list.toArray(new String[list.size()]);
            }
        };
        final BasicArrayList list = new BasicArrayListD();
        list.add(new GameHtmlLoadResourcesProcessor(list, images));
        list.add(new GameHtmlHasLoadedResourcesProcessor(list, images)
        {
            /**
             * The page has loaded the pictures before, so all of them can be ready at once and not only one in each tick.
             */
            @Override
            public void process() throws Exception
            {
                for (int index = images.getOrCreate().length; index >= 0 && list.contains(this); index--)
                {
                    super.process();
                }
            }
        });
        list.add(new MidletStartupProcessor(list));

        final MidletFactoryInterface factory = new MidletFactoryInterface()
        {
            @Override
            public MIDlet getInstance()
            {
                final GDGameThreedMidlet midlet = new GDGameThreedMidlet();
                scene = new PlayNScene(platform, GDGameAllBinarySceneControllerFactory.getInstance());
                return midlet;
            }
        };
        new AllBinaryPlayNGame(platform, factory, new AllBinaryPlayNGameRunnable(list),
            (int) platform.graphics().viewWidth(), (int) platform.graphics().viewHeight(), false)
        {
            private boolean started;

            /**
             * The batch that PlayN prefers has a shader with a very long list of numbers, which SeaMonkey compiles for almost four seconds. The game draws one
             * picture over the scene, so the simple batch is as fast.
             */
            @Override
            protected QuadBatch createDefaultBatch(final CoreGL20 gl)
            {
                return new TriangleBatch(gl);
            }

            private int width = (int) platform.graphics().viewWidth();
            private int height = (int) platform.graphics().viewHeight();
            private int windowWidth = this.width;
            private int windowHeight = this.height;
            private int changeTick;

            /**
             * The game always fills the window
             */
            private void followWindow(final int tick)
            {
                final int nextWidth = Window.getClientWidth();
                final int nextHeight = Window.getClientHeight();
                if (nextWidth != this.windowWidth || nextHeight != this.windowHeight)
                {
                    this.windowWidth = nextWidth;
                    this.windowHeight = nextHeight;
                    this.changeTick = tick;
                }
                else if ((nextWidth != this.width || nextHeight != this.height) && nextWidth > 0 && nextHeight > 0 && tick - this.changeTick > SIZE_WAIT)
                {
                    this.width = nextWidth;
                    this.height = nextHeight;
                    platform.graphics().setSize(nextWidth, nextHeight);
                    this.resizeCanvas(nextWidth, nextHeight);
                }
            }

            @Override
            public void paint(final Clock clock)
            {
                if (scene != null)
                {
                    this.followWindow(clock.tick);
                    scene.paint(this.getCurrentDisplayable());
                    if (!this.started && PlayNScene.isOverlay())
                    {
                        final float progress = PlayNScene.getProgress();
                        showProgress(FILES_PERCENT + (int) ((100 - FILES_PERCENT) * progress));
                        if (progress >= 1)
                        {
                            this.started = true;
                            Document.get().getElementById("loading").getStyle().setProperty("display", "none");
                        }
                    }
                }
                super.paint(clock);
            }
        };
        platform.start();
    }
}
