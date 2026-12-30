<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17765" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18101" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="node18161" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="node18179" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="node18275" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="node18293" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18745" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node18830" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="node19447" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="node19507" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="node19531" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19603" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="node19710" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node19780" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="node19865" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="node20113" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node20403" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="node20577" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="node20683" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="node20869" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="node20955" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify

#GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
package org::allbinary::game::canvas::GDGameGlobals;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::canvas::GDGlobals';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDGameGlobals'-&gt;new() };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{gameLayerStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDGameLayerStrings'} // java::lang::Object::jload('org::allbinary::game::layer::GDGameLayerStrings'))-&gt;getInstance();
    $self-&gt;{highScoresHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresHelper2'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresHelper2'))-&gt;new();
    $self-&gt;{NODE_106} = 0;
    $self-&gt;{NODE_7074} = 1;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>} = 2;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>} = 3;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>} = 4;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>} = 5;
    $self-&gt;{PARAM_NODE_17138} = 6;
    $self-&gt;{PARAM_NODE_17140} = 7;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>} = 8;
    $self-&gt;{PARAM_NODE_17152} = 9;
    $self-&gt;{PARAM_NODE_17154} = 10;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>} = 11;
    $self-&gt;{PARAM_NODE_17166} = 12;
    $self-&gt;{PARAM_NODE_17169} = 13;
    $self-&gt;{PARAM_NODE_17172} = 14;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>} = 15;
    $self-&gt;{PARAM_NODE_17184} = 16;
    $self-&gt;{PARAM_NODE_17187} = 17;
    $self-&gt;{PARAM_NODE_17190} = 18;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>} = 19;
    $self-&gt;{PARAM_NODE_17202} = 20;
    $self-&gt;{PARAM_NODE_17205} = 21;
    $self-&gt;{PARAM_NODE_17208} = 22;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>} = 23;
    $self-&gt;{PARAM_NODE_17220} = 24;
    $self-&gt;{PARAM_NODE_17223} = 25;
    $self-&gt;{PARAM_NODE_17226} = 26;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>} = 27;
    $self-&gt;{PARAM_NODE_17238} = 28;
    $self-&gt;{PARAM_NODE_17241} = 29;
    $self-&gt;{PARAM_NODE_17244} = 30;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>} = 31;
    $self-&gt;{PARAM_NODE_17256} = 32;
    $self-&gt;{PARAM_NODE_17259} = 33;
    $self-&gt;{PARAM_NODE_17262} = 34;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>} = 35;
    $self-&gt;{PARAM_NODE_17274} = 36;
    $self-&gt;{PARAM_NODE_17277} = 37;
    $self-&gt;{PARAM_NODE_17280} = 38;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>} = 39;
    $self-&gt;{PARAM_NODE_17292} = 40;
    $self-&gt;{PARAM_NODE_17295} = 41;
    $self-&gt;{PARAM_NODE_17298} = 42;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>} = 43;
    $self-&gt;{PARAM_NODE_17310} = 44;
    $self-&gt;{PARAM_NODE_17313} = 45;
    $self-&gt;{PARAM_NODE_17316} = 46;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>} = 47;
    $self-&gt;{PARAM_NODE_17328} = 48;
    $self-&gt;{PARAM_NODE_17331} = 49;
    $self-&gt;{PARAM_NODE_17334} = 50;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>} = 51;
    $self-&gt;{PARAM_NODE_17346} = 52;
    $self-&gt;{PARAM_NODE_17349} = 53;
    $self-&gt;{PARAM_NODE_17352} = 54;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>} = 55;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>} = 56;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>} = 57;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>} = 58;
    $self-&gt;{PARAM_NODE_17429} = 59;
    $self-&gt;{PARAM_NODE_17432} = 60;
    $self-&gt;{PARAM_NODE_17435} = 61;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>} = 62;
    $self-&gt;{PARAM_NODE_17447} = 63;
    $self-&gt;{PARAM_NODE_17450} = 64;
    $self-&gt;{PARAM_NODE_17453} = 65;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>} = 66;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>} = 67;
    $self-&gt;{PARAM_NODE_17474} = 68;
    $self-&gt;{PARAM_NODE_17477} = 69;
    $self-&gt;{PARAM_NODE_17480} = 70;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>} = 71;
    $self-&gt;{PARAM_NODE_17492} = 72;
    $self-&gt;{PARAM_NODE_17495} = 73;
    $self-&gt;{PARAM_NODE_17498} = 74;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>} = 75;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>} = 76;
    $self-&gt;{PARAM_NODE_17519} = 77;
    $self-&gt;{PARAM_NODE_17522} = 78;
    $self-&gt;{PARAM_NODE_17525} = 79;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>} = 80;
    $self-&gt;{PARAM_NODE_17537} = 81;
    $self-&gt;{PARAM_NODE_17540} = 82;
    $self-&gt;{PARAM_NODE_17543} = 83;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>} = 84;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>} = 85;
    $self-&gt;{PARAM_NODE_17564} = 86;
    $self-&gt;{PARAM_NODE_17567} = 87;
    $self-&gt;{PARAM_NODE_17570} = 88;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>} = 89;
    $self-&gt;{PARAM_NODE_17582} = 90;
    $self-&gt;{PARAM_NODE_17585} = 91;
    $self-&gt;{PARAM_NODE_17588} = 92;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>} = 93;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>} = 94;
    $self-&gt;{NODE_17634} = 95;
    $self-&gt;{PARAM_NODE_17642} = 96;
    $self-&gt;{PARAM_NODE_17644} = 97;
    $self-&gt;{PARAM_NODE_17647} = 98;
    $self-&gt;{PARAM_NODE_17650} = 99;
    $self-&gt;{PARAM_NODE_17653} = 100;
    $self-&gt;{NODE_17658} = 101;
    $self-&gt;{NODE_17688} = 102;
    $self-&gt;{NODE_17699} = 103;
    $self-&gt;{PARAM_NODE_17707} = 104;
    $self-&gt;{PARAM_NODE_17709} = 105;
    $self-&gt;{PARAM_NODE_17712} = 106;
    $self-&gt;{PARAM_NODE_17715} = 107;
    $self-&gt;{PARAM_NODE_17718} = 108;
    $self-&gt;{NODE_17722} = 109;
    $self-&gt;{NODE_17727} = 110;
    $self-&gt;{PARAM_NODE_17735} = 111;
    $self-&gt;{PARAM_NODE_17738} = 112;
    $self-&gt;{PARAM_NODE_17741} = 113;
    $self-&gt;{PARAM_NODE_17744} = 114;
    $self-&gt;{NODE_17748} = 115;
    $self-&gt;{PARAM_NODE_17756} = 116;
    $self-&gt;{PARAM_NODE_17759} = 117;
    $self-&gt;{PARAM_NODE_17762} = 118;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>} = 119;
    $self-&gt;{NODE_17773} = 120;
    $self-&gt;{NODE_17778} = 121;
    $self-&gt;{PARAM_NODE_17786} = 122;
    $self-&gt;{PARAM_NODE_17789} = 123;
    $self-&gt;{PARAM_NODE_17792} = 124;
    $self-&gt;{NODE_17801} = 125;
    $self-&gt;{NODE_17831} = 126;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>} = 127;
    $self-&gt;{PARAM_NODE_17844} = 128;
    $self-&gt;{PARAM_NODE_17846} = 129;
    $self-&gt;{PARAM_NODE_17849} = 130;
    $self-&gt;{PARAM_NODE_17852} = 131;
    $self-&gt;{PARAM_NODE_17855} = 132;
    $self-&gt;{NODE_17859} = 133;
    $self-&gt;{NODE_17864} = 134;
    $self-&gt;{PARAM_NODE_17872} = 135;
    $self-&gt;{PARAM_NODE_17875} = 136;
    $self-&gt;{PARAM_NODE_17878} = 137;
    $self-&gt;{PARAM_NODE_17881} = 138;
    $self-&gt;{NODE_17885} = 139;
    $self-&gt;{PARAM_NODE_17893} = 140;
    $self-&gt;{PARAM_NODE_17896} = 141;
    $self-&gt;{PARAM_NODE_17899} = 142;
    $self-&gt;{PARAM_NODE_17902} = 143;
    $self-&gt;{NODE_17910} = 144;
    $self-&gt;{NODE_17915} = 145;
    $self-&gt;{PARAM_NODE_17923} = 146;
    $self-&gt;{PARAM_NODE_17926} = 147;
    $self-&gt;{PARAM_NODE_17929} = 148;
    $self-&gt;{NODE_17933} = 149;
    $self-&gt;{PARAM_NODE_17941} = 150;
    $self-&gt;{PARAM_NODE_17944} = 151;
    $self-&gt;{PARAM_NODE_17947} = 152;
    $self-&gt;{NODE_17956} = 153;
    $self-&gt;{NODE_17961} = 154;
    $self-&gt;{NODE_17979} = 155;
    $self-&gt;{NODE_17981} = 156;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>} = 157;
    $self-&gt;{PARAM_NODE_18013} = 158;
    $self-&gt;{PARAM_NODE_18015} = 159;
    $self-&gt;{PARAM_NODE_18018} = 160;
    $self-&gt;{PARAM_NODE_18021} = 161;
    $self-&gt;{PARAM_NODE_18024} = 162;
    $self-&gt;{NODE_18027} = 163;
    $self-&gt;{PARAM_NODE_18035} = 164;
    $self-&gt;{PARAM_NODE_18038} = 165;
    $self-&gt;{PARAM_NODE_18041} = 166;
    $self-&gt;{NODE_18045} = 167;
    $self-&gt;{PARAM_NODE_18053} = 168;
    $self-&gt;{PARAM_NODE_18055} = 169;
    $self-&gt;{PARAM_NODE_18058} = 170;
    $self-&gt;{PARAM_NODE_18061} = 171;
    $self-&gt;{PARAM_NODE_18064} = 172;
    $self-&gt;{NODE_18067} = 173;
    $self-&gt;{PARAM_NODE_18075} = 174;
    $self-&gt;{PARAM_NODE_18078} = 175;
    $self-&gt;{PARAM_NODE_18081} = 176;
    $self-&gt;{NODE_18085} = 177;
    $self-&gt;{PARAM_NODE_18093} = 178;
    $self-&gt;{PARAM_NODE_18095} = 179;
    $self-&gt;{PARAM_NODE_18098} = 180;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>} = 181;
    $self-&gt;{PARAM_NODE_18104} = 182;
    $self-&gt;{NODE_18107} = 183;
    $self-&gt;{PARAM_NODE_18115} = 184;
    $self-&gt;{PARAM_NODE_18118} = 185;
    $self-&gt;{PARAM_NODE_18121} = 186;
    $self-&gt;{NODE_18127} = 187;
    $self-&gt;{NODE_18132} = 188;
    $self-&gt;{PARAM_NODE_18140} = 189;
    $self-&gt;{PARAM_NODE_18143} = 190;
    $self-&gt;{PARAM_NODE_18146} = 191;
    $self-&gt;{NODE_18150} = 192;
    $self-&gt;{PARAM_NODE_18158} = 193;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>} = 194;
    $self-&gt;{PARAM_NODE_18164} = 195;
    $self-&gt;{NODE_18168} = 196;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    $self-&gt;{PARAM_NODE_18176} = 197;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>} = 198;
    $self-&gt;{PARAM_NODE_18182} = 199;
    $self-&gt;{NODE_18188} = 200;
    $self-&gt;{NODE_18211} = 201;
    $self-&gt;{NODE_18241} = 202;
    $self-&gt;{NODE_18246} = 203;
    $self-&gt;{NODE_18264} = 204;
    $self-&gt;{PARAM_NODE_18272} = 205;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>} = 206;
    $self-&gt;{PARAM_NODE_18278} = 207;
    $self-&gt;{NODE_18282} = 208;
    $self-&gt;{PARAM_NODE_18290} = 209;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>} = 210;
    $self-&gt;{PARAM_NODE_18296} = 211;
    $self-&gt;{NODE_18301} = 212;
    $self-&gt;{NODE_18306} = 213;
    $self-&gt;{NODE_18324} = 214;
    $self-&gt;{PARAM_NODE_18332} = 215;
    $self-&gt;{PARAM_NODE_18334} = 216;
    $self-&gt;{NODE_18338} = 217;
    $self-&gt;{PARAM_NODE_18346} = 218;
    $self-&gt;{NODE_18350} = 219;
    $self-&gt;{PARAM_NODE_18358} = 220;
    $self-&gt;{NODE_18362} = 221;
    $self-&gt;{PARAM_NODE_18370} = 222;
    $self-&gt;{NODE_18375} = 223;
    $self-&gt;{NODE_18380} = 224;
    $self-&gt;{NODE_18397} = 225;
    $self-&gt;{NODE_18402} = 226;
    $self-&gt;{PARAM_NODE_18410} = 227;
    $self-&gt;{PARAM_NODE_18413} = 228;
    $self-&gt;{PARAM_NODE_18416} = 229;
    $self-&gt;{NODE_18420} = 230;
    $self-&gt;{PARAM_NODE_18428} = 231;
    $self-&gt;{PARAM_NODE_18431} = 232;
    $self-&gt;{PARAM_NODE_18434} = 233;
    $self-&gt;{NODE_18438} = 234;
    $self-&gt;{PARAM_NODE_18446} = 235;
    $self-&gt;{PARAM_NODE_18449} = 236;
    $self-&gt;{PARAM_NODE_18452} = 237;
    $self-&gt;{NODE_18456} = 238;
    $self-&gt;{NODE_18461} = 239;
    $self-&gt;{NODE_18463} = 240;
    $self-&gt;{NODE_18481} = 241;
    $self-&gt;{NODE_18506} = 242;
    $self-&gt;{PARAM_NODE_18514} = 243;
    $self-&gt;{PARAM_NODE_18516} = 244;
    $self-&gt;{PARAM_NODE_18519} = 245;
    $self-&gt;{PARAM_NODE_18522} = 246;
    $self-&gt;{PARAM_NODE_18525} = 247;
    $self-&gt;{NODE_18528} = 248;
    $self-&gt;{PARAM_NODE_18536} = 249;
    $self-&gt;{PARAM_NODE_18539} = 250;
    $self-&gt;{PARAM_NODE_18542} = 251;
    $self-&gt;{NODE_18551} = 252;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>} = 253;
    $self-&gt;{PARAM_NODE_18564} = 254;
    $self-&gt;{PARAM_NODE_18567} = 255;
    $self-&gt;{PARAM_NODE_18570} = 256;
    $self-&gt;{NODE_18574} = 257;
    $self-&gt;{PARAM_NODE_18582} = 258;
    $self-&gt;{PARAM_NODE_18585} = 259;
    $self-&gt;{PARAM_NODE_18588} = 260;
    $self-&gt;{NODE_18592} = 261;
    $self-&gt;{PARAM_NODE_18600} = 262;
    $self-&gt;{PARAM_NODE_18603} = 263;
    $self-&gt;{PARAM_NODE_18606} = 264;
    $self-&gt;{NODE_18610} = 265;
    $self-&gt;{NODE_18615} = 266;
    $self-&gt;{NODE_18617} = 267;
    $self-&gt;{NODE_18635} = 268;
    $self-&gt;{NODE_18660} = 269;
    $self-&gt;{PARAM_NODE_18668} = 270;
    $self-&gt;{PARAM_NODE_18670} = 271;
    $self-&gt;{PARAM_NODE_18673} = 272;
    $self-&gt;{PARAM_NODE_18676} = 273;
    $self-&gt;{PARAM_NODE_18679} = 274;
    $self-&gt;{NODE_18682} = 275;
    $self-&gt;{PARAM_NODE_18690} = 276;
    $self-&gt;{PARAM_NODE_18693} = 277;
    $self-&gt;{PARAM_NODE_18696} = 278;
    $self-&gt;{NODE_18701} = 279;
    $self-&gt;{NODE_18711} = 280;
    $self-&gt;{NODE_18716} = 281;
    $self-&gt;{PARAM_NODE_18724} = 282;
    $self-&gt;{PARAM_NODE_18727} = 283;
    $self-&gt;{PARAM_NODE_18730} = 284;
    $self-&gt;{NODE_18734} = 285;
    $self-&gt;{PARAM_NODE_18742} = 286;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>} = 287;
    $self-&gt;{PARAM_NODE_18748} = 288;
    $self-&gt;{NODE_18752} = 289;
    $self-&gt;{PARAM_NODE_18760} = 290;
    $self-&gt;{PARAM_NODE_18763} = 291;
    $self-&gt;{PARAM_NODE_18766} = 292;
    $self-&gt;{NODE_18770} = 293;
    $self-&gt;{NODE_18775} = 294;
    $self-&gt;{NODE_18777} = 295;
    $self-&gt;{NODE_18795} = 296;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>} = 297;
    $self-&gt;{PARAM_NODE_18828} = 298;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>} = 299;
    $self-&gt;{PARAM_NODE_18833} = 300;
    $self-&gt;{PARAM_NODE_18836} = 301;
    $self-&gt;{PARAM_NODE_18839} = 302;
    $self-&gt;{NODE_18842} = 303;
    $self-&gt;{PARAM_NODE_18850} = 304;
    $self-&gt;{PARAM_NODE_18853} = 305;
    $self-&gt;{PARAM_NODE_18856} = 306;
    $self-&gt;{NODE_18860} = 307;
    $self-&gt;{PARAM_NODE_18868} = 308;
    $self-&gt;{PARAM_NODE_18870} = 309;
    $self-&gt;{PARAM_NODE_18873} = 310;
    $self-&gt;{PARAM_NODE_18876} = 311;
    $self-&gt;{PARAM_NODE_18879} = 312;
    $self-&gt;{PARAM_NODE_18882} = 313;
    $self-&gt;{NODE_18890} = 314;
    $self-&gt;{NODE_18895} = 315;
    $self-&gt;{PARAM_NODE_18903} = 316;
    $self-&gt;{PARAM_NODE_18905} = 317;
    $self-&gt;{NODE_18909} = 318;
    $self-&gt;{PARAM_NODE_18917} = 319;
    $self-&gt;{PARAM_NODE_18919} = 320;
    $self-&gt;{PARAM_NODE_18922} = 321;
    $self-&gt;{PARAM_NODE_18925} = 322;
    $self-&gt;{PARAM_NODE_18928} = 323;
    $self-&gt;{PARAM_NODE_18931} = 324;
    $self-&gt;{NODE_18935} = 325;
    $self-&gt;{NODE_18965} = 326;
    $self-&gt;{NODE_18970} = 327;
    $self-&gt;{NODE_18975} = 328;
    $self-&gt;{NODE_18993} = 329;
    $self-&gt;{PARAM_NODE_19001} = 330;
    $self-&gt;{PARAM_NODE_19004} = 331;
    $self-&gt;{PARAM_NODE_19007} = 332;
    $self-&gt;{NODE_19011} = 333;
    $self-&gt;{PARAM_NODE_19019} = 334;
    $self-&gt;{PARAM_NODE_19022} = 335;
    $self-&gt;{PARAM_NODE_19025} = 336;
    $self-&gt;{NODE_19029} = 337;
    $self-&gt;{NODE_19034} = 338;
    $self-&gt;{NODE_19052} = 339;
    $self-&gt;{PARAM_NODE_19060} = 340;
    $self-&gt;{PARAM_NODE_19063} = 341;
    $self-&gt;{PARAM_NODE_19066} = 342;
    $self-&gt;{NODE_19072} = 343;
    $self-&gt;{NODE_19077} = 344;
    $self-&gt;{NODE_19095} = 345;
    $self-&gt;{PARAM_NODE_19103} = 346;
    $self-&gt;{PARAM_NODE_19106} = 347;
    $self-&gt;{PARAM_NODE_19109} = 348;
    $self-&gt;{NODE_19113} = 349;
    $self-&gt;{PARAM_NODE_19121} = 350;
    $self-&gt;{PARAM_NODE_19124} = 351;
    $self-&gt;{PARAM_NODE_19127} = 352;
    $self-&gt;{NODE_19136} = 353;
    $self-&gt;{NODE_19166} = 354;
    $self-&gt;{NODE_19171} = 355;
    $self-&gt;{NODE_19190} = 356;
    $self-&gt;{PARAM_NODE_19198} = 357;
    $self-&gt;{PARAM_NODE_19201} = 358;
    $self-&gt;{NODE_19206} = 359;
    $self-&gt;{NODE_19236} = 360;
    $self-&gt;{NODE_19241} = 361;
    $self-&gt;{NODE_19259} = 362;
    $self-&gt;{PARAM_NODE_19267} = 363;
    $self-&gt;{PARAM_NODE_19270} = 364;
    $self-&gt;{PARAM_NODE_19273} = 365;
    $self-&gt;{NODE_19277} = 366;
    $self-&gt;{PARAM_NODE_19285} = 367;
    $self-&gt;{PARAM_NODE_19288} = 368;
    $self-&gt;{PARAM_NODE_19291} = 369;
    $self-&gt;{NODE_19296} = 370;
    $self-&gt;{NODE_19301} = 371;
    $self-&gt;{NODE_19319} = 372;
    $self-&gt;{PARAM_NODE_19327} = 373;
    $self-&gt;{PARAM_NODE_19330} = 374;
    $self-&gt;{PARAM_NODE_19333} = 375;
    $self-&gt;{NODE_19337} = 376;
    $self-&gt;{PARAM_NODE_19345} = 377;
    $self-&gt;{PARAM_NODE_19348} = 378;
    $self-&gt;{PARAM_NODE_19351} = 379;
    $self-&gt;{NODE_19356} = 380;
    $self-&gt;{NODE_19361} = 381;
    $self-&gt;{NODE_19379} = 382;
    $self-&gt;{PARAM_NODE_19387} = 383;
    $self-&gt;{PARAM_NODE_19390} = 384;
    $self-&gt;{PARAM_NODE_19393} = 385;
    $self-&gt;{NODE_19397} = 386;
    $self-&gt;{PARAM_NODE_19405} = 387;
    $self-&gt;{PARAM_NODE_19408} = 388;
    $self-&gt;{PARAM_NODE_19411} = 389;
    $self-&gt;{NODE_19416} = 390;
    $self-&gt;{NODE_19421} = 391;
    $self-&gt;{NODE_19439} = 392;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>} = 393;
    $self-&gt;{PARAM_NODE_19450} = 394;
    $self-&gt;{PARAM_NODE_19453} = 395;
    $self-&gt;{NODE_19457} = 396;
    $self-&gt;{PARAM_NODE_19465} = 397;
    $self-&gt;{PARAM_NODE_19468} = 398;
    $self-&gt;{PARAM_NODE_19471} = 399;
    $self-&gt;{NODE_19476} = 400;
    $self-&gt;{NODE_19481} = 401;
    $self-&gt;{NODE_19499} = 402;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>} = 403;
    $self-&gt;{PARAM_NODE_19510} = 404;
    $self-&gt;{PARAM_NODE_19513} = 405;
    $self-&gt;{NODE_19517} = 406;
    $self-&gt;{PARAM_NODE_19525} = 407;
    $self-&gt;{PARAM_NODE_19528} = 408;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>} = 409;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>} = 410;
    $self-&gt;{NODE_19559} = 411;
    $self-&gt;{NODE_19564} = 412;
    $self-&gt;{NODE_19578} = 413;
    $self-&gt;{PARAM_NODE_19586} = 414;
    $self-&gt;{PARAM_NODE_19588} = 415;
    $self-&gt;{NODE_19592} = 416;
    $self-&gt;{PARAM_NODE_19600} = 417;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>} = 418;
    $self-&gt;{NODE_19606} = 419;
    $self-&gt;{PARAM_NODE_19614} = 420;
    $self-&gt;{PARAM_NODE_19617} = 421;
    $self-&gt;{NODE_19620} = 422;
    $self-&gt;{PARAM_NODE_19628} = 423;
    $self-&gt;{PARAM_NODE_19631} = 424;
    $self-&gt;{NODE_19634} = 425;
    $self-&gt;{PARAM_NODE_19642} = 426;
    $self-&gt;{PARAM_NODE_19645} = 427;
    $self-&gt;{PARAM_NODE_19648} = 428;
    $self-&gt;{NODE_19652} = 429;
    $self-&gt;{NODE_19657} = 430;
    $self-&gt;{NODE_19676} = 431;
    $self-&gt;{NODE_19681} = 432;
    $self-&gt;{NODE_19699} = 433;
    $self-&gt;{PARAM_NODE_19707} = 434;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>} = 435;
    $self-&gt;{PARAM_NODE_19713} = 436;
    $self-&gt;{NODE_19719} = 437;
    $self-&gt;{NODE_19724} = 438;
    $self-&gt;{NODE_19743} = 439;
    $self-&gt;{NODE_19748} = 440;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>} = 441;
    $self-&gt;{PARAM_NODE_19774} = 442;
    $self-&gt;{PARAM_NODE_19777} = 443;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>} = 444;
    $self-&gt;{NODE_19786} = 445;
    $self-&gt;{NODE_19791} = 446;
    $self-&gt;{NODE_19810} = 447;
    $self-&gt;{NODE_19815} = 448;
    $self-&gt;{NODE_19833} = 449;
    $self-&gt;{PARAM_NODE_19841} = 450;
    $self-&gt;{PARAM_NODE_19843} = 451;
    $self-&gt;{PARAM_NODE_19846} = 452;
    $self-&gt;{PARAM_NODE_19849} = 453;
    $self-&gt;{PARAM_NODE_19852} = 454;
    $self-&gt;{NODE_19855} = 455;
    $self-&gt;{PARAM_NODE_19863} = 456;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>} = 457;
    $self-&gt;{PARAM_NODE_19868} = 458;
    $self-&gt;{PARAM_NODE_19871} = 459;
    $self-&gt;{PARAM_NODE_19874} = 460;
    $self-&gt;{PARAM_NODE_19877} = 461;
    $self-&gt;{NODE_19883} = 462;
    $self-&gt;{NODE_19906} = 463;
    $self-&gt;{NODE_19911} = 464;
    $self-&gt;{NODE_19925} = 465;
    $self-&gt;{NODE_19930} = 466;
    $self-&gt;{NODE_19948} = 467;
    $self-&gt;{PARAM_NODE_19956} = 468;
    $self-&gt;{PARAM_NODE_19959} = 469;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    $self-&gt;{PARAM_NODE_19962} = 470;
    $self-&gt;{NODE_19968} = 471;
    $self-&gt;{NODE_19973} = 472;
    $self-&gt;{NODE_19987} = 473;
    $self-&gt;{NODE_19992} = 474;
    $self-&gt;{NODE_20010} = 475;
    $self-&gt;{PARAM_NODE_20018} = 476;
    $self-&gt;{PARAM_NODE_20021} = 477;
    $self-&gt;{PARAM_NODE_20024} = 478;
    $self-&gt;{NODE_20030} = 479;
    $self-&gt;{NODE_20035} = 480;
    $self-&gt;{NODE_20049} = 481;
    $self-&gt;{NODE_20054} = 482;
    $self-&gt;{NODE_20072} = 483;
    $self-&gt;{PARAM_NODE_20080} = 484;
    $self-&gt;{PARAM_NODE_20082} = 485;
    $self-&gt;{PARAM_NODE_20085} = 486;
    $self-&gt;{PARAM_NODE_20088} = 487;
    $self-&gt;{PARAM_NODE_20091} = 488;
    $self-&gt;{NODE_20094} = 489;
    $self-&gt;{PARAM_NODE_20102} = 490;
    $self-&gt;{PARAM_NODE_20104} = 491;
    $self-&gt;{PARAM_NODE_20107} = 492;
    $self-&gt;{PARAM_NODE_20110} = 493;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>} = 494;
    $self-&gt;{PARAM_NODE_20116} = 495;
    $self-&gt;{NODE_20121} = 496;
    $self-&gt;{NODE_20144} = 497;
    $self-&gt;{NODE_20149} = 498;
    $self-&gt;{NODE_20168} = 499;
    $self-&gt;{PARAM_NODE_20176} = 500;
    $self-&gt;{PARAM_NODE_20179} = 501;
    $self-&gt;{NODE_20182} = 502;
    $self-&gt;{PARAM_NODE_20190} = 503;
    $self-&gt;{PARAM_NODE_20193} = 504;
    $self-&gt;{NODE_20196} = 505;
    $self-&gt;{PARAM_NODE_20204} = 506;
    $self-&gt;{PARAM_NODE_20207} = 507;
    $self-&gt;{PARAM_NODE_20210} = 508;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>} = 509;
    $self-&gt;{PARAM_NODE_20222} = 510;
    $self-&gt;{PARAM_NODE_20225} = 511;
    $self-&gt;{PARAM_NODE_20228} = 512;
    $self-&gt;{NODE_20232} = 513;
    $self-&gt;{PARAM_NODE_20240} = 514;
    $self-&gt;{PARAM_NODE_20242} = 515;
    $self-&gt;{PARAM_NODE_20245} = 516;
    $self-&gt;{PARAM_NODE_20248} = 517;
    $self-&gt;{PARAM_NODE_20251} = 518;
    $self-&gt;{PARAM_NODE_20254} = 519;
    $self-&gt;{NODE_20258} = 520;
    $self-&gt;{NODE_20263} = 521;
    $self-&gt;{NODE_20282} = 522;
    $self-&gt;{PARAM_NODE_20290} = 523;
    $self-&gt;{PARAM_NODE_20293} = 524;
    $self-&gt;{NODE_20296} = 525;
    $self-&gt;{PARAM_NODE_20304} = 526;
    $self-&gt;{PARAM_NODE_20307} = 527;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>} = 528;
    $self-&gt;{PARAM_NODE_20318} = 529;
    $self-&gt;{PARAM_NODE_20321} = 530;
    $self-&gt;{PARAM_NODE_20324} = 531;
    $self-&gt;{NODE_20328} = 532;
    $self-&gt;{PARAM_NODE_20336} = 533;
    $self-&gt;{PARAM_NODE_20338} = 534;
    $self-&gt;{PARAM_NODE_20341} = 535;
    $self-&gt;{PARAM_NODE_20344} = 536;
    $self-&gt;{PARAM_NODE_20347} = 537;
    $self-&gt;{PARAM_NODE_20350} = 538;
    $self-&gt;{NODE_20354} = 539;
    $self-&gt;{NODE_20359} = 540;
    $self-&gt;{NODE_20378} = 541;
    $self-&gt;{PARAM_NODE_20386} = 542;
    $self-&gt;{PARAM_NODE_20389} = 543;
    $self-&gt;{NODE_20392} = 544;
    $self-&gt;{PARAM_NODE_20400} = 545;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>} = 546;
    $self-&gt;{NODE_20406} = 547;
    $self-&gt;{PARAM_NODE_20414} = 548;
    $self-&gt;{PARAM_NODE_20416} = 549;
    $self-&gt;{PARAM_NODE_20419} = 550;
    $self-&gt;{PARAM_NODE_20422} = 551;
    $self-&gt;{PARAM_NODE_20425} = 552;
    $self-&gt;{PARAM_NODE_20428} = 553;
    $self-&gt;{NODE_20432} = 554;
    $self-&gt;{NODE_20437} = 555;
    $self-&gt;{PARAM_NODE_20445} = 556;
    $self-&gt;{PARAM_NODE_20448} = 557;
    $self-&gt;{PARAM_NODE_20451} = 558;
    $self-&gt;{NODE_20455} = 559;
    $self-&gt;{NODE_20460} = 560;
    $self-&gt;{NODE_20478} = 561;
    $self-&gt;{PARAM_NODE_20486} = 562;
    $self-&gt;{PARAM_NODE_20489} = 563;
    $self-&gt;{NODE_20497} = 564;
    $self-&gt;{NODE_20520} = 565;
    $self-&gt;{NODE_20525} = 566;
    $self-&gt;{PARAM_NODE_20533} = 567;
    $self-&gt;{PARAM_NODE_20536} = 568;
    $self-&gt;{PARAM_NODE_20539} = 569;
    $self-&gt;{NODE_20543} = 570;
    $self-&gt;{NODE_20548} = 571;
    $self-&gt;{NODE_20566} = 572;
    $self-&gt;{PARAM_NODE_20574} = 573;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>} = 574;
    $self-&gt;{NODE_20580} = 575;
    $self-&gt;{PARAM_NODE_20588} = 576;
    $self-&gt;{PARAM_NODE_20591} = 577;
    $self-&gt;{PARAM_NODE_20594} = 578;
    $self-&gt;{NODE_20603} = 579;
    $self-&gt;{NODE_20608} = 580;
    $self-&gt;{NODE_20627} = 581;
    $self-&gt;{PARAM_NODE_20635} = 582;
    $self-&gt;{PARAM_NODE_20638} = 583;
    $self-&gt;{NODE_20641} = 584;
    $self-&gt;{PARAM_NODE_20649} = 585;
    $self-&gt;{PARAM_NODE_20652} = 586;
    $self-&gt;{NODE_20655} = 587;
    $self-&gt;{PARAM_NODE_20663} = 588;
    $self-&gt;{PARAM_NODE_20666} = 589;
    $self-&gt;{PARAM_NODE_20669} = 590;
    $self-&gt;{NODE_20673} = 591;
    $self-&gt;{PARAM_NODE_20681} = 592;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>} = 593;
    $self-&gt;{PARAM_NODE_20686} = 594;
    $self-&gt;{PARAM_NODE_20689} = 595;
    $self-&gt;{PARAM_NODE_20692} = 596;
    $self-&gt;{PARAM_NODE_20695} = 597;
    $self-&gt;{NODE_20699} = 598;
    $self-&gt;{NODE_20722} = 599;
    $self-&gt;{NODE_20727} = 600;
    $self-&gt;{NODE_20744} = 601;
    $self-&gt;{NODE_20749} = 602;
    $self-&gt;{NODE_20767} = 603;
    $self-&gt;{PARAM_NODE_20775} = 604;
    $self-&gt;{PARAM_NODE_20777} = 605;
    $self-&gt;{PARAM_NODE_20780} = 606;
    $self-&gt;{PARAM_NODE_20783} = 607;
    $self-&gt;{PARAM_NODE_20786} = 608;
    $self-&gt;{NODE_20789} = 609;
    $self-&gt;{PARAM_NODE_20797} = 610;
    $self-&gt;{PARAM_NODE_20799} = 611;
    $self-&gt;{NODE_20805} = 612;
    $self-&gt;{NODE_20810} = 613;
    $self-&gt;{PARAM_NODE_20818} = 614;
    $self-&gt;{PARAM_NODE_20821} = 615;
    $self-&gt;{PARAM_NODE_20824} = 616;
    $self-&gt;{NODE_20828} = 617;
    $self-&gt;{NODE_20833} = 618;
    $self-&gt;{NODE_20847} = 619;
    $self-&gt;{PARAM_NODE_20855} = 620;
    $self-&gt;{PARAM_NODE_20857} = 621;
    $self-&gt;{PARAM_NODE_20860} = 622;
    $self-&gt;{PARAM_NODE_20863} = 623;
    $self-&gt;{PARAM_NODE_20866} = 624;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>} = 625;
    $self-&gt;{NODE_20877} = 626;
    $self-&gt;{NODE_20882} = 627;
    $self-&gt;{NODE_20901} = 628;
    $self-&gt;{PARAM_NODE_20909} = 629;
    $self-&gt;{PARAM_NODE_20912} = 630;
    $self-&gt;{NODE_20915} = 631;
    $self-&gt;{PARAM_NODE_20923} = 632;
    $self-&gt;{PARAM_NODE_20926} = 633;
    $self-&gt;{NODE_20929} = 634;
    $self-&gt;{PARAM_NODE_20937} = 635;
    $self-&gt;{PARAM_NODE_20940} = 636;
    $self-&gt;{PARAM_NODE_20943} = 637;
    $self-&gt;{NODE_20947} = 638;
    $self-&gt;{PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>} = 639;
    $self-&gt;{PARAM_NODE_20958} = 640;
    $self-&gt;{PARAM_NODE_20961} = 641;
    $self-&gt;{NODE_20965} = 642;
    $self-&gt;{PARAM_NODE_20973} = 643;
    $self-&gt;{PARAM_NODE_20975} = 644;
    $self-&gt;{PARAM_NODE_20978} = 645;
    $self-&gt;{PARAM_NODE_20981} = 646;
    $self-&gt;{PARAM_NODE_20984} = 647;
    $self-&gt;{PARAM_NODE_20987} = 648;
    $self-&gt;{NODE_20991} = 649;
    $self-&gt;{NODE_21014} = 650;
    $self-&gt;{NODE_21019} = 651;
    $self-&gt;{NODE_21037} = 652;
    $self-&gt;{PARAM_NODE_21045} = 653;
    $self-&gt;{PARAM_NODE_21047} = 654;
    $self-&gt;{PARAM_NODE_21050} = 655;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>} = 656;
    $self-&gt;{PARAM_NODE_21061} = 657;
    $self-&gt;{PARAM_NODE_21064} = 658;
    $self-&gt;{PARAM_NODE_21067} = 659;
    $self-&gt;{NODE_21072} = 660;
    $self-&gt;{NODE_21095} = 661;
    $self-&gt;{NODE_21100} = 662;
    $self-&gt;{PARAM_NODE_21108} = 663;
    $self-&gt;{PARAM_NODE_21111} = 664;
    $self-&gt;{PARAM_NODE_21114} = 665;
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>} = 666;
    $self-&gt;{NODE_21142} = 667;
    $self-&gt;{NODE_21172} = 668;
    $self-&gt;{NODE_21177} = 669;
    $self-&gt;{NODE_21179} = 670;
    $self-&gt;{NODE_21198} = 671;
    $self-&gt;{NODE_21224} = 672;
    $self-&gt;{PARAM_NODE_21232} = 673;
    $self-&gt;{PARAM_NODE_21234} = 674;
    $self-&gt;{PARAM_NODE_21237} = 675;
    $self-&gt;{NODE_21241} = 676;
    $self-&gt;{NODE_21267} = 677;
    $self-&gt;{NODE_21272} = 678;
    $self-&gt;{PARAM_NODE_21280} = 679;
    $self-&gt;{PARAM_NODE_21283} = 680;
    $self-&gt;{PARAM_NODE_21286} = 681;
    $self-&gt;{NODE_21290} = 682;
    $self-&gt;{PARAM_NODE_21298} = 683;
    $self-&gt;{PARAM_NODE_21301} = 684;
    $self-&gt;{PARAM_NODE_21304} = 685;
    $self-&gt;{NODE_22250} = 686;
    $self-&gt;{NODE_22255} = 687;
    $self-&gt;{NODE_22266} = 688;
    $self-&gt;{PARAM_NODE_22274} = 689;
    $self-&gt;{PARAM_NODE_22277} = 690;
    $self-&gt;{PARAM_NODE_22280} = 691;
    $self-&gt;{NODE_22284} = 692;
    $self-&gt;{PARAM_NODE_22292} = 693;
    $self-&gt;{PARAM_NODE_22295} = 694;
    $self-&gt;{PARAM_NODE_22298} = 695;
    $self-&gt;{NODE_22302} = 696;
    $self-&gt;{PARAM_NODE_22310} = 697;
    $self-&gt;{PARAM_NODE_22313} = 698;
    $self-&gt;{PARAM_NODE_22316} = 699;
    $self-&gt;{NODE_22320} = 700;
    $self-&gt;{PARAM_NODE_22328} = 701;
    $self-&gt;{PARAM_NODE_22331} = 702;
    $self-&gt;{PARAM_NODE_22334} = 703;
    $self-&gt;{NODE_22338} = 704;
    $self-&gt;{PARAM_NODE_22346} = 705;
    $self-&gt;{PARAM_NODE_22349} = 706;
    $self-&gt;{PARAM_NODE_22352} = 707;
    $self-&gt;{NODE_22357} = 708;
    $self-&gt;{NODE_22387} = 709;
    $self-&gt;{NODE_22392} = 710;
    $self-&gt;{NODE_22406} = 711;
    $self-&gt;{PARAM_NODE_22414} = 712;
    $self-&gt;{PARAM_NODE_22416} = 713;
    $self-&gt;{PARAM_NODE_22419} = 714;
    $self-&gt;{NODE_22424} = 715;
    $self-&gt;{NODE_22429} = 716;
    $self-&gt;{NODE_22440} = 717;
    $self-&gt;{PARAM_NODE_22448} = 718;
    $self-&gt;{PARAM_NODE_22450} = 719;
    $self-&gt;{PARAM_NODE_22453} = 720;
    $self-&gt;{MAX_NODES} = 721;
    $self-&gt;{nodeArray} = [(undef) x ($self-&gt;{MAX_NODES})];
    $self-&gt;{channelSoundArray} = [(undef) x (16)];
    $self-&gt;{SPRITE} = "Sprite";
    $self-&gt;{TEXTOBJECT__TEXT} = "TextObject::Text";
    $self-&gt;{eventListenerInterfaceLastPoint} = ($org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER // java::lang::Object::jstatic('org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener', 'NULL_GD_MOTION_GESTURE_EVENT_LISTENER'));
    $self-&gt;{scoreLong} = 0;
    $self-&gt;{difficultyNominator} = 1000;
    $self-&gt;{defaultDenominator} = 1000;
    $self-&gt;{controlsTimeoutTime} = -1;
    $self-&gt;{player_hold_num0_key} = $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    $self-&gt;{player_turnright_key} = $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    $self-&gt;{player_turnleft_key} = $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    $self-&gt;{tempGameLayerArray} = [(undef) x (51)];
    $self-&gt;{creationIndex} = [(0) x (26)];
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    $self-&gt;{layerManagerEventListener} = undef unless exists $self-&gt;{layerManagerEventListener};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GDGameGlobals::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'NODE_106', 'NODE_7074', 'NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>', 'PARAM_NODE_17138', 'PARAM_NODE_17140', 'NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>', 'PARAM_NODE_17152', 'PARAM_NODE_17154', 'NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>', 'PARAM_NODE_17166', 'PARAM_NODE_17169', 'PARAM_NODE_17172', 'NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>', 'PARAM_NODE_17184', 'PARAM_NODE_17187', 'PARAM_NODE_17190', 'NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>', 'PARAM_NODE_17202', 'PARAM_NODE_17205', 'PARAM_NODE_17208', 'NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>', 'PARAM_NODE_17220', 'PARAM_NODE_17223', 'PARAM_NODE_17226', 'NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>', 'PARAM_NODE_17238', 'PARAM_NODE_17241', 'PARAM_NODE_17244', 'NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>', 'PARAM_NODE_17256', 'PARAM_NODE_17259', 'PARAM_NODE_17262', 'NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>', 'PARAM_NODE_17274', 'PARAM_NODE_17277', 'PARAM_NODE_17280', 'NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>', 'PARAM_NODE_17292', 'PARAM_NODE_17295', 'PARAM_NODE_17298', 'NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>', 'PARAM_NODE_17310', 'PARAM_NODE_17313', 'PARAM_NODE_17316', 'NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>', 'PARAM_NODE_17328', 'PARAM_NODE_17331', 'PARAM_NODE_17334', 'NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>', 'PARAM_NODE_17346', 'PARAM_NODE_17349', 'PARAM_NODE_17352', 'NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>', 'PARAM_NODE_17429', 'PARAM_NODE_17432', 'PARAM_NODE_17435', 'NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>', 'PARAM_NODE_17447', 'PARAM_NODE_17450', 'PARAM_NODE_17453', 'NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>', 'PARAM_NODE_17474', 'PARAM_NODE_17477', 'PARAM_NODE_17480', 'NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>', 'PARAM_NODE_17492', 'PARAM_NODE_17495', 'PARAM_NODE_17498', 'NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>', 'PARAM_NODE_17519', 'PARAM_NODE_17522', 'PARAM_NODE_17525', 'NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>', 'PARAM_NODE_17537', 'PARAM_NODE_17540', 'PARAM_NODE_17543', 'NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>', 'PARAM_NODE_17564', 'PARAM_NODE_17567', 'PARAM_NODE_17570', 'NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>', 'PARAM_NODE_17582', 'PARAM_NODE_17585', 'PARAM_NODE_17588', 'NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>', 'NODE_17634', 'PARAM_NODE_17642', 'PARAM_NODE_17644', 'PARAM_NODE_17647', 'PARAM_NODE_17650', 'PARAM_NODE_17653', 'NODE_17658', 'NODE_17688', 'NODE_17699', 'PARAM_NODE_17707', 'PARAM_NODE_17709', 'PARAM_NODE_17712', 'PARAM_NODE_17715', 'PARAM_NODE_17718', 'NODE_17722', 'NODE_17727', 'PARAM_NODE_17735', 'PARAM_NODE_17738', 'PARAM_NODE_17741', 'PARAM_NODE_17744', 'NODE_17748', 'PARAM_NODE_17756', 'PARAM_NODE_17759', 'PARAM_NODE_17762', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>', 'NODE_17773', 'NODE_17778', 'PARAM_NODE_17786', 'PARAM_NODE_17789', 'PARAM_NODE_17792', 'NODE_17801', 'NODE_17831', 'NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>', 'PARAM_NODE_17844', 'PARAM_NODE_17846', 'PARAM_NODE_17849', 'PARAM_NODE_17852', 'PARAM_NODE_17855', 'NODE_17859', 'NODE_17864', 'PARAM_NODE_17872', 'PARAM_NODE_17875', 'PARAM_NODE_17878', 'PARAM_NODE_17881', 'NODE_17885', 'PARAM_NODE_17893', 'PARAM_NODE_17896', 'PARAM_NODE_17899', 'PARAM_NODE_17902', 'NODE_17910', 'NODE_17915', 'PARAM_NODE_17923', 'PARAM_NODE_17926', 'PARAM_NODE_17929', 'NODE_17933', 'PARAM_NODE_17941', 'PARAM_NODE_17944', 'PARAM_NODE_17947', 'NODE_17956', 'NODE_17961', 'NODE_17979', 'NODE_17981', 'NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>', 'PARAM_NODE_18013', 'PARAM_NODE_18015', 'PARAM_NODE_18018', 'PARAM_NODE_18021', 'PARAM_NODE_18024', 'NODE_18027', 'PARAM_NODE_18035', 'PARAM_NODE_18038', 'PARAM_NODE_18041', 'NODE_18045', 'PARAM_NODE_18053', 'PARAM_NODE_18055', 'PARAM_NODE_18058', 'PARAM_NODE_18061', 'PARAM_NODE_18064', 'NODE_18067', 'PARAM_NODE_18075', 'PARAM_NODE_18078', 'PARAM_NODE_18081', 'NODE_18085', 'PARAM_NODE_18093', 'PARAM_NODE_18095', 'PARAM_NODE_18098', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>', 'PARAM_NODE_18104', 'NODE_18107', 'PARAM_NODE_18115', 'PARAM_NODE_18118', 'PARAM_NODE_18121', 'NODE_18127', 'NODE_18132', 'PARAM_NODE_18140', 'PARAM_NODE_18143', 'PARAM_NODE_18146', 'NODE_18150', 'PARAM_NODE_18158', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>', 'PARAM_NODE_18164', 'NODE_18168', 'PARAM_NODE_18176', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>', 'PARAM_NODE_18182', 'NODE_18188', 'NODE_18211', 'NODE_18241', 'NODE_18246', 'NODE_18264', 'PARAM_NODE_18272', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>', 'PARAM_NODE_18278', 'NODE_18282', 'PARAM_NODE_18290', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>', 'PARAM_NODE_18296', 'NODE_18301', 'NODE_18306', 'NODE_18324', 'PARAM_NODE_18332', 'PARAM_NODE_18334', 'NODE_18338', 'PARAM_NODE_18346', 'NODE_18350', 'PARAM_NODE_18358', 'NODE_18362', 'PARAM_NODE_18370', 'NODE_18375', 'NODE_18380', 'NODE_18397', 'NODE_18402', 'PARAM_NODE_18410', 'PARAM_NODE_18413', 'PARAM_NODE_18416', 'NODE_18420', 'PARAM_NODE_18428', 'PARAM_NODE_18431', 'PARAM_NODE_18434', 'NODE_18438', 'PARAM_NODE_18446', 'PARAM_NODE_18449', 'PARAM_NODE_18452', 'NODE_18456', 'NODE_18461', 'NODE_18463', 'NODE_18481', 'NODE_18506', 'PARAM_NODE_18514', 'PARAM_NODE_18516', 'PARAM_NODE_18519', 'PARAM_NODE_18522', 'PARAM_NODE_18525', 'NODE_18528', 'PARAM_NODE_18536', 'PARAM_NODE_18539', 'PARAM_NODE_18542', 'NODE_18551', 'NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>', 'PARAM_NODE_18564', 'PARAM_NODE_18567', 'PARAM_NODE_18570', 'NODE_18574', 'PARAM_NODE_18582', 'PARAM_NODE_18585', 'PARAM_NODE_18588', 'NODE_18592', 'PARAM_NODE_18600', 'PARAM_NODE_18603', 'PARAM_NODE_18606', 'NODE_18610', 'NODE_18615', 'NODE_18617', 'NODE_18635', 'NODE_18660', 'PARAM_NODE_18668', 'PARAM_NODE_18670', 'PARAM_NODE_18673', 'PARAM_NODE_18676', 'PARAM_NODE_18679', 'NODE_18682', 'PARAM_NODE_18690', 'PARAM_NODE_18693', 'PARAM_NODE_18696', 'NODE_18701', 'NODE_18711', 'NODE_18716', 'PARAM_NODE_18724', 'PARAM_NODE_18727', 'PARAM_NODE_18730', 'NODE_18734', 'PARAM_NODE_18742', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>', 'PARAM_NODE_18748', 'NODE_18752', 'PARAM_NODE_18760', 'PARAM_NODE_18763', 'PARAM_NODE_18766', 'NODE_18770', 'NODE_18775', 'NODE_18777', 'NODE_18795', 'NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>', 'PARAM_NODE_18828', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>', 'PARAM_NODE_18833', 'PARAM_NODE_18836', 'PARAM_NODE_18839', 'NODE_18842', 'PARAM_NODE_18850', 'PARAM_NODE_18853', 'PARAM_NODE_18856', 'NODE_18860', 'PARAM_NODE_18868', 'PARAM_NODE_18870', 'PARAM_NODE_18873', 'PARAM_NODE_18876', 'PARAM_NODE_18879', 'PARAM_NODE_18882', 'NODE_18890', 'NODE_18895', 'PARAM_NODE_18903', 'PARAM_NODE_18905', 'NODE_18909', 'PARAM_NODE_18917', 'PARAM_NODE_18919', 'PARAM_NODE_18922', 'PARAM_NODE_18925', 'PARAM_NODE_18928', 'PARAM_NODE_18931', 'NODE_18935', 'NODE_18965', 'NODE_18970', 'NODE_18975', 'NODE_18993', 'PARAM_NODE_19001', 'PARAM_NODE_19004', 'PARAM_NODE_19007', 'NODE_19011', 'PARAM_NODE_19019', 'PARAM_NODE_19022', 'PARAM_NODE_19025', 'NODE_19029', 'NODE_19034', 'NODE_19052', 'PARAM_NODE_19060', 'PARAM_NODE_19063', 'PARAM_NODE_19066', 'NODE_19072', 'NODE_19077', 'NODE_19095', 'PARAM_NODE_19103', 'PARAM_NODE_19106', 'PARAM_NODE_19109', 'NODE_19113', 'PARAM_NODE_19121', 'PARAM_NODE_19124', 'PARAM_NODE_19127', 'NODE_19136', 'NODE_19166', 'NODE_19171', 'NODE_19190', 'PARAM_NODE_19198', 'PARAM_NODE_19201', 'NODE_19206', 'NODE_19236', 'NODE_19241', 'NODE_19259', 'PARAM_NODE_19267', 'PARAM_NODE_19270', 'PARAM_NODE_19273', 'NODE_19277', 'PARAM_NODE_19285', 'PARAM_NODE_19288', 'PARAM_NODE_19291', 'NODE_19296', 'NODE_19301', 'NODE_19319', 'PARAM_NODE_19327', 'PARAM_NODE_19330', 'PARAM_NODE_19333', 'NODE_19337', 'PARAM_NODE_19345', 'PARAM_NODE_19348', 'PARAM_NODE_19351', 'NODE_19356', 'NODE_19361', 'NODE_19379', 'PARAM_NODE_19387', 'PARAM_NODE_19390', 'PARAM_NODE_19393', 'NODE_19397', 'PARAM_NODE_19405', 'PARAM_NODE_19408', 'PARAM_NODE_19411', 'NODE_19416', 'NODE_19421', 'NODE_19439', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>', 'PARAM_NODE_19450', 'PARAM_NODE_19453', 'NODE_19457', 'PARAM_NODE_19465', 'PARAM_NODE_19468', 'PARAM_NODE_19471', 'NODE_19476', 'NODE_19481', 'NODE_19499', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>', 'PARAM_NODE_19510', 'PARAM_NODE_19513', 'NODE_19517', 'PARAM_NODE_19525', 'PARAM_NODE_19528', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>', 'NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>', 'NODE_19559', 'NODE_19564', 'NODE_19578', 'PARAM_NODE_19586', 'PARAM_NODE_19588', 'NODE_19592', 'PARAM_NODE_19600', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>', 'NODE_19606', 'PARAM_NODE_19614', 'PARAM_NODE_19617', 'NODE_19620', 'PARAM_NODE_19628', 'PARAM_NODE_19631', 'NODE_19634', 'PARAM_NODE_19642', 'PARAM_NODE_19645', 'PARAM_NODE_19648', 'NODE_19652', 'NODE_19657', 'NODE_19676', 'NODE_19681', 'NODE_19699', 'PARAM_NODE_19707', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>', 'PARAM_NODE_19713', 'NODE_19719', 'NODE_19724', 'NODE_19743', 'NODE_19748', 'NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>', 'PARAM_NODE_19774', 'PARAM_NODE_19777', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>', 'NODE_19786', 'NODE_19791', 'NODE_19810', 'NODE_19815', 'NODE_19833', 'PARAM_NODE_19841', 'PARAM_NODE_19843', 'PARAM_NODE_19846', 'PARAM_NODE_19849', 'PARAM_NODE_19852', 'NODE_19855', 'PARAM_NODE_19863', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>', 'PARAM_NODE_19868', 'PARAM_NODE_19871', 'PARAM_NODE_19874', 'PARAM_NODE_19877', 'NODE_19883', 'NODE_19906', 'NODE_19911', 'NODE_19925', 'NODE_19930', 'NODE_19948', 'PARAM_NODE_19956', 'PARAM_NODE_19959', 'PARAM_NODE_19962', 'NODE_19968', 'NODE_19973', 'NODE_19987', 'NODE_19992', 'NODE_20010', 'PARAM_NODE_20018', 'PARAM_NODE_20021', 'PARAM_NODE_20024', 'NODE_20030', 'NODE_20035', 'NODE_20049', 'NODE_20054', 'NODE_20072', 'PARAM_NODE_20080', 'PARAM_NODE_20082', 'PARAM_NODE_20085', 'PARAM_NODE_20088', 'PARAM_NODE_20091', 'NODE_20094', 'PARAM_NODE_20102', 'PARAM_NODE_20104', 'PARAM_NODE_20107', 'PARAM_NODE_20110', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>', 'PARAM_NODE_20116', 'NODE_20121', 'NODE_20144', 'NODE_20149', 'NODE_20168', 'PARAM_NODE_20176', 'PARAM_NODE_20179', 'NODE_20182', 'PARAM_NODE_20190', 'PARAM_NODE_20193', 'NODE_20196', 'PARAM_NODE_20204', 'PARAM_NODE_20207', 'PARAM_NODE_20210', 'NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>', 'PARAM_NODE_20222', 'PARAM_NODE_20225', 'PARAM_NODE_20228', 'NODE_20232', 'PARAM_NODE_20240', 'PARAM_NODE_20242', 'PARAM_NODE_20245', 'PARAM_NODE_20248', 'PARAM_NODE_20251', 'PARAM_NODE_20254', 'NODE_20258', 'NODE_20263', 'NODE_20282', 'PARAM_NODE_20290', 'PARAM_NODE_20293', 'NODE_20296', 'PARAM_NODE_20304', 'PARAM_NODE_20307', 'NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>', 'PARAM_NODE_20318', 'PARAM_NODE_20321', 'PARAM_NODE_20324', 'NODE_20328', 'PARAM_NODE_20336', 'PARAM_NODE_20338', 'PARAM_NODE_20341', 'PARAM_NODE_20344', 'PARAM_NODE_20347', 'PARAM_NODE_20350', 'NODE_20354', 'NODE_20359', 'NODE_20378', 'PARAM_NODE_20386', 'PARAM_NODE_20389', 'NODE_20392', 'PARAM_NODE_20400', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>', 'NODE_20406', 'PARAM_NODE_20414', 'PARAM_NODE_20416', 'PARAM_NODE_20419', 'PARAM_NODE_20422', 'PARAM_NODE_20425', 'PARAM_NODE_20428', 'NODE_20432', 'NODE_20437', 'PARAM_NODE_20445', 'PARAM_NODE_20448', 'PARAM_NODE_20451', 'NODE_20455', 'NODE_20460', 'NODE_20478', 'PARAM_NODE_20486', 'PARAM_NODE_20489', 'NODE_20497', 'NODE_20520', 'NODE_20525', 'PARAM_NODE_20533', 'PARAM_NODE_20536', 'PARAM_NODE_20539', 'NODE_20543', 'NODE_20548', 'NODE_20566', 'PARAM_NODE_20574', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>', 'NODE_20580', 'PARAM_NODE_20588', 'PARAM_NODE_20591', 'PARAM_NODE_20594', 'NODE_20603', 'NODE_20608', 'NODE_20627', 'PARAM_NODE_20635', 'PARAM_NODE_20638', 'NODE_20641', 'PARAM_NODE_20649', 'PARAM_NODE_20652', 'NODE_20655', 'PARAM_NODE_20663', 'PARAM_NODE_20666', 'PARAM_NODE_20669', 'NODE_20673', 'PARAM_NODE_20681', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>', 'PARAM_NODE_20686', 'PARAM_NODE_20689', 'PARAM_NODE_20692', 'PARAM_NODE_20695', 'NODE_20699', 'NODE_20722', 'NODE_20727', 'NODE_20744', 'NODE_20749', 'NODE_20767', 'PARAM_NODE_20775', 'PARAM_NODE_20777', 'PARAM_NODE_20780', 'PARAM_NODE_20783', 'PARAM_NODE_20786', 'NODE_20789', 'PARAM_NODE_20797', 'PARAM_NODE_20799', 'NODE_20805', 'NODE_20810', 'PARAM_NODE_20818', 'PARAM_NODE_20821', 'PARAM_NODE_20824', 'NODE_20828', 'NODE_20833', 'NODE_20847', 'PARAM_NODE_20855', 'PARAM_NODE_20857', 'PARAM_NODE_20860', 'PARAM_NODE_20863', 'PARAM_NODE_20866', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>', 'NODE_20877', 'NODE_20882', 'NODE_20901', 'PARAM_NODE_20909', 'PARAM_NODE_20912', 'NODE_20915', 'PARAM_NODE_20923', 'PARAM_NODE_20926', 'NODE_20929', 'PARAM_NODE_20937', 'PARAM_NODE_20940', 'PARAM_NODE_20943', 'NODE_20947', 'PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>', 'PARAM_NODE_20958', 'PARAM_NODE_20961', 'NODE_20965', 'PARAM_NODE_20973', 'PARAM_NODE_20975', 'PARAM_NODE_20978', 'PARAM_NODE_20981', 'PARAM_NODE_20984', 'PARAM_NODE_20987', 'NODE_20991', 'NODE_21014', 'NODE_21019', 'NODE_21037', 'PARAM_NODE_21045', 'PARAM_NODE_21047', 'PARAM_NODE_21050', 'NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>', 'PARAM_NODE_21061', 'PARAM_NODE_21064', 'PARAM_NODE_21067', 'NODE_21072', 'NODE_21095', 'NODE_21100', 'PARAM_NODE_21108', 'PARAM_NODE_21111', 'PARAM_NODE_21114', 'NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>', 'NODE_21142', 'NODE_21172', 'NODE_21177', 'NODE_21179', 'NODE_21198', 'NODE_21224', 'PARAM_NODE_21232', 'PARAM_NODE_21234', 'PARAM_NODE_21237', 'NODE_21241', 'NODE_21267', 'NODE_21272', 'PARAM_NODE_21280', 'PARAM_NODE_21283', 'PARAM_NODE_21286', 'NODE_21290', 'PARAM_NODE_21298', 'PARAM_NODE_21301', 'PARAM_NODE_21304', 'NODE_22250', 'NODE_22255', 'NODE_22266', 'PARAM_NODE_22274', 'PARAM_NODE_22277', 'PARAM_NODE_22280', 'NODE_22284', 'PARAM_NODE_22292', 'PARAM_NODE_22295', 'PARAM_NODE_22298', 'NODE_22302', 'PARAM_NODE_22310', 'PARAM_NODE_22313', 'PARAM_NODE_22316', 'NODE_22320', 'PARAM_NODE_22328', 'PARAM_NODE_22331', 'PARAM_NODE_22334', 'NODE_22338', 'PARAM_NODE_22346', 'PARAM_NODE_22349', 'PARAM_NODE_22352', 'NODE_22357', 'NODE_22387', 'NODE_22392', 'NODE_22406', 'PARAM_NODE_22414', 'PARAM_NODE_22416', 'PARAM_NODE_22419', 'NODE_22424', 'NODE_22429', 'NODE_22440', 'PARAM_NODE_22448', 'PARAM_NODE_22450', 'PARAM_NODE_22453', 'MAX_NODES', 'scoreLong', 'difficultyNominator', 'defaultDenominator', 'controlsTimeoutTime'} = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class-&gt;SUPER::new();
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    _init_fields($self);
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $size = scalar(@{$self-&gt;{channelSoundArray}});
        for (my $index = 0; $index &lt; $size; $index++) {
            do { my $ja = $self-&gt;{channelSoundArray}; my $ji = $index; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new() };
        }
        my $layerManagerEventHandler = ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEventHandler'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEventHandler'))-&gt;getInstance();
        {
        package org::allbinary::game::canvas::GlobalsLayerManagerEventListener;
        use strict;
        use warnings;
        use feature 'try';
        no warnings 'experimental::try';
        use parent -norequire,'org::allbinary::layer::event::LayerManagerEventListener';
        

        sub _init_fields {
            my ($self) = @_;
            $self-&gt;{gdGameGlobals} = undef unless exists $self-&gt;{gdGameGlobals};
        }
        

        sub new {
            my ($class, $gdGameGlobals) = @_;
            my $self = $class-&gt;SUPER::new();
        $self-&gt;{jcaptures} = $java::lang::Object::jcaptures;
            _init_fields($self);
                $self-&gt;{gdGameGlobals} = $gdGameGlobals;
            return $self;
        }
        

        # throws Exception
        sub onDeleteLayerManagerEvent {
            my ($self, $layerManagerEvent) = @_;
            return $self-&gt;SUPER::onDeleteLayerManagerEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::layer::event::LayerManagerEvent'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onDeleteLayerManagerEvent');
                my $layerInterface = $layerManagerEvent-&gt;getLayerInterface();
                $self-&gt;{gdGameGlobals}-&gt;layerManagerEventListenerRemove($layerInterface);
        }
        }

        $self-&gt;{layerManagerEventListener} = do { local $java::lang::Object::jcaptures = {}; local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::GlobalsLayerManagerEventListener'-&gt;new($self) };
        $layerManagerEventHandler-&gt;addListener($self-&gt;{layerManagerEventListener});
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}


sub layerManagerEventListenerRemove {
    my ($self, $layerInterface) = @_;
    return $self-&gt;SUPER::layerManagerEventListenerRemove(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::layerManagerEventListenerRemove');
}


sub reset {
    my ($self) = @_;
    return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
}


sub VariableString {
    my ($self, $string) = @_;
    return $self-&gt;SUPER::VariableString(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::VariableString');
        return $string;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::json::me::JSONTokener ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::animation::text::CustomTextAnimation ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::layer::GDGameLayerStrings ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::behavior::DestroyOutsideBehavior ();
# lazy: use org::allbinary::game::layer::behavior::GDBehavior ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::game::score::HighScoresHelper2 ();
# lazy: use org::allbinary::game::score::HighScoresHelperBase ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
use org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::event::LayerManagerEvent ();
# lazy: use org::allbinary::layer::event::LayerManagerEventHandler ();
use org::allbinary::layer::event::LayerManagerEventListener ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
use org::allbinary::game::canvas::GDGlobals ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
