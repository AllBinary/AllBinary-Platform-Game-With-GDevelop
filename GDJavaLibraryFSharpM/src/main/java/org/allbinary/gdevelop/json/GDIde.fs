namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDIde =
    [<DefaultValue(false)>] val mutable major : int
    [<DefaultValue(false)>] val mutable minor : int
    [<DefaultValue(false)>] val mutable build : int
    [<DefaultValue(false)>] val mutable revision : int
    [<DefaultValue(false)>] val mutable author : string
    [<DefaultValue(false)>] val mutable packageName : string
    [<DefaultValue(false)>] val mutable orientation : string
    [<DefaultValue(false)>] val mutable folderProject : bool
    [<DefaultValue(false)>] val mutable latestCompilationDirectory : string
    [<DefaultValue(false)>] val mutable platformSpecificAssets : JSONObject
    [<DefaultValue(false)>] val mutable loadingScreen : JSONObject
    [<DefaultValue(false)>] val mutable extensionProperties : JSONArray
    [<DefaultValue(false)>] val mutable currentPlatformName : string
    [<DefaultValue(false)>] val mutable platforms : JSONArray
    [<DefaultValue(false)>] val mutable objectsGroups : JSONArray
    [<DefaultValue(false)>] val mutable externalEvents : JSONArray
    [<DefaultValue(false)>] val mutable eventsFunctionsExtensions : JSONArray
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDIde.jclinitDone then
            GDIde.jclinitDone <- true
            GDIde.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDIde()
    member this.jfields_GDIde() : unit =
        this.author <- StringUtil.getInstance().EMPTY_STRING
        this.packageName <- StringUtil.getInstance().EMPTY_STRING
        this.orientation <- StringUtil.getInstance().EMPTY_STRING
        this.latestCompilationDirectory <- StringUtil.getInstance().EMPTY_STRING
        this.platformSpecificAssets <- JSONObject.NULL_JSONOBJECT
        this.loadingScreen <- JSONObject.NULL_JSONOBJECT
        this.extensionProperties <- JSONArray.NULL_JSONARRAY
        this.currentPlatformName <- StringUtil.getInstance().EMPTY_STRING
        this.platforms <- JSONArray.NULL_JSONARRAY
        this.objectsGroups <- JSONArray.NULL_JSONARRAY
        this.externalEvents <- JSONArray.NULL_JSONARRAY
        this.eventsFunctionsExtensions <- JSONArray.NULL_JSONARRAY
        ()
    
    abstract load : gameAsConfiguration: JSONObject -> unit
    default this.load(gameAsConfiguration: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable versionJSONObject : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION)
        this.major <- versionJSONObject.getInt(gdProjectStrings.MAJOR)
        this.minor <- versionJSONObject.getInt(gdProjectStrings.MINOR)
        this.build <- versionJSONObject.getInt(gdProjectStrings.BUILD)
        this.revision <- versionJSONObject.getInt(gdProjectStrings.REVISION)
        let mutable propertiesJSONObject : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        this.author <- propertiesJSONObject.getString(gdProjectStrings.AUTHOR)
        this.packageName <- propertiesJSONObject.getString(gdProjectStrings.PACKAGE_NAME)
        this.orientation <- propertiesJSONObject.getString(gdProjectStrings.ORIENTATION)
        this.folderProject <- propertiesJSONObject.getBoolean(gdProjectStrings.FOLDER_PROJECT)
        this.latestCompilationDirectory <- propertiesJSONObject.getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
        this.platformSpecificAssets <- propertiesJSONObject.getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
        this.loadingScreen <- propertiesJSONObject.getJSONObject(gdProjectStrings.LOADING_SCREEN)
        this.extensionProperties <- (if propertiesJSONObject.has(gdProjectStrings.EXTENSION_PROPERTIES) then propertiesJSONObject.getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) else JSONArray.NULL_JSONARRAY)
        this.currentPlatformName <- propertiesJSONObject.getString(gdProjectStrings.CURRENT_PLATFORM)
        this.platforms <- propertiesJSONObject.getJSONArray(gdProjectStrings.PLATFORMS)
        this.objectsGroups <- gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
        this.externalEvents <- gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_EVENTS)
        this.eventsFunctionsExtensions <- gameAsConfiguration.getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)


