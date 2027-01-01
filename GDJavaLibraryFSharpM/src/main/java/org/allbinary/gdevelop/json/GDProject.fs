namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDProject =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable LOAD : string
    [<DefaultValue(false)>] val mutable OBJECTS : string
    [<DefaultValue(false)>] val mutable VARIABLES : string
    [<DefaultValue(false)>] val mutable LAYOUTS : string
    [<DefaultValue(false)>] val mutable EXTERNAL_LAYOUT : string
    [<DefaultValue(false)>] val mutable gdIde : GDIde
    [<DefaultValue(false)>] val mutable packageName : string
    [<DefaultValue(false)>] val mutable name_jfield : string
    [<DefaultValue(false)>] val mutable version : string
    [<DefaultValue(false)>] val mutable gameResolutionSize : Rectangle
    [<DefaultValue(false)>] val mutable maxFPS : int
    [<DefaultValue(false)>] val mutable minFPS : int
    [<DefaultValue(false)>] val mutable verticalSyncActivatedByDefault : bool
    [<DefaultValue(false)>] val mutable scaleMode : string
    [<DefaultValue(false)>] val mutable adaptGameResolutionAtRuntime : bool
    [<DefaultValue(false)>] val mutable sizeOnStartupMode : string
    [<DefaultValue(false)>] val mutable projectUuid : string
    [<DefaultValue(false)>] val mutable resourcesManager : GDResourcesManager
    [<DefaultValue(false)>] val mutable objectList : BasicArrayList
    [<DefaultValue(false)>] val mutable variableList : BasicArrayList
    [<DefaultValue(false)>] val mutable layoutList : BasicArrayList
    [<DefaultValue(false)>] val mutable externalLayoutList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDProject.jclinitDone then
            GDProject.jclinitDone <- true
            GDProject.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDProject()
    member this.jfields_GDProject() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.LOAD <- "load"
        this.OBJECTS <- "GDObjects: "
        this.VARIABLES <- "GDVariables: "
        this.LAYOUTS <- "GDLayouts: "
        this.EXTERNAL_LAYOUT <- "GDExternalLayouts: "
        this.gdIde <- (new GDIde())
        this.packageName <- StringUtil.getInstance().EMPTY_STRING
        this.name_jfield <- StringUtil.getInstance().EMPTY_STRING
        this.version <- StringUtil.getInstance().EMPTY_STRING
        this.gameResolutionSize <- RectangleFactory.SINGLETON
        this.scaleMode <- StringUtil.getInstance().EMPTY_STRING
        this.sizeOnStartupMode <- StringUtil.getInstance().EMPTY_STRING
        this.projectUuid <- StringUtil.getInstance().EMPTY_STRING
        this.resourcesManager <- GDResourcesManager.NULL_GDRESOURCEMANAGER
        this.objectList <- (new BasicArrayListD())
        this.variableList <- (new BasicArrayListD())
        this.layoutList <- (new BasicArrayListD())
        this.externalLayoutList <- (new BasicArrayListD())
        ()
    
    abstract load : gameAsConfiguration: JSONObject -> unit
    default this.load(gameAsConfiguration: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.gdIde.load(gameAsConfiguration)
        let mutable properties : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        this.packageName <- properties.getString(gdProjectStrings.PACKAGE_NAME)
        this.name_jfield <- properties.getString(gdProjectStrings.NAME)
        this.version <- properties.getString(gdProjectStrings.VERSION)
        let mutable width : int = properties.getInt(gdProjectStrings.WINDOW_WIDTH)
        let mutable height : int = properties.getInt(gdProjectStrings.WINDOW_HEIGHT)
        this.gameResolutionSize <- (new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height))
        this.maxFPS <- properties.getInt(gdProjectStrings.MAX_FPS)
        this.minFPS <- properties.getInt(gdProjectStrings.MIN_FPS)
        this.verticalSyncActivatedByDefault <- properties.getBoolean(gdProjectStrings.VERTICAL_SYNC)
        this.scaleMode <- properties.getString(gdProjectStrings.SCALE_MODE)
        this.adaptGameResolutionAtRuntime <- properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
        this.sizeOnStartupMode <- properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE)
        this.projectUuid <- (if properties.has(gdProjectStrings.PROJECT_UUID) then properties.getString(gdProjectStrings.PROJECT_UUID) else StringUtil.getInstance().EMPTY_STRING)
        let mutable resourceJSONObject : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES)
        this.resourcesManager <- (new GDResourcesManager(resourceJSONObject))
        let mutable objectFactory : GDObjectFactory = GDObjectFactory.getInstance()
        let mutable objectJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS)
        let mutable size : int = objectJSONArray.length()
        let mutable objectJSONObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            objectJSONObject <- objectJSONArray.getJSONObject(index)
            ignore (this.objectList.add(objectFactory.create(objectJSONObject)))
            index <- index + 1
        this.logUtil.putF((JR.nn(this.OBJECTS) + JR.str(this.objectList.size())), this, this.LOAD)
        let mutable variableJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES)
        size <- variableJSONArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.variableList.add((new GDVariable(variableJSONArray.getJSONObject(index)))))
            index <- index + 1
        this.logUtil.putF((JR.nn(this.VARIABLES) + JR.str(this.variableList.size())), this, this.LOAD)
        let mutable layoutsJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS)
        size <- layoutsJSONArray.length()
        let mutable index : int = 0
        while index < size do
            objectJSONObject <- layoutsJSONArray.getJSONObject(index)
            ignore (this.layoutList.add((new GDLayout(objectJSONObject))))
            index <- index + 1
        this.logUtil.putF((JR.nn(this.LAYOUTS) + JR.str(this.layoutList.size())), this, this.LOAD)
        let mutable externalLayoutsJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS)
        size <- externalLayoutsJSONArray.length()
        let mutable index : int = 0
        while index < size do
            objectJSONObject <- externalLayoutsJSONArray.getJSONObject(index)
            ignore (this.externalLayoutList.add((new GDExternalLayout(objectJSONObject))))
            index <- index + 1
        this.logUtil.putF((JR.nn(this.EXTERNAL_LAYOUT) + JR.str(this.externalLayoutList.size())), this, this.LOAD)
        ()


