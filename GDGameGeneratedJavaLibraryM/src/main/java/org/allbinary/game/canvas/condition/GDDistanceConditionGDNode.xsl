<?xml version="1.0" encoding="UTF-8" ?>

<!--
AllBinary Open License Version 1
Copyright (c) 2022 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="html" indent="yes" />
    <xsl:template name="distanceConditionGDNode" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        

        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
        
        <xsl:variable name="quote" >"</xsl:variable>
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
        <xsl:variable name="hasOtherConditions" ><xsl:for-each select="preceding-sibling::conditions" >found</xsl:for-each></xsl:variable>
        <xsl:variable name="inverted" ><xsl:value-of select="type/inverted" /></xsl:variable>
                    //distanceConditionGDNode - //Condition - //Distance - GDNode
                    <xsl:if test="contains($forExtension, 'found')" >public </xsl:if>final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                        private final GDUtil gdUtil = GDUtil.getInstance();
                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                        <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                        </xsl:if>


                    <xsl:variable name="param1" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="param3" ><xsl:for-each select="parameters" ><xsl:if test="position() = 3" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="before" ><xsl:value-of select="substring-before($param3, '.')" /></xsl:variable>
                    <xsl:variable name="gdObjectName" ><xsl:call-template name="after-lastIndexOf" ><xsl:with-param name="string" ><xsl:value-of select="$before" /></xsl:with-param><xsl:with-param name="char" select="' '" /></xsl:call-template></xsl:variable>
                    
                        <xsl:variable name="hasObject" >
                            <xsl:for-each select="key('objectsByName', $param1)" >found</xsl:for-each>
                        </xsl:variable>
                        <xsl:variable name="hasObjectGroup" >
                            <xsl:for-each select="key('objectsGroupsByName', $param1)" >found</xsl:for-each>
                        </xsl:variable>
                        <xsl:variable name="hasObject2" >
                            <xsl:for-each select="key('objectsByName', $param2)" >found</xsl:for-each>
                        </xsl:variable>
                        <xsl:variable name="hasObjectGroup2" >
                            <xsl:for-each select="key('objectsGroupsByName', $param2)" >found</xsl:for-each>
                        </xsl:variable>

                        <xsl:variable name="id" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
                        <xsl:variable name="id2" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>

                        private final LayerDistanceUtil layerDistanceUtil = LayerDistanceUtil.getInstance();

                        //hasObject=<xsl:value-of select="$hasObject" />
                        //hasObjectGroup=<xsl:value-of select="$hasObjectGroup" />

                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" />";

                        //Distance - condition - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                            super.processStats();

                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                        <xsl:if test="contains($hasObjectGroup, 'found')" >
                            final int size3 = <xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$param1" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$param1" />GDGameLayerListOfList.size();
                            for(int index3 = 0; index3 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size3; index3++) {
                            final BasicArrayList gdGameLayerList = (BasicArrayList) <xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$param1" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$param1" />GDGameLayerListOfList.get(index3);
                        </xsl:if>
                        <xsl:if test="not(contains($hasObjectGroup, 'found'))" >
                            final BasicArrayList gdGameLayerList = <xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$param1" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$param1" />GDGameLayerList;
                        </xsl:if>

                        <xsl:if test="contains($hasObjectGroup2, 'found')" >
                            final int size3 = <xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$param2" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$param2" />GDGameLayerListOfList.size();
                            for(int index3 = 0; index3 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size3; index3++) {
                            final BasicArrayList gdGameLayerList2 = (BasicArrayList) <xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$param2" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$param2" />GDGameLayerListOfList.get(index3);
                        </xsl:if>
                        <xsl:if test="not(contains($hasObjectGroup2, 'found'))" >
                            final BasicArrayList gdGameLayerList2 = <xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$param2" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$param2" />GDGameLayerList;
                        </xsl:if>
                                        
                        //final int size = gdGameLayerList.size();
                            
                        GDGameLayer gameLayer;
                        GDGameLayer gameLayer2;
                        //for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                        //while instead of for since the index is changed in the loop
                        int index = 0;
                        while(index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> gdGameLayerList.size()) {

                        final int initialSize = gdGameLayerList.size();
                        gameLayer = (GDGameLayer) gdGameLayerList.get(index);

                        //for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size2; index2++) {
                        int index2 = 0;
                        while(index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> gdGameLayerList2.size()) {

                            final int initialSize2 = gdGameLayerList2.size();
                            gameLayer2 = (GDGameLayer) gdGameLayerList2.get(index2);
                            
                        <xsl:if test="contains($param3, concat($param1, '.'))">
                            final GDObject <xsl:value-of select="$param1" /> = gameLayer.gdObject;
                        </xsl:if>
                        <xsl:if test="$param2 != $param1 and contains($param3, concat($param2, '.'))">
                            final GDObject <xsl:value-of select="$param2" /> = gameLayer2.gdObject;
                        </xsl:if>
                        <xsl:if test="$gdObjectName != $param1 and $gdObjectName != $param2 and (key('objectsByName', string($gdObjectName)) or key('objectsGroupsByName', string($gdObjectName)))">
                            final GDObject <xsl:value-of select="$gdObjectName" /> = gameLayer.gdObject;
                        </xsl:if>
                            
                            if(<xsl:if test="$inverted = 'true'" >!</xsl:if>(this.layerDistanceUtil.getDistance(gameLayer, gameLayer2) <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> <xsl:value-of select="$param3" />)) {

                                //this.logUtil.put(new StringMaker().append(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />).append("<xsl:if test="$inverted = 'true'" >!</xsl:if>").append(" d: ").append(this.layerDistanceUtil.getDistance(gameLayer, gameLayer2)).append(" lt ").append(<xsl:value-of select="$param3" />).toString(), this, this.commonStrings.PROCESS);
                                
                                this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />] = gameLayer;
                                this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id2]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id2]) + (count(//objectsGroups) + count(//objects))" />] = gameLayer2;
                                <xsl:if test="$param1 != $param2">
                                    <!-- Later expressions read a distinct target through its ordinary object slot. -->
                                    this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id2]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id2])" />] = gameLayer2;
                                </xsl:if>

                                return true;
                            }

                            if(initialSize2 <xsl:text disable-output-escaping="yes" >&gt;</xsl:text> gdGameLayerList2.size()) {
                                index2--;
                            }

                            index2++;
                        }

                            if(initialSize <xsl:text disable-output-escaping="yes" >&gt;</xsl:text> gdGameLayerList.size()) {
                                index--;
                            }

                        index++;
                        }

                        <xsl:if test="contains($hasObjectGroup2, 'found')" >
                            }
                        </xsl:if>
                        <xsl:if test="contains($hasObjectGroup, 'found')" >
                            }
                        </xsl:if>
                            return false;

                        }
                        
                        @Override
                        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                            super.processMotionStats(motionGestureEvent);
                            
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);
                            
                            return this.process();
                        }
                        
                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        try {
                     
                        //Using Offset as Object/Group could be the same as the first param.
                        <xsl:variable name="params" ><xsl:for-each select="parameters" >//<xsl:value-of select="translate(translate(text(), '&#10;', ''), '\&#34;', '')" />,</xsl:for-each></xsl:variable>
                        <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param><xsl:with-param name="offsetRequestForOtherParam" >found<xsl:value-of select="$param2" /></xsl:with-param></xsl:call-template>

                        <xsl:variable name="count" ><xsl:call-template name="count-string" ><xsl:with-param name="text" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="substring" ><xsl:value-of select="$param2" /></xsl:with-param></xsl:call-template></xsl:variable>

                        <xsl:if test="$count = 2" >
                        //params are the same
                        <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>
                        </xsl:if>

                            if(<xsl:if test="$inverted = 'true'" >!</xsl:if>(this.layerDistanceUtil.getDistance(<xsl:value-of select="$param1" />GDGameLayer, <xsl:value-of select="$param2" />GDGameLayer<xsl:value-of select="count(//objectsGroups) + count(//objects)" />) <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> <xsl:value-of select="$param3" />)) {

                                //this.logUtil.put(new StringMaker().append(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />).append("<xsl:if test="$inverted = 'true'" >!</xsl:if>").append(" d: ").append(this.layerDistanceUtil.getDistance(<xsl:value-of select="$param1" />GDGameLayer, <xsl:value-of select="$param2" />GDGameLayer<xsl:value-of select="count(//objectsGroups) + count(//objects)" />)).append(" lt ").append(<xsl:value-of select="$param3" />).toString(), this, this.commonStrings.PROCESS);

                                gameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />] = <xsl:value-of select="$param1" />GDGameLayer;
                                gameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id2]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id2]) + (count(//objectsGroups) + count(//objects))" />] = <xsl:value-of select="$param2" />GDGameLayer<xsl:value-of select="count(//objectsGroups) + count(//objects)" />;
                                <xsl:if test="$param1 != $param2">
                                    <!-- Later expressions read a distinct target through its ordinary object slot. -->
                                    gameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id2]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id2])" />] = <xsl:value-of select="$param2" />GDGameLayer<xsl:value-of select="count(//objectsGroups) + count(//objects)" />;
                                </xsl:if>

                                return true;
                            }

                        <xsl:call-template name="listEndings" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>
              
                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }

                        return false;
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

                    };

                    <xsl:if test="not(contains($forExtension, 'found'))" >
                    if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] != null) {
                        throw new RuntimeException("<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />");
                    }
                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] = NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
                    </xsl:if>

    </xsl:template>

</xsl:stylesheet>
