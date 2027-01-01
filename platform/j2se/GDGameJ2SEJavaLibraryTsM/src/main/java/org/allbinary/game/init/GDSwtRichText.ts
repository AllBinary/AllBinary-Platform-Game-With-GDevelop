
        /* Generated Code Do Not Modify */

        


            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
        
import { BasicStroke } from '../../../../java/awt/BasicStroke.js';
//not GWT import const BasicStroke

import { Color } from '../../../../java/awt/Color.js';
//not GWT import const Color

import { Font } from '../../../../java/awt/Font.js';
//not GWT import const Font

import { Graphics2D } from '../../../../java/awt/Graphics2D.js';
//not GWT import const Graphics2D

import { RenderingHints } from '../../../../java/awt/RenderingHints.js';
//not GWT import const RenderingHints

import { Shape } from '../../../../java/awt/Shape.js';
//not GWT import const Shape

import { FontRenderContext } from '../../../../java/awt/font/FontRenderContext.js';
//not GWT import const FontRenderContext

import { LineBreakMeasurer } from '../../../../java/awt/font/LineBreakMeasurer.js';
//not GWT import const LineBreakMeasurer

import { TextAttribute } from '../../../../java/awt/font/TextAttribute.js';
//not GWT import const TextAttribute

import { TextLayout } from '../../../../java/awt/font/TextLayout.js';
//not GWT import const TextLayout

import { AffineTransform } from '../../../../java/awt/geom/AffineTransform.js';
//not GWT import const AffineTransform

import { BufferedImage } from '../../../../java/awt/image/BufferedImage.js';
//not GWT import const BufferedImage

import { DataBufferInt } from '../../../../java/awt/image/DataBufferInt.js';
//not GWT import const DataBufferInt

import { AttributedString } from '../../../../java/text/AttributedString.js';
//not GWT import const AttributedString

import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Locale } from '../../../../java/util/Locale.js';
//not GWT import const Locale

import { Objects } from '../../../../java/util/Objects.js';
//not GWT import const Objects

import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDRichText } from '../../../../org/allbinary/game/layer/GDRichText.js';
//not GWT import const GDRichText

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { Renderer } from './Renderer.js';
//sameFolderImports - not GWT import - same folder const Renderer
//import { Span } from './Span.js';
//sameFolderImports - not GWT import - same folder const Span
//import { Line } from './Line.js';
//sameFolderImports - not GWT import - same folder const Line
//import { Frame } from './Frame.js';
//sameFolderImports - not GWT import - same folder const Frame

function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$fround = globalThis.Math.fround;
function jr$nfe(a: any): never { const e: any = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null(): never { throw new TypeError('null'); }
function jr$pd(a: any): number { if (a === null || a === undefined) jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m) return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// Lay out styled labels into transparent pixels for the existing game graphics surface. 
export class GDSwtRichText extends GDRichText.Renderer {
        

//inner= member=true isStatic=static
static Span = class Span
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*/
    static color(value: string): number{



        switch (value.toLowerCase(Locale.ROOT)) {
            case "red": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0xff0000;
    
}
case "blue": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0x0000ff;
    
}
case "green": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0x008000;
    
}
case "yellow": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0xffff00;
    
}
case "white": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0xffffff;
    
}
case "black": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDRichText.rgb(value);;
    
}

        }       
        
    
}

/**/


    begin: number= 0;

    end: number= 0;

    style: number= 0;

    size: number= 0;

    color: number= 0;

    outline: number= 0;

    shadow: number= 0;

    spacing: number= 0.0;

    family: string;

    public constructor(...args: any[]) {
        
        const index: number = args.length === 1 && !/number|string|boolean|bigint|undefined/.test(typeof args[0]) ? 0 : args.length === 1 && !/number|string|boolean|bigint|undefined/.test(typeof args[0]) ? 1 : args.length === 1 && (args[0] == null || !/number|string|boolean|bigint|undefined/.test(typeof args[0])) ? 0 : args.length === 1 && (args[0] == null || !/number|string|boolean|bigint|undefined/.test(typeof args[0])) ? 1 : args.length === 1 ? 0 : -1;
    super();if(index === 0) {
            
            this.constructor$Span$0(args[0]);
            
        }
        else if(index === 1) {
            
            this.constructor$Span$1(args[0]);
            
        }
        
    }
    
    private constructor$Span$0(base: GDRichText): void {
        this.size= base.size;
    
this.color= base.color;
    
this.outline= (base.outlineWidth > 0 ? base.outline :  -1);
    
this.shadow= (base.shadow ? base.shadowColor :  -1);
    
this.family= base.family;
    

    }
    
    private constructor$Span$1(source: Span): void {
        this.style= source.style;
    
this.size= source.size;
    
this.family= source.family;
    
this.color= source.color;
    
this.spacing= source.spacing;
    
this.outline= source.outline;
    
this.shadow= source.shadow;
    

    }
    
    apply(tag: string): boolean{

    let equal: number = tag.indexOf('=')!;;
    

    let token: string = (equal < 0 ? tag : tag.substring(0, equal));;
    

    let value: string = tag.substring((equal +1 | 0))!;;
    

 try { 


        switch (token) {
            case "b": {this.style= this.style | Font.BOLD;
    
break;

                    
}
case "i": {this.style= this.style | Font.ITALIC;
    
break;

                    
}
case "color": {this.color= Span.color(value);
    
break;

                    
}
case "outline": {this.outline= Span.color(value);
    
break;

                    
}
case "shadow": {this.shadow= Span.color(value);
    
break;

                    
}
case "font": {this.family= (jr$seqi("times", value) ? "Serif" : value);
    
break;

                    
}
case "size": {this.size= Math.min(512, Math.max(1, Integer.parseInt(value)));
    
break;

                    
}
case "spacing": {this.spacing= jr$fround(jr$fround(jr$pd(value)) /jr$fround(Math.max(1, this.size)));
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
 }
 catch (caught: any) {
 if (caught instanceof IllegalArgumentException || caught?.name === 'java.lang.NumberFormatException') {
  const invalid = caught;
  



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

 }
  else { throw caught; } }
 
}


    attribute(text: AttributedString){

    let font: Font = new Font(this.family, this.style, this.size);;
    
text.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin, this.end);
    
text.addAttribute(TextAttribute.SIZE, jr$fround(this.size), this.begin, this.end);
    
text.addAttribute(TextAttribute.FOREGROUND, new Color(this.color), this.begin, this.end);
    

                        if(font.isBold())
                        
                                    {
                                    text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end);
    

                                    }
                                

                        if(font.isItalic())
                        
                                    {
                                    text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end);
    

                                    }
                                

                        if(this.spacing != 0)
                        
                                    {
                                    text.addAttribute(TextAttribute.TRACKING, this.spacing, this.begin, this.end);
    

                                    }
                                
}


}
//inner= member=true isStatic=static
static Line = class Line
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly layout: TextLayout;

    readonly start: number;

    readonly baseline: number;

 constructor (layout: TextLayout, start: number, baseline: number){

            super();
        this.layout= layout;
    
this.start= start;
    
this.baseline= baseline;
    
}


}
//inner= member=true isStatic=static
static Frame = class Frame
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly source: string;

    private readonly signature: number;

    private readonly width: number;

    private readonly height: number;

    private readonly pixels: number[];

 constructor (style: GDRichText, source: string, signature: number){

            super();
        this.source= source;
    
this.signature= signature;
    

    let spans: ArrayList<Span> = new ArrayList();;
    

    let plain: string = GDSwtRichText.parse(source, style, spans)!;;
    
style.drawnStyles= spans.length;
    

    let text: AttributedString = new AttributedString(((plain.length === 0) ? " " : plain));;
    

                        for (const span of spans)
        {
span.attribute(text);
    
}


                        if((plain.length === 0))
                        
                                    {
                                    text.addAttribute(TextAttribute.FONT, new Font(style.family, Font.PLAIN, style.size));
    

                                    }
                                

    let lines: ArrayList<Line> = new ArrayList();;
    

    let measure: LineBreakMeasurer = new LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT);;
    

    let top: number = 2;;
    

    let widest: number = 1;;
    

    let widthLimit: number = (style.wrap > 0 ? Math.min(style.wrap, 4096) : 4096);;
    

        while(measure.getPosition() < plain.length && top < 4096)
        {

    let first: number = measure.getPosition()!;;
    

                        if(plain[first] == '\n')
                        
                                    {
                                    measure.setPosition((first +1 | 0));
    
top= top +style.size | 0;
    


                        continue

                                    }
                                

    let next: number = plain.indexOf('\n', first)!;;
    

    let layout: TextLayout = measure.nextLayout(jr$fround(widthLimit), (next < 0 ? plain.length : next), false)!;;
    
top= top +jr$d2i(Math.ceil(layout.getAscent())) | 0;
    
lines.add(new GDSwtRichText.Line(layout, first, top));
    
widest= Math.max(widest, jr$d2i(Math.ceil(layout.getAdvance())));
    
top= top +jr$d2i(Math.ceil(jr$fround(layout.getDescent() +layout.getLeading()))) | 0;
    

                        if(next == measure.getPosition())
                        
                                    {
                                    measure.setPosition((next +1 | 0));
    

                                    }
                                
}

style.drawnLines= lines.length;
    
this.width= Math.min(4104, (((style.wrap > 0 ? widthLimit : widest)) +8 | 0));
    
this.height= Math.min(4104, (top +6 | 0));
    

    let image: BufferedImage = new BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB);;
    

    let g: Graphics2D = image.createGraphics()!;;
    

 try { g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
    
g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
    

                        for (const line of lines)
        {

    let layout: TextLayout = line.layout;;
    

    let spare: number = jr$fround(jr$fround(this.width -8 | 0) -layout.getAdvance());;
    

    let x: number = jr$fround(2 +((("center" === style.align) ? spare /2 : (("right" === style.align) ? spare : 0))));;
    

    let position: AffineTransform = AffineTransform.getTranslateInstance(x, line.baseline)!;;
    

                        for (const span of spans)
        {

                        if(span.shadow < 0 && span.outline < 0)
                        
                                    {
                                    

                        continue

                                    }
                                

    let start: number = Math.max(0, (span.begin -line.start | 0))!;;
    

    let end: number = Math.min(layout.getCharacterCount(), (span.end -line.start | 0))!;;
    

                        if(start >= end)
                        
                                    {
                                    

                        continue

                                    }
                                

    let glyphs: Shape = layout.getOutline(position)!;;
    

    let selection: Shape = position.createTransformedShape(layout.getLogicalHighlightShape(start, end))!;;
    
g.setClip(selection);
    

                        if(span.shadow >= 0)
                        
                                    {
                                    
    let distance: number = (style.markup ? 2 : style.distance);;
    

    let angle: number = (style.markup ? Math.PI /4 : Math.toRadians(style.direction));;
    

    let shadow: AffineTransform = AffineTransform.getTranslateInstance(distance *Math.cos(angle), distance *Math.sin(angle))!;;
    
g.setColor(new Color(span.shadow));
    
g.fill(shadow.createTransformedShape(glyphs));
    

                                    }
                                

                        if(span.outline >= 0)
                        
                                    {
                                    g.setColor(new Color(span.outline));
    
g.setStroke(new BasicStroke(jr$fround(Math.max(1, style.outlineWidth)) *2));
    
g.draw(glyphs);
    

                                    }
                                
g.setClip(
                            null);
    
}

layout.draw(g, x, jr$fround(line.baseline));
    
}

 }
 finally { g.dispose();
    
 }
this.pixels= (image.getRaster()!.getDataBuffer() as DataBufferInt).getData();
    
}


}
    private static readonly CONTEXT: FontRenderContext = new FontRenderContext(new AffineTransform(), true, true);

    static parse(source: string, base: GDRichText, spans: ArrayList<Span>): string{

    let stack: ArrayList<Span> = new ArrayList();;
    

    let plain: StringBuilder = new StringBuilder();;
    

    let current = new GDSwtRichText.Span(base);;
    




                        for (
    let i: number = 0;i < source.length; i++)
        {

    let ch: string = source[i]!;;
    

                        if(base.markup && ch == '[')
                        
                                    {
                                    
    let end: number = source.indexOf(']', (i +1 | 0))!;;
    

                        if(end > i)
                        
                                    {
                                    
    let tag: string = source.substring((i +1 | 0), end)!;;
    

    let close: boolean = tag.startsWith("/") &&  !stack.isEmpty();;
    

    let next = (close ? new GDSwtRichText.Span(stack.get((stack.length -1 | 0))) : new GDSwtRichText.Span(current));;
    

                        if(close || next.apply(tag))
                        
                                    {
                                    current.end= plain.length;
    

                        if(current.end > current.begin)
                        
                                    {
                                    spans.add(current);
    

                                    }
                                

                        if(close)
                        
                                    {
                                    stack.removeByIndex((stack.length -1 | 0));
    

                                    }
                                
                        else {
                            stack.add(current);
    

                        }
                            
current= next;
    
current.begin= plain.length;
    
i= end;
    


                        continue

                                    }
                                

                                    }
                                

                                    }
                                

                        if(ch != '\r')
                        
                                    {
                                    plain.append(ch);
    

                                    }
                                
}

current.end= plain.length;
    

                        if(current.end > current.begin)
                        
                                    {
                                    spans.add(current);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return plain.toString();;
    
}


    private readonly cache: WeakHashMap<GDRichText, Frame> = new WeakHashMap();

    public paint(style: GDRichText, graphics: Graphics, layer: GDGameLayer, x: number, y: number): boolean{

    let content: string = layer.Text()!;;
    

    let signature: number = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)!;;
    

    let frame = this.cache.get(style)!;;
    

                        if(frame == 
                                    null
                                 || frame.signature != signature ||  !(frame.source === content))
                        
                                    {
                                    frame= new GDSwtRichText.Frame(style, content, signature);
    
this.cache.put(style, frame);
    
layer.setTextGeometry(frame.width, frame.height);
    

                                    }
                                

    let alpha: number = Math.min(255, Math.max(0, jr$d2i(layer.gdObject!.opacity)))!;;
    

                        if(alpha > 0)
                        
                                    {
                                    
    let pixels: number[];;
    

                        if(alpha == 255)
                        
                                    {
                                    pixels= frame.pixels;
    

                                    }
                                
                        else {
                            pixels= new Array(frame.pixels.length).fill(0);
    




                        for (
    let i: number = 0;i < pixels.length; i++)
        {

    let rgba: number = frame.pixels[i]!;;
    
pixels[i]= (((((rgba>>>24) *alpha | 0) /255 | 0))<<24) | (rgba&0xffffff);
    
}


                        }
                            
graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


}

