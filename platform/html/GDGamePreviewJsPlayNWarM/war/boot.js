/* Starts the modules GWT needs after GWT defined its own classes. The game comes last. */
(() => {
  const modules = [
    'org/allbinary/game/displayable/canvas/NullWaitGameRunnable.js',
    'org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.js',
    'org/allbinary/graphics/opengles/CurrentDisplayableFactory.js',
    'org/allbinary/image/ImageCacheFactory.js',
    'org/allbinary/midlet/AllBinaryMidlet.js',
    'org/allbinary/playn/AllBinaryPlayNGameNI.js',
    'org/allbinary/playn/AllBinaryPlayNGameRunnable.js',
    'org/allbinary/playn/processors/GameHtmlHasLoadedResourcesProcessorNI.js',
    'org/allbinary/playn/processors/GameHtmlLoadResourcesProcessorNI.js',
    'org/allbinary/playn/processors/HtmlHasLoadedOnDemandResourcesProcessorNI.js',
    'org/allbinary/playn/processors/HtmlLoadOnDemandResourcesProcessorNI.js',
    'org/microemu/device/DeviceFactory.js',
    'org/microemu/device/playn/PlaynCanvasDisplayGraphics.js',
    'org/microemu/device/playn/PlaynDevice.js',
    'org/microemu/MIDletBridge.js',
    'playn/core/GDGameHtmlLoadResourcesProcessorFactoryNI.js',
    'playn/core/GDGame.js',
  ];
  const start = () => {
    if (!(globalThis.org && globalThis.org.allbinary)) {
      setTimeout(start, 5);
      return;
    }
    for (const id of modules) abModules.start(id);
  };
  start();
})();
