/* Loads the game when it is ready, and again when the preview server made a new one. Works with any web server that
   has version.json: the preview server answers when it changes, another one answers at once. */
(() => {
  const RETRY = 300;
  const text = document.getElementById('preview-state');
  const root = document.getElementById('playn-root');
  let scale = 1;
  const copies = new WeakSet();
  /* The canvas has the size of the game window, the browser shows it as large as it fits */
  const fit = () => {
    scale = Math.min(1, window.innerWidth / root.offsetWidth, window.innerHeight / root.offsetHeight);
    root.style.transform = scale === 1 ? '' : 'scale(' + scale + ')';
  };
  const resize = (status) => {
    root.style.width = status.width + 'px';
    root.style.height = status.height + 'px';
    fit();
  };
  /* The game reads positions in canvas pixels */
  const position = (value) => value / scale;
  const mouse = (event) => {
    if (scale === 1 || copies.has(event)) return;
    event.stopImmediatePropagation();
    const type = event.constructor;
    const copy = new type(event.type, {bubbles: event.bubbles, cancelable: event.cancelable, view: window, detail: event.detail,
      screenX: event.screenX, screenY: event.screenY, clientX: position(event.clientX), clientY: position(event.clientY),
      ctrlKey: event.ctrlKey, shiftKey: event.shiftKey, altKey: event.altKey, metaKey: event.metaKey, button: event.button, buttons: event.buttons,
      deltaX: event.deltaX, deltaY: event.deltaY, deltaMode: event.deltaMode});
    copies.add(copy);
    if (!event.target.dispatchEvent(copy)) event.preventDefault();
  };
  const touches = (list) => Array.from(list).map((touch) => new Touch({identifier: touch.identifier, target: touch.target,
    clientX: position(touch.clientX), clientY: position(touch.clientY), pageX: position(touch.pageX), pageY: position(touch.pageY),
    screenX: touch.screenX, screenY: touch.screenY}));
  const touch = (event) => {
    if (scale === 1 || copies.has(event)) return;
    event.stopImmediatePropagation();
    const copy = new TouchEvent(event.type, {bubbles: event.bubbles, cancelable: event.cancelable, view: window, touches: touches(event.touches),
      targetTouches: touches(event.targetTouches), changedTouches: touches(event.changedTouches)});
    copies.add(copy);
    if (!event.target.dispatchEvent(copy)) event.preventDefault();
  };
  for (const name of ['mousedown', 'mouseup', 'mousemove', 'mouseover', 'mouseout', 'click', 'dblclick', 'contextmenu', 'wheel']) {
    window.addEventListener(name, mouse, {capture: true, passive: false});
  }
  for (const name of ['touchstart', 'touchmove', 'touchend', 'touchcancel']) window.addEventListener(name, touch, {capture: true, passive: false});
  window.addEventListener('resize', fit);
  const wait = (time) => new Promise((resolve) => setTimeout(resolve, time));
  const add = (path) => {
    const script = document.createElement('script');
    script.src = path;
    script.async = false;
    document.body.appendChild(script);
  };
  const show = (status) => {
    text.className = status.state === 'failed' ? '' : 'busy';
    text.textContent = status.state === 'failed' ? status.message : status.state === 'ready' ? '' : status.state + ' ...';
  };
  const next = async (key) => {
    while (true) {
      try {
        const status = await (await fetch('version.json?after=' + encodeURIComponent(key), {cache: 'no-store'})).json();
        if (status.key !== key) return status;
      } catch (e) { /* The server restarts */ }
      await wait(RETRY);
    }
  };
  const run = async () => {
    let status = await next('');
    let started = 0;
    add('runtime.js');
    while (true) {
      show(status);
      if (status.state === 'ready' && !started) {
        started = status.version;
        resize(status);
        for (const path of ['game.js?version=' + started, 'boot.js', 'gd/gd.nocache.js']) add(path);
      } else if (status.state === 'ready' && status.version !== started) {
        location.reload();
        return;
      }
      status = await next(status.key);
    }
  };
  run();
})();
