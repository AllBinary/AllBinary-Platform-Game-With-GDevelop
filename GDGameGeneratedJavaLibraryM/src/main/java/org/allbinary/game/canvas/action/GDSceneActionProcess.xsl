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

    <xsl:template name="sceneActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                        //Scene - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                            super.processStats();

                            <xsl:if test="type/value = 'Scene'" >
                            <xsl:for-each select="parameters" >
                            <xsl:if test="position() = 2" >
                            //<xsl:value-of select="translate(text(), '\&quot;', '')" />
                            </xsl:if>
                            </xsl:for-each>
                            </xsl:if>

                            <xsl:variable name="command" >
                            <xsl:if test="type/value = 'Scene'" >
                            <xsl:for-each select="parameters" >
                            <xsl:if test="position() = 2" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate(text(), '\&quot;', '')" /></xsl:with-param></xsl:call-template></xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:variable>

                            try {

                                //TWB - maybe exclude logic when not from parent input
                                final boolean inputOnNewScene = this.gameGlobalsFactory.newDisplaybleTime <xsl:text disable-output-escaping="yes" >&gt;</xsl:text> this.gameTickTimeDelayHelper.startTime - 250;
                                //this.logUtil.putF("gameGlobalsFactory.newDisplaybleTime > gameTickTimeDelayHelper.startTime - 250: " + gameGlobalsFactory.newDisplaybleTime + " > " + (gameTickTimeDelayHelper.startTime - 250), this, this.commonStrings.PROCESS);
                                
                                if(this.gameGlobalsFactory.newCanvas) {
                                    this.logUtil.putF(this.gdStrings.CANVAS_NEW + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                                } else if(inputOnNewScene) {
                                    this.logUtil.putF(this.gdStrings.SCENE_NEW + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                                } else {
                                    this.logUtil.putF(this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                                    PathFindingThreadPool.getInstance().clear();
                                    final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                                    final MyCanvas abCanvas = (MyCanvas) abToGBUtil.abCanvas;
                                    <xsl:choose>
                                        <xsl:when test="ancestor::externalEvents and (parameters[2]='this.gdUtil.CurrentSceneName()' or parameters[2]='CurrentSceneName()')">
                                            abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().<xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(/game/layouts[position()=number($layoutIndex)+1]/name, ' ', '_')"/></xsl:call-template>_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                                        </xsl:when>
                                        <xsl:when test="ancestor::layouts and (parameters[2]='this.gdUtil.CurrentSceneName()' or parameters[2]='CurrentSceneName()')">
                                            abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().<xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(ancestor::layouts[1]/name, ' ', '_')"/></xsl:call-template>_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                                        </xsl:when>
                                        <xsl:when test="starts-with(parameters[2],'&quot;') and not(/game/layouts/name=translate(current()/parameters[2],'&quot;',''))">
                                            this.logUtil.putF("Unresolved scene " + <xsl:value-of select="parameters[2]"/>, this, this.commonStrings.PROCESS);
                                        </xsl:when>
                                        <xsl:when test="starts-with(parameters[2], 'this.gdUtil.GlobalVariableString(') or /game/variables[type='string']/name=parameters[2]">
                                            final String targetLayout = <xsl:choose>
                                                <xsl:when test="starts-with(parameters[2], 'this.gdUtil.GlobalVariableString(')">this.globals.instructions.readText(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[2]"/></xsl:call-template>")</xsl:when>
                                                <xsl:otherwise>GDGameGlobals.getInstance().<xsl:value-of select="parameters[2]"/></xsl:otherwise>
                                            </xsl:choose>;
                                            <xsl:for-each select="/game/layouts">
                                            if ("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>".equals(targetLayout)) {
                                                abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().<xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template>_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                                            }
                                            </xsl:for-each>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <xsl:if test="contains(parameters[2], '(')">//Invalid Scene - </xsl:if>abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().<xsl:value-of select="translate($command, ' ', '_')" />_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                                        </xsl:otherwise>
                                    </xsl:choose>
<!--                                    <xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:if test="contains(text(), '(')" >//Invalid Scene - </xsl:if></xsl:if></xsl:for-each>abCanvas.getCustomCommandListener().commandAction(<xsl:if test="$command = 'RESUME'" >MyCommandsFactory.getInstance().RESUME_COMMAND</xsl:if><xsl:if test="$command != 'RESUME'" >GDGameCommandFactory.getInstance().<xsl:value-of select="$command" />_GD_LAYOUT</xsl:if>, ProgressCanvasFactory.getInstance());-->
                                }

                            } catch(Exception e) {
                                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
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
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);

                        try {
                            //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                            return this.process();
                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }
                        return true;                   
                    }

                        </xsl:if>

                        <xsl:if test="contains($forExtension, 'found')" >
                        @Override
                        public boolean processExtensionParams(final Object[] objectArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
                            
                            //Map from object array with action params
                            final GDGameLayer gameLayer = (GDGameLayer) objectArray[1];
                            this.processGDGameLayer(gameLayer, intArray[3], intArray[5]);

                            return true;
                        }
                        </xsl:if>

                        @Override
                        public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                            final GDObject gdObject = gameLayer.gdObject;
                            this.processGDObject(gdObject, x, y);
                        }

                        @Override
                        public void processGDObject(final GDObject gdObject, final int x, final int y) {
                            throw new RuntimeException();
                        }        
        
    </xsl:template>

    <xsl:template name="launchFileActionProcess" >
        <xsl:param name="forExtension" />
        
                        //LaunchFile - action - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                            super.processStats();
                            if ("true".equals(System.getProperty("allbinary.test.blockExternalLaunch"))
                                    || "true".equals(System.getProperty("allbinary.test.mute"))) {
                                this.logUtil.putF("Blocked LaunchFile", this, this.commonStrings.PROCESS);
                                return false;
                            }

                            <xsl:if test="type/value = 'LaunchFile'" >
                            <xsl:for-each select="parameters" >
                            <xsl:if test="position() = 2" >
                            //<xsl:value-of select="translate(text(), '\&quot;', '')" />
                            </xsl:if>
                            </xsl:for-each>
                            </xsl:if>

                            <xsl:variable name="command" >
                            <xsl:if test="type/value = 'LaunchFile'" >
                            <xsl:for-each select="parameters" >
                            <xsl:if test="position() = 1" ><xsl:value-of select="translate(text(), '\&quot;', '')" /></xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:variable>

                            try {

                                this.logUtil.putF(this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                                final MyCanvas abCanvas = (MyCanvas) abToGBUtil.abCanvas;

                                //TWB - maybe exclude logic when not from parent input
                                final boolean inputOnNewScene = this.gameGlobalsFactory.newDisplaybleTime <xsl:text disable-output-escaping="yes" >&gt;</xsl:text> this.gameTickTimeDelayHelper.startTime - 250;
                                //this.logUtil.putF("gameGlobalsFactory.newDisplaybleTime > gameTickTimeDelayHelper.startTime - 250: " + gameGlobalsFactory.newDisplaybleTime + " > " + (gameTickTimeDelayHelper.startTime - 250), this, this.commonStrings.PROCESS);

                                if(this.gameGlobalsFactory.newCanvas) {
                                    this.logUtil.putF(this.gdStrings.CANVAS_NEW + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                                } else if(inputOnNewScene) {
                                    this.logUtil.putF(this.gdStrings.SCENE_NEW + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                                } else {
                                    //<xsl:value-of select="$command" />
                                    <xsl:if test="contains($command, 'https://localhost/about.html')" >
                                    abCanvas.getCustomCommandListener().commandAction(org.allbinary.game.commands.GameCommandsFactory.getInstance().DISPLAY_ABOUT, ProgressCanvasFactory.getInstance());
                                    </xsl:if>
                                    <xsl:if test="not(contains($command, 'https://localhost/about.html')) and contains($command, 'http')" >
                                    org.allbinary.graphics.displayable.screen.WebCommandProcessor.getInstance().list.add("<xsl:value-of select="$command" />");
                                    abCanvas.getCustomCommandListener().commandAction(org.allbinary.game.commands.GameCommandsFactory.getInstance().OPEN_WEB_URL, ProgressCanvasFactory.getInstance());
                                    </xsl:if>
                                    <xsl:if test="not(contains($command, 'http'))" >
                                        throw new RuntimeException("Not Implemented");
                                    </xsl:if>
                                }

                            } catch(Exception e) {
                                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                            }

                            return true;
                        }
                        </xsl:if>

                        <xsl:if test="contains($forExtension, 'found')" >
                        @Override
                        public boolean processExtensionParams(final Object[] objectArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
                            
                            //Map from object array with action params
                            final GDGameLayer gameLayer = (GDGameLayer) objectArray[1];
                            this.processGDGameLayer(gameLayer, intArray[3], intArray[5]);

                            return true;
                        }
                        </xsl:if>

                        @Override
                        public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                            final GDObject gdObject = gameLayer.gdObject;
                            this.processGDObject(gdObject, x, y);
                        }

                        @Override
                        public void processGDObject(final GDObject gdObject, final int x, final int y) {
                            throw new RuntimeException();
                        }        
    </xsl:template>

</xsl:stylesheet>
