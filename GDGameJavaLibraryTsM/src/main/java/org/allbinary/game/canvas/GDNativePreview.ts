
        /* Generated Code Do Not Modify */

        


            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
        
            import { Thread } from '../../../../java/lang/Thread.js';
        
            import { Runnable } from '../../../../java/lang/Runnable.js';
        
import { File } from '../../../../java/io/File.js';
//not GWT import const File

import { FileOutputStream } from '../../../../java/io/FileOutputStream.js';
//not GWT import const FileOutputStream

import { IOException } from '../../../../java/io/IOException.js';
//not GWT import const IOException

import { InputStream } from '../../../../java/io/InputStream.js';
//not GWT import const InputStream

import { HttpURLConnection } from '../../../../java/net/HttpURLConnection.js';
//not GWT import const HttpURLConnection

//not plain js import { URL } 
const URL = (globalThis.java?.net?.URL ?? class {}) as typeof globalThis.java.net.URL;
type URL<T = any, U = any> = typeof URL extends abstract new (...args: any[]) => infer Instance ? Instance : typeof URL;

import { URLEncoder } from '../../../../java/net/URLEncoder.js';
//not GWT import const URLEncoder

//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
type LogUtil<T = any, U = any> = typeof LogUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof LogUtil;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDPreview } from './GDPreview.js';
//sameFolderImports - not GWT import - same folder const GDPreview
import { Process } from './Process.js';
//sameFolderImports - not GWT import - same folder const Process
import { ProcessBuilder } from './ProcessBuilder.js';
//sameFolderImports - not GWT import - same folder const ProcessBuilder
//import { Output } from './Output.js';
//sameFolderImports - not GWT import - same folder const Output

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$int(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$null(): never { throw new TypeError('null'); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }

export class GDNativePreview extends GDPreview implements Runnable {
        
// A process waits when nobody reads what it prints. 
//inner= member=true isStatic=static
static Output = class Output
            extends Object
         implements Runnable {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly input: InputStream;

private constructor (input: InputStream){

            super();
        this.input= input;
    
}


    public run(){

    let bytes: number[] = new Array(4096).fill(0);;
    

 try { 
        while(this.input.read(bytes) >= 0)
        {
}

 }
 catch (caught: any) {
 if (caught instanceof IOException) {
  const closed = caught;
  

 }
  else { throw caught; } }
 
}


}
    private static readonly LOAD: string = "load?project=";

    private static readonly EDITED: string = "&game=";

    private static readonly STOP: string = "stop";

    private static readonly PROTOCOL: string = "\"protocol\":3";

    private static readonly ENCODING: string = "UTF-8";

    private static readonly STATUS: string = "status";

    private static readonly SHOW: string = "show";

    private static readonly OPEN: string = "open";

    private static readonly HELD_MILLIS: number = 500;

    private static readonly TRIES: number = 100;

    private static readonly TRY_MILLIS: number = 200;

    private static readonly CONNECT_MILLIS: number = 1000;

    private static readonly READ_MILLIS: number = 5000;

    public static installConfigured(){

    let home: string = System.getProperty("allbinary.gd.preview", "")!;;
    

                        if(home.length == 0 ||  !GDNativePreview.library(new File(home))!.isFile())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
GDPreview.install(new GDNativePreview(new File(home), jr$int(Integer.getInteger("allbinary.gd.preview.port", 8097))));
    
GDPreview.getInstance()!.load("");
    
}


    static library(home: File): File{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new File(new File(home, "lib"), "preview.jar");
    
}


    private readonly logUtil: LogUtil = LogUtil.getInstance()!;

    private readonly lockObject: any = {};

    private readonly home: File;

    private readonly address: string;

    private project: string;

    private edited: string;

    private shownEdited: string;

    private isShown: boolean= false;

    private lastShow: number= 0;

    private isRunning: boolean= false;

    private process: Process;

    private lastProject: string = "";

public constructor (home: File, port: number){

            super();
        this.home= home.getAbsoluteFile();
    
this.address= "http://127.0.0.1:" +port +"/";
    
}


    public load(path: string){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        
this.project= path;
    
this.edited= 
                                        null
                                    ;
    
this.shownEdited= 
                                        null
                                    ;
    
this.start();
    


}


 
    public show$overload1(){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        

                        if(this.isHeld())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.isShown= true;
    
this.start();
    


}


 
    public show$overload2(path: string, text: string){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        

                        if(this.isHeld())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let isSame: boolean = (text == 
                                    null
                                 ? this.shownEdited == 
                                    null
                                 : (text === this.shownEdited));;
    

                        if(!isSame)
                        
                                    {
                                    this.project= path;
    
this.edited= text;
    
this.shownEdited= text;
    

                                    }
                                
this.isShown= true;
    
this.start();
    


}


    isHeld(): boolean{

    let time: number = Date.now()!;;
    

    let isHeld: boolean = jr$lsub(time, this.lastShow) < GDNativePreview.HELD_MILLIS;;
    
this.lastShow= time;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return isHeld;
    
}


    start(){

                        if(!this.isRunning)
                        
                                    {
                                    this.isRunning= true;
    

    let thread: Thread = new Thread(this, "GDPreview");;
    
thread.setDaemon(true);
    
thread.start();
    

                                    }
                                
}


    public run(){

        while(true)
        {

    let nextProject: string;;
    

    let nextEdited: string;;
    

    let isNextShown: boolean= false;;
    

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        
nextProject= this.project;
    
nextEdited= this.edited;
    
isNextShown= this.isShown;
    
this.project= 
                                        null
                                    ;
    
this.edited= 
                                        null
                                    ;
    
this.isShown= false;
    

                        if(nextProject == 
                                    null
                                 &&  !isNextShown)
                        
                                    {
                                    this.isRunning= false;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                



 try { 
    let isNew: boolean = this.connect()!;;
    

    let path: string = (nextProject == 
                                    null
                                 && isNew ? this.lastProject : nextProject);;
    

                        if(path != 
                                    null
                                 && path.length > 0)
                        
                                    {
                                    this.lastProject= path;
    

    let file: File = new File(path);;
    

    let command: string = GDNativePreview.LOAD +URLEncoder.encode(file.getAbsoluteFile()!.getParent(), GDNativePreview.ENCODING);;
    

                        if(nextEdited != 
                                    null
                                )
                        
                                    {
                                    command= command +GDNativePreview.EDITED +URLEncoder.encode(this.write(nextEdited)!.getPath(), GDNativePreview.ENCODING);
    

                                    }
                                
this.request(command);
    

                                    }
                                

                        if(isNextShown &&  !(this.request(GDNativePreview.SHOW) === GDNativePreview.OPEN))
                        
                                    {
                                    this.open();
    

                                    }
                                
 }
 catch (caught: any) {
 {
  const e = caught;
  
this.logUtil!.put("The preview server did not answer", this, "run", e);
    

 }
   }
 
}

}


                //@Throws(IOException.constructor)
            
    write(text: string): File{

    let folder: File = new File(new File(this.home, "work"), "edited");;
    
folder.mkdirs();
    

    let file: File = new File(folder, "game.json");;
    

    let output: FileOutputStream = new FileOutputStream(file);;
    

 try { output.write(text.getBytes(GDNativePreview.ENCODING));
    
 }
 finally { output.close();
    
 }



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return file;
    
}


                //@Throws(Exception.constructor)
            
    connect(): boolean{

                        if(this.isAnswering())
                        
                                    {
                                    
                        if(this.request(GDNativePreview.STATUS)!.indexOf(GDNativePreview.PROTOCOL) >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
this.request(GDNativePreview.STOP);
    




                        for (
    let index: number = 0;index < GDNativePreview.TRIES && this.isAnswering(); index= index +1 | 0)
        {
Thread.sleep(GDNativePreview.TRY_MILLIS);
    
}


                                    }
                                

    let java: string = System.getProperty("allbinary.gd.preview.java", new File(new File(System.getProperty("java.home"), "bin"), "java").getPath())!;;
    

    let builder: ProcessBuilder = new ProcessBuilder([
java,"-Xmx2500m","-Dallbinary.preview.parent=true","-Djava.io.tmpdir=" +new File(this.home, "work").getPath(),"-jar",GDNativePreview.library(this.home)!.getPath(), new URL(this.address).getPort() +"",this.home.getPath()
                                                ]);;
    
builder.directory(new File(new File(this.home, "templates"), "GDToolJavaLibraryM"));
    
builder.redirectErrorStream(true);
    
this.process= builder.start();
    

    let output: Thread = new Thread(new GDNativePreview.Output(this.process.getInputStream()), "GDPreviewOutput");;
    
output.setDaemon(true);
    
output.start();
    




                        for (
    let index: number = 0;index < GDNativePreview.TRIES; index++)
        {
Thread.sleep(GDNativePreview.TRY_MILLIS);
    

                        if(this.isAnswering())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}

this.process.destroy();
    



                            throw new IOException(this.address);
                    
}


    isAnswering(): boolean{

 try { this.request(GDNativePreview.STATUS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
 }
 catch (caught: any) {
 if (caught instanceof IOException) {
  const notStarted = caught;
  



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

 }
  else { throw caught; } }
 
}


                //@Throws(IOException.constructor)
            
    request(command: string): string{

    let connection: HttpURLConnection = new URL(this.address +"preview/" +command).openConnection() as HttpURLConnection;;
    
connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS);
    
connection.setReadTimeout(GDNativePreview.READ_MILLIS);
    

 try { 
                        if(connection.getResponseCode() != HttpURLConnection.HTTP_OK)
                        
                                    {
                                    


                            throw new IOException(command +" " +connection.getResponseCode());
                    

                                    }
                                

    let answer: StringBuilder = new StringBuilder();;
    

    let input: InputStream = connection.getInputStream()!;;
    

 try { 
    let next: number = input.read()!;;
    

        while(next !=   -1)
        {
answer.append(String.fromCharCode(next));
    
next= input.read();
    
}

 }
 finally { input.close();
    
 }



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return answer.toString();;
    
 }
 finally { connection.disconnect();
    
 }
}


                //@Throws(IOException.constructor)
            
    open(){

                        if(("true" === System.getProperty("allbinary.test.blockExternalLaunch")))
                        
                                    {
                                    this.logUtil!.putF("Blocked " +this.address, this, "open");
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let system: string = System.getProperty("os.name", "")!.toLowerCase()!;;
    

    let command: string[];;
    

                        if(system.startsWith("windows"))
                        
                                    {
                                    command= [
"rundll32","url.dll,FileProtocolHandler",this.address
                                                ];
    

                                    }
                                
                             else 
                        if(system.startsWith("mac"))
                        
                                    {
                                    command= [
"open",this.address
                                                ];
    

                                    }
                                
                        else {
                            command= [
"xdg-open",this.address
                                                ];
    

                        }
                            
new ProcessBuilder(command).start();
    
}


}

