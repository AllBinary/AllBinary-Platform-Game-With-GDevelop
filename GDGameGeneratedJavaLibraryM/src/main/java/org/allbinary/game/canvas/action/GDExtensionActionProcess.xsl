<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2022 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >

    <!-- The functions of the preview extensions have no events, as the host makes the preview. Outside of the editor GDPreview does nothing. -->
    <xsl:template name="previewAction" >
                        <xsl:if test="type/value = 'AllBinaryGenerate::GenerateAsJavaScript' and string-length(parameters[2]) &gt; 0" >
                        GDPreview.getInstance().load(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="parameters[2]" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="parameters[2]" />);
                        </xsl:if>
                        <xsl:if test="type/value = 'AllBinaryPreview::StartGraalJSPreview'" >
                        GDPreview.getInstance().show();
                        </xsl:if>
                        <xsl:call-template name="projectEditorAction" />
    </xsl:template>

    <xsl:template name="projectEditorAction" >
                        <!-- The project editor keeps the loaded project. The scene sends commands and reads the rows of the view. -->
                        <xsl:if test="type/value = 'AllBinaryProject::Run'" >
                        GDProjectEditor.getInstance().run(
                            <xsl:call-template name="projectEditorText" ><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template>,
                            <xsl:call-template name="projectEditorText" ><xsl:with-param name="text" select="parameters[3]" /></xsl:call-template>);
                        </xsl:if>
                        <xsl:if test="type/value = 'AllBinaryProject::ReadText' or type/value = 'AllBinaryProject::ReadNumber'" >
                        <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="parameters[5]" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="parameters[5]" /> = GDProjectEditor.getInstance().<xsl:if test="type/value = 'AllBinaryProject::ReadText'" >text</xsl:if><xsl:if test="type/value = 'AllBinaryProject::ReadNumber'" >number</xsl:if>(
                            <xsl:call-template name="projectEditorText" ><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template>,
                            this.globals.instructions.readNumber(this.globals, this.gameGlobals, "<xsl:call-template name="instructionLiteral" ><xsl:with-param name="text" select="parameters[3]" /></xsl:call-template>"),
                            <xsl:call-template name="projectEditorText" ><xsl:with-param name="text" select="parameters[4]" /></xsl:call-template>);
                        </xsl:if>
    </xsl:template>

    <xsl:template name="projectEditorText" ><xsl:param name="text" />this.globals.instructions.readText(this.globals, this.gameGlobals, "<xsl:call-template name="instructionLiteral" ><xsl:with-param name="text" select="$text" /></xsl:call-template>")</xsl:template>

    <xsl:template name="extensionActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="extensionNameAndExtensionFunction" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />
            
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
        <xsl:variable name="hasObjectVariable" ><xsl:for-each select="parameters" ><xsl:if test="contains(text(), '.Variable')" >found</xsl:if></xsl:for-each></xsl:variable>
        
        <xsl:variable name="name">
            <xsl:choose>
                <xsl:when test="ancestor::layouts/objectsGroups/name = parameters[1] or /game/layouts[position() = number($layoutIndex) + 1]/objectsGroups/name = parameters[1]"><xsl:value-of select="parameters[1]"/></xsl:when>
            <xsl:when test="starts-with($extensionNameAndExtensionFunction, 'ShakeObject::') and string-length(parameters[1]) &gt; 0"><xsl:value-of select="parameters[1]"/></xsl:when>
                <xsl:otherwise><xsl:value-of select="parameters[2]"/></xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:variable name="fourthParam" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>

        <xsl:variable name="hasVariable" >
            <xsl:for-each select="/game">
                <xsl:for-each select="variables" >
                    <xsl:if test="name = $name" >found</xsl:if>
                </xsl:for-each>
            </xsl:for-each>
            <xsl:for-each select="/game">
                <xsl:for-each select="layouts" >
                    <xsl:for-each select="variables" >
                        <xsl:if test="name = $name" >found</xsl:if>
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:for-each>
        </xsl:variable>

        <xsl:variable name="hasObject" >
            <xsl:for-each select="/game">
                <xsl:for-each select="objects" >
                    <xsl:if test="name = $name" >found</xsl:if>
                </xsl:for-each>
            </xsl:for-each>
            <xsl:for-each select="/game">
                <xsl:for-each select="layouts" >
                    <xsl:for-each select="objects" >
                        <xsl:if test="name = $name" >found</xsl:if>
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:for-each>
        </xsl:variable>

        <xsl:variable name="hasObjectGroup2" >
            <xsl:for-each select="/game">
                <xsl:for-each select="layouts" >
                    <xsl:for-each select="objectsGroups" >
                        <xsl:if test="name = $name" >
                            found
                        </xsl:if>
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:for-each>
        </xsl:variable>
        
        <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>

                    private final Object[] objectArray = new Object[<xsl:value-of select="count(parameters) + 1" />];
                    private final int[] intArray = new int[<xsl:value-of select="count(parameters) + 1" />];

                    <xsl:if test="not(contains($forExtension, 'found'))" >
                    //extension=<xsl:value-of select="$extensionNameAndExtensionFunction" /> - //Called from outside of Extension
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();

                        try {

                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                        <xsl:call-template name="previewAction" />

                        <xsl:if test="contains($hasObject, 'found') or contains($hasObjectGroup2, 'found')" >
                        <xsl:if test="contains($hasObjectGroup2, 'found')" >
                        final BasicArrayList <xsl:value-of select="$name" />GDGameLayerListOfList = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDGameLayerListOfList;
                        final int size3 = <xsl:value-of select="$name" />GDGameLayerListOfList.size();
                        for(int index3 = 0; index3 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size3; index3++) {
                            final BasicArrayList <xsl:value-of select="$name" />GDGameLayerList = ((BasicArrayList) <xsl:value-of select="$name" />GDGameLayerListOfList.get(index3));
                        </xsl:if>
                        <xsl:if test="not(contains($hasObjectGroup2, 'found'))" >
                            final BasicArrayList <xsl:value-of select="$name" />GDGameLayerList = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDGameLayerList;
                        </xsl:if>
                            final int size = <xsl:value-of select="$name" />GDGameLayerList.size();
                            GDGameLayer  <xsl:value-of select="$name" />GDGameLayer;
                            //<xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" />;<xsl:text>&#10;</xsl:text>
                            for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {

                                <xsl:variable name="fourthParam" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                                //fourthParam=<xsl:value-of select="$fourthParam" />
                                <xsl:variable name="fourthParam2" ><xsl:value-of select="$name" />GDGameLayer.gdObject.<xsl:value-of select="substring-after($fourthParam, '.')" /></xsl:variable>

                                <xsl:text>&#10;</xsl:text>
                                <xsl:value-of select="$name" />GDGameLayer = (GDGameLayer) <xsl:value-of select="$name" />GDGameLayerList.get(index);
                                //<xsl:value-of select="$name" /> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer.gdObject;

                                <xsl:call-template name="extensionMapping" >
                                    <xsl:with-param name="extensionNameAndExtensionFunction" ><xsl:value-of select="$extensionNameAndExtensionFunction" /></xsl:with-param>
                                    <xsl:with-param name="objectOverride" ><xsl:value-of select="$name" />GDGameLayer</xsl:with-param>
                                </xsl:call-template>
                            
                                <xsl:if test="not(contains($forExtension, 'found'))" >gdExtensionGDNodes.</xsl:if><xsl:value-of select="translate(type/value, ':', '_')" />GDNode.processExtensionParams(objectArray, intArray, null, null);

                            }
                        <xsl:if test="contains($hasObjectGroup2, 'found')" >
                        }
                        </xsl:if>
                        </xsl:if>

                        } catch(Exception e) {
                            this.logUtil.put(this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }

                        return true;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                        
                        return this.process();
                    }

                    @Override
                    public boolean processIndex(final int index) throws Exception {
                        super.processIndexStats(index);

                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + index, this, this.commonStrings.PROCESS);
                        
                        <xsl:call-template name="previewAction" />

                        <xsl:if test="contains($hasObject, 'found') or contains($hasObjectGroup2, 'found')" >

                        <xsl:if test="contains($hasObjectGroup2, 'found')" >
                            
                            //final BasicArrayList gdObjectList2 = ((BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDObjectListOfList.get(index));
                            final BasicArrayList <xsl:value-of select="$name" />GDGameLayerList = ((BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDGameLayerListOfList.get(index));
                            final int size = <xsl:value-of select="$name" />GDGameLayerList.size();
                            GDGameLayer  <xsl:value-of select="$name" />GDGameLayer;
                            <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" />;<xsl:text>&#10;</xsl:text>

                        for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index2++) {
                                                        
                        <xsl:variable name="fourthParam" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                            //.ObjectName()
                            //fourthParam=<xsl:value-of select="$fourthParam" />
                            
                            <xsl:variable name="fourthParam2" >gameLayer.gdObject.<xsl:value-of select="substring-after($fourthParam, '.')" /></xsl:variable>
                            
                            <xsl:text>&#10;</xsl:text>
                            <xsl:value-of select="$name" />GDGameLayer = (GDGameLayer) <xsl:value-of select="$name" />GDGameLayerList.get(index2);
                            //<xsl:value-of select="$name" /> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer.gdObject;

                            <xsl:call-template name="extensionMapping" >
                                <xsl:with-param name="extensionNameAndExtensionFunction" ><xsl:value-of select="$extensionNameAndExtensionFunction" /></xsl:with-param>
                                <xsl:with-param name="objectOverride" ><xsl:value-of select="$name" />GDGameLayer</xsl:with-param>
                            </xsl:call-template>
                            
                            <xsl:if test="not(contains($forExtension, 'found'))" >gdExtensionGDNodes.</xsl:if><xsl:value-of select="translate(type/value, ':', '_')" />GDNode.processExtensionParams(objectArray, intArray, null, null);


                        }
                        </xsl:if>
                        
                        <xsl:if test="not(contains($hasObjectGroup2, 'found'))" >
                            
                        <xsl:for-each select="parameters" >
                            <xsl:variable name="animationName" ><xsl:value-of select="text()" /></xsl:variable>
                        <xsl:if test="position() = 1 and string-length(.) > 0 or position() = 2 and not(string-length(../parameters[1]))" >if(index <xsl:text disable-output-escaping="yes" >&gt;=</xsl:text> <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />GDGameLayerList.size()) return false;<xsl:text>&#10;</xsl:text></xsl:if>
                        <xsl:if test="position() = 1 and string-length(.) > 0 or position() = 2 and not(string-length(../parameters[1]))" >final GDGameLayer gameLayer = (((GDGameLayer) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />GDGameLayerList.get(index)))</xsl:if><xsl:if test="position() = last()" >;</xsl:if>
                        </xsl:for-each>
                        
                        <xsl:call-template name="extensionMapping" >
                            <xsl:with-param name="extensionNameAndExtensionFunction" ><xsl:value-of select="$extensionNameAndExtensionFunction" /></xsl:with-param>
                        </xsl:call-template>
                            
                        <xsl:if test="not(contains($forExtension, 'found'))" >gdExtensionGDNodes.</xsl:if><xsl:value-of select="translate(type/value, ':', '_')" />GDNode.processExtensionParams(objectArray, intArray, null, null);

                        </xsl:if>

                        </xsl:if>
                        
                        return true;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                        <xsl:call-template name="projectEditorAction" />
                     
                        <xsl:variable name="params" ><xsl:for-each select="parameters" >//<xsl:value-of select="translate(translate(text(), '&#10;', ''), '\&#34;', '')" />,</xsl:for-each></xsl:variable>
                        <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>
       
                        <xsl:call-template name="extensionMapping" >
                            <xsl:with-param name="extensionNameAndExtensionFunction" ><xsl:value-of select="$extensionNameAndExtensionFunction" /></xsl:with-param>
                            <xsl:with-param name="objectOverride" ><xsl:value-of select="$name" />GDGameLayer</xsl:with-param>
                        </xsl:call-template>
                            
                        <xsl:if test="not(contains($forExtension, 'found'))" >gdExtensionGDNodes.</xsl:if><xsl:value-of select="translate(type/value, ':', '_')" />GDNode.processExtensionParams(objectArray, intArray, null, null);
       
                        <xsl:call-template name="listEndings" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }

                        return true;
                    }

                    </xsl:if>
                    <xsl:if test="contains($forExtension, 'found')" >
                    //extension=<xsl:value-of select="$extensionNameAndExtensionFunction" /> - //Called from inside of Extension
                    @Override
                    public boolean processExtensionParams(final Object[] objectArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
                          
                        //Map from object array with action params
                        <xsl:call-template name="extensionMapping" >
                            <xsl:with-param name="extensionNameAndExtensionFunction" ><xsl:value-of select="$extensionNameAndExtensionFunction" /></xsl:with-param>
                        </xsl:call-template>

                        return GDExtensionGDNodes.this.<xsl:value-of select="translate(type/value, ':', '_')" />GDNode.processExtensionParams(objectArray, intArray, longArray, floatArray);

                    }
                    </xsl:if>

    </xsl:template>

    <xsl:template name="extensionMapping" >
        <xsl:param name="extensionNameAndExtensionFunction" />
        <xsl:param name="objectOverride" />

                            <xsl:text>&#10;</xsl:text>
                            //extensionMapping - <xsl:value-of select="$extensionNameAndExtensionFunction" />
                            <xsl:variable name="callee" select="/game/eventsFunctionsExtensions[name=substring-before($extensionNameAndExtensionFunction,'::')]/eventsFunctions[name=substring-after($extensionNameAndExtensionFunction,'::')]"/>
        <xsl:choose>
                            <xsl:when test="string-length($objectOverride) &gt; 0 and count($callee/parameters)=1 and $callee/parameters[1]/type='objectList'">
                            objectArray[1] = <xsl:value-of select="$objectOverride"/>;
                            </xsl:when>
                            <xsl:when test="ancestor::layouts and ($extensionNameAndExtensionFunction='HexagonalGrid::SnapObjectToPointyToppedHexagonalGrid' or $extensionNameAndExtensionFunction='HexagonalGrid::SnapObjectToBubbleGrid')">
                            objectArray[1] = <xsl:choose><xsl:when test="string-length($objectOverride) &gt; 0"><xsl:value-of select="$objectOverride"/></xsl:when><xsl:otherwise>gameLayer</xsl:otherwise></xsl:choose>;
                            <xsl:for-each select="parameters[position() &gt;= 3 and position() &lt;= 6]">
                            objectArray[<xsl:value-of select="position()+1"/>] = this.globals.instructions.readDecimal(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>");
                            </xsl:for-each>
                            </xsl:when>
                            <xsl:when test="ancestor::layouts and count($callee/parameters)=3 and $callee/parameters[1]/type='objectList' and $callee/parameters[2]/type='behavior' and $callee/parameters[3]/type='objectList' and string-length(parameters[1])=0 and ancestor::layouts[1]/objects/name=parameters[4]">
                            objectArray[1] = <xsl:choose><xsl:when test="string-length($objectOverride) &gt; 0"><xsl:value-of select="$objectOverride"/></xsl:when><xsl:otherwise>gameLayer</xsl:otherwise></xsl:choose>;
                            objectArray[2] = "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[3]"/></xsl:call-template>";
                            objectArray[3] = this.globals.<xsl:value-of select="parameters[4]"/>GDGameLayerList;
                            </xsl:when>
                            <xsl:when test="$callee/parameters[1]/type='objectList' and $callee/parameters[2]/type='string' and $callee/parameters[3]/type='expression' and count($callee/parameters)=3 and string-length(parameters[1])=0">
                            objectArray[1] = <xsl:choose><xsl:when test="string-length($objectOverride) &gt; 0"><xsl:value-of select="$objectOverride"/></xsl:when><xsl:otherwise>gameLayer</xsl:otherwise></xsl:choose>;
                            objectArray[2] = this.globals.instructions.readText(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[3]"/></xsl:call-template>");
                            intArray[3] = this.globals.instructions.readNumber(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[4]"/></xsl:call-template>");
                        </xsl:when>
                        <xsl:when test="starts-with($extensionNameAndExtensionFunction, 'ShakeObject::') and ancestor::layouts and string-length(parameters[1]) &gt; 0">
                        objectArray[1] = <xsl:choose><xsl:when test="string-length($objectOverride) &gt; 0"><xsl:value-of select="$objectOverride"/></xsl:when><xsl:otherwise>gameLayer</xsl:otherwise></xsl:choose>;
                        <xsl:for-each select="parameters[position() &gt; 1]">
                        objectArray[<xsl:value-of select="position() + 1"/>] = <xsl:choose>
                            <xsl:when test="number(.)=number(.)">Double.valueOf(<xsl:value-of select="number(.)"/>)</xsl:when>
                            <xsl:when test="position() &gt; 1 and starts-with(normalize-space(.),'this.gdUtil.')">Double.valueOf(this.globals.instructions.readDecimal(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>"))</xsl:when>
                            <xsl:when test=".='yes' or .='oui'">Boolean.TRUE</xsl:when>
                            <xsl:when test=".='no' or .='non'">Boolean.FALSE</xsl:when>
                            <xsl:otherwise>"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>"</xsl:otherwise>
                        </xsl:choose>;
                        </xsl:for-each>
            </xsl:when>
            <xsl:when test="/game/eventsFunctionsExtensions[name=substring-before($extensionNameAndExtensionFunction,'::')]/eventsFunctions[name=substring-after($extensionNameAndExtensionFunction,'::') and count(parameters)=1 and parameters[type='objectList' and supplementaryInformation='TextObject::Text'] and .//actions[type/value='TextObject::String']]">
                            objectArray[1] = <xsl:choose><xsl:when test="string-length($objectOverride)>0"><xsl:value-of select="$objectOverride"/></xsl:when><xsl:otherwise>gameLayer</xsl:otherwise></xsl:choose>;
                            </xsl:when>
                            <xsl:when test="$extensionNameAndExtensionFunction = 'SpriteMasking::Mask' and ancestor::layouts[1]/objects/name=parameters[3]">
                            objectArray[1] = <xsl:choose><xsl:when test="string-length($objectOverride) > 0"><xsl:value-of select="$objectOverride"/></xsl:when><xsl:otherwise>gameLayer</xsl:otherwise></xsl:choose>;
                            final BasicArrayList maskLayers = this.globals.<xsl:value-of select="parameters[3]"/>GDGameLayerList;
                            if (maskLayers.size() == 0) { return false; }
                            objectArray[2] = maskLayers.get(0);
                            </xsl:when>
                            <xsl:when test="$extensionNameAndExtensionFunction = 'SnapToGrid::SnapObjectToVirtualGrid'" >
                                <xsl:if test="string-length($objectOverride) > 0" >
                            objectArray[1] = <xsl:value-of select="$objectOverride" />;
                                </xsl:if>
                                <xsl:if test="string-length($objectOverride) = 0" >
                            objectArray[1] = gameLayer;        
                                </xsl:if>
                                
                            intArray[2] = <xsl:for-each select="parameters" ><xsl:if test="position() = 3" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each>;
                            intArray[3] = <xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each>;
                            intArray[4] = <xsl:for-each select="parameters" ><xsl:if test="position() = 5" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each>;
                            intArray[5] = <xsl:for-each select="parameters" ><xsl:if test="position() = 6" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each>;
                            </xsl:when>
                            <xsl:otherwise>
                            //extensionMapping - //<xsl:value-of select="$extensionNameAndExtensionFunction" /> - NOT_IMPLEMENTED
                            </xsl:otherwise>

        </xsl:choose>

    </xsl:template>

</xsl:stylesheet>
