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

    <xsl:template name="deleteActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

        <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
        <xsl:variable name="params" ><xsl:for-each select="parameters" >//<xsl:value-of select="translate(translate(text(), '&#10;', ''), '\&#34;', '')" />,</xsl:for-each></xsl:variable>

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

                        //Delete - action - <xsl:value-of select="$name" /> - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {

                        <xsl:if test="contains($hasObjectGroup2, 'found')" >
                            final int size3 = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDGameLayerListOfList.size();
                            for(int index3 = 0; index3 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size3; index3++) {
                        
                                final BasicArrayList gdGameLayerRemoveList = ((BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDGameLayerRemoveListOfList.get(index3));
                        </xsl:if>

                        <xsl:if test="not(contains($hasObjectGroup2, 'found'))" >
                                final BasicArrayList gdGameLayerRemoveList = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />RemoveList;
                        </xsl:if>

                            final int size = gdGameLayerRemoveList.size();
                            <xsl:if test="not(contains($hasObjectGroup2, 'found')) and ../conditions[type/value='KeyPressed'] and not(../conditions[parameters[1]=$name]) and not(ancestor::events[position() &gt; 1]/conditions[parameters[1]=$name]) and (ancestor::layouts[1]/objects[name=$name] or /game/objects[name=$name])">
                            if (size == 0) {
                                final BasicArrayList candidates = <xsl:call-template name="globals"><xsl:with-param name="name" select="$name"/></xsl:call-template>.<xsl:value-of select="$name"/>GDGameLayerList;
                                for (int index = candidates.size() - 1; index != -1; index--) {
                                    this.processIndex(index);
                                }
                            }
                            </xsl:if>
                            GDGameLayer <xsl:value-of select="$name" />GDGameLayer;
                            for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {

                            <xsl:value-of select="$name" />GDGameLayer = (GDGameLayer) gdGameLayerRemoveList.get(index);
                            <xsl:variable name="id" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$name = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$name = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$name = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$name = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
                            this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />] = <xsl:value-of select="$name" />GDGameLayer;

                                this.processGD2(this.gameGlobals.tempGameLayerArray);
                            }

                            gdGameLayerRemoveList.clear();

                        <xsl:if test="contains($hasObjectGroup2, 'found')" >
                            }
                        </xsl:if>
                                                        
                            return true;
                        }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                        
                        <xsl:if test="../conditions[type/value='MouseButtonReleased'] and ../conditions[type/value='NbObjet' and parameters[1]=$name] and not(../conditions[not(type/value='NbObjet' or type/value='MouseButtonReleased' or type/value='BuiltinCommonInstructions::Once')])">
                        // A count condition does not populate the pending removal list.
                        final BasicArrayList candidates = <xsl:call-template name="globals"><xsl:with-param name="name" select="$name"/></xsl:call-template>.<xsl:value-of select="$name"/>GDGameLayerList;
                        for (int index = candidates.size() - 1; index != -1; index--) {
                            this.processIndex(index);
                        }
                        </xsl:if>
                        return this.process();
                    }

                        <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:call-template name="addGlobalsForVariables" ><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template></xsl:if></xsl:for-each></xsl:variable>
                                                
                        <xsl:variable name="beforeSecondParam" ><xsl:value-of select="substring-before($param, '.')" /></xsl:variable>

                        <xsl:variable name="hasObject" >
                            <xsl:for-each select="key('objectsByName', $beforeSecondParam)" >found</xsl:for-each>
                        </xsl:variable>
                        <xsl:variable name="hasObjectGroup" >
                            <xsl:for-each select="key('objectsGroupsByName', $beforeSecondParam)" >found</xsl:for-each>
                        </xsl:variable>

                        <xsl:if test="contains($hasObject, 'found') or contains($hasObjectGroup, 'found')" >
                        //beforeSecondParam=<xsl:value-of select="$beforeSecondParam" />
                        </xsl:if>

                        <xsl:variable name="firstOrBeforeFourthParam" >
                            <xsl:if test="contains($hasObject, 'found') or contains($hasObjectGroup, 'found')" >
                                <xsl:value-of select="$beforeSecondParam" />
                            </xsl:if>
                            <xsl:if test="not(contains($hasObject, 'found') or contains($hasObjectGroup, 'found'))" >
                            <xsl:for-each select="parameters" >
                                <xsl:if test="position() = 1" >
                                    <xsl:value-of select="text()" />
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>                        
                        </xsl:variable>

                        <xsl:variable name="deleteObject" select="(ancestor::layouts[1]/objects[name=$name] | /game/objects[name=$name])[1]"/>
                        <xsl:if test="$deleteObject">
                        @Override
                        public boolean processIndex(final int index) throws Exception {
                            super.processIndexStats(index);
                            final BasicArrayList candidates = <xsl:call-template name="globals"><xsl:with-param name="name" select="$name"/></xsl:call-template>.<xsl:value-of select="$name"/>GDGameLayerList;
                            if (index <xsl:text disable-output-escaping="yes">&lt;</xsl:text> 0 || index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> candidates.size()) { return false; }
                            final GDGameLayer selected = (GDGameLayer) candidates.get(index);
                            if (!selected.isDestroyed()) { selected.setDestroyed(true); }
                            return true;
                        }
                        </xsl:if>

                        @Override      
                        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                            super.processGDStats(gameLayerArray);
                            <xsl:if test="contains($hasObjectGroup2,'found') and ancestor::events/conditions[type/value='MouseButtonReleased']">
                            if (this.globals.instructions.deleteGroupPick("<xsl:value-of select="$name"/>")) { return true; }
                        </xsl:if>
                        <xsl:if test="$deleteObject and ../conditions[(type/value='AnimationEnded2' and parameters[1]=$name) or ((type/value='PickRandomInstance' or type/value='AjoutHasard') and parameters[2]=$name)]">
                            <xsl:variable name="slot" select="count($deleteObject/preceding::objects) + count($deleteObject/preceding::objectsGroups)"/>
                            if (gameLayerArray.length <xsl:text disable-output-escaping="yes">&gt;</xsl:text> <xsl:value-of select="$slot"/>) {
                                final GDGameLayer picked = gameLayerArray[<xsl:value-of select="$slot"/>];
                                if (picked != null <xsl:text disable-output-escaping="yes">&amp;&amp;</xsl:text> "<xsl:value-of select="$name"/>".equals(picked.gdObject.name)) {
                                    if (!picked.isDestroyed()) { picked.setDestroyed(true); }
                                    return true;
                                }
                            }
                            </xsl:if>
                            try {
                     
                                <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                                //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="$nodeId" /> + "GD" + <xsl:value-of select="$name" />GDGameLayer, this, this.commonStrings.PROCESS);

                                //<xsl:value-of select="$name" />
                                <xsl:text>&#10;</xsl:text>
                                <xsl:value-of select="$name" />GDGameLayer.setDestroyed(true);
                                <xsl:text>&#10;</xsl:text>
              
                                <xsl:call-template name="listEndings" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                            } catch(Exception e) {
                                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                            }

                            return true;
                        }

                        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {                        
                                            
                            try {

                                //this.logUtil.putF(ACTION_AS_STRING_GD_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                            <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                                    //Parameters - 5

                                                //<xsl:value-of select="$name" /><xsl:text>&#10;</xsl:text>

<!--                                            //final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                                            //final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                                            //if(allBinaryGameLayerManager.getLayerManager().contains(<xsl:value-of select="$name" />GDGameLayer)) {
                                                //allBinaryGameLayerManager.remove(<xsl:value-of select="$name" />GDGameLayer);-->
                                                //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="$nodeId" /> + "GD2" + <xsl:value-of select="$name" />GDGameLayer, this, this.commonStrings.PROCESS);
                                                <xsl:value-of select="$name" />GDGameLayer.setDestroyed(true);
<!--                                            //} else {
                                                //this.logUtil.putF(ACTION_AS_STRING_GD_<xsl:value-of select="$nodeId" /> + " LayerManager does not have (probably already removed/destroyed): " + <xsl:value-of select="$name" />GDGameLayer, this, this.commonStrings.PROCESS);
                                            //}-->
                                    <xsl:text>&#10;</xsl:text>

                                <xsl:call-template name="listEndings" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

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
