<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:import href="./GDInstructionLiteral.xsl" />

    <xsl:template name="objectStringValue">
        <xsl:choose>
            <xsl:when test="string-length(value) = 0">this.stringUtil.EMPTY_STRING</xsl:when>
            <xsl:when test="starts-with(value, '&quot;') and substring(value, string-length(value)) = '&quot;'"><xsl:value-of select="value"/></xsl:when>
            <xsl:otherwise>"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(value, '&#10;&#13;', '  ')"/></xsl:call-template>"</xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- Empty arrays do not declare an element type. A numeric push also promotes
         a default zero on a group member when the same group field is an array. -->
    <xsl:template name="objectNumericPush">
        <xsl:variable name="member" select="../name"/>
        <xsl:variable name="groups" select="../../objectsGroups[objects/name=$member]"/>
        <xsl:variable name="arrayMember" select="../../objects[name=$groups/objects/name]/variables[name=current()/name and type='array']"/>
        <xsl:if test="(type='array' or (type='number' and value=0 and $arrayMember)) and not(children[not(type='number')]) and
            ancestor::layouts[1]//actions[type/value='PushNumberToObjectVariable' and parameters[2]=current()/name and
            (parameters[1]=$member or parameters[1]=$groups/name)]">true</xsl:if>
    </xsl:template>

    <xsl:template name="variablesForGDObject" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="inherited" select="/.."/>

                    <xsl:for-each select="variables[not(name = $inherited/name)]" >
                        <xsl:variable name="pushAsArray"><xsl:call-template name="objectNumericPush"/></xsl:variable>
                        <xsl:if test="$pushAsArray='true'">
                    public double[] <xsl:value-of select="name"/> = {<xsl:for-each select="children"><xsl:value-of select="value"/>,</xsl:for-each>};
                        </xsl:if>
                        <xsl:variable name="name" ><xsl:call-template name="lower-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                    //Object - //variable - //<xsl:value-of select="type" /> - name=<xsl:value-of select="name" /> - value=<xsl:value-of select="value" />
                        <xsl:if test="type='structure' and children and not(children[type!='string']) and ancestor::layouts[1]//actions[type/value='SetStringObjectVariable' and parameters[1]=current()/../name and starts-with(parameters[2],concat(current()/name,'.'))]">
                    public final class GDObjectStructure<xsl:value-of select="name"/> {
                        private final StringUtil stringUtil = StringUtil.getInstance();
                            <xsl:for-each select="children">
                        public String <xsl:value-of select="name"/> = <xsl:call-template name="objectStringValue"/>;
                            </xsl:for-each>
                    }
                    public final GDObjectStructure<xsl:value-of select="name"/><xsl:text> </xsl:text><xsl:value-of select="name"/> = new GDObjectStructure<xsl:value-of select="name"/>();
                        </xsl:if>
                        <xsl:if test="type = 'string'" >
                            <xsl:variable name="assignedString" select="/game//actions[type/value='SetStringObjectVariable' and parameters[1]=current()/../name and parameters[2]=current()/name]"/>
                            <xsl:if test="number(value) != value or $assignedString" >
                    public String <xsl:value-of select="name" /> = <xsl:call-template name="objectStringValue"/>;
                            </xsl:if>
                            <xsl:if test="number(value) = value and not($assignedString)" >
                    //This is supposed to be a string
                    public float <xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="type = 'number' and not($pushAsArray='true')" >
                            <xsl:if test="contains($name, 'speed')" >
                    //TWB - speed hack
                                <xsl:if test="contains($name, '_speed')" >
                    public float <xsl:value-of select="name" /> = <xsl:value-of select="value" /> * GDConfig.getInstance().getScaleHack();
                                </xsl:if>
                                <xsl:if test="contains($name, 'speed') and not(contains($name, '_speed'))" >
                    <xsl:variable name="timeScaled" select="ancestor::layouts[1]//actions[type/value='SetNumberObjectVariable' and parameters[1]=current()/../name and parameters[2]=current()/name and contains(parameters[4],'TimeDelta(')]"/>
                    public <xsl:choose><xsl:when test="$timeScaled or number(value)!=floor(number(value)) or ancestor::layouts[1]/instances[name=current()/../name]/initialVariables[name=current()/name and type='number' and number(value)!=floor(number(value))]">double</xsl:when><xsl:otherwise>int</xsl:otherwise></xsl:choose><xsl:text> </xsl:text><xsl:value-of select="name" /> = <xsl:value-of select="value" /> * GDConfig.getInstance().getScaleHack();
                                </xsl:if>
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'MAX_VALUE') or contains($name, 'speed') or contains(name, 'score'))" >
                                <xsl:variable name="fractional" select="ancestor::layouts[1]//actions[(type/value = 'ModVarObjet' or type/value = 'SetNumberObjectVariable') and parameters[1] = current()/../name and parameters[2] = current()/name and (contains(parameters[4], 'RandomFloat') or contains(parameters[4], 'sqrt(') or contains(parameters[4], 'pow(') or (contains(parameters[4],'/') and ancestor::layouts[1]//conditions[type/value='ObjectTimer' and contains(parameters[3],current()/name)]) or (parameters[3]='+' and contains(parameters[4], ' / ') and ancestor::layouts[1]//actions[type/value='PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue' and parameters[3]=concat(current()/../name,'.',current()/name)]))]"/>
                    public <xsl:choose><xsl:when test="$fractional or number(value)!=floor(number(value)) or ancestor::layouts[1]/instances[name=current()/../name]/initialVariables[name=current()/name and type='number' and number(value)!=floor(number(value))]">double</xsl:when><xsl:otherwise>int</xsl:otherwise></xsl:choose><xsl:text> </xsl:text><xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                            <xsl:if test="contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'MAX_VALUE') or contains(name, 'score')" >
                                <xsl:if test="value != '9223372036854776000'" >
                    public long <xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                                </xsl:if>
                                <xsl:if test="value = '9223372036854776000'" >
                    //Long.MAX_VALUE = 9223372036854776000 GD does not like the real value 9223372036854775807L
                    public long <xsl:value-of select="name" /> = 9223372036854775807L;
                                </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="type = 'boolean'" >
                    public boolean <xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                        </xsl:if>
                        <xsl:if test="type = 'array' and not($pushAsArray='true')" >
                            <xsl:if test="contains(name, 'BoolArray')" >
                    public boolean[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                        <xsl:value-of select="value" />,
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="contains(name, 'IntArray')" >
                    public int[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                                <xsl:if test="contains(value, ';')" >
                        basicColorUtil.getARGB(255, <xsl:value-of select="translate(translate(value, '\&quot;', ''), ';', ',')" />),
                                </xsl:if>
                                <xsl:if test="not(contains(value, ';'))" >
                        <xsl:value-of select="value" />,
                                </xsl:if>
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="contains(name, 'LongArray')" >
                        public long[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                            <xsl:value-of select="value" />,
                            </xsl:for-each>
                        };
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'IntArray') or contains(name, 'LongArray') or contains(name, 'BoolArray'))" >
                    public int <xsl:value-of select="name" />Index = 0;
                    public String[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                        "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>",
                            </xsl:for-each>
                    };
                            </xsl:if>
                        </xsl:if>
                    </xsl:for-each>
    </xsl:template>
    
    <xsl:template name="variablesResetForGDObject" >
                    <xsl:for-each select="variables" >
                        <xsl:variable name="pushAsArray"><xsl:call-template name="objectNumericPush"/></xsl:variable>
                        <xsl:if test="$pushAsArray='true'">
                    this.<xsl:value-of select="name"/> = new double[] {<xsl:for-each select="children"><xsl:value-of select="value"/>,</xsl:for-each>};
                        </xsl:if>
                        <xsl:variable name="name" ><xsl:call-template name="lower-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                    //Object - //reset - //variable - //<xsl:value-of select="type" /> - name=<xsl:value-of select="name" /> - value=<xsl:value-of select="value" />
                        <xsl:if test="type='structure' and children and not(children[type!='string']) and ancestor::layouts[1]//actions[type/value='SetStringObjectVariable' and parameters[1]=current()/../name and starts-with(parameters[2],concat(current()/name,'.'))]">
                            <xsl:for-each select="children">
                    this.<xsl:value-of select="../name"/>.<xsl:value-of select="name"/> = <xsl:call-template name="objectStringValue"/>;
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:if test="type = 'string'" >
                            <xsl:variable name="assignedString" select="/game//actions[type/value='SetStringObjectVariable' and parameters[1]=current()/../name and parameters[2]=current()/name]"/>
                            <xsl:if test="number(value) != value or $assignedString" >
                    this.<xsl:value-of select="name" /> = <xsl:call-template name="objectStringValue"/>;
                            </xsl:if>
                            <xsl:if test="number(value) = value and not($assignedString)" >
                    //This is supposed to be a string
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="type = 'number' and not($pushAsArray='true')" >
                            <xsl:if test="contains(name, 'scale')" >
                    //Skip resetting scale
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'scale'))" >
                            <xsl:if test="contains($name, 'speed')" >
                    //TWB - speed hack
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" /> * GDConfig.getInstance().getScaleHack();
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'time') or contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'MAX_VALUE') or contains($name, 'speed'))" >
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                            <xsl:if test="contains(name, 'time') or contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'MAX_VALUE')" >
                                <xsl:if test="value != '9223372036854776000'" >
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                                </xsl:if>
                                <xsl:if test="value = '9223372036854776000'" >
                    //Long.MAX_VALUE = 9223372036854776000 GD does not like the real value 9223372036854775807L
                    this.<xsl:value-of select="name" /> = 9223372036854775807L;
                                </xsl:if>
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="type = 'boolean'" >
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                        </xsl:if>
                        <xsl:if test="type = 'array' and not($pushAsArray='true')" >
                            <xsl:if test="contains(name, 'BoolArray')" >
                    this.<xsl:value-of select="name" /> = new boolean[] {
                            <xsl:for-each select="children" >
                        "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>",
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="contains(name, 'IntArray')" >
                    this.<xsl:value-of select="name" /> = new int[] {
                            <xsl:for-each select="children" >
                                <xsl:if test="contains(value, ';')" >
                        basicColorUtil.getARGB(255, <xsl:value-of select="translate(translate(value, '\&quot;', ''), ';', ',')" />),
                                </xsl:if>
                                <xsl:if test="not(contains(value, ';'))" >
                        <xsl:value-of select="value" />,
                                </xsl:if>
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="contains(name, 'LongArray')" >
                    this.<xsl:value-of select="name" /> = new long[] {
                            <xsl:for-each select="children" >
                        <xsl:value-of select="value" />,
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'IntArray') or contains(name, 'LongArray') or contains(name, 'BoolArray'))" >
                    this.<xsl:value-of select="name" /> = new String[] {
                            <xsl:for-each select="children" >
                        "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>",
                            </xsl:for-each>
                    };
                            </xsl:if>
                        </xsl:if>
                    </xsl:for-each>
    </xsl:template>
    
    <xsl:template name="gdObject" >
        <xsl:param name="name" />
        <xsl:variable name="baseGroup" select="../objectsGroups[objects/name=$name][1]"/>
        <!-- The first member defines the generated fields. A nested group with
             the same first member inherits the outer group's entire schema. -->
        <xsl:variable name="subgroup" select="$baseGroup/following-sibling::objectsGroups[objects/name=$name and objects[1]/name=$baseGroup/objects[1]/name and not(objects[not(name=$baseGroup/objects/name)])][1]"/>
        <xsl:choose>
            <xsl:when test="$subgroup and not($baseGroup/preceding-sibling::objectsGroups[objects[1]/name=$baseGroup/objects[1]/name])"><xsl:value-of select="$subgroup/name"/></xsl:when>
            <xsl:when test="$baseGroup"><xsl:value-of select="$baseGroup/name"/></xsl:when>
            <xsl:otherwise>GDObject</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <xsl:template name="objectsClassPropertyGDObjects" >
        <xsl:param name="layoutIndex" />

        //ObjectsGroups - GDObject
        <xsl:for-each select="objectsGroups" >
        <xsl:variable name="leader" select="objects[1]/name"/>
        <xsl:variable name="outerGroup" select="preceding-sibling::objectsGroups[objects[1]/name=$leader][last()]"/>
        <xsl:variable name="inheritsSchema" select="$outerGroup and not(objects[not(name=$outerGroup/objects/name)])"/>
        public class <xsl:value-of select="name" /> extends <xsl:choose><xsl:when test="$inheritsSchema"><xsl:value-of select="$outerGroup/name"/></xsl:when><xsl:otherwise>GDObject</xsl:otherwise></xsl:choose> {

            private final StringUtil stringUtil = StringUtil.getInstance();
            private final TsUtil tsUtil = TsUtil.getInstance();

            public <xsl:value-of select="name" />(final int width, final int height, final String name, final String type) {
                super(width, height, name, type);
            }

            <xsl:if test="not($inheritsSchema)">
            <xsl:for-each select="objects" >
                <xsl:if test="position() = 1" >
                <xsl:variable name="objectName" select="name" />
                
            <xsl:for-each select="../../objects | /game/objects[not(name=current()/../../objects/name)]" >
                <xsl:variable name="name" select="name" />

                    <xsl:if test="name = $objectName" >
                    <xsl:call-template name="variablesForGDObject" >
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                    </xsl:if>

            </xsl:for-each>
                </xsl:if>
            </xsl:for-each>

            //objectsClassPropertyGDObjects
            @Override
            public void reset() {
            
            <xsl:for-each select="objects" >
                <xsl:if test="position() = 1" >
                <xsl:variable name="objectName" select="name" />
                
            <xsl:for-each select="../../objects | /game/objects[not(name=current()/../../objects/name)]" >
                <xsl:variable name="name" select="name" />
                
                <xsl:if test="name = $objectName" >
                    <xsl:call-template name="variablesResetForGDObject" />
                </xsl:if>

            </xsl:for-each>
                </xsl:if>
            </xsl:for-each>

                this.initialVariables.reset();
            }

            /*            
            public void setX(final int x) {
                //if(Math.abs(x) > 10000)
                this.logUtil.put(new StringMaker().append(" TWBx: ").append(x).toString(), this, this.commonStrings.PROCESS, new Exception());
                super.setX(x);
            }

            public void setY(final int y) {
                //if(Math.abs(y) > 10000)
                this.logUtil.put(new StringMaker().append(" TWBy: ").append(y).toString(), this, this.commonStrings.PROCESS, new Exception());
                super.setY(y);
            }
            */
            </xsl:if>
        }
        </xsl:for-each>
        
        //objects - all - //objectsClassPropertyGDObjects - START
        <xsl:for-each select="objects" >

            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>

            <xsl:if test="type != 'ParticleSystem::ParticleEmitter'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                <xsl:variable name="NAME" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                
                //Generic GDObject
                public final class <xsl:value-of select="name" /> extends <xsl:call-template name="gdObject" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template> 
                <xsl:variable name="behaviorIds" select="behaviors/*[substring(name(),string-length(name())-1)='Id' and number(.)=number(.)]"/>
                <!-- GWT cannot discover inherited fields through reflection. Use the same
                     group leader schema for named lookups as for Java field declarations. -->
                <xsl:variable name="hasObjectInObjectsGroups" select="../objectsGroups[objects/name=$name][1]"/>
                <xsl:variable name="baseMember" select="$hasObjectInObjectsGroups/objects[1]/name"/>
                <xsl:variable name="baseFields" select="../objects[name=$baseMember]/variables | /game/objects[name=$baseMember and not($baseMember=current()/../objects/name)]/variables"/>
                <xsl:variable name="objectFields" select="$baseFields | variables[not(name=$baseFields/name)]"/>
                <xsl:variable name="namedVariables" select="/game/properties/variablesByName = 'true' and ($objectFields[type='number' or type='string' or type='boolean' or type='array'] or $behaviorIds)"/>
                <xsl:variable name="joystick" select="type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'"/>
                <xsl:if test="$joystick or $namedVariables"> implements </xsl:if>
                <xsl:if test="$joystick">SoftJoystickInterface</xsl:if>
                <xsl:if test="$joystick and $namedVariables">, </xsl:if>
                <xsl:if test="$namedVariables">GDVariableNames</xsl:if>{
                    <xsl:if test="$namedVariables">
                        <!-- Exclude numeric placeholders promoted to arrays by a group push. -->
                        <xsl:variable name="arrayFields">
                            <xsl:for-each select="$objectFields[type='number']">
                                <xsl:variable name="push"><xsl:call-template name="objectNumericPush"/></xsl:variable>
                                <xsl:if test="$push='true'">,<xsl:value-of select="name"/>,</xsl:if>
                            </xsl:for-each>
                        </xsl:variable>
                        <xsl:call-template name="variablesByName">
                            <xsl:with-param name="fields" select="$objectFields"/>
                            <xsl:with-param name="excludedFields" select="string($arrayFields)"/>
                            <xsl:with-param name="implicitGet">
                                <xsl:for-each select="$behaviorIds">
                                    if (name.equals("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="concat(../name,'::',name())"/></xsl:call-template>")) { return <xsl:value-of select="number(.)"/>d; }
                                </xsl:for-each>
                                <xsl:for-each select="$objectFields[type='array' or contains(string($arrayFields),concat(',',name,','))]">
                                    if (name.equals("<xsl:value-of select="name"/>")) { return this.<xsl:value-of select="name"/>; }
                                </xsl:for-each>
                            </xsl:with-param>
                            <xsl:with-param name="implicitSet">
                                <xsl:for-each select="$objectFields[type='array' or contains(string($arrayFields),concat(',',name,','))]">
                                    <xsl:variable name="push"><xsl:call-template name="objectNumericPush"/></xsl:variable>
                                    <xsl:variable name="element">
                                        <xsl:choose>
                                            <xsl:when test="$push='true'">double</xsl:when>
                                            <xsl:when test="contains(name,'BoolArray')">boolean</xsl:when>
                                            <xsl:when test="contains(name,'IntArray')">int</xsl:when>
                                            <xsl:when test="contains(name,'LongArray')">long</xsl:when>
                                            <xsl:otherwise>String</xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:variable>
                                    if (name.equals("<xsl:value-of select="name"/>")) {
                                        if (!(value instanceof <xsl:value-of select="$element"/>[])) { return false; }
                                        this.<xsl:value-of select="name"/> = (<xsl:value-of select="$element"/>[]) value;
                                        return true;
                                    }
                                </xsl:for-each>
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:if>

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                    <xsl:if test="string(number($layoutIndex)) != 'NaN'">
                    private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                    </xsl:if>
                    private final StringUtil stringUtil = StringUtil.getInstance();
                    private final TsUtil tsUtil = TsUtil.getInstance();

                    <!-- Group classes inherit the first member's fields. Declare additional member-specific fields locally. -->
                    <xsl:if test="$hasObjectInObjectsGroups">
                        <xsl:call-template name="variablesForGDObject">
                            <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                            <xsl:with-param name="inherited" select="$baseFields"/>
                        </xsl:call-template>
                    </xsl:if>
                    <xsl:if test="not($hasObjectInObjectsGroups)" >

                        <xsl:call-template name="variablesForGDObject" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        </xsl:call-template>

                    //objectsClassPropertyGDObjects2
                    @Override
                    public void reset() {
                        <xsl:call-template name="variablesResetForGDObject" />
                    
                        this.initialVariables.reset();

                    }
                    </xsl:if>

                <xsl:if test="animations" >
                    //animations/directions/sprites/originPoint/x <xsl:value-of select="animations/directions/sprites/originPoint/x" />
                    //animations/directions/sprites/originPoint/y <xsl:value-of select="animations/directions/sprites/originPoint/y" />                    
                    public final String[] ANIMATION_NAMES = {
                <xsl:for-each select="animations" >
                    <xsl:variable name="animationName"><xsl:call-template name="javaAnimationConstant"/></xsl:variable>
                    <!-- Keep one entry per animation even when several names are empty. -->
                    <xsl:if test="string-length($animationName) = 0">new String(),</xsl:if>
                    <xsl:if test="string-length($animationName) > 0" >
                    <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$animationName" />,
                    </xsl:if>
                </xsl:for-each>
                    };                
                </xsl:if>

                    //type=<xsl:value-of select="type" />
                    public <xsl:value-of select="name" />(final int width, final int height, final String name) {
                        super(width, height, name, 
                    <xsl:if test="string-length(type) = 0 or type = 'TextObject::Text' or type = 'TextInput::TextInputObject' or type = 'PanelSpriteSlider::PanelSpriteSlider' or type = 'SelectBox::SelectBox'" >StringUtil.getInstance().EMPTY_STRING</xsl:if>
                    <xsl:if test="not(string-length(type) = 0 or type = 'TextObject::Text' or type = 'TextInput::TextInputObject' or type = 'PanelSpriteSlider::PanelSpriteSlider' or type = 'SelectBox::SelectBox')" >
<!--                        <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>-->
                        <xsl:choose>
                            <xsl:when test="$layoutIndex = 'Globals'">GDGameGlobals</xsl:when>
                            <xsl:otherwise>GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals</xsl:otherwise>
                        </xsl:choose>.getInstance().<xsl:call-template name="upper-case" >
                            <xsl:with-param name="text" >
                                <xsl:value-of select="translate(type, ':', '_')" />
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:if>
                    );
                    <xsl:for-each select="behaviors[type='Turret::Turret']">
                        this.configureTurret("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>",
                            <xsl:value-of select="sum(AngleMin)"/>, <xsl:value-of select="sum(AngleMax)"/>,
                            <xsl:choose><xsl:when test="SpeedMax"><xsl:value-of select="number(SpeedMax)"/></xsl:when><xsl:otherwise>360</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="Acceleration"><xsl:value-of select="number(Acceleration)"/></xsl:when><xsl:otherwise>1440</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="Deceleration"><xsl:value-of select="number(Deceleration)"/></xsl:when><xsl:otherwise>36000</xsl:otherwise></xsl:choose>,
                            <xsl:value-of select="not(Rotate='false' or Rotate='0')"/>);
                    </xsl:for-each>
                    <xsl:if test="gdVideoFrames &gt; 0 and gdVideoStrip &gt; 0 and gdVideoRate &gt; 0">
                        this.configureClip(<xsl:value-of select="number(gdVideoFrames)"/>, <xsl:value-of select="number(gdVideoStrip)"/>, <xsl:value-of select="number(gdVideoRate)"/>, <xsl:value-of select="gdVideoLoop='true'"/>, <xsl:choose><xsl:when test="number(gdVideoVolume)=number(gdVideoVolume)"><xsl:value-of select="number(gdVideoVolume)"/></xsl:when><xsl:otherwise>100</xsl:otherwise></xsl:choose>);
                    </xsl:if>
                    <xsl:if test="type='Sprite' and count(animations/directions/sprites)=count(animations) and animations/directions/sprites[points and hasCustomCollisionMask='true' and (originPoint/x!=0 or originPoint/y!=0)] and ancestor::layouts[1]//actions[type/value='Create' and contains(parameters[3],concat(current()/name,'.PointX('))]">
                        this.animationParts = new double[][][] {
                            <xsl:for-each select="animations">
                            {
                                <xsl:for-each select="directions/sprites[hasCustomCollisionMask='true']/customCollisionMask[count(array) &gt;= 3]">
                                    {<xsl:for-each select="array"><xsl:value-of select="x - ../../originPoint/x"/>,<xsl:value-of select="y - ../../originPoint/y"/>,</xsl:for-each>},
                                </xsl:for-each>
                            },
                            </xsl:for-each>
                        };
                    </xsl:if>
                    <xsl:if test="type='Sprite' and ancestor::layouts[1]//whileConditions[type/value='CollisionNP' and parameters[2]=ancestor::layouts[1]/objectsGroups/name]">
                        this.boxOriginX = <xsl:value-of select="sum(animations[1]/directions[1]/sprites[1]/originPoint/x)"/>;
                        this.boxOriginY = <xsl:value-of select="sum(animations[1]/directions[1]/sprites[1]/originPoint/y)"/>;
                    </xsl:if>
                    <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1 and name=ancestor::layouts[1]//actions[type/value='Create' and contains(parameters[3],'.PointX(')]/parameters[2]">
                        this.boxOriginX = <xsl:value-of select="sum(animations/directions/sprites/originPoint/x)"/>;
                        this.boxOriginY = <xsl:value-of select="sum(animations/directions/sprites/originPoint/y)"/>;
                    </xsl:if>
                    <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1">
                        <!-- A static platform's transparent sprite margins are not part of its event collision mask.
                             Keep the physics fixture independent from the source sprite's polygon. -->
                        <xsl:variable name="staticMask" select="behaviors[type='Physics2::Physics2Behavior' and bodyType='Static']
                            and not(../instances[name=current()/name and customSize='true'])"/>
                        <xsl:for-each select="animations/directions/sprites[hasCustomCollisionMask='true' and
                            ((count(customCollisionMask) &gt; 1 and originPoint/x=centerPoint/x and originPoint/y=centerPoint/y)
                            or ($staticMask and count(customCollisionMask)=1 and originPoint/x=0 and originPoint/y=0))]">
                            this.centeredParts = new double[][] {
                            <xsl:for-each select="customCollisionMask[count(array) &gt;= 3]">
                                {<xsl:for-each select="array"><xsl:value-of select="x - ../../originPoint/x"/>,<xsl:value-of select="y - ../../originPoint/y"/>,</xsl:for-each>},
                            </xsl:for-each>
                            };
                        </xsl:for-each>
                    </xsl:if>

                    <xsl:for-each select="behaviors" >
                        //Behavior name=<xsl:value-of select="name" /> as <xsl:value-of select="type" /> extraBorder=<xsl:value-of select="extraBorder" />
                        <xsl:if test="type = 'PathfindingBehavior::PathfindingBehavior'" >
                        this.behaviorArray[gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX] = gdBehaviorUtil.getInstance(gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX);
                        //Behaviors are enabled by default.
                        this.isBehaviorEnabledArray[gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX] = true;
                        this.hasBehaviorArray[gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX] = true;
                        </xsl:if>
                        <xsl:if test="type = 'DraggableBehavior::Draggable'" >
                        this.behaviorArray[gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX] = gdBehaviorUtil.getInstance(gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX);
                        //Behaviors are enabled by default.
                        this.isBehaviorEnabledArray[gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX] = true;
                        this.hasBehaviorArray[gdBehaviorUtil.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_BEHAVIOR_INDEX] = true;
                        </xsl:if>
                    </xsl:for-each>

                    <xsl:if test="$hasObjectInObjectsGroups" >
                    <xsl:for-each select="variables" >
                        <xsl:variable name="pushAsArray"><xsl:call-template name="objectNumericPush"/></xsl:variable>
                        <xsl:if test="$pushAsArray='true'">
                    this.<xsl:value-of select="name"/> = new double[] {<xsl:for-each select="children"><xsl:value-of select="value"/>,</xsl:for-each>};
                        </xsl:if>
                        <xsl:variable name="name" ><xsl:call-template name="lower-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                    //animations - //variable - //<xsl:value-of select="type" /> - name=<xsl:value-of select="name" /> - value=<xsl:value-of select="value" />
                        <xsl:if test="type = 'string'" >
                            <xsl:variable name="assignedString" select="/game//actions[type/value='SetStringObjectVariable' and parameters[1]=current()/../name and parameters[2]=current()/name]"/>
                            <xsl:if test="number(value) != value or $assignedString" >
                    this.<xsl:value-of select="name" /> = <xsl:call-template name="objectStringValue"/>;
                            </xsl:if>
                            <xsl:if test="number(value) = value and not($assignedString)" >
                    //This is supposed to be a string
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="type = 'number' and not($pushAsArray='true')" >
                            <xsl:if test="contains(name, 'scale')" >
                    //Skip resetting scale
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'scale'))" >
                            <xsl:if test="contains($name, 'speed')" >
                   //TWB - speed hack
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" /> * GDConfig.getInstance().getScaleHack();
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'MAX_VALUE') or contains($name, 'speed'))" >
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                            <xsl:if test="contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'MAX_VALUE')" >
                                <xsl:if test="value != '9223372036854776000'" >
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                                </xsl:if>
                                <xsl:if test="value = '9223372036854776000'" >
                    //Long.MAX_VALUE = 9223372036854776000 GD does not like the real value 9223372036854775807L
                    this.<xsl:value-of select="name" /> = 9223372036854775807L;
                                </xsl:if>
                            </xsl:if>
                            </xsl:if>
                         </xsl:if>
                        <xsl:if test="type = 'boolean'" >
                    this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                        </xsl:if>
                        <xsl:if test="type = 'array' and not($pushAsArray='true')" >
                            <xsl:if test="contains(name, 'BoolArray')" >
                    this.<xsl:value-of select="name" /> = new boolean[] {
                            <xsl:for-each select="children" >
                        "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>",
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="contains(name, 'IntArray')" >
                    this.<xsl:value-of select="name" /> = new int[] {
                            <xsl:for-each select="children" >
                        <xsl:value-of select="value" />,
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="contains(name, 'LongArray')" >
                    this.<xsl:value-of select="name" /> = new long[] {
                            <xsl:for-each select="children" >
                        <xsl:value-of select="value" />L,
                            </xsl:for-each>
                    };
                            </xsl:if>
                            <xsl:if test="not(contains(name, 'IntArray') or contains(name, 'LongArray') or contains(name, 'BoolArray'))" >
                    this.<xsl:value-of select="name" /> = new String[] {
                            <xsl:for-each select="children" >
                        "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>",
                            </xsl:for-each>
                    };
                            </xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                    </xsl:if>
                        
                    }

                    <xsl:if test="effects/name">
                    @Override
                    public boolean hasEffect(final String effectName) {
                        <xsl:for-each select="effects[name]">
                        if ("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(name, '&#13;&#10;', '  ')"/></xsl:call-template>".equals(effectName)) { return true; }
                        </xsl:for-each>
                        return false;
                    }
                    </xsl:if>

                    <xsl:if test="animations" >
                    @Override
                    public int animationFrameCount() {
                        <xsl:for-each select="animations">
                            <xsl:if test="not(useMultipleDirections='true') and count(directions)=1">
                        if (this.animation == <xsl:value-of select="position()-1"/>) { return <xsl:value-of select="count(directions/sprites)"/>; }
                            </xsl:if>
                        </xsl:for-each>
                        return 0;
                    }

                    @Override
                    <xsl:if test="animations[useMultipleDirections = 'true']">
                    public boolean usesMultipleDirections() {
                        <xsl:for-each select="animations">
                            <xsl:if test="useMultipleDirections = 'true'">
                        if (this.animation == <xsl:value-of select="position() - 1"/>) { return true; }
                            </xsl:if>
                        </xsl:for-each>
                        return false;
                    }

                    @Override
                    </xsl:if>
                    public boolean setAnimationByIndex(final int index) {
                        // GWT represents equal strings identically, so unnamed animations need a numeric path.
                        if (index <xsl:text disable-output-escaping="yes">&lt;</xsl:text> 0 || index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> this.ANIMATION_NAMES.length) { return false; }
                        if (this.animation == index) { return this.ANIMATION_NAMES.length == 1; }
                        this.animation = index;
                        return true;
                    }

                    @Override
                    public String getAnimationFromIndex(final int index) {
                        <xsl:variable name="hasAnimationWithName" >
                            <!-- Unnamed frames have distinct entries too. -->
                            <xsl:if test="count(animations) &gt; 1">found</xsl:if>
                            <xsl:for-each select="animations" >
                                <xsl:if test="string-length(name) > 0" >found</xsl:if>
                            </xsl:for-each>
                        </xsl:variable>
                        <xsl:if test="contains($hasAnimationWithName, 'found')" >
                        if (index <xsl:text disable-output-escaping="yes">&lt;</xsl:text> 0 || index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> this.ANIMATION_NAMES.length) {
                            return this.ANIMATION_NAMES[this.animation];
                        }
                        return this.ANIMATION_NAMES[index];
                        </xsl:if>
                        <xsl:if test="not(contains($hasAnimationWithName, 'found'))" >
                        return this.stringUtil.EMPTY_STRING;
                        </xsl:if>
                    }

                    @Override
                    public String getAnimation(final String animationName) {
                        final int size = this.ANIMATION_NAMES.length;
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            if(this.ANIMATION_NAMES[index] == animationName) {
                                //this.logUtil.put(animationName, this, "getAnimation");
                                return this.ANIMATION_NAMES[index];
                            }
                        }

                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            //TWB - This is slow please fix me.
                            if(this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                                //this.logUtil.put(animationName, this, "getAnimation");
                                return this.ANIMATION_NAMES[index];
                            }
                        }
                        
                        throw new RuntimeException(animationName);
                    }
                    
                    @Override
                    public boolean setAnimation(final String animationName) {
                        final int size = this.ANIMATION_NAMES.length;
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            if(this.ANIMATION_NAMES[index] == animationName) {
                                //this.logUtil.put(animationName, this, "setAnimation");
                                return this.setAnimationByIndex(index);
                            }
                        }
                        return false;
                    }
                    </xsl:if>
                    
                    <xsl:if test="animations/directions/sprites/originPoint/x = 0 and animations/directions/sprites/originPoint/y = 0" >
<!--                
                    public int Width(final Graphics graphics) {
                        return canvasWidth;
                    }
    
                    public int Height(final Graphics graphics) {
                        return canvasHeight;
                    }
-->
                    </xsl:if>
            
                    <xsl:if test="type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" >

                        <!-- A game without the extension itself uses its default dead zone -->
                        <xsl:if test="/game/properties/fingerControls = 'true' and not(//eventsFunctionsExtensions[name = 'SpriteMultitouchJoystick']/eventsBasedObjects/objects/behaviors)" >
                    private float deadZoneRadius = 0.4f / 2;
                        </xsl:if>
                        <xsl:for-each select="//eventsFunctionsExtensions" >
                        
                            <xsl:if test="name = 'SpriteMultitouchJoystick'" >
                                
                                <xsl:for-each select="eventsBasedObjects" >
                        
                                    <xsl:for-each select="objects" >
<!--
                    <name>Border</name>
                    <type>Sprite</type>
-->
                    //type=<xsl:value-of select="type" />
                        <xsl:for-each select="behaviors" >
                    //private String name = "<xsl:value-of select="name" />";
                    //private String joystickIdentifier = "<xsl:value-of select="JoystickIdentifier" />";
                    //private boolean floatingEnabled = <xsl:value-of select="FloatingEnabled" />;
                    //private int touchIndex = <xsl:value-of select="TouchIndex" />;
                    //private int touchId = <xsl:value-of select="TouchId" />;
                    //private int controllerIdentifier = <xsl:value-of select="ControllerIdentifier" />;
                    //private float joystickAngle = <xsl:value-of select="JoystickAngle" />;
                    //private float joystickForce = <xsl:value-of select="JoystickForce" />;
                    private float deadZoneRadius = <xsl:value-of select="DeadZoneRadius" />f / 2;
                        </xsl:for-each>
                                   </xsl:for-each>

                                </xsl:for-each>

                            </xsl:if>
                        
                        </xsl:for-each>

                    private int id;
                    private GPoint point = pointFactory.getInstance().ZERO_ZERO;
                    private float stickForceX = 0.0f;
                    private float stickForceY = 0.0f;

                    @Override
                    public void setId(final int id) {
                        this.id = id;
                    }
                    
                    @Override
                    public int getId() {
                        return this.id;
                    }

                    @Override
                    public void setPoint(final GPoint point) {
                        this.point = point;
                    }

                    @Override
                    public GPoint getPoint() {
                        return this.point;
                    }

                    @Override
                    public void setStickForceX(final float stickForceX) {
                        this.stickForceX = stickForceX;
                    }

                    @Override
                    public void setStickForceY(final float stickForceY) {
                        this.stickForceY = stickForceY;
                    }

                    @Override
                    public float StickForceX() {
                        return stickForceX;
                    }

                    @Override
                    public float StickForceY() {
                        return stickForceY;
                    }

                    public float DeadZoneRadius() {
                        return this.deadZoneRadius;
                    }
                    </xsl:if>
                    <xsl:if test="type='TankConfiguration::CombinedTank'">
                        <xsl:variable name="parts" select="/game/eventsFunctionsExtensions[name='TankConfiguration']/eventsBasedObjects"/>
                        <xsl:variable name="body" select="$parts[name='CombinedTank']"/>
                        <xsl:variable name="turret" select="$parts[name='TankTop']"/>
                        <xsl:variable name="joint" select="$body/instances[name='TankTop_Combined']"/>
                        <xsl:variable name="barrel" select="$turret/instances[name='TankCanon']"/>
                        <xsl:variable name="jointX" select="$joint/x + ($joint/width - ($body/areaMaxX - $body/areaMinX)) div 2"/>
                        <xsl:variable name="jointY" select="$joint/y + ($joint/height - ($body/areaMaxY - $body/areaMinY)) div 2"/>
                        <xsl:variable name="scaleX" select="$joint/width div ($turret/areaMaxX - $turret/areaMinX)"/>
                        <xsl:variable name="scaleY" select="$joint/height div ($turret/areaMaxY - $turret/areaMinY)"/>

                    // Planar projection of the nested turret for the legacy canvas.
                    private double aimHeading() {
                        return Math.toRadians(this.Angle() + (<xsl:value-of select="sum(content/TopRotation)"/>));
                    }

                    public double AimDirectionX() { return Math.cos(this.aimHeading()); }
                    public double AimDirectionY() { return Math.sin(this.aimHeading()); }

                    private double muzzleCoordinate(final boolean horizontal) {
                        final double heading = Math.toRadians(this.Angle());
                        final double elevation = Math.toRadians(<xsl:value-of select="sum(content/CannonAngle)"/>);
                        final double forward = (<xsl:value-of select="$barrel/x - $turret/areaMaxX div 2"/> + <xsl:value-of select="$barrel/width"/> * Math.cos(elevation)) * <xsl:value-of select="$scaleX"/>;
                        final double side = <xsl:value-of select="($barrel/y - $turret/areaMaxY div 2) * $scaleY"/>;
                        final double pivotX = <xsl:value-of select="$jointX"/>;
                        final double pivotY = <xsl:value-of select="$jointY"/>;
                        if (horizontal) {
                            return this.X() + pivotX * Math.cos(heading) - pivotY * Math.sin(heading)
                                    + forward * this.AimDirectionX() - side * this.AimDirectionY();
                        }
                        return this.Y() + pivotX * Math.sin(heading) + pivotY * Math.cos(heading)
                                + forward * this.AimDirectionY() + side * this.AimDirectionX();
                    }

                    public double MuzzleX() { return this.muzzleCoordinate(true); }
                    public double MuzzleY() { return this.muzzleCoordinate(false); }
                    </xsl:if>
                    <xsl:if test="type = 'Scrollbar::Scrollbar'" >
                    private int scrollPositionValue;
                    public void setScrollPosition(final int scrollPositionValue) {
                        this.scrollPositionValue = scrollPositionValue;
                    }
                    public int ScrollPosition() {
                        return this.scrollPositionValue;
                    }
                    </xsl:if>

                };

                class <xsl:value-of select="name" />GDObjectClassGDObjectFactory extends GDObjectFactory {

                    @Override
                    public GDObject get(final int width, final int height, final String name) {
                        return new <xsl:value-of select="name" />(width, height, name);
                    }

                };

                public final GDObjectFactory <xsl:value-of select="name" />GDObjectFactory = new <xsl:value-of select="name" />GDObjectClassGDObjectFactory();
                
            </xsl:if>
            <xsl:if test="type = 'ParticleSystem::ParticleEmitter'" >
                <xsl:variable name="stringValue" select="string" />

                //ParticleSystem::ParticleEmitter - GDObject
                public final class <xsl:value-of select="name" /> extends GDObject {

                    private final StringUtil stringUtil = StringUtil.getInstance();
                    private final TsUtil tsUtil = TsUtil.getInstance();

                    <xsl:if test="variables">
                        <xsl:call-template name="variablesForGDObject">
                            <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        </xsl:call-template>
                        @Override
                        public void reset() {
                            <xsl:call-template name="variablesResetForGDObject"/>
                            this.initialVariables.reset();
                        }
                    </xsl:if>

                    //public final StringMaker stringMaker = new StringMaker();

                    public <xsl:value-of select="name" />(final int width, final int height, final String name) {
                        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
                    }

                    @Override
                    public int Width(final Graphics graphics) {
                        return 0;
                    }

                    @Override
                    public int Height(final Graphics graphics) {
                        return 0;
                    }
                    
                    public String String() {
                        //return stringMaker.toString();
                        return stringUtil.EMPTY_STRING;
                    }
                };

                class <xsl:value-of select="name" />GDObjectClass2GDObjectFactory extends GDObjectFactory {

                    @Override
                    public GDObject get(final int width, final int height, final String name) {
                        return new <xsl:value-of select="name" />(width, height, name);
                    }

                };

                public final GDObjectFactory <xsl:value-of select="name" />GDObjectFactory = new <xsl:value-of select="name" />GDObjectClass2GDObjectFactory();

            </xsl:if>

        </xsl:for-each>
        //objects - all - //objectsClassPropertyGDObjects - END

    </xsl:template>

</xsl:stylesheet>
