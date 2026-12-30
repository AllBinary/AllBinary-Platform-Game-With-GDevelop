export function boot():void {
  FontUtil.getInstance()!.context2d=new Context2d();
  new GDGameGameHtml().jinit_GDGameGameHtml_0().onModuleLoad();
  PlayNToAllBinaryKeyInputUtil.getInstance()!.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY![Key.ENTER.ordinal()]=PCKeyFactory.getInstance()!.ENTER!.getId();
}
export function frame(ms:i32):void {
  let p=PlayN.getInstance();
  if(!changetype<HtmlPlatform>(p).running)return;
  p.elapsed=ms;
  p.frame.emit(p);
}
export function pointer(kind:i32,x:i32,y:i32):void {
  if(!PlayN2InputConnector.getInstance().pointer!.enabled)return;
  let e=new PointerEvent2D(x,y),listener=PlayN2InputConnector.getInstance().listener!;
  if(kind==0) listener.onPointerStart(e);
  else if(kind==1) listener.onPointerDrag(e);
  else listener.onPointerEnd(e);
}
export function keyboard(code:i32,down:bool):void {
  let k:Key|null=null;
  switch (code) {
    case 37: k=Key.LEFT; break;
    case 38: k=Key.UP; break;
    case 39: k=Key.RIGHT; break;
    case 40: k=Key.DOWN; break;
    case 13: k=Key.ENTER; break;
    case 32: k=Key.SPACE; break;
    default:
      if(code>=65 && code<=90) k=Key.values()[Key.A.ordinal()+code-65];
      if(code>=48 && code<=57) k=Key.values()[Key.K0.ordinal()+code-48];
  }
  if(!k)return;
  let e=new KeyEvent(k),listener=PlayN2InputConnector.getInstance().listener!;
  if(down)listener.onKeyDown(e);
  else listener.onKeyUp(e);
}
