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
<xsl:variable name="selected" select="$events[contains($GD_NODE_IDS, concat(',',number(substring(generate-id(.),2)) - 65536,','))]"/>
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[15]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[23]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[84]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[11]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[35]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[40]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[42]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id79" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id80" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id81" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id82" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id83" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id84" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id85" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id86" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id87" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id88" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="id89" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="id90" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="id91" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="id92" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="id93" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id94" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="id95" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="id96" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="id97" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="id98" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="id99" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="id100" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="id101" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="id102" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="id103" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="id104" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="id105" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="id106" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="id107" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="id108" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="id109" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="id110" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="id111" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id112" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="id113" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="id114" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id115" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="id116" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="id117" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="id118" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="id119" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="id120" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="id121" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="id122" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id123" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="id124" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="id125" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="id126" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id127" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="id128" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="id129" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id130" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="id131" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="id132" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id133" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="id134" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="id135" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id136" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id137" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="id138" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id139" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="id140" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="id141" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id142" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id143" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="id144" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="id145" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="id146" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="id147" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="id148" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id149" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="id150" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="id151" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="id152" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="id153" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="id154" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id155" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="id156" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="id157" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id158" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="id159" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="id160" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="id161" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="id162" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id163" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id164" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="id165" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="id166" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id167" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:variable name="id168" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="id169" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id170" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="id171" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="id172" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="id173" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="id174" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="id175" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="id176" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id177" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id178" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="id179" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="id180" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="id181" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="id182" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="id183" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="id184" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="id185" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="id186" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="id187" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id188" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="id189" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="id190" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="id191" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id192" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id193" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="id194" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id195" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="id196" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id197" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="id198" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="id199" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id200" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="id201" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="id202" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id203" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="id204" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="id205" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id206" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="id207" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="id208" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id209" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="id210" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="id211" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id212" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id213" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id214" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id215" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id216" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id217" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id218" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="id219" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id220" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id221" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id222" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id223" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="id224" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id225" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id226" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="id227" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id228" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="id229" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="id230" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id231" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="id232" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="id233" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="id234" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="id235" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id236" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="id237" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="id238" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id239" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="id240" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id241" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="id242" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="id243" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="id244" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="id245" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="id246" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="id247" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="id248" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::While:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode

-module('GD0BuiltIn0GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD0BuiltIn0GDNodes'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'nullUtil_pGD0BuiltIn0GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0BuiltIn0GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD0BuiltIn0GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD0BuiltIn0GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD0BuiltIn0GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD0BuiltIn0GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0BuiltIn0GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0BuiltIn0GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD0BuiltIn0GDNodes'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD0BuiltIn0GDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'imageResources_pGD0BuiltIn0GDNodes'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode':new(This)),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0BuiltIn0GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0BuiltIn0GDNodes', instance), 'GD0BuiltIn0GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0BuiltIn0GDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        ok.

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[1])"><xsl:call-template name="events0"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[2])"><xsl:call-template name="events1"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[6])"><xsl:call-template name="events2"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[8])"><xsl:call-template name="events3"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[13])"><xsl:call-template name="events4"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[14])"><xsl:call-template name="events5"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[15]) or generate-id()=generate-id($events[23]) or generate-id()=generate-id($events[84])"><xsl:call-template name="events6"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[16])"><xsl:call-template name="events7"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[18])"><xsl:call-template name="events8"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[24])"><xsl:call-template name="events9"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[25])"><xsl:call-template name="events10"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[29])"><xsl:call-template name="events11"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[30])"><xsl:call-template name="events12"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[31])"><xsl:call-template name="events13"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[32])"><xsl:call-template name="events14"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[33])"><xsl:call-template name="events15"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[34])"><xsl:call-template name="events16"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[37])"><xsl:call-template name="events17"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[39])"><xsl:call-template name="events18"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[50])"><xsl:call-template name="events19"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[53])"><xsl:call-template name="events20"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[55])"><xsl:call-template name="events21"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[56])"><xsl:call-template name="events22"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[61])"><xsl:call-template name="events23"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[63])"><xsl:call-template name="events24"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[64])"><xsl:call-template name="events25"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[66])"><xsl:call-template name="events26"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[67])"><xsl:call-template name="events27"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[70])"><xsl:call-template name="events28"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[71])"><xsl:call-template name="events29"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[72])"><xsl:call-template name="events30"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[74])"><xsl:call-template name="events31"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[75])"><xsl:call-template name="events32"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[79])"><xsl:call-template name="events33"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[80])"><xsl:call-template name="events34"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[81])"><xsl:call-template name="events35"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[85])"><xsl:call-template name="events36"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[86])"><xsl:call-template name="events37"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::While:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode

-module('GD0BuiltIn1GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD0BuiltIn1GDNodes'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'nullUtil_pGD0BuiltIn1GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0BuiltIn1GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD0BuiltIn1GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD0BuiltIn1GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD0BuiltIn1GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD0BuiltIn1GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0BuiltIn1GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0BuiltIn1GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD0BuiltIn1GDNodes'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD0BuiltIn1GDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'imageResources_pGD0BuiltIn1GDNodes'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode':new(This)),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0BuiltIn1GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0BuiltIn1GDNodes', instance), 'GD0BuiltIn1GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0BuiltIn1GDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        ok.

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[3]) or generate-id()=generate-id($events[4]) or generate-id()=generate-id($events[9]) or generate-id()=generate-id($events[11]) or generate-id()=generate-id($events[35]) or generate-id()=generate-id($events[40]) or generate-id()=generate-id($events[42])"><xsl:call-template name="events38"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[5])"><xsl:call-template name="events39"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[7])"><xsl:call-template name="events40"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[10])"><xsl:call-template name="events41"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[12])"><xsl:call-template name="events42"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[17])"><xsl:call-template name="events43"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[19])"><xsl:call-template name="events44"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[20])"><xsl:call-template name="events45"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[21])"><xsl:call-template name="events46"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[22])"><xsl:call-template name="events47"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[26])"><xsl:call-template name="events48"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[27])"><xsl:call-template name="events49"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[28])"><xsl:call-template name="events50"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[36])"><xsl:call-template name="events51"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[38])"><xsl:call-template name="events52"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[41])"><xsl:call-template name="events53"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[43])"><xsl:call-template name="events54"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[44])"><xsl:call-template name="events55"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[45])"><xsl:call-template name="events56"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[46])"><xsl:call-template name="events57"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[47])"><xsl:call-template name="events58"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[48])"><xsl:call-template name="events59"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[49])"><xsl:call-template name="events60"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[51])"><xsl:call-template name="events61"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[52])"><xsl:call-template name="events62"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[54])"><xsl:call-template name="events63"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[57])"><xsl:call-template name="events64"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[58])"><xsl:call-template name="events65"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[59])"><xsl:call-template name="events66"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[60])"><xsl:call-template name="events67"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[62])"><xsl:call-template name="events68"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[65])"><xsl:call-template name="events69"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[68])"><xsl:call-template name="events70"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[69])"><xsl:call-template name="events71"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[73])"><xsl:call-template name="events72"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[76])"><xsl:call-template name="events73"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[77])"><xsl:call-template name="events74"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[78])"><xsl:call-template name="events75"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[82])"><xsl:call-template name="events76"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[83])"><xsl:call-template name="events77"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[87])"><xsl:call-template name="events78"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode

-module('GD1BuiltIn0GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD1BuiltIn0GDNodes'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'nullUtil_pGD1BuiltIn0GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1BuiltIn0GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD1BuiltIn0GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD1BuiltIn0GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD1BuiltIn0GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD1BuiltIn0GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1BuiltIn0GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1BuiltIn0GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD1BuiltIn0GDNodes'}, 'GD1GDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD1BuiltIn0GDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'imageResources_pGD1BuiltIn0GDNodes'}, 'GD1SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode':new(This)),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1BuiltIn0GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1BuiltIn0GDNodes', instance), 'GD1BuiltIn0GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1BuiltIn0GDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        ok.

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[1])"><xsl:call-template name="events79"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[4])"><xsl:call-template name="events80"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode

-module('GD1BuiltIn1GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD1BuiltIn1GDNodes'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'nullUtil_pGD1BuiltIn1GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1BuiltIn1GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD1BuiltIn1GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD1BuiltIn1GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD1BuiltIn1GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD1BuiltIn1GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1BuiltIn1GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1BuiltIn1GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD1BuiltIn1GDNodes'}, 'GD1GDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD1BuiltIn1GDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'imageResources_pGD1BuiltIn1GDNodes'}, 'GD1SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode':new(This)),
    erlang:put({This, 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}, 'GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode':new(This)),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1BuiltIn1GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1BuiltIn1GDNodes', instance), 'GD1BuiltIn1GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1BuiltIn1GDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        ok.

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[2])"><xsl:call-template name="events81"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[3])"><xsl:call-template name="events82"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="events0">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events1">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67268) -&gt; (erlang:get({Target_N67268, '$class'})):process(Target_N67268) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67326) -&gt; (erlang:get({Target_N67326, '$class'})):process(Target_N67326) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67384) -&gt; (erlang:get({Target_N67384, '$class'})):process(Target_N67384) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67442) -&gt; (erlang:get({Target_N67442, '$class'})):process(Target_N67442) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67500) -&gt; (erlang:get({Target_N67500, '$class'})):process(Target_N67500) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67558) -&gt; (erlang:get({Target_N67558, '$class'})):process(Target_N67558) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67616) -&gt; (erlang:get({Target_N67616, '$class'})):process(Target_N67616) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67674) -&gt; (erlang:get({Target_N67674, '$class'})):process(Target_N67674) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67732) -&gt; (erlang:get({Target_N67732, '$class'})):process(Target_N67732) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67790) -&gt; (erlang:get({Target_N67790, '$class'})):process(Target_N67790) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67848) -&gt; (erlang:get({Target_N67848, '$class'})):process(Target_N67848) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67906) -&gt; (erlang:get({Target_N67906, '$class'})):process(Target_N67906) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67964) -&gt; (erlang:get({Target_N67964, '$class'})):process(Target_N67964) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68022) -&gt; (erlang:get({Target_N68022, '$class'})):process(Target_N68022) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68080) -&gt; (erlang:get({Target_N68080, '$class'})):process(Target_N68080) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68138) -&gt; (erlang:get({Target_N68138, '$class'})):process(Target_N68138) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68196) -&gt; (erlang:get({Target_N68196, '$class'})):process(Target_N68196) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68254) -&gt; (erlang:get({Target_N68254, '$class'})):process(Target_N68254) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68312) -&gt; (erlang:get({Target_N68312, '$class'})):process(Target_N68312) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):processIndex(Target_N68452, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68521) -&gt; (erlang:get({Target_N68521, '$class'})):processIndex(Target_N68521, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68590) -&gt; (erlang:get({Target_N68590, '$class'})):processIndex(Target_N68590, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68659) -&gt; (erlang:get({Target_N68659, '$class'})):processIndex(Target_N68659, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68728) -&gt; (erlang:get({Target_N68728, '$class'})):processIndex(Target_N68728, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68797) -&gt; (erlang:get({Target_N68797, '$class'})):processIndex(Target_N68797, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68866) -&gt; (erlang:get({Target_N68866, '$class'})):processIndex(Target_N68866, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68935) -&gt; (erlang:get({Target_N68935, '$class'})):processIndex(Target_N68935, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69004) -&gt; (erlang:get({Target_N69004, '$class'})):processIndex(Target_N69004, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69073) -&gt; (erlang:get({Target_N69073, '$class'})):processIndex(Target_N69073, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69142) -&gt; (erlang:get({Target_N69142, '$class'})):processIndex(Target_N69142, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69211) -&gt; (erlang:get({Target_N69211, '$class'})):processIndex(Target_N69211, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69280) -&gt; (erlang:get({Target_N69280, '$class'})):processIndex(Target_N69280, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69349) -&gt; (erlang:get({Target_N69349, '$class'})):processIndex(Target_N69349, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69418) -&gt; (erlang:get({Target_N69418, '$class'})):processIndex(Target_N69418, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69487) -&gt; (erlang:get({Target_N69487, '$class'})):processIndex(Target_N69487, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69556) -&gt; (erlang:get({Target_N69556, '$class'})):processIndex(Target_N69556, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69625) -&gt; (erlang:get({Target_N69625, '$class'})):processIndex(Target_N69625, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69694) -&gt; (erlang:get({Target_N69694, '$class'})):processIndex(Target_N69694, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69763) -&gt; (erlang:get({Target_N69763, '$class'})):processIndex(Target_N69763, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69832) -&gt; (erlang:get({Target_N69832, '$class'})):processIndex(Target_N69832, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69901) -&gt; (erlang:get({Target_N69901, '$class'})):processIndex(Target_N69901, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69970) -&gt; (erlang:get({Target_N69970, '$class'})):processIndex(Target_N69970, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N70151) -&gt; (erlang:get({Target_N70151, '$class'})):processMotion(Target_N70151, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N70228) -&gt; (erlang:get({Target_N70228, '$class'})):processMotion(Target_N70228, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70305) -&gt; (erlang:get({Target_N70305, '$class'})):processMotion(Target_N70305, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70382) -&gt; (erlang:get({Target_N70382, '$class'})):processMotion(Target_N70382, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70459) -&gt; (erlang:get({Target_N70459, '$class'})):processMotion(Target_N70459, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70536) -&gt; (erlang:get({Target_N70536, '$class'})):processMotion(Target_N70536, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70613) -&gt; (erlang:get({Target_N70613, '$class'})):processMotion(Target_N70613, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70690) -&gt; (erlang:get({Target_N70690, '$class'})):processMotion(Target_N70690, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70767) -&gt; (erlang:get({Target_N70767, '$class'})):processMotion(Target_N70767, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70844) -&gt; (erlang:get({Target_N70844, '$class'})):processMotion(Target_N70844, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70921) -&gt; (erlang:get({Target_N70921, '$class'})):processMotion(Target_N70921, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70998) -&gt; (erlang:get({Target_N70998, '$class'})):processMotion(Target_N70998, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71075) -&gt; (erlang:get({Target_N71075, '$class'})):processMotion(Target_N71075, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71152) -&gt; (erlang:get({Target_N71152, '$class'})):processMotion(Target_N71152, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71229) -&gt; (erlang:get({Target_N71229, '$class'})):processMotion(Target_N71229, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71306) -&gt; (erlang:get({Target_N71306, '$class'})):processMotion(Target_N71306, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71383) -&gt; (erlang:get({Target_N71383, '$class'})):processMotion(Target_N71383, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71460) -&gt; (erlang:get({Target_N71460, '$class'})):processMotion(Target_N71460, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71537) -&gt; (erlang:get({Target_N71537, '$class'})):processMotion(Target_N71537, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71614) -&gt; (erlang:get({Target_N71614, '$class'})):processMotion(Target_N71614, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71691) -&gt; (erlang:get({Target_N71691, '$class'})):processMotion(Target_N71691, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71768) -&gt; (erlang:get({Target_N71768, '$class'})):processMotion(Target_N71768, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N71845) -&gt; (erlang:get({Target_N71845, '$class'})):processMotion(Target_N71845, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N72036 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N72048 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72048), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72048) end, OutArrayCall_N72036 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72062 = (fun(Target_N72062) -&gt; (erlang:get({Target_N72062, '$class'})):processGD(Target_N72062, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72113 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72113), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72113) end, OutArrayCall_N72062 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72131 = (fun(Target_N72131) -&gt; (erlang:get({Target_N72131, '$class'})):processGD(Target_N72131, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72182 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72182), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72182) end, OutArrayCall_N72131 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72200 = (fun(Target_N72200) -&gt; (erlang:get({Target_N72200, '$class'})):processGD(Target_N72200, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72251 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72251), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72251) end, OutArrayCall_N72200 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72269 = (fun(Target_N72269) -&gt; (erlang:get({Target_N72269, '$class'})):processGD(Target_N72269, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72320 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72320), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72320) end, OutArrayCall_N72269 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72338 = (fun(Target_N72338) -&gt; (erlang:get({Target_N72338, '$class'})):processGD(Target_N72338, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72389 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72389), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72389) end, OutArrayCall_N72338 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72407 = (fun(Target_N72407) -&gt; (erlang:get({Target_N72407, '$class'})):processGD(Target_N72407, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72458 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72458), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72458) end, OutArrayCall_N72407 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72476 = (fun(Target_N72476) -&gt; (erlang:get({Target_N72476, '$class'})):processGD(Target_N72476, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72527 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72527), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72527) end, OutArrayCall_N72476 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72545 = (fun(Target_N72545) -&gt; (erlang:get({Target_N72545, '$class'})):processGD(Target_N72545, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72596 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72596), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72596) end, OutArrayCall_N72545 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72614 = (fun(Target_N72614) -&gt; (erlang:get({Target_N72614, '$class'})):processGD(Target_N72614, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72665 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72665), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72665) end, OutArrayCall_N72614 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72683 = (fun(Target_N72683) -&gt; (erlang:get({Target_N72683, '$class'})):processGD(Target_N72683, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72734 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72734), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72734) end, OutArrayCall_N72683 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72752 = (fun(Target_N72752) -&gt; (erlang:get({Target_N72752, '$class'})):processGD(Target_N72752, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72803 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72803), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72803) end, OutArrayCall_N72752 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72821 = (fun(Target_N72821) -&gt; (erlang:get({Target_N72821, '$class'})):processGD(Target_N72821, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72872 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72872), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72872) end, OutArrayCall_N72821 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72890 = (fun(Target_N72890) -&gt; (erlang:get({Target_N72890, '$class'})):processGD(Target_N72890, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N72941 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N72941), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72941) end, OutArrayCall_N72890 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N72959 = (fun(Target_N72959) -&gt; (erlang:get({Target_N72959, '$class'})):processGD(Target_N72959, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73010 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73010), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73010) end, OutArrayCall_N72959 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73028 = (fun(Target_N73028) -&gt; (erlang:get({Target_N73028, '$class'})):processGD(Target_N73028, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73079 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73079), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73079) end, OutArrayCall_N73028 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73097 = (fun(Target_N73097) -&gt; (erlang:get({Target_N73097, '$class'})):processGD(Target_N73097, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73148 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73148), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73148) end, OutArrayCall_N73097 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73166 = (fun(Target_N73166) -&gt; (erlang:get({Target_N73166, '$class'})):processGD(Target_N73166, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73217 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73217), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73217) end, OutArrayCall_N73166 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73235 = (fun(Target_N73235) -&gt; (erlang:get({Target_N73235, '$class'})):processGD(Target_N73235, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73286 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73286), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73286) end, OutArrayCall_N73235 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73304 = (fun(Target_N73304) -&gt; (erlang:get({Target_N73304, '$class'})):processGD(Target_N73304, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73355 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73355), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73355) end, OutArrayCall_N73304 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73373 = (fun(Target_N73373) -&gt; (erlang:get({Target_N73373, '$class'})):processGD(Target_N73373, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73424 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73424), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73424) end, OutArrayCall_N73373 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73442 = (fun(Target_N73442) -&gt; (erlang:get({Target_N73442, '$class'})):processGD(Target_N73442, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73493 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73493), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73493) end, OutArrayCall_N73442 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73511 = (fun(Target_N73511) -&gt; (erlang:get({Target_N73511, '$class'})):processGD(Target_N73511, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73562 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73562), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73562) end, OutArrayCall_N73511 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N73580 = (fun(Target_N73580) -&gt; (erlang:get({Target_N73580, '$class'})):processGD(Target_N73580, erlang:get({local, ?MODULE, 'N72025', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N73631 -&gt; erlang:put({local, ?MODULE, 'N72025', gameLayerArray}, OutArray_N73631), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73631) end, OutArrayCall_N73580 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N73759) -&gt; (erlang:get({Target_N73759, '$class'})):processReleased(Target_N73759) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N73817) -&gt; (erlang:get({Target_N73817, '$class'})):processReleased(Target_N73817) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N73875) -&gt; (erlang:get({Target_N73875, '$class'})):processReleased(Target_N73875) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N73933) -&gt; (erlang:get({Target_N73933, '$class'})):processReleased(Target_N73933) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N73991) -&gt; (erlang:get({Target_N73991, '$class'})):processReleased(Target_N73991) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74049) -&gt; (erlang:get({Target_N74049, '$class'})):processReleased(Target_N74049) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74107) -&gt; (erlang:get({Target_N74107, '$class'})):processReleased(Target_N74107) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74165) -&gt; (erlang:get({Target_N74165, '$class'})):processReleased(Target_N74165) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74223) -&gt; (erlang:get({Target_N74223, '$class'})):processReleased(Target_N74223) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74281) -&gt; (erlang:get({Target_N74281, '$class'})):processReleased(Target_N74281) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74339) -&gt; (erlang:get({Target_N74339, '$class'})):processReleased(Target_N74339) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74397) -&gt; (erlang:get({Target_N74397, '$class'})):processReleased(Target_N74397) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74455) -&gt; (erlang:get({Target_N74455, '$class'})):processReleased(Target_N74455) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74513) -&gt; (erlang:get({Target_N74513, '$class'})):processReleased(Target_N74513) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74571) -&gt; (erlang:get({Target_N74571, '$class'})):processReleased(Target_N74571) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74629) -&gt; (erlang:get({Target_N74629, '$class'})):processReleased(Target_N74629) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74687) -&gt; (erlang:get({Target_N74687, '$class'})):processReleased(Target_N74687) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74745) -&gt; (erlang:get({Target_N74745, '$class'})):processReleased(Target_N74745) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74803) -&gt; (erlang:get({Target_N74803, '$class'})):processReleased(Target_N74803) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74861) -&gt; (erlang:get({Target_N74861, '$class'})):processReleased(Target_N74861) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74919) -&gt; (erlang:get({Target_N74919, '$class'})):processReleased(Target_N74919) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N74977) -&gt; (erlang:get({Target_N74977, '$class'})):processReleased(Target_N74977) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N75035) -&gt; (erlang:get({Target_N75035, '$class'})):processReleased(Target_N75035) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events2">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'RightGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'RightGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'RightGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'RightGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'RightGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(11, erlang:get({local, ?MODULE, 'N67509', 'RightGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events3">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'ShipGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'ShipGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'ShipGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'ShipGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'ShipGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(7, erlang:get({local, ?MODULE, 'N67509', 'ShipGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events4">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BackgroundGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BackgroundGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(8, erlang:get({local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events5">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BaseGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BaseGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'BaseGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'BaseGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'BaseGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(19, erlang:get({local, ?MODULE, 'N67509', 'BaseGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events6">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events7">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67285) -&gt; (erlang:get({Target_N67285, '$class'})):processIndex(Target_N67285, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67354) -&gt; (erlang:get({Target_N67354, '$class'})):processIndex(Target_N67354, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67423) -&gt; (erlang:get({Target_N67423, '$class'})):processIndex(Target_N67423, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67597) -&gt; (erlang:get({Target_N67597, '$class'})):processMotion(Target_N67597, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67674) -&gt; (erlang:get({Target_N67674, '$class'})):processMotion(Target_N67674, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67751) -&gt; (erlang:get({Target_N67751, '$class'})):processMotion(Target_N67751, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67935 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67947 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N67947), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67947) end, OutArrayCall_N67935 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67961 = (fun(Target_N67961) -&gt; (erlang:get({Target_N67961, '$class'})):processGD(Target_N67961, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68012 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68012), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68012) end, OutArrayCall_N67961 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68030 = (fun(Target_N68030) -&gt; (erlang:get({Target_N68030, '$class'})):processGD(Target_N68030, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68081 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68081), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68081) end, OutArrayCall_N68030 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68099 = (fun(Target_N68099) -&gt; (erlang:get({Target_N68099, '$class'})):processGD(Target_N68099, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68150 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68150), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68150) end, OutArrayCall_N68099 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N68271) -&gt; (erlang:get({Target_N68271, '$class'})):processReleased(Target_N68271) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N68329) -&gt; (erlang:get({Target_N68329, '$class'})):processReleased(Target_N68329) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N68387) -&gt; (erlang:get({Target_N68387, '$class'})):processReleased(Target_N68387) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events8">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BaseGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BaseGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'BaseGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'BaseGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'BaseGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(19, erlang:get({local, ?MODULE, 'N67509', 'BaseGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events9">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events10">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67268) -&gt; (erlang:get({Target_N67268, '$class'})):process(Target_N67268) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67408) -&gt; (erlang:get({Target_N67408, '$class'})):processIndex(Target_N67408, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67477) -&gt; (erlang:get({Target_N67477, '$class'})):processIndex(Target_N67477, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67546) -&gt; (erlang:get({Target_N67546, '$class'})):processIndex(Target_N67546, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67615) -&gt; (erlang:get({Target_N67615, '$class'})):processIndex(Target_N67615, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67684) -&gt; (erlang:get({Target_N67684, '$class'})):processIndex(Target_N67684, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67865) -&gt; (erlang:get({Target_N67865, '$class'})):processMotion(Target_N67865, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67942) -&gt; (erlang:get({Target_N67942, '$class'})):processMotion(Target_N67942, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68019) -&gt; (erlang:get({Target_N68019, '$class'})):processMotion(Target_N68019, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68096) -&gt; (erlang:get({Target_N68096, '$class'})):processMotion(Target_N68096, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68173) -&gt; (erlang:get({Target_N68173, '$class'})):processMotion(Target_N68173, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68364 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68376 -&gt; erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68376), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68376) end, OutArrayCall_N68364 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68390 = (fun(Target_N68390) -&gt; (erlang:get({Target_N68390, '$class'})):processGD(Target_N68390, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68441 -&gt; erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68441), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68441) end, OutArrayCall_N68390 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68459 = (fun(Target_N68459) -&gt; (erlang:get({Target_N68459, '$class'})):processGD(Target_N68459, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68510 -&gt; erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68510), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68510) end, OutArrayCall_N68459 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68528 = (fun(Target_N68528) -&gt; (erlang:get({Target_N68528, '$class'})):processGD(Target_N68528, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68579 -&gt; erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68579), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68579) end, OutArrayCall_N68528 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68597 = (fun(Target_N68597) -&gt; (erlang:get({Target_N68597, '$class'})):processGD(Target_N68597, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68648 -&gt; erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68648), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68648) end, OutArrayCall_N68597 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68666 = (fun(Target_N68666) -&gt; (erlang:get({Target_N68666, '$class'})):processGD(Target_N68666, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68717 -&gt; erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68717), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68717) end, OutArrayCall_N68666 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68845) -&gt; (erlang:get({Target_N68845, '$class'})):processReleased(Target_N68845) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68903) -&gt; (erlang:get({Target_N68903, '$class'})):processReleased(Target_N68903) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68961) -&gt; (erlang:get({Target_N68961, '$class'})):processReleased(Target_N68961) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69019) -&gt; (erlang:get({Target_N69019, '$class'})):processReleased(Target_N69019) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69077) -&gt; (erlang:get({Target_N69077, '$class'})):processReleased(Target_N69077) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events11">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'Invader2GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'Invader2GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'Invader2GDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'Invader2GDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'Invader2GDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(5, erlang:get({local, ?MODULE, 'N67509', 'Invader2GDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67896) -&gt; (erlang:get({Target_N67896, '$class'})):processGD(Target_N67896, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67976) -&gt; (erlang:get({Target_N67976, '$class'})):processGD(Target_N67976, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68056) -&gt; (erlang:get({Target_N68056, '$class'})):processGD(Target_N68056, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events12">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67169) -&gt; (erlang:get({Target_N67169, '$class'})):processIndex(Target_N67169, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67343) -&gt; (erlang:get({Target_N67343, '$class'})):processMotion(Target_N67343, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67527 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67539 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67539), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67539) end, OutArrayCall_N67527 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67553 = (fun(Target_N67553) -&gt; (erlang:get({Target_N67553, '$class'})):processGD(Target_N67553, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67604 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67604), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67604) end, OutArrayCall_N67553 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N67725) -&gt; (erlang:get({Target_N67725, '$class'})):processReleased(Target_N67725) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events13">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events14">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'Invader3GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'Invader3GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(6, erlang:get({local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67896) -&gt; (erlang:get({Target_N67896, '$class'})):processGD(Target_N67896, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67976) -&gt; (erlang:get({Target_N67976, '$class'})):processGD(Target_N67976, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events15">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67169) -&gt; (erlang:get({Target_N67169, '$class'})):processIndex(Target_N67169, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67343) -&gt; (erlang:get({Target_N67343, '$class'})):processMotion(Target_N67343, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67527 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67539 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67539), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67539) end, OutArrayCall_N67527 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67553 = (fun(Target_N67553) -&gt; (erlang:get({Target_N67553, '$class'})):processGD(Target_N67553, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67604 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67604), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67604) end, OutArrayCall_N67553 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N67725) -&gt; (erlang:get({Target_N67725, '$class'})):processReleased(Target_N67725) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events16">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67227) -&gt; (erlang:get({Target_N67227, '$class'})):processIndex(Target_N67227, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67296) -&gt; (erlang:get({Target_N67296, '$class'})):processIndex(Target_N67296, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67470) -&gt; (erlang:get({Target_N67470, '$class'})):processMotion(Target_N67470, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67547) -&gt; (erlang:get({Target_N67547, '$class'})):processMotion(Target_N67547, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67731 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67720', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67743 -&gt; erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, OutArray_N67743), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67743) end, OutArrayCall_N67731 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67757 = (fun(Target_N67757) -&gt; (erlang:get({Target_N67757, '$class'})):processGD(Target_N67757, erlang:get({local, ?MODULE, 'N67720', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67808 -&gt; erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, OutArray_N67808), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67808) end, OutArrayCall_N67757 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67826 = (fun(Target_N67826) -&gt; (erlang:get({Target_N67826, '$class'})):processGD(Target_N67826, erlang:get({local, ?MODULE, 'N67720', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67877 -&gt; erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, OutArray_N67877), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67877) end, OutArrayCall_N67826 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N67998) -&gt; (erlang:get({Target_N67998, '$class'})):processReleased(Target_N67998) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N68056) -&gt; (erlang:get({Target_N68056, '$class'})):processReleased(Target_N68056) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events17">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67350) -&gt; (erlang:get({Target_N67350, '$class'})):processIndex(Target_N67350, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67419) -&gt; (erlang:get({Target_N67419, '$class'})):processIndex(Target_N67419, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67488) -&gt; (erlang:get({Target_N67488, '$class'})):processIndex(Target_N67488, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67557) -&gt; (erlang:get({Target_N67557, '$class'})):processIndex(Target_N67557, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67738) -&gt; (erlang:get({Target_N67738, '$class'})):processMotion(Target_N67738, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67815) -&gt; (erlang:get({Target_N67815, '$class'})):processMotion(Target_N67815, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67892) -&gt; (erlang:get({Target_N67892, '$class'})):processMotion(Target_N67892, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67969) -&gt; (erlang:get({Target_N67969, '$class'})):processMotion(Target_N67969, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68160 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68172 -&gt; erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68172), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68172) end, OutArrayCall_N68160 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68186 = (fun(Target_N68186) -&gt; (erlang:get({Target_N68186, '$class'})):processGD(Target_N68186, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68237 -&gt; erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68237), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68237) end, OutArrayCall_N68186 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68255 = (fun(Target_N68255) -&gt; (erlang:get({Target_N68255, '$class'})):processGD(Target_N68255, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68306 -&gt; erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68306), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68306) end, OutArrayCall_N68255 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68324 = (fun(Target_N68324) -&gt; (erlang:get({Target_N68324, '$class'})):processGD(Target_N68324, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68375 -&gt; erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68375), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68375) end, OutArrayCall_N68324 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68393 = (fun(Target_N68393) -&gt; (erlang:get({Target_N68393, '$class'})):processGD(Target_N68393, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68444 -&gt; erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68444), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68444) end, OutArrayCall_N68393 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68572) -&gt; (erlang:get({Target_N68572, '$class'})):processReleased(Target_N68572) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68630) -&gt; (erlang:get({Target_N68630, '$class'})):processReleased(Target_N68630) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68688) -&gt; (erlang:get({Target_N68688, '$class'})):processReleased(Target_N68688) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68746) -&gt; (erlang:get({Target_N68746, '$class'})):processReleased(Target_N68746) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events18">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events19">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events20">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events21">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processCreate(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):processEnd(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67350) -&gt; (erlang:get({Target_N67350, '$class'})):processIndex(Target_N67350, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67419) -&gt; (erlang:get({Target_N67419, '$class'})):processCreate(Target_N67419) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67477) -&gt; (erlang:get({Target_N67477, '$class'})):processIndex(Target_N67477, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67546) -&gt; (erlang:get({Target_N67546, '$class'})):processEnd(Target_N67546) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67716) -&gt; (erlang:get({Target_N67716, '$class'})):processMotion(Target_N67716, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67793) -&gt; (erlang:get({Target_N67793, '$class'})):processCreate(Target_N67793) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67851) -&gt; (erlang:get({Target_N67851, '$class'})):processMotion(Target_N67851, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67928) -&gt; (erlang:get({Target_N67928, '$class'})):processEnd(Target_N67928) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68100 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68112 -&gt; erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68112), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68112) end, OutArrayCall_N68100 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68126 = (fun(Target_N68126) -&gt; (erlang:get({Target_N68126, '$class'})):processGD(Target_N68126, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68177 -&gt; erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68177), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68177) end, OutArrayCall_N68126 end of
            true -&gt;
            (fun(Target_N68195) -&gt; (erlang:get({Target_N68195, '$class'})):processGD(Target_N68195, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68275 = (fun(Target_N68275) -&gt; (erlang:get({Target_N68275, '$class'})):processGD(Target_N68275, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68326 -&gt; erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68326), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68326) end, OutArrayCall_N68275 end,
            (fun(Target_N68344) -&gt; (erlang:get({Target_N68344, '$class'})):processEnd(Target_N68344) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68512) -&gt; (erlang:get({Target_N68512, '$class'})):processReleased(Target_N68512) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68570) -&gt; (erlang:get({Target_N68570, '$class'})):processReleased(Target_N68570) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68628) -&gt; (erlang:get({Target_N68628, '$class'})):processReleased(Target_N68628) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events22">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events23">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events24">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events25">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67174) -&gt; (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67254) -&gt; (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67334) -&gt; (erlang:get({Target_N67334, '$class'})):processGD(Target_N67334, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67414) -&gt; (erlang:get({Target_N67414, '$class'})):processGD(Target_N67414, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67576) -&gt; (erlang:get({Target_N67576, '$class'})):processIndex(Target_N67576, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67645) -&gt; (erlang:get({Target_N67645, '$class'})):processIndex(Target_N67645, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67714) -&gt; (erlang:get({Target_N67714, '$class'})):processIndex(Target_N67714, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67783) -&gt; (erlang:get({Target_N67783, '$class'})):processIndex(Target_N67783, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67852) -&gt; (erlang:get({Target_N67852, '$class'})):processIndex(Target_N67852, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67921) -&gt; (erlang:get({Target_N67921, '$class'})):processIndex(Target_N67921, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N68102) -&gt; (erlang:get({Target_N68102, '$class'})):processMotion(Target_N68102, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68179) -&gt; (erlang:get({Target_N68179, '$class'})):processMotion(Target_N68179, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68256) -&gt; (erlang:get({Target_N68256, '$class'})):processMotion(Target_N68256, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68333) -&gt; (erlang:get({Target_N68333, '$class'})):processMotion(Target_N68333, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68410) -&gt; (erlang:get({Target_N68410, '$class'})):processMotion(Target_N68410, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68487) -&gt; (erlang:get({Target_N68487, '$class'})):processMotion(Target_N68487, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68678 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68690 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68690), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68690) end, OutArrayCall_N68678 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68704 = (fun(Target_N68704) -&gt; (erlang:get({Target_N68704, '$class'})):processGD(Target_N68704, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68755 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68755), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68755) end, OutArrayCall_N68704 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68773 = (fun(Target_N68773) -&gt; (erlang:get({Target_N68773, '$class'})):processGD(Target_N68773, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68824 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68824), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68824) end, OutArrayCall_N68773 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68842 = (fun(Target_N68842) -&gt; (erlang:get({Target_N68842, '$class'})):processGD(Target_N68842, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68893 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68893), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68893) end, OutArrayCall_N68842 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68911 = (fun(Target_N68911) -&gt; (erlang:get({Target_N68911, '$class'})):processGD(Target_N68911, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68962 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68962), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68962) end, OutArrayCall_N68911 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68980 = (fun(Target_N68980) -&gt; (erlang:get({Target_N68980, '$class'})):processGD(Target_N68980, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69031 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N69031), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69031) end, OutArrayCall_N68980 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69049 = (fun(Target_N69049) -&gt; (erlang:get({Target_N69049, '$class'})):processGD(Target_N69049, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69100 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N69100), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69100) end, OutArrayCall_N69049 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N69228) -&gt; (erlang:get({Target_N69228, '$class'})):processReleased(Target_N69228) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N69286) -&gt; (erlang:get({Target_N69286, '$class'})):processReleased(Target_N69286) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69344) -&gt; (erlang:get({Target_N69344, '$class'})):processReleased(Target_N69344) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69402) -&gt; (erlang:get({Target_N69402, '$class'})):processReleased(Target_N69402) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69460) -&gt; (erlang:get({Target_N69460, '$class'})):processReleased(Target_N69460) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69518) -&gt; (erlang:get({Target_N69518, '$class'})):processReleased(Target_N69518) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events26">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67174) -&gt; (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67254) -&gt; (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67416) -&gt; (erlang:get({Target_N67416, '$class'})):processIndex(Target_N67416, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67485) -&gt; (erlang:get({Target_N67485, '$class'})):processIndex(Target_N67485, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67554) -&gt; (erlang:get({Target_N67554, '$class'})):processIndex(Target_N67554, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67623) -&gt; (erlang:get({Target_N67623, '$class'})):processIndex(Target_N67623, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67804) -&gt; (erlang:get({Target_N67804, '$class'})):processMotion(Target_N67804, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):processMotion(Target_N67881, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67958) -&gt; (erlang:get({Target_N67958, '$class'})):processMotion(Target_N67958, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68035) -&gt; (erlang:get({Target_N68035, '$class'})):processMotion(Target_N68035, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68226 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68238 -&gt; erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68238), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68238) end, OutArrayCall_N68226 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68252 = (fun(Target_N68252) -&gt; (erlang:get({Target_N68252, '$class'})):processGD(Target_N68252, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68303 -&gt; erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68303), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68303) end, OutArrayCall_N68252 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68321 = (fun(Target_N68321) -&gt; (erlang:get({Target_N68321, '$class'})):processGD(Target_N68321, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68372 -&gt; erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68372), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68372) end, OutArrayCall_N68321 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68390 = (fun(Target_N68390) -&gt; (erlang:get({Target_N68390, '$class'})):processGD(Target_N68390, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68441 -&gt; erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68441), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68441) end, OutArrayCall_N68390 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68459 = (fun(Target_N68459) -&gt; (erlang:get({Target_N68459, '$class'})):processGD(Target_N68459, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68510 -&gt; erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68510), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68510) end, OutArrayCall_N68459 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68638) -&gt; (erlang:get({Target_N68638, '$class'})):processReleased(Target_N68638) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68696) -&gt; (erlang:get({Target_N68696, '$class'})):processReleased(Target_N68696) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68754) -&gt; (erlang:get({Target_N68754, '$class'})):processReleased(Target_N68754) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68812) -&gt; (erlang:get({Target_N68812, '$class'})):processReleased(Target_N68812) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events27">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BulletGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BulletGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'BulletGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'BulletGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'BulletGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(9, erlang:get({local, ?MODULE, 'N67509', 'BulletGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id152"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events28">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BombGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BombGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'BombGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'BombGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'BombGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(16, erlang:get({local, ?MODULE, 'N67509', 'BombGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id153"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events29">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events30">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67174) -&gt; (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67254) -&gt; (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67334) -&gt; (erlang:get({Target_N67334, '$class'})):processGD(Target_N67334, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67496) -&gt; (erlang:get({Target_N67496, '$class'})):processIndex(Target_N67496, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67565) -&gt; (erlang:get({Target_N67565, '$class'})):processIndex(Target_N67565, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67634) -&gt; (erlang:get({Target_N67634, '$class'})):processIndex(Target_N67634, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67703) -&gt; (erlang:get({Target_N67703, '$class'})):processIndex(Target_N67703, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67772) -&gt; (erlang:get({Target_N67772, '$class'})):processIndex(Target_N67772, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67953) -&gt; (erlang:get({Target_N67953, '$class'})):processMotion(Target_N67953, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68030) -&gt; (erlang:get({Target_N68030, '$class'})):processMotion(Target_N68030, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68107) -&gt; (erlang:get({Target_N68107, '$class'})):processMotion(Target_N68107, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68184) -&gt; (erlang:get({Target_N68184, '$class'})):processMotion(Target_N68184, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68261) -&gt; (erlang:get({Target_N68261, '$class'})):processMotion(Target_N68261, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68452 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68464 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68464), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68464) end, OutArrayCall_N68452 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68478 = (fun(Target_N68478) -&gt; (erlang:get({Target_N68478, '$class'})):processGD(Target_N68478, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68529 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68529), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68529) end, OutArrayCall_N68478 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68547 = (fun(Target_N68547) -&gt; (erlang:get({Target_N68547, '$class'})):processGD(Target_N68547, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68598 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68598), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68598) end, OutArrayCall_N68547 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68616 = (fun(Target_N68616) -&gt; (erlang:get({Target_N68616, '$class'})):processGD(Target_N68616, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68667 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68667), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68667) end, OutArrayCall_N68616 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68685 = (fun(Target_N68685) -&gt; (erlang:get({Target_N68685, '$class'})):processGD(Target_N68685, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68736 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68736), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68736) end, OutArrayCall_N68685 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68754 = (fun(Target_N68754) -&gt; (erlang:get({Target_N68754, '$class'})):processGD(Target_N68754, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68805 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68805), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68805) end, OutArrayCall_N68754 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68933) -&gt; (erlang:get({Target_N68933, '$class'})):processReleased(Target_N68933) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68991) -&gt; (erlang:get({Target_N68991, '$class'})):processReleased(Target_N68991) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69049) -&gt; (erlang:get({Target_N69049, '$class'})):processReleased(Target_N69049) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69107) -&gt; (erlang:get({Target_N69107, '$class'})):processReleased(Target_N69107) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69165) -&gt; (erlang:get({Target_N69165, '$class'})):processReleased(Target_N69165) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events31">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events32">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processCreate(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):processGD(Target_N67152, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67232) -&gt; (erlang:get({Target_N67232, '$class'})):processEnd(Target_N67232) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67372) -&gt; (erlang:get({Target_N67372, '$class'})):processIndex(Target_N67372, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67441) -&gt; (erlang:get({Target_N67441, '$class'})):processCreate(Target_N67441) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67499) -&gt; (erlang:get({Target_N67499, '$class'})):processGD(Target_N67499, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67579) -&gt; (erlang:get({Target_N67579, '$class'})):processEnd(Target_N67579) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67749) -&gt; (erlang:get({Target_N67749, '$class'})):processMotion(Target_N67749, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67826) -&gt; (erlang:get({Target_N67826, '$class'})):processCreate(Target_N67826) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67884) -&gt; (erlang:get({Target_N67884, '$class'})):processGD(Target_N67884, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67964) -&gt; (erlang:get({Target_N67964, '$class'})):processEnd(Target_N67964) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68136 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68125', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68148 -&gt; erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, OutArray_N68148), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68148) end, OutArrayCall_N68136 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68162 = (fun(Target_N68162) -&gt; (erlang:get({Target_N68162, '$class'})):processGD(Target_N68162, erlang:get({local, ?MODULE, 'N68125', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68213 -&gt; erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, OutArray_N68213), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68213) end, OutArrayCall_N68162 end of
            true -&gt;
            (fun(Target_N68231) -&gt; (erlang:get({Target_N68231, '$class'})):processGD(Target_N68231, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68311 = (fun(Target_N68311) -&gt; (erlang:get({Target_N68311, '$class'})):processGD(Target_N68311, erlang:get({local, ?MODULE, 'N68125', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68362 -&gt; erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, OutArray_N68362), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68362) end, OutArrayCall_N68311 end,
            (fun(Target_N68380) -&gt; (erlang:get({Target_N68380, '$class'})):processEnd(Target_N68380) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68548) -&gt; (erlang:get({Target_N68548, '$class'})):processReleased(Target_N68548) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68606) -&gt; (erlang:get({Target_N68606, '$class'})):processReleased(Target_N68606) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68664) -&gt; (erlang:get({Target_N68664, '$class'})):processReleased(Target_N68664) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events33">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events34">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events35">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events36">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67169) -&gt; (erlang:get({Target_N67169, '$class'})):processIndex(Target_N67169, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67343) -&gt; (erlang:get({Target_N67343, '$class'})):processMotion(Target_N67343, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67527 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67539 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67539), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67539) end, OutArrayCall_N67527 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67553 = (fun(Target_N67553) -&gt; (erlang:get({Target_N67553, '$class'})):processGD(Target_N67553, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67604 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67604), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67604) end, OutArrayCall_N67553 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N67725) -&gt; (erlang:get({Target_N67725, '$class'})):processReleased(Target_N67725) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events37">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true"),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events38">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events39">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'LeftGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'LeftGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'LeftGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'LeftGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'LeftGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(10, erlang:get({local, ?MODULE, 'N67509', 'LeftGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id170"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id171"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events40">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'FireGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'FireGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'FireGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'FireGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'FireGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(12, erlang:get({local, ?MODULE, 'N67509', 'FireGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id172"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id173"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events41">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events42">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events43">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BackgroundGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'BackgroundGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(8, erlang:get({local, ?MODULE, 'N67509', 'BackgroundGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id174"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id175"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events44">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events45">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdStrings_pGD@NODE_ID@GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable="),
    allbinary_java:init_field(This, 'iterationTotal_pGD@NODE_ID@GDNode', 0),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, 0),
        (fun Loop() -&gt; case (fun(Target_N67832) -&gt; (erlang:get({Target_N67832, '$class'})):process(Target_N67832) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of true -&gt;
            erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) rem 10000) =:= 0) of
                true -&gt;
                (fun(Target_N67209) -&gt; (erlang:get({Target_N67209, '$class'})):putF(Target_N67209, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD@NODE_ID@GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end,
            (fun(Target_N67311) -&gt; (erlang:get({Target_N67311, '$class'})):processCreate(Target_N67311) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67369) -&gt; (erlang:get({Target_N67369, '$class'})):process(Target_N67369) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67427) -&gt; (erlang:get({Target_N67427, '$class'})):processCreate(Target_N67427) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67485) -&gt; (erlang:get({Target_N67485, '$class'})):process(Target_N67485) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67543) -&gt; (erlang:get({Target_N67543, '$class'})):processCreate(Target_N67543) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67601) -&gt; (erlang:get({Target_N67601, '$class'})):process(Target_N67601) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67659) -&gt; (erlang:get({Target_N67659, '$class'})):processEnd(Target_N67659) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67717) -&gt; (erlang:get({Target_N67717, '$class'})):processEnd(Target_N67717) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67775) -&gt; (erlang:get({Target_N67775, '$class'})):processEnd(Target_N67775) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            Loop();
        false -&gt; ok end end)(),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, 0),
        (fun Loop() -&gt; case (fun(Target_N68710) -&gt; (erlang:get({Target_N68710, '$class'})):processIndex(Target_N68710, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of true -&gt;
            erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) rem 10000) =:= 0) of
                true -&gt;
                (fun(Target_N68054) -&gt; (erlang:get({Target_N68054, '$class'})):putF(Target_N68054, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD@NODE_ID@GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end,
            (fun(Target_N68156) -&gt; (erlang:get({Target_N68156, '$class'})):processCreate(Target_N68156) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68214) -&gt; (erlang:get({Target_N68214, '$class'})):processIndex(Target_N68214, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68283) -&gt; (erlang:get({Target_N68283, '$class'})):processCreate(Target_N68283) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68341) -&gt; (erlang:get({Target_N68341, '$class'})):processIndex(Target_N68341, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68410) -&gt; (erlang:get({Target_N68410, '$class'})):processCreate(Target_N68410) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68468) -&gt; (erlang:get({Target_N68468, '$class'})):processIndex(Target_N68468, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68537) -&gt; (erlang:get({Target_N68537, '$class'})):processEnd(Target_N68537) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68595) -&gt; (erlang:get({Target_N68595, '$class'})):processEnd(Target_N68595) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68653) -&gt; (erlang:get({Target_N68653, '$class'})):processEnd(Target_N68653) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            Loop();
        false -&gt; ok end end)(),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, 0),
        (fun Loop() -&gt; case (fun(Target_N69653) -&gt; (erlang:get({Target_N69653, '$class'})):processMotion(Target_N69653, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of true -&gt;
            erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) rem 10000) =:= 0) of
                true -&gt;
                (fun(Target_N68973) -&gt; (erlang:get({Target_N68973, '$class'})):putF(Target_N68973, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD@NODE_ID@GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end,
            (fun(Target_N69075) -&gt; (erlang:get({Target_N69075, '$class'})):processCreate(Target_N69075) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69133) -&gt; (erlang:get({Target_N69133, '$class'})):processMotion(Target_N69133, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69210) -&gt; (erlang:get({Target_N69210, '$class'})):processCreate(Target_N69210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69268) -&gt; (erlang:get({Target_N69268, '$class'})):processMotion(Target_N69268, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69345) -&gt; (erlang:get({Target_N69345, '$class'})):processCreate(Target_N69345) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69403) -&gt; (erlang:get({Target_N69403, '$class'})):processMotion(Target_N69403, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69480) -&gt; (erlang:get({Target_N69480, '$class'})):processEnd(Target_N69480) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69538) -&gt; (erlang:get({Target_N69538, '$class'})):processEnd(Target_N69538) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69596) -&gt; (erlang:get({Target_N69596, '$class'})):processEnd(Target_N69596) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            Loop();
        false -&gt; ok end end)(),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69822'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69822'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69822', gameLayerArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N69833 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N69845 -&gt; erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N69845), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69845) end, OutArrayCall_N69833 end,
        erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, 0),
        (fun Loop() -&gt; case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70674 = (fun(Target_N70674) -&gt; (erlang:get({Target_N70674, '$class'})):processGD(Target_N70674, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N70725 -&gt; erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70725), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70725) end, OutArrayCall_N70674 end of true -&gt;
            erlang:put({This, 'iterationTotal_pGD@NODE_ID@GDNode'}, erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'}) rem 10000) =:= 0) of
                true -&gt;
                (fun(Target_N69952) -&gt; (erlang:get({Target_N69952, '$class'})):putF(Target_N69952, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD@NODE_ID@GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD@NODE_ID@GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end,
            (fun(Target_N70054) -&gt; (erlang:get({Target_N70054, '$class'})):processGD(Target_N70054, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70134 = (fun(Target_N70134) -&gt; (erlang:get({Target_N70134, '$class'})):processGD(Target_N70134, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N70185 -&gt; erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70185), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70185) end, OutArrayCall_N70134 end,
            (fun(Target_N70203) -&gt; (erlang:get({Target_N70203, '$class'})):processGD(Target_N70203, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70283 = (fun(Target_N70283) -&gt; (erlang:get({Target_N70283, '$class'})):processGD(Target_N70283, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N70334 -&gt; erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70334), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70334) end, OutArrayCall_N70283 end,
            (fun(Target_N70352) -&gt; (erlang:get({Target_N70352, '$class'})):processGD(Target_N70352, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70432 = (fun(Target_N70432) -&gt; (erlang:get({Target_N70432, '$class'})):processGD(Target_N70432, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N70483 -&gt; erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70483), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70483) end, OutArrayCall_N70432 end,
            (fun(Target_N70501) -&gt; (erlang:get({Target_N70501, '$class'})):processEnd(Target_N70501) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70559) -&gt; (erlang:get({Target_N70559, '$class'})):processEnd(Target_N70559) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N70617) -&gt; (erlang:get({Target_N70617, '$class'})):processEnd(Target_N70617) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            Loop();
        false -&gt; ok end end)(),
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69822'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events46">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67285) -&gt; (erlang:get({Target_N67285, '$class'})):processIndex(Target_N67285, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67354) -&gt; (erlang:get({Target_N67354, '$class'})):processIndex(Target_N67354, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67423) -&gt; (erlang:get({Target_N67423, '$class'})):processIndex(Target_N67423, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67597) -&gt; (erlang:get({Target_N67597, '$class'})):processMotion(Target_N67597, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67674) -&gt; (erlang:get({Target_N67674, '$class'})):processMotion(Target_N67674, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67751) -&gt; (erlang:get({Target_N67751, '$class'})):processMotion(Target_N67751, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67935 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67947 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N67947), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67947) end, OutArrayCall_N67935 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67961 = (fun(Target_N67961) -&gt; (erlang:get({Target_N67961, '$class'})):processGD(Target_N67961, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68012 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68012), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68012) end, OutArrayCall_N67961 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68030 = (fun(Target_N68030) -&gt; (erlang:get({Target_N68030, '$class'})):processGD(Target_N68030, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68081 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68081), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68081) end, OutArrayCall_N68030 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68099 = (fun(Target_N68099) -&gt; (erlang:get({Target_N68099, '$class'})):processGD(Target_N68099, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68150 -&gt; erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68150), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68150) end, OutArrayCall_N68099 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N68271) -&gt; (erlang:get({Target_N68271, '$class'})):processReleased(Target_N68271) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N68329) -&gt; (erlang:get({Target_N68329, '$class'})):processReleased(Target_N68329) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N68387) -&gt; (erlang:get({Target_N68387, '$class'})):processReleased(Target_N68387) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events47">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events48">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67268) -&gt; (erlang:get({Target_N67268, '$class'})):process(Target_N67268) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67326) -&gt; (erlang:get({Target_N67326, '$class'})):process(Target_N67326) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67384) -&gt; (erlang:get({Target_N67384, '$class'})):process(Target_N67384) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67524) -&gt; (erlang:get({Target_N67524, '$class'})):processIndex(Target_N67524, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67593) -&gt; (erlang:get({Target_N67593, '$class'})):processIndex(Target_N67593, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67662) -&gt; (erlang:get({Target_N67662, '$class'})):processIndex(Target_N67662, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67731) -&gt; (erlang:get({Target_N67731, '$class'})):processIndex(Target_N67731, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67800) -&gt; (erlang:get({Target_N67800, '$class'})):processIndex(Target_N67800, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67869) -&gt; (erlang:get({Target_N67869, '$class'})):processIndex(Target_N67869, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67938) -&gt; (erlang:get({Target_N67938, '$class'})):processIndex(Target_N67938, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N68119) -&gt; (erlang:get({Target_N68119, '$class'})):processMotion(Target_N68119, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68196) -&gt; (erlang:get({Target_N68196, '$class'})):processMotion(Target_N68196, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68273) -&gt; (erlang:get({Target_N68273, '$class'})):processMotion(Target_N68273, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68350) -&gt; (erlang:get({Target_N68350, '$class'})):processMotion(Target_N68350, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68427) -&gt; (erlang:get({Target_N68427, '$class'})):processMotion(Target_N68427, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68504) -&gt; (erlang:get({Target_N68504, '$class'})):processMotion(Target_N68504, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68581) -&gt; (erlang:get({Target_N68581, '$class'})):processMotion(Target_N68581, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68772 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68784 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68784), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68784) end, OutArrayCall_N68772 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68798 = (fun(Target_N68798) -&gt; (erlang:get({Target_N68798, '$class'})):processGD(Target_N68798, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68849 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68849), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68849) end, OutArrayCall_N68798 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68867 = (fun(Target_N68867) -&gt; (erlang:get({Target_N68867, '$class'})):processGD(Target_N68867, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68918 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68918), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68918) end, OutArrayCall_N68867 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68936 = (fun(Target_N68936) -&gt; (erlang:get({Target_N68936, '$class'})):processGD(Target_N68936, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68987 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68987), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68987) end, OutArrayCall_N68936 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69005 = (fun(Target_N69005) -&gt; (erlang:get({Target_N69005, '$class'})):processGD(Target_N69005, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69056 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69056), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69056) end, OutArrayCall_N69005 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69074 = (fun(Target_N69074) -&gt; (erlang:get({Target_N69074, '$class'})):processGD(Target_N69074, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69125 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69125), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69125) end, OutArrayCall_N69074 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69143 = (fun(Target_N69143) -&gt; (erlang:get({Target_N69143, '$class'})):processGD(Target_N69143, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69194 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69194), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69194) end, OutArrayCall_N69143 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69212 = (fun(Target_N69212) -&gt; (erlang:get({Target_N69212, '$class'})):processGD(Target_N69212, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69263 -&gt; erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69263), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69263) end, OutArrayCall_N69212 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N69391) -&gt; (erlang:get({Target_N69391, '$class'})):processReleased(Target_N69391) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N69449) -&gt; (erlang:get({Target_N69449, '$class'})):processReleased(Target_N69449) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69507) -&gt; (erlang:get({Target_N69507, '$class'})):processReleased(Target_N69507) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69565) -&gt; (erlang:get({Target_N69565, '$class'})):processReleased(Target_N69565) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69623) -&gt; (erlang:get({Target_N69623, '$class'})):processReleased(Target_N69623) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69681) -&gt; (erlang:get({Target_N69681, '$class'})):processReleased(Target_N69681) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69739) -&gt; (erlang:get({Target_N69739, '$class'})):processReleased(Target_N69739) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events49">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'Invader1GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'Invader1GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'Invader1GDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'Invader1GDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'Invader1GDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(4, erlang:get({local, ?MODULE, 'N67509', 'Invader1GDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id188"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id189"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67896) -&gt; (erlang:get({Target_N67896, '$class'})):processGD(Target_N67896, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id190"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67976) -&gt; (erlang:get({Target_N67976, '$class'})):processGD(Target_N67976, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events50">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67169) -&gt; (erlang:get({Target_N67169, '$class'})):processIndex(Target_N67169, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67343) -&gt; (erlang:get({Target_N67343, '$class'})):processMotion(Target_N67343, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67527 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67539 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67539), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67539) end, OutArrayCall_N67527 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67553 = (fun(Target_N67553) -&gt; (erlang:get({Target_N67553, '$class'})):processGD(Target_N67553, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67604 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67604), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67604) end, OutArrayCall_N67553 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N67725) -&gt; (erlang:get({Target_N67725, '$class'})):processReleased(Target_N67725) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events51">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        Size3 = (fun(Target_N67051) -&gt; (erlang:get({Target_N67051, '$class'})):size(Target_N67051) end)(erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(Index3) -&gt;
            GdGameLayerList = (fun(Target_N67123) -&gt; (erlang:get({Target_N67123, '$class'})):get(Target_N67123, Index3) end)(erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'EnemyGDGameLayerListOfList'})),
            (erlang:get({This, '$class'})):processList(This, GdGameLayerList)
        end, allbinary_java:seq(0, Size3 - 1)),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67474'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67474'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67474', gameLayerArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N67474', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67485 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67474', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67497 -&gt; erlang:put({local, ?MODULE, 'N67474', gameLayerArray}, OutArray_N67497), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67497) end, OutArrayCall_N67485 end,
        Size3 = (fun(Target_N67526) -&gt; (erlang:get({Target_N67526, '$class'})):size(Target_N67526) end)(erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(Index3) -&gt;
            GdGameLayerList = (fun(Target_N67598) -&gt; (erlang:get({Target_N67598, '$class'})):get(Target_N67598, Index3) end)(erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'EnemyGDGameLayerListOfList'})),
            (erlang:get({This, '$class'})):processList(This, GdGameLayerList)
        end, allbinary_java:seq(0, Size3 - 1)),
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67474'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67833'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67833'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67833', 'EnemyGDGameLayer'}, {local, ?MODULE, 'N67833', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67833', 'EnemyGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67833', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67833', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67833', 'EnemyGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67833', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(0, erlang:get({local, ?MODULE, 'N67833', 'EnemyGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N68060) -&gt; (erlang:get({Target_N68060, '$class'})):processGD(Target_N68060, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68140) -&gt; (erlang:get({Target_N68140, '$class'})):processGD(Target_N68140, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67833', index}, erlang:get({local, ?MODULE, 'N67833', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67833', index}, erlang:get({local, ?MODULE, 'N67833', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67833'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events52">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events53">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67256) -&gt; (erlang:get({Target_N67256, '$class'})):processIndex(Target_N67256, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67325) -&gt; (erlang:get({Target_N67325, '$class'})):processIndex(Target_N67325, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67506) -&gt; (erlang:get({Target_N67506, '$class'})):processMotion(Target_N67506, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67583) -&gt; (erlang:get({Target_N67583, '$class'})):processMotion(Target_N67583, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67774 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67763', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67786 -&gt; erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, OutArray_N67786), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67786) end, OutArrayCall_N67774 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67800 = (fun(Target_N67800) -&gt; (erlang:get({Target_N67800, '$class'})):processGD(Target_N67800, erlang:get({local, ?MODULE, 'N67763', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67851 -&gt; erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, OutArray_N67851), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67851) end, OutArrayCall_N67800 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67869 = (fun(Target_N67869) -&gt; (erlang:get({Target_N67869, '$class'})):processGD(Target_N67869, erlang:get({local, ?MODULE, 'N67763', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67920 -&gt; erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, OutArray_N67920), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67920) end, OutArrayCall_N67869 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68048) -&gt; (erlang:get({Target_N68048, '$class'})):processReleased(Target_N68048) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68106) -&gt; (erlang:get({Target_N68106, '$class'})):processReleased(Target_N68106) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events54">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events55">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events56">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events57">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events58">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67292) -&gt; (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67361) -&gt; (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67430) -&gt; (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -&gt; (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67688) -&gt; (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67765) -&gt; (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67968 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -&gt; (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68033 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -&gt; (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68102 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -&gt; (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68171 -&gt; erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -&gt; (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68357) -&gt; (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68415) -&gt; (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events59">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events60">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67378) -&gt; (erlang:get({Target_N67378, '$class'})):processMotion(Target_N67378, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67455) -&gt; (erlang:get({Target_N67455, '$class'})):processMotion(Target_N67455, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67532) -&gt; (erlang:get({Target_N67532, '$class'})):processMotion(Target_N67532, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67609) -&gt; (erlang:get({Target_N67609, '$class'})):processMotion(Target_N67609, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67686) -&gt; (erlang:get({Target_N67686, '$class'})):processMotion(Target_N67686, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67763) -&gt; (erlang:get({Target_N67763, '$class'})):processMotion(Target_N67763, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67840) -&gt; (erlang:get({Target_N67840, '$class'})):processMotion(Target_N67840, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68031 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68043 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68043), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68043) end, OutArrayCall_N68031 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68057 = (fun(Target_N68057) -&gt; (erlang:get({Target_N68057, '$class'})):processGD(Target_N68057, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68108 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68108), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68108) end, OutArrayCall_N68057 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68126 = (fun(Target_N68126) -&gt; (erlang:get({Target_N68126, '$class'})):processGD(Target_N68126, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68177 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68177), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68177) end, OutArrayCall_N68126 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68195 = (fun(Target_N68195) -&gt; (erlang:get({Target_N68195, '$class'})):processGD(Target_N68195, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68246 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68246), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68246) end, OutArrayCall_N68195 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68264 = (fun(Target_N68264) -&gt; (erlang:get({Target_N68264, '$class'})):processGD(Target_N68264, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68315 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68315), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68315) end, OutArrayCall_N68264 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68333 = (fun(Target_N68333) -&gt; (erlang:get({Target_N68333, '$class'})):processGD(Target_N68333, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68384 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68384), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68384) end, OutArrayCall_N68333 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68402 = (fun(Target_N68402) -&gt; (erlang:get({Target_N68402, '$class'})):processGD(Target_N68402, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68453 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68453), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68453) end, OutArrayCall_N68402 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68471 = (fun(Target_N68471) -&gt; (erlang:get({Target_N68471, '$class'})):processGD(Target_N68471, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68522 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68522), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68522) end, OutArrayCall_N68471 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68540 = (fun(Target_N68540) -&gt; (erlang:get({Target_N68540, '$class'})):processGD(Target_N68540, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68591 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68591), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68591) end, OutArrayCall_N68540 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68609 = (fun(Target_N68609) -&gt; (erlang:get({Target_N68609, '$class'})):processGD(Target_N68609, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68660 -&gt; erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68660), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68660) end, OutArrayCall_N68609 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68788) -&gt; (erlang:get({Target_N68788, '$class'})):processReleased(Target_N68788) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68846) -&gt; (erlang:get({Target_N68846, '$class'})):processReleased(Target_N68846) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68904) -&gt; (erlang:get({Target_N68904, '$class'})):processReleased(Target_N68904) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68962) -&gt; (erlang:get({Target_N68962, '$class'})):processReleased(Target_N68962) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69020) -&gt; (erlang:get({Target_N69020, '$class'})):processReleased(Target_N69020) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69078) -&gt; (erlang:get({Target_N69078, '$class'})):processReleased(Target_N69078) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69136) -&gt; (erlang:get({Target_N69136, '$class'})):processReleased(Target_N69136) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69194) -&gt; (erlang:get({Target_N69194, '$class'})):processReleased(Target_N69194) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69252) -&gt; (erlang:get({Target_N69252, '$class'})):processReleased(Target_N69252) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events61">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events62">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events63">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events64">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events65">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events66">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events67">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events68">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processCreate(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):processEnd(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67350) -&gt; (erlang:get({Target_N67350, '$class'})):processIndex(Target_N67350, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67419) -&gt; (erlang:get({Target_N67419, '$class'})):processCreate(Target_N67419) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67477) -&gt; (erlang:get({Target_N67477, '$class'})):processIndex(Target_N67477, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67546) -&gt; (erlang:get({Target_N67546, '$class'})):processEnd(Target_N67546) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67716) -&gt; (erlang:get({Target_N67716, '$class'})):processMotion(Target_N67716, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67793) -&gt; (erlang:get({Target_N67793, '$class'})):processCreate(Target_N67793) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67851) -&gt; (erlang:get({Target_N67851, '$class'})):processMotion(Target_N67851, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67928) -&gt; (erlang:get({Target_N67928, '$class'})):processEnd(Target_N67928) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68100 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68112 -&gt; erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68112), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68112) end, OutArrayCall_N68100 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68126 = (fun(Target_N68126) -&gt; (erlang:get({Target_N68126, '$class'})):processGD(Target_N68126, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68177 -&gt; erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68177), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68177) end, OutArrayCall_N68126 end of
            true -&gt;
            (fun(Target_N68195) -&gt; (erlang:get({Target_N68195, '$class'})):processGD(Target_N68195, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68275 = (fun(Target_N68275) -&gt; (erlang:get({Target_N68275, '$class'})):processGD(Target_N68275, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68326 -&gt; erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68326), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68326) end, OutArrayCall_N68275 end,
            (fun(Target_N68344) -&gt; (erlang:get({Target_N68344, '$class'})):processEnd(Target_N68344) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68512) -&gt; (erlang:get({Target_N68512, '$class'})):processReleased(Target_N68512) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68570) -&gt; (erlang:get({Target_N68570, '$class'})):processReleased(Target_N68570) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68628) -&gt; (erlang:get({Target_N68628, '$class'})):processReleased(Target_N68628) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events69">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67174) -&gt; (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67254) -&gt; (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67334) -&gt; (erlang:get({Target_N67334, '$class'})):processGD(Target_N67334, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67496) -&gt; (erlang:get({Target_N67496, '$class'})):processIndex(Target_N67496, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67565) -&gt; (erlang:get({Target_N67565, '$class'})):processIndex(Target_N67565, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67634) -&gt; (erlang:get({Target_N67634, '$class'})):processIndex(Target_N67634, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67703) -&gt; (erlang:get({Target_N67703, '$class'})):processIndex(Target_N67703, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67772) -&gt; (erlang:get({Target_N67772, '$class'})):processIndex(Target_N67772, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67953) -&gt; (erlang:get({Target_N67953, '$class'})):processMotion(Target_N67953, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68030) -&gt; (erlang:get({Target_N68030, '$class'})):processMotion(Target_N68030, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68107) -&gt; (erlang:get({Target_N68107, '$class'})):processMotion(Target_N68107, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68184) -&gt; (erlang:get({Target_N68184, '$class'})):processMotion(Target_N68184, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68261) -&gt; (erlang:get({Target_N68261, '$class'})):processMotion(Target_N68261, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68452 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68464 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68464), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68464) end, OutArrayCall_N68452 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68478 = (fun(Target_N68478) -&gt; (erlang:get({Target_N68478, '$class'})):processGD(Target_N68478, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68529 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68529), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68529) end, OutArrayCall_N68478 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68547 = (fun(Target_N68547) -&gt; (erlang:get({Target_N68547, '$class'})):processGD(Target_N68547, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68598 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68598), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68598) end, OutArrayCall_N68547 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68616 = (fun(Target_N68616) -&gt; (erlang:get({Target_N68616, '$class'})):processGD(Target_N68616, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68667 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68667), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68667) end, OutArrayCall_N68616 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68685 = (fun(Target_N68685) -&gt; (erlang:get({Target_N68685, '$class'})):processGD(Target_N68685, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68736 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68736), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68736) end, OutArrayCall_N68685 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68754 = (fun(Target_N68754) -&gt; (erlang:get({Target_N68754, '$class'})):processGD(Target_N68754, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68805 -&gt; erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68805), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68805) end, OutArrayCall_N68754 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68933) -&gt; (erlang:get({Target_N68933, '$class'})):processReleased(Target_N68933) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68991) -&gt; (erlang:get({Target_N68991, '$class'})):processReleased(Target_N68991) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69049) -&gt; (erlang:get({Target_N69049, '$class'})):processReleased(Target_N69049) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69107) -&gt; (erlang:get({Target_N69107, '$class'})):processReleased(Target_N69107) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69165) -&gt; (erlang:get({Target_N69165, '$class'})):processReleased(Target_N69165) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events70">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events71">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events72">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events73">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'UFOGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67335 -&gt; erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD@NODE_ID@GDNode'}), 'UFOGDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67509', 'UFOGDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'UFOGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67509', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'UFOGDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}, array:set(15, erlang:get({local, ?MODULE, 'N67509', 'UFOGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -&gt; (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id237"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67816) -&gt; (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -&gt; ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events74">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67234) -&gt; (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67303) -&gt; (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -&gt; (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67764 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -&gt; (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67829 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -&gt; (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -&gt; (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68084) -&gt; (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events75">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67174) -&gt; (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67254) -&gt; (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67334) -&gt; (erlang:get({Target_N67334, '$class'})):processGD(Target_N67334, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67414) -&gt; (erlang:get({Target_N67414, '$class'})):processGD(Target_N67414, erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67576) -&gt; (erlang:get({Target_N67576, '$class'})):processIndex(Target_N67576, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67645) -&gt; (erlang:get({Target_N67645, '$class'})):processIndex(Target_N67645, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67714) -&gt; (erlang:get({Target_N67714, '$class'})):processIndex(Target_N67714, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67783) -&gt; (erlang:get({Target_N67783, '$class'})):processIndex(Target_N67783, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67852) -&gt; (erlang:get({Target_N67852, '$class'})):processIndex(Target_N67852, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67921) -&gt; (erlang:get({Target_N67921, '$class'})):processIndex(Target_N67921, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N68102) -&gt; (erlang:get({Target_N68102, '$class'})):processMotion(Target_N68102, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68179) -&gt; (erlang:get({Target_N68179, '$class'})):processMotion(Target_N68179, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68256) -&gt; (erlang:get({Target_N68256, '$class'})):processMotion(Target_N68256, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68333) -&gt; (erlang:get({Target_N68333, '$class'})):processMotion(Target_N68333, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68410) -&gt; (erlang:get({Target_N68410, '$class'})):processMotion(Target_N68410, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68487) -&gt; (erlang:get({Target_N68487, '$class'})):processMotion(Target_N68487, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68678 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68690 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68690), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68690) end, OutArrayCall_N68678 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68704 = (fun(Target_N68704) -&gt; (erlang:get({Target_N68704, '$class'})):processGD(Target_N68704, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68755 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68755), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68755) end, OutArrayCall_N68704 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68773 = (fun(Target_N68773) -&gt; (erlang:get({Target_N68773, '$class'})):processGD(Target_N68773, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68824 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68824), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68824) end, OutArrayCall_N68773 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68842 = (fun(Target_N68842) -&gt; (erlang:get({Target_N68842, '$class'})):processGD(Target_N68842, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68893 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68893), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68893) end, OutArrayCall_N68842 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68911 = (fun(Target_N68911) -&gt; (erlang:get({Target_N68911, '$class'})):processGD(Target_N68911, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68962 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68962), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68962) end, OutArrayCall_N68911 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68980 = (fun(Target_N68980) -&gt; (erlang:get({Target_N68980, '$class'})):processGD(Target_N68980, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69031 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N69031), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69031) end, OutArrayCall_N68980 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69049 = (fun(Target_N69049) -&gt; (erlang:get({Target_N69049, '$class'})):processGD(Target_N69049, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69100 -&gt; erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N69100), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69100) end, OutArrayCall_N69049 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N69228) -&gt; (erlang:get({Target_N69228, '$class'})):processReleased(Target_N69228) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N69286) -&gt; (erlang:get({Target_N69286, '$class'})):processReleased(Target_N69286) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69344) -&gt; (erlang:get({Target_N69344, '$class'})):processReleased(Target_N69344) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69402) -&gt; (erlang:get({Target_N69402, '$class'})):processReleased(Target_N69402) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69460) -&gt; (erlang:get({Target_N69460, '$class'})):processReleased(Target_N69460) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69518) -&gt; (erlang:get({Target_N69518, '$class'})):processReleased(Target_N69518) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events76">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67169) -&gt; (erlang:get({Target_N67169, '$class'})):processIndex(Target_N67169, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67343) -&gt; (erlang:get({Target_N67343, '$class'})):processMotion(Target_N67343, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67527 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67539 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67539), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67539) end, OutArrayCall_N67527 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67553 = (fun(Target_N67553) -&gt; (erlang:get({Target_N67553, '$class'})):processGD(Target_N67553, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67604 -&gt; erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67604), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67604) end, OutArrayCall_N67553 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N67725) -&gt; (erlang:get({Target_N67725, '$class'})):processReleased(Target_N67725) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events77">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67335 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67324', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67347 -&gt; erlang:put({local, ?MODULE, 'N67324', gameLayerArray}, OutArray_N67347), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67347) end, OutArrayCall_N67335 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        true.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events78">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67227) -&gt; (erlang:get({Target_N67227, '$class'})):processIndex(Target_N67227, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67296) -&gt; (erlang:get({Target_N67296, '$class'})):processIndex(Target_N67296, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67470) -&gt; (erlang:get({Target_N67470, '$class'})):processMotion(Target_N67470, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N67547) -&gt; (erlang:get({Target_N67547, '$class'})):processMotion(Target_N67547, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67731 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67720', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67743 -&gt; erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, OutArray_N67743), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67743) end, OutArrayCall_N67731 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67757 = (fun(Target_N67757) -&gt; (erlang:get({Target_N67757, '$class'})):processGD(Target_N67757, erlang:get({local, ?MODULE, 'N67720', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67808 -&gt; erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, OutArray_N67808), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67808) end, OutArrayCall_N67757 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67826 = (fun(Target_N67826) -&gt; (erlang:get({Target_N67826, '$class'})):processGD(Target_N67826, erlang:get({local, ?MODULE, 'N67720', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67877 -&gt; erlang:put({local, ?MODULE, 'N67720', gameLayerArray}, OutArray_N67877), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67877) end, OutArrayCall_N67826 end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        (fun(Target_N67998) -&gt; (erlang:get({Target_N67998, '$class'})):processReleased(Target_N67998) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        (fun(Target_N68056) -&gt; (erlang:get({Target_N68056, '$class'})):processReleased(Target_N68056) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
        false.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events79">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67036) -&gt; (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67152) -&gt; (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67268) -&gt; (erlang:get({Target_N67268, '$class'})):process(Target_N67268) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67326) -&gt; (erlang:get({Target_N67326, '$class'})):process(Target_N67326) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        case (fun(Target_N67466) -&gt; (erlang:get({Target_N67466, '$class'})):processIndex(Target_N67466, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67535) -&gt; (erlang:get({Target_N67535, '$class'})):processIndex(Target_N67535, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67604) -&gt; (erlang:get({Target_N67604, '$class'})):processIndex(Target_N67604, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67673) -&gt; (erlang:get({Target_N67673, '$class'})):processIndex(Target_N67673, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67742) -&gt; (erlang:get({Target_N67742, '$class'})):processIndex(Target_N67742, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N67811) -&gt; (erlang:get({Target_N67811, '$class'})):processIndex(Target_N67811, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67992) -&gt; (erlang:get({Target_N67992, '$class'})):processMotion(Target_N67992, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N68069) -&gt; (erlang:get({Target_N68069, '$class'})):processMotion(Target_N68069, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68146) -&gt; (erlang:get({Target_N68146, '$class'})):processMotion(Target_N68146, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68223) -&gt; (erlang:get({Target_N68223, '$class'})):processMotion(Target_N68223, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68300) -&gt; (erlang:get({Target_N68300, '$class'})):processMotion(Target_N68300, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N68377) -&gt; (erlang:get({Target_N68377, '$class'})):processMotion(Target_N68377, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68568 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68580 -&gt; erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68580), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68580) end, OutArrayCall_N68568 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68594 = (fun(Target_N68594) -&gt; (erlang:get({Target_N68594, '$class'})):processGD(Target_N68594, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68645 -&gt; erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68645), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68645) end, OutArrayCall_N68594 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68663 = (fun(Target_N68663) -&gt; (erlang:get({Target_N68663, '$class'})):processGD(Target_N68663, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68714 -&gt; erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68714), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68714) end, OutArrayCall_N68663 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68732 = (fun(Target_N68732) -&gt; (erlang:get({Target_N68732, '$class'})):processGD(Target_N68732, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68783 -&gt; erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68783), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68783) end, OutArrayCall_N68732 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68801 = (fun(Target_N68801) -&gt; (erlang:get({Target_N68801, '$class'})):processGD(Target_N68801, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68852 -&gt; erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68852), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68852) end, OutArrayCall_N68801 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68870 = (fun(Target_N68870) -&gt; (erlang:get({Target_N68870, '$class'})):processGD(Target_N68870, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68921 -&gt; erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68921), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68921) end, OutArrayCall_N68870 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68939 = (fun(Target_N68939) -&gt; (erlang:get({Target_N68939, '$class'})):processGD(Target_N68939, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68990 -&gt; erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68990), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68990) end, OutArrayCall_N68939 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N69118) -&gt; (erlang:get({Target_N69118, '$class'})):processReleased(Target_N69118) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N69176) -&gt; (erlang:get({Target_N69176, '$class'})):processReleased(Target_N69176) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69234) -&gt; (erlang:get({Target_N69234, '$class'})):processReleased(Target_N69234) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69292) -&gt; (erlang:get({Target_N69292, '$class'})):processReleased(Target_N69292) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69350) -&gt; (erlang:get({Target_N69350, '$class'})):processReleased(Target_N69350) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            (fun(Target_N69408) -&gt; (erlang:get({Target_N69408, '$class'})):processReleased(Target_N69408) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events80">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events81">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD1SpecialAnimationGlobals':getInstance()),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events82">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>
% GD_MODULE GD@NODE_ID@GDNode
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes

-module('GD@NODE_ID@GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD@NODE_ID@GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD@NODE_ID@GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD@NODE_ID@GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD@NODE_ID@GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD@NODE_ID@GDNode'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
        'GDNode':'$init'(This, @NODE_ID@),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -&gt; (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67301) -&gt; (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray})));
            false -&gt; ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67492 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67504 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67504), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67504) end, OutArrayCall_N67492 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67518 = (fun(Target_N67518) -&gt; (erlang:get({Target_N67518, '$class'})):processGD(Target_N67518, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67569 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67569), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67569) end, OutArrayCall_N67518 end of
            true -&gt;
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67587 = (fun(Target_N67587) -&gt; (erlang:get({Target_N67587, '$class'})):processGD(Target_N67587, erlang:get({local, ?MODULE, 'N67481', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N67638 -&gt; erlang:put({local, ?MODULE, 'N67481', gameLayerArray}, OutArray_N67638), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67638) end, OutArrayCall_N67587 end;
            false -&gt; ok
        end,
        true;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) -&gt;
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N67766) -&gt; (erlang:get({Target_N67766, '$class'})):processReleased(Target_N67766) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))) of
            true -&gt;
            (fun(Target_N67824) -&gt; (erlang:get({Target_N67824, '$class'})):processReleased(Target_N67824) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD@NODE_ID@GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>
<xsl:template name="emit-module">
  <xsl:param name="src"/>
  <xsl:choose>
    <xsl:when test="contains($src,'@NODE_ID@')">
      <xsl:value-of select="substring-before($src,'@NODE_ID@')"/>
      <xsl:value-of select="number(substring(generate-id(),2)) - 65536"/>
      <xsl:call-template name="emit-module">
        <xsl:with-param name="src" select="substring-after($src,'@NODE_ID@')"/>
      </xsl:call-template>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="$src"/></xsl:otherwise>
  </xsl:choose>
</xsl:template>
</xsl:stylesheet>
