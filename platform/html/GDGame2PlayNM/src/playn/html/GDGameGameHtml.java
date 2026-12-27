/**
 * Copyright 2010 The PlayN Authors
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package playn.html;

import com.google.gwt.dom.client.Document;
import com.google.gwt.dom.client.AnchorElement;
import com.google.gwt.dom.client.CanvasElement;
import com.google.gwt.dom.client.Element;
import com.google.gwt.dom.client.NodeList;
import com.google.gwt.dom.client.Style;
import org.allbinary.game.canvas.GDDeviceVibration;
import org.allbinary.game.layout.GDScreenshot;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDInstructionState;
import jsinterop.annotations.JsFunction;
import jsinterop.annotations.JsMethod;
import jsinterop.annotations.JsPackage;
import jsinterop.annotations.JsProperty;
import jsinterop.annotations.JsType;

import com.google.gwt.core.client.EntryPoint;
import com.google.gwt.core.client.GWT;

import org.allbinary.playn.AllBinaryPlayNGame;
import org.allbinary.playn.AllBinaryPlayNGameRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

import playn.core.GDGameMidletFactory;
import playn.core.PlayN;
import playn.core.CoreSound;
import org.microemu.device.playn.PlaynSound;
import playn.core.GDGameProcessor;
import playn.core.Platform;
import react.Slot;

public class GDGameGameHtml implements EntryPoint {

  @JsType(isNative = true, namespace = JsPackage.GLOBAL, name = "AudioParam")
  private static class Parameter {
    public double value;
  }

  @JsType(isNative = true, namespace = JsPackage.GLOBAL, name = "AudioNode")
  private static class Node {
    public AudioGraph context;
    public Parameter gain;
    public Parameter pan;
    native void connect(final Node next);
    native void disconnect();
  }

  @JsType(isNative = true, namespace = JsPackage.GLOBAL, name = "AudioContext")
  private static class AudioGraph {
    public Node destination;
    native Node createGain();
    native Node createStereoPanner();
    @JsProperty(name = "createStereoPanner")
    native Object getPannerMethod();
  }

  @JsType(isNative = true, namespace = JsPackage.GLOBAL, name = "AudioBufferSourceNode")
  private static class Voice extends Node {
    public Node gdLevel;
    public Node gdPosition;
  }

  private static final class BrowserStereo extends PlaynSound.StereoOutput {
    // GWT Voices 3.3.2 has a no-op setBalance and creates a new source on every play.
    // Keep access to the two library fields confined to this adapter.
    private static native Voice source(final CoreSound sound) /*-{
      var backend = sound.@playn.core.SoundImpl::impl;
      return backend && backend.@com.allen_sauer.gwt.voices.client.WebAudioSound::voice;
    }-*/;

    @Override public void update(final CoreSound sound, final float gain, final float pan) {
      if (!(sound instanceof HtmlSound)) { return; }
      final Voice source = BrowserStereo.source(sound);
      if (source == null || source.context.getPannerMethod() == null) { return; }
      if (source.gdLevel == null) {
        final Node volume = source.context.createGain();
        final Node balance = source.context.createStereoPanner();
        volume.connect(balance);
        balance.connect(source.context.destination);
        source.disconnect();
        source.connect(volume);
        source.gdLevel = volume;
        source.gdPosition = balance;
      }
      final double previous = source.gdPosition.pan.value;
      source.gdLevel.gain.value = gain;
      source.gdPosition.pan.value = pan;
      if ((previous <= 0 && pan > 0) || (previous >= 0 && pan < 0)) {
        GDGameGameHtml.logDevice("Stereo pan " + source.gdPosition.pan.value + " gain " + source.gdLevel.gain.value);
      }
    }
  }

  @JsType(isNative = true, namespace = JsPackage.GLOBAL, name = "Navigator")
  private static class BrowserNavigator {
    @JsProperty(name = "vibrate")
    native Object getVibrationMethod();
    native boolean vibrate(final int milliseconds);
  }

  @JsProperty(namespace = JsPackage.GLOBAL, name = "navigator")
  private static native BrowserNavigator navigator();

  @JsMethod(namespace = "console", name = "debug")
  private static native void logDevice(final String message);

  private static final class BrowserVibration extends GDDeviceVibration.Output {
    @Override public void vibrate(final int milliseconds) {
      final BrowserNavigator device = GDGameGameHtml.navigator();
      final boolean accepted = device.getVibrationMethod() != null && device.vibrate(milliseconds);
      GDGameGameHtml.logDevice("Vibration request " + milliseconds + " ms, accepted " + accepted);
    }
  }

  private static final class BrowserScreenshot extends GDScreenshot {
    private String pending = "";

    @Override public String desktopPath() { return ""; }

    @Override public void save(final String filename) {
      this.pending = filename.isEmpty() ? "Screenshot.png" : filename;
    }

    // The browser clears WebGL's drawing buffer after presentation. Copy it after PlayN paints.
    void afterPaint() {
      if (this.pending.isEmpty()) { return; }
      final String filename = this.pending;
      this.pending = "";
      final Document document = Document.get();
      final NodeList<Element> canvases = document.getElementById("playn-root").getElementsByTagName("canvas");
      if (canvases.getLength() == 0) { throw new IllegalStateException("Missing PlayN canvas"); }
      final CanvasElement canvas = canvases.getItem(0).cast();
      final String image = canvas.toDataUrl("image/png");
      if (!image.startsWith("data:image/png")) { throw new IllegalStateException("Empty game screenshot"); }
      final int start = Math.max(filename.lastIndexOf('/'), filename.lastIndexOf('\\')) + 1;
      final String file = filename.substring(start);
      final String name = file.endsWith(".png") ? file : "Screenshot.png";
      final Element previous = document.getElementById("gd-save-frame");
      if (previous != null) { previous.removeFromParent(); }
      final AnchorElement save = document.createAnchorElement();
      save.setId("gd-save-frame");
      save.setAttribute("download", name);
      save.setHref(image);
      save.setInnerText("Save " + name);
      save.getStyle().setPosition(Style.Position.FIXED);
      save.getStyle().setBottom(8, Style.Unit.PX);
      save.getStyle().setLeft(8, Style.Unit.PX);
      save.getStyle().setZIndex(1000);
      save.getStyle().setBackgroundColor("white");
      save.getStyle().setColor("black");
      document.getBody().appendChild(save);
    }
  }

  @JsType(isNative = true, namespace = JsPackage.GLOBAL, name = "DeviceOrientationEvent")
  private static final class OrientationEvent {
    public Double alpha;
    public Double beta;
    public Double gamma;
  }

  @JsFunction
  private interface OrientationListener {
    void sample(final OrientationEvent event);
  }

  @JsMethod(namespace = "window", name = "addEventListener")
  private static native void subscribe(final String name, final OrientationListener listener);

  @JsMethod(namespace = "window", name = "removeEventListener")
  private static native void unsubscribe(final String name, final OrientationListener listener);

  private static final class BrowserOrientation extends GDInstructionState.OrientationSource {
    private GDInstructionState active;
    private boolean subscribed;
    private final OrientationListener listener = event -> {
      if (this.subscribed && event.alpha != null && event.beta != null && event.gamma != null) {
        this.active.orientationSample(event.alpha, event.beta, event.gamma);
      }
    };

    @Override public void update(final GDInstructionState state, final boolean listening) {
      if (listening) {
        this.active = state;
        if (!this.subscribed) {
          GDGameGameHtml.subscribe("deviceorientation", this.listener);
          this.subscribed = true;
        }
      } else if (this.subscribed && this.active == state) {
        GDGameGameHtml.unsubscribe("deviceorientation", this.listener);
        this.subscribed = false;
      }
    }
  }

  @Override
  public void onModuleLoad () {
    GDInstructionState.orientationSource = new BrowserOrientation();
    GDDeviceVibration.installPlatform(new BrowserVibration());
    PlaynSound.stereo = new BrowserStereo();
    final BrowserScreenshot screenshot = new BrowserScreenshot();
    GDScreenshot.install(screenshot);
    // PlayN reads its logical viewport from the host element during platform initialization.
    final Style root = Document.get().getElementById("playn-root").getStyle();
    root.setWidth(GDGameGlobals.WINDOW_WIDTH, Style.Unit.PX);
    root.setHeight(GDGameGlobals.WINDOW_HEIGHT, Style.Unit.PX);
    final HtmlPlatform.Config config = new HtmlPlatform.Config();
    // Default devicePixelRatio (often fractional, e.g. 1.25/1.5) makes ctx.scale()
    // anti-alias 1px strokes onto a fractional pixel boundary, causing thin lines to
    // flicker between crisp and near-invisible; PlayN 1.1 had no such auto-scaling.
    config.scaleFactor = 1f;
    config.frameBufferPixelRatio = 1f;
//    try {
//      config.scaleFactor = Float.parseFloat(Window.Location.getParameter("scale"));
//    } catch (Exception e) {}
//    try {
//      config.frameBufferPixelRatio = Float.parseFloat(Window.Location.getParameter("fbpr"));
//    } catch (Exception e) {}
    final HtmlPlatform platform = new HtmlPlatform(config);
    PlayN.create(platform);

    platform.assets().setPathPrefix(GWT.getModuleBaseForStaticFiles() + "res/");
    
    final BasicArrayList list = new BasicArrayListD();
    
    list.add(new GDGameProcessor(list));

    final AllBinaryPlayNGameRunnable gameRunnable = new AllBinaryPlayNGameRunnable(list);
    new AllBinaryPlayNGame(platform, new GDGameMidletFactory(), gameRunnable,
            GDGameGlobals.WINDOW_WIDTH, GDGameGlobals.WINDOW_HEIGHT, false);
    platform.frame.connect(new Slot<Platform>() {
      @Override public void onEmit(final Platform current) { screenshot.afterPaint(); }
    });
    platform.start();
  }

}
