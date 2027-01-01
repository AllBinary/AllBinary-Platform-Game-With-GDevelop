namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 *)

[<AllowNullLiteral>]
type FileSystem =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not FileSystem.jclinitDone then
            FileSystem.jclinitDone <- true
            FileSystem.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    static member PathExists(path: string) : bool =
        AbFileSystem.getInstance().isDirectoryOrFile(path)
    
    static member LoadStringFromFileSync(path: string) : string =
        let mutable logUtil : LogUtil = LogUtil.getInstance()
        let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
        logUtil.putF(path, commonStrings, commonStrings.PROCESS)
        AbFileSystem.getInstance().readAsString(path)
    
    static member DirectoryName(currentDirPath: string) : string =
        let mutable name : string = AbPathData.getInstance().removeNameFromPath(currentDirPath)
        name
    
    static member ReadDirectory(currentDirPath: string, fileList: string[]) : string[] =
        let mutable fileList = fileList
        let mutable jflow = 0
        let mutable jret : string[] = Unchecked.defaultof<string[]>
        let mutable PAGE_SIZE : int = 15
        let mutable logUtil : LogUtil = LogUtil.getInstance()
        let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
        let mutable stringUtil : StringUtil = StringUtil.getInstance()
        let mutable path : string = FileSystem.FixPath(currentDirPath)
        let mutable realFilePathAsStringArray : string[] = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path)
        if (JR.same(realFilePathAsStringArray, null)) then
            jret <- (Array.zeroCreate<string> (PAGE_SIZE))
            jflow <- 1
        if jflow = 0 then
            let mutable totalPages : int = (JR.idiv(realFilePathAsStringArray.Length, PAGE_SIZE)) + 1
            fileList <- (Array.zeroCreate<string> (totalPages * PAGE_SIZE))
            let mutable size : int = realFilePathAsStringArray.Length
            logUtil.putF((new StringMaker()).append("FileSystem::ReadDirectory - total files: ").appendint(size).ToString(), currentDirPath, commonStrings.PROCESS)
            let mutable remainingPageSize : int = fileList.Length - realFilePathAsStringArray.Length
            let mutable index : int = size
            while index < remainingPageSize do
                fileList.[index] <- stringUtil.EMPTY_STRING
                index <- index + 1
            let mutable index : int = 0
            while index < size do
                fileList.[index] <- realFilePathAsStringArray.[index]
                index <- index + 1
            jret <- fileList
            jflow <- 1
        jret
    
    static member FixPath(path: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if JString.endsWith(path, CommonSeps.getInstance().COLON) then
            jret <- JR.nn(path) + JR.str(FilePathData.getInstance().SEPARATORCHAR)
            jflow <- 1
        if jflow = 0 then
            jret <- path
            jflow <- 1
        jret
    
    static member DesktopPath() : string =
        GDScreenshot.getInstance().desktopPath()
    
    static member UserHomePath() : string =
        SystemProperties.getInstance().getUserHomePath()
    
    static member PathDelimiter() : char =
        let mutable SEPARATOR : char = FilePathData.getInstance().SEPARATORCHAR
        SEPARATOR
    
    static member ExtensionName(fullPath: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable pathData : AbPathData = AbPathData.getInstance()
        let mutable name : string = pathData.getNameFromPath(fullPath)
        if JString.startsWith(name, pathData.EXTENSION_SEP) then
            jret <- StringUtil.getInstance().EMPTY_STRING
            jflow <- 1
        else
            jret <- pathData.getExtensionWithDot(name)
            jflow <- 1
        jret
    
    static member main(args: string[]) : unit =
        ()


