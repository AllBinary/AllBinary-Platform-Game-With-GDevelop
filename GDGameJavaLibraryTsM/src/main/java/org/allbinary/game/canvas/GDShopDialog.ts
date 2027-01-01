
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDWorldImage } from '../../../../org/allbinary/game/layer/GDWorldImage.js';
//not GWT import const GDWorldImage

import { JSONObject } from '../../../../org/json/me/JSONObject.js';
//not GWT import const JSONObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Item } from './Item.js';
//sameFolderImports - not GWT import - same folder const Item
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$int(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmin(a: any, b: any): any { return a <= b ? a : b; }
function jr$null(): never { throw new TypeError('null'); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// An in-memory inventory and dialog for game tokens, with no payment or network API. 
export class GDShopDialog
            extends Object
         {
        

//inner= member=true isStatic=static
static Item = class Item
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly id: string;

    readonly title: string;

    readonly description: string;

    readonly icon: string;

    readonly category: string;

    readonly base: number;

    currency: string = "Coins";

    lockReason: string = "";

    multiplier: number = 1;

    level: number= 0;

    max: number = 1;

    equip: boolean= false;

    locked: boolean= false;

 constructor (id: string, title: string, description: string, price: number, icon: string, category: string){

            super();
        this.id= id;
    
this.title= title;
    
this.description= description;
    
this.base= Math.max(0, price);
    
this.icon= icon;
    
this.category= category;
    
}


    public price(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$lmin(2.147483647E9, jr$d2l(Math.round(this.base *Math.pow(this.multiplier, this.level)))));
    
}


    maxed(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.max > 0 && this.level >= this.max;
    
}


}
    public static readonly EMPTY: GDShopDialog = new GDShopDialog("", false, false, []);

    public static paintNotice(g: Graphics, x: number, y: number, message: string){

    let font: Font = g.getFont()!;;
    

    let color: number = g.getColor()!;;
    

 try { g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26));
    

    let w: number = g.getFont()!.stringWidth(message) +22 | 0;;
    
GDSettingsDialog.box(g, (x -(w /2 | 0) | 0), (y -20 | 0), w, 40, 0x18354e);
    
GDSettingsDialog.center(g, message, x, y);
    
 }
 finally { g.setFont(font);
    
g.setColor(color);
    
 }
}


    private readonly items: ArrayList<Item> = new ArrayList();

    private readonly groups: ArrayList<string> = new ArrayList();

    private readonly byId: HashMap<string, Item> = new HashMap();

    private readonly equipped_: HashMap<string, string> = new HashMap();

    private readonly balances: HashMap<string, Integer> = new HashMap();

    private readonly icons: HashMap<string, GDWorldImage[]> = new HashMap();

    private readonly bounds: number[];

    private readonly title: string;

    private readonly counter: boolean;

    private readonly autoEquip: boolean;

    private page: number= 0;

    private offset: number= 0;

    private amount_: number= 0;

    private last: number =  -1;

    private closed_: number =  -1;

    private bought_: string = "";

    private failure_: string = "";

public constructor (title: string, counter: boolean, autoEquip: boolean, bounds: number[]){

            super();
        this.title= title;
    
this.counter= counter;
    
this.autoEquip= autoEquip;
    
this.bounds= bounds;
    
}


    public icon(key: string, texture: GDWorldImage[]){
this.icons.put(key, texture);
    
}

money(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.money$overload2(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.money$overload1(args[0]);
   
   throw new TypeError('No matching overload: money'); }
  
    public money$overload1(currency: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$int(this.balances.getOrDefault(currency, 0));
    
}

amount(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number') return this.amount$overload2(args[0]);
   
    if (args.length === 0) return this.amount$overload1();
   
   throw new TypeError('No matching overload: amount'); }
  
    public amount$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.amount_;
    
}


    public count(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.items.length;;
    
}


    public level(id: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.byId!.containsKey(id) ? this.byId!.get(id)!.level : 0);
    
}


    public image(id: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.byId!.containsKey(id) ? this.byId!.get(id)!.icon : "");
    
}


    public equipped(group: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.equipped_.getOrDefault(group, "");;
    
}


    public failure(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.failure_;
    
}


    bought(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bought_;
    
}


    closed(frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.closed_ == frame;
    
}


    known(id: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.byId!.containsKey(id);;
    
}


    item(id: string): Item{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.byId!.get(id);;
    
}


    money$overload2(currency: string, total: number){
this.balances.put(currency, Math.max(0, total));
    
}


    amount$overload2(total: number){
this.amount_= Math.max(0, total);
    
}


    public reset(layer: GDGameLayer){
this.items.clear();
    
this.groups.clear();
    
this.byId!.clear();
    
this.equipped_.clear();
    
this.balances.clear();
    
this.amount_= 0;
    
this.closed_=  -1;
    
this.last=  -1;
    
this.bought_= "";
    
this.failure_= "";
    
layer.setVisible(this.counter);
    
}


    add(id: string, title: string, description: string, price: number, icon: string, category: string){

                        if((id.length === 0) || this.byId!.containsKey(id))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let item = new GDShopDialog.Item(id, title, description, price, icon, category);;
    
this.items.add(item);
    
this.byId!.put(id, item);
    

                        if(!this.groups.contains(category))
                        
                                    {
                                    this.groups.add(category);
    

                                    }
                                
}


    equip(item: Item){

                        if(item.equip && item.level > 0)
                        
                                    {
                                    this.equipped_.put(item.category, item.id);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    save(): string{

    let data: JSONObject = new JSONObject();;
    

                        for (const item of this.items)
        {

                        if(item.level <= 0)
                        
                                    {
                                    

                        continue

                                    }
                                

    let state: JSONObject = new JSONObject();;
    
state.put$overload4("level", item.level);
    
state.put$overload2("equipped", (item.id === this.equipped(item.category)));
    
data.put$overload7(item.id, state);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return data.toString$overload1();;
    
}


                //@Throws(Exception.constructor)
            
    load(saved: string){

                        if((saved.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let data: JSONObject = new JSONObject(saved);;
    

                        for (const item of this.items)
        {

                        if(!data.has(item.id))
                        
                                    {
                                    

                        continue

                                    }
                                

    let fields: JSONObject = data.getJSONObject(item.id)!;;
    
item.level= Math.max(0, fields.getInt("level"));
    

                        if(fields.getBoolean("equipped"))
                        
                                    {
                                    this.equip(item);
    

                                    }
                                
}

}


    open(layer: GDGameLayer, frame: number){
this.page= 0;
    
this.offset= 0;
    
this.bought_= "";
    
this.failure_= "";
    
this.last= frame;
    
this.closed_=  -1;
    
layer.setVisible(true);
    
}


    spendTokens(item: Item){

                        if(item.locked)
                        
                                    {
                                    this.failure_= "Locked";
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(item.maxed())
                        
                                    {
                                    
                        if(item.equip)
                        
                                    {
                                    this.equip(item);
    

                                    }
                                
                        else {
                            this.failure_= "MaxLevel";
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let funds: number = this.money$overload1(item.currency)!;;
    

    let price: number = item.price()!;;
    

                        if(funds < price)
                        
                                    {
                                    this.failure_= "NotEnoughMoney";
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.money$overload2(item.currency, (funds -price | 0));
    
item.level= item.level +1 | 0;
    

                        if(this.autoEquip)
                        
                                    {
                                    this.equip(item);
    

                                    }
                                
this.bought_= item.id;
    
}


    current(item: Item): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.groups.isEmpty() || (this.groups.get(this.page) === item.category);
    
}


    columns(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(1, this.bounds[2]!);;
    
}


    rowHeight(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.columns() > 1 ? Math.min(this.bounds[8]!, ((this.bounds[20] -this.bounds[3] | 0) /2 | 0)) : this.bounds[8]);
    
}


    capacity(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$imul(this.columns(), Math.max(1, jr$div((this.bounds[20] +this.bounds[3]) | 0, (this.rowHeight() +this.bounds[3]) | 0)));
    
}


    left(index: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bounds[5] +jr$imul(jr$rem(index, this.columns()), (this.bounds[7] +this.bounds[4])) | 0;
    
}


    top(index: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bounds[6] +jr$imul(jr$div(index, this.columns()), (this.rowHeight() +this.bounds[3])) | 0;
    
}


    visibleCount(): number{

    let size: number = 0;;
    

                        for (const item of this.items)
        {

                        if(this.current(item))
                        
                                    {
                                    size= size +1 | 0;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return size;
    
}


    input(state: GDInstructionState, layer: GDGameLayer){

                        if(this.counter || this.last == state.frameIndex())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.last= state.frameIndex();
    
this.bought_= "";
    
this.failure_= "";
    

                        if(!layer.isVisible())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let x: number = state.dialogCoordinate(layer, true)!;;
    

    let y: number = state.dialogCoordinate(layer, false)!;;
    

                        if(state.justPressed("Escape") || (x >= this.bounds[13] && x < (this.bounds[13] +this.bounds[15] | 0) && y >= this.bounds[14] && y < (this.bounds[14] +this.bounds[16] | 0)))
                        
                                    {
                                    this.closed_= this.last;
    
layer.setVisible(false);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.groups.length > 1 && x >= this.bounds[9] && y >= this.bounds[10] && y < (this.bounds[10] +this.bounds[12] | 0))
                        
                                    {
                                    
    let tab: number = jr$div((x -this.bounds[9]) | 0, (this.bounds[11] +this.bounds[4]) | 0);;
    

                        if(tab < this.groups.length)
                        
                                    {
                                    this.page= tab;
    
this.offset= 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let size: number = this.visibleCount()!;;
    

                        if(size > this.capacity())
                        
                                    {
                                    
    let edge: boolean = x >= (this.bounds[0] -66 | 0) && x < this.bounds[0] && y >= this.bounds[6];;
    

                        if(state.justPressed("Up") || (edge && y < (this.bounds[1] /2 | 0)))
                        
                                    {
                                    this.offset= Math.max(0, (this.offset -this.columns() | 0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(state.justPressed("Down") || edge)
                        
                                    {
                                    
                        if((this.offset +this.capacity() | 0) < size)
                        
                                    {
                                    this.offset= this.offset +this.columns() | 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                                    }
                                

                        if(x < 0 || y < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let available: number = 0;;
    

                        for (const item of this.items)
        {

                        if(!this.current(item))
                        
                                    {
                                    

                        continue

                                    }
                                

    let index: number = ((available= available +1 | 0) - 1 | 0) -this.offset | 0;;
    

                        if(index < 0)
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(index >= this.capacity())
                        
                                    {
                                    break;

                    

                                    }
                                

    let left: number = this.left(index)!;;
    

    let top: number = this.top(index)!;;
    

                        if(x >= left && x < (left +this.bounds[7] | 0) && y >= top && y < (top +this.rowHeight() | 0))
                        
                                    {
                                    this.spendTokens(item);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
}

}


    glyph(g: Graphics, key: string, x: number, y: number, size: number){

                        if(this.icons.containsKey(key))
                        
                                    {
                                    this.icons.get(key)[0]!.draw$overload1(g, x, y, 0, size, size);
    

                                    }
                                
}


    paintRow(g: Graphics, item: Item, left: number, top: number){

    let w: number = this.bounds[7]!;;
    

    let h: number = this.rowHeight()!;;
    
GDSettingsDialog.box(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e));
    

    let state: string = (item.locked ? item.lockReason : (item.maxed() ? (((item.id === this.equipped(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : item.price() +" " +item.currency));;
    

                        if(this.columns() == 1)
                        
                                    {
                                    this.glyph(g, item.icon, (left +14 | 0), (top +((h -54 | 0) /2 | 0) | 0), 54);
    
GDSettingsDialog.text(g, item.title +((item.max > 1 ? "   " +item.level +"/" +item.max : "")), (left +86 | 0), (top +(h /3 | 0) | 0), 0xffffff);
    
GDSettingsDialog.text(g, item.description, (left +86 | 0), (top +((2 *h | 0) /3 | 0) | 0), 0x99c4ef);
    
GDSettingsDialog.box(g, (left +w -177 | 0), (top +16 | 0), 158, (h -32 | 0), (item.locked ? 0x7e4863 : 0x1b7260));
    
GDSettingsDialog.center(g, state, (left +w -98 | 0), (top +(h /2 | 0) | 0));
    

                                    }
                                
                        else {
                            
    let center: number = left +(w /2 | 0) | 0;;
    
this.glyph(g, item.icon, (center -40 | 0), (top +22 | 0), 80);
    
GDSettingsDialog.center(g, item.title, center, (top +122 | 0));
    
GDSettingsDialog.box(g, (left +8 | 0), (top +h -63 | 0), (w -16 | 0), 50, 0x1b7260);
    
GDSettingsDialog.center(g, state, center, (top +h -38 | 0));
    

                        }
                            
}


    public paint(g: Graphics, x: number, y: number){

    let original: Font = g.getFont()!;;
    

    let color: number = g.getColor()!;;
    

    let width: number = this.bounds[0]!;;
    

    let height: number = this.bounds[1]!;;
    

 try { g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
    

                        if(this.counter)
                        
                                    {
                                    GDSettingsDialog.box(g, (x +5 | 0), (y +5 | 0), (width -10 | 0), (height -10 | 0), 0x162944);
    
this.glyph(g, this.title, (x +13 | 0), (y +7 | 0), 32);
    
GDSettingsDialog.text(g, this.amount_.toString(), (x +51 | 0), (y +(height /2 | 0) | 0), 0xffffff);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
GDSettingsDialog.box(g, (x +15 | 0), (y +15 | 0), (width -30 | 0), (height -30 | 0), 0x18263a);
    
g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
    
GDSettingsDialog.text(g, this.title, (x +this.bounds[5] | 0), (y +64 | 0), 0xffffff);
    
g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
    
GDSettingsDialog.text(g, "Coins " +this.money$overload1("Coins") +"     Gems " +this.money$overload1("Gems"), (x +(width /2 | 0) | 0), (y +64 | 0), 0xfadb77);
    
GDSettingsDialog.box(g, (x +this.bounds[13] | 0), (y +this.bounds[14] | 0), this.bounds[15]!, this.bounds[16]!, 0x9b4564);
    
GDSettingsDialog.center(g, "X", (x +this.bounds[13] +(this.bounds[15] /2 | 0) | 0), (y +this.bounds[14] +(this.bounds[16] /2 | 0) | 0));
    

                        if(this.groups.length > 1)
                        
                                    {
                                    



                        for (
    let i: number = 0;i < this.groups.length; i++)
        {

    let tab: number = x +this.bounds[9] +jr$imul(i, (this.bounds[11] +this.bounds[4])) | 0;;
    
GDSettingsDialog.box(g, tab, (y +this.bounds[10] | 0), this.bounds[11]!, this.bounds[12]!, (this.page == i ? 0x3574aa : 0x324763));
    
GDSettingsDialog.center(g, this.groups.get(i), (tab +(this.bounds[11] /2 | 0) | 0), (y +this.bounds[10] +(this.bounds[12] /2 | 0) | 0));
    
}


                                    }
                                

    let available: number = 0;;
    

                        for (const item of this.items)
        {

                        if(!this.current(item))
                        
                                    {
                                    

                        continue

                                    }
                                

    let index: number = ((available= available +1 | 0) - 1 | 0) -this.offset | 0;;
    

                        if(index < 0)
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(index >= this.capacity())
                        
                                    {
                                    break;

                    

                                    }
                                
this.paintRow(g, item, (x +this.left(index) | 0), (y +this.top(index) | 0));
    
}


    let count: number = this.visibleCount()!;;
    

                        if(count > this.capacity())
                        
                                    {
                                    
    let edge: number = x +width -61 | 0;;
    
GDSettingsDialog.box(g, edge, (y +this.bounds[6] | 0), 39, 50, 0x316eaf);
    
GDSettingsDialog.center(g, "^", (edge +20 | 0), (y +this.bounds[6] +25 | 0));
    
GDSettingsDialog.box(g, edge, (y +height -89 | 0), 39, 50, 0x316eaf);
    
GDSettingsDialog.center(g, "v", (edge +20 | 0), (y +height -64 | 0));
    
GDSettingsDialog.text(g, (this.offset +1 | 0) +" - " +Math.min(count, (this.offset +this.capacity() | 0)) +" / " +count, (x +this.bounds[5] | 0), (y +139 | 0), 0xb5deff);
    

                                    }
                                
 }
 finally { g.setFont(original);
    
g.setColor(color);
    
 }
}


}

