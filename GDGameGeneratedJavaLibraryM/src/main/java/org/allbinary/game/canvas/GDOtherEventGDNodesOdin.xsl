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
<xsl:text>// package org.allbinary.game.canvas.node.builtin
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.builtin
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GD0LayoutUtil
// jimport org.allbinary.game.canvas.GD0GDObjectsFactory
// jimport org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDStrings
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.game.layout.GDUtil

// jclass GD0BuiltIn0GDNodes extends Object
// jfield GD0BuiltIn0GDNodes logUtil commonStrings nullUtil arrayUtil smallIntegerSingletonFactory gameTickDisplayInfoSingleton gameGlobalsFactory gdUtil gameGlobals gdExtensionGDNodes gdObjectsFactory globals imageResources NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
GD0BuiltIn0GDNodes__sinit: i64 = 0;
GD0BuiltIn0GDNodes__sv_instance: i64 = 0;
GD0BuiltIn0GDNodes__sget_instance :: proc() -&gt; i64 { GD0BuiltIn0GDNodes__clinit(); return GD0BuiltIn0GDNodes__sv_instance; }
GD0BuiltIn0GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0BuiltIn0GDNodes__clinit(); GD0BuiltIn0GDNodes__sv_instance = v; return v; }
GD0BuiltIn0GDNodes__clinit :: proc() -&gt; i64 {
    if GD0BuiltIn0GDNodes__sinit != 0 { return 0; }
    GD0BuiltIn0GDNodes__sinit = 1;
    Object__clinit();
    GD0BuiltIn0GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0BuiltIn0GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0BuiltIn0GDNodes__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_gdObjectsFactory(this, GD0GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_imageResources(this, GD0SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD0BuiltIn0GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0BuiltIn0GDNodes__clinit();
        if jt(jb(GD0BuiltIn0GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0BuiltIn0GDNodes__sset_instance(GD0BuiltIn0GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0BuiltIn0GDNodes__sget_instance(); }
    return 0;
}
GD0BuiltIn0GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD0BuiltIn0GDNodes__initFields(this);
    return 0;
}
GD0BuiltIn0GDNodes__new_0 :: proc() -&gt; i64 {
    GD0BuiltIn0GDNodes__clinit();
    this := jnew(jcid_GD0BuiltIn0GDNodes, jsize_GD0BuiltIn0GDNodes);
    GD0BuiltIn0GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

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
<xsl:text>// package org.allbinary.game.canvas.node.builtin
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.builtin
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GD0LayoutUtil
// jimport org.allbinary.game.canvas.GD0GDObjectsFactory
// jimport org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDStrings
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.game.layout.GDUtil

// jclass GD0BuiltIn1GDNodes extends Object
// jfield GD0BuiltIn1GDNodes logUtil commonStrings nullUtil arrayUtil smallIntegerSingletonFactory gameTickDisplayInfoSingleton gameGlobalsFactory gdUtil gameGlobals gdExtensionGDNodes gdObjectsFactory globals imageResources NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>
GD0BuiltIn1GDNodes__sinit: i64 = 0;
GD0BuiltIn1GDNodes__sv_instance: i64 = 0;
GD0BuiltIn1GDNodes__sget_instance :: proc() -&gt; i64 { GD0BuiltIn1GDNodes__clinit(); return GD0BuiltIn1GDNodes__sv_instance; }
GD0BuiltIn1GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0BuiltIn1GDNodes__clinit(); GD0BuiltIn1GDNodes__sv_instance = v; return v; }
GD0BuiltIn1GDNodes__clinit :: proc() -&gt; i64 {
    if GD0BuiltIn1GDNodes__sinit != 0 { return 0; }
    GD0BuiltIn1GDNodes__sinit = 1;
    Object__clinit();
    GD0BuiltIn1GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0BuiltIn1GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0BuiltIn1GDNodes__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_gdObjectsFactory(this, GD0GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_imageResources(this, GD0SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD0BuiltIn1GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0BuiltIn1GDNodes__clinit();
        if jt(jb(GD0BuiltIn1GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0BuiltIn1GDNodes__sset_instance(GD0BuiltIn1GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0BuiltIn1GDNodes__sget_instance(); }
    return 0;
}
GD0BuiltIn1GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD0BuiltIn1GDNodes__initFields(this);
    return 0;
}
GD0BuiltIn1GDNodes__new_0 :: proc() -&gt; i64 {
    GD0BuiltIn1GDNodes__clinit();
    this := jnew(jcid_GD0BuiltIn1GDNodes, jsize_GD0BuiltIn1GDNodes);
    GD0BuiltIn1GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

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
<xsl:text>// package org.allbinary.game.canvas.node.builtin
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.builtin
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GD1LayoutUtil
// jimport org.allbinary.game.canvas.GD1GDObjectsFactory
// jimport org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDStrings
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.game.layout.GDUtil

// jclass GD1BuiltIn0GDNodes extends Object
// jfield GD1BuiltIn0GDNodes logUtil commonStrings nullUtil arrayUtil smallIntegerSingletonFactory gameTickDisplayInfoSingleton gameGlobalsFactory gdUtil gameGlobals gdExtensionGDNodes gdObjectsFactory globals imageResources NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
GD1BuiltIn0GDNodes__sinit: i64 = 0;
GD1BuiltIn0GDNodes__sv_instance: i64 = 0;
GD1BuiltIn0GDNodes__sget_instance :: proc() -&gt; i64 { GD1BuiltIn0GDNodes__clinit(); return GD1BuiltIn0GDNodes__sv_instance; }
GD1BuiltIn0GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1BuiltIn0GDNodes__clinit(); GD1BuiltIn0GDNodes__sv_instance = v; return v; }
GD1BuiltIn0GDNodes__clinit :: proc() -&gt; i64 {
    if GD1BuiltIn0GDNodes__sinit != 0 { return 0; }
    GD1BuiltIn0GDNodes__sinit = 1;
    Object__clinit();
    GD1BuiltIn0GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1BuiltIn0GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1BuiltIn0GDNodes__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_gdObjectsFactory(this, GD1GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_imageResources(this, GD1SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD1BuiltIn0GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1BuiltIn0GDNodes__clinit();
        if jt(jb(GD1BuiltIn0GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1BuiltIn0GDNodes__sset_instance(GD1BuiltIn0GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1BuiltIn0GDNodes__sget_instance(); }
    return 0;
}
GD1BuiltIn0GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD1BuiltIn0GDNodes__initFields(this);
    return 0;
}
GD1BuiltIn0GDNodes__new_0 :: proc() -&gt; i64 {
    GD1BuiltIn0GDNodes__clinit();
    this := jnew(jcid_GD1BuiltIn0GDNodes, jsize_GD1BuiltIn0GDNodes);
    GD1BuiltIn0GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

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
<xsl:text>// package org.allbinary.game.canvas.node.builtin
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas.node.builtin
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.canvas.GD1LayoutUtil
// jimport org.allbinary.game.canvas.GD1GDObjectsFactory
// jimport org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDStrings
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.game.layout.GDUtil

// jclass GD1BuiltIn1GDNodes extends Object
// jfield GD1BuiltIn1GDNodes logUtil commonStrings nullUtil arrayUtil smallIntegerSingletonFactory gameTickDisplayInfoSingleton gameGlobalsFactory gdUtil gameGlobals gdExtensionGDNodes gdObjectsFactory globals imageResources NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
GD1BuiltIn1GDNodes__sinit: i64 = 0;
GD1BuiltIn1GDNodes__sv_instance: i64 = 0;
GD1BuiltIn1GDNodes__sget_instance :: proc() -&gt; i64 { GD1BuiltIn1GDNodes__clinit(); return GD1BuiltIn1GDNodes__sv_instance; }
GD1BuiltIn1GDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1BuiltIn1GDNodes__clinit(); GD1BuiltIn1GDNodes__sv_instance = v; return v; }
GD1BuiltIn1GDNodes__clinit :: proc() -&gt; i64 {
    if GD1BuiltIn1GDNodes__sinit != 0 { return 0; }
    GD1BuiltIn1GDNodes__sinit = 1;
    Object__clinit();
    GD1BuiltIn1GDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1BuiltIn1GDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1BuiltIn1GDNodes__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_gdObjectsFactory(this, GD1GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_imageResources(this, GD1SpecialAnimationImageResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__uset_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(this, GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD1BuiltIn1GDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1BuiltIn1GDNodes__clinit();
        if jt(jb(GD1BuiltIn1GDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1BuiltIn1GDNodes__sset_instance(GD1BuiltIn1GDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1BuiltIn1GDNodes__sget_instance(); }
    return 0;
}
GD1BuiltIn1GDNodes__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD1BuiltIn1GDNodes__initFields(this);
    return 0;
}
GD1BuiltIn1GDNodes__new_0 :: proc() -&gt; i64 {
    GD1BuiltIn1GDNodes__clinit();
    this := jnew(jcid_GD1BuiltIn1GDNodes, jsize_GD1BuiltIn1GDNodes);
    GD1BuiltIn1GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[2])"><xsl:call-template name="events81"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[3])"><xsl:call-template name="events82"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="events0">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events1">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events2">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_RightGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_RightGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_RightGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_RightGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 11, l_RightGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events3">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_ShipGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_ShipGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_ShipGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_ShipGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 7, l_ShipGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events4">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BackgroundGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BackgroundGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_BackgroundGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_BackgroundGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 8, l_BackgroundGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events5">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_BaseGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_BaseGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 19, l_BaseGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events6">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events7">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events8">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BaseGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_BaseGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_BaseGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 19, l_BaseGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events9">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events10">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events11">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_Invader2GDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_Invader2GDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_Invader2GDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_Invader2GDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 5, l_Invader2GDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events12">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events13">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events14">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_Invader3GDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_Invader3GDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_Invader3GDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_Invader3GDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 6, l_Invader3GDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events15">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events16">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events17">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events18">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events19">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events20">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events21">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events22">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events23">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events24">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events25">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events26">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events27">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BulletGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_BulletGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_BulletGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 9, l_BulletGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id152"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events28">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BombGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BombGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_BombGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_BombGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 16, l_BombGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id153"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events29">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events30">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events31">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events32">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events33">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events34">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events35">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events36">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events37">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true"));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events38">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events39">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_LeftGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_LeftGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_LeftGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_LeftGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 10, l_LeftGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id170"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id171"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events40">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_FireGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_FireGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_FireGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_FireGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 12, l_FireGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id172"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id173"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events41">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events42">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events43">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BackgroundGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_BackgroundGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_BackgroundGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_BackgroundGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 8, l_BackgroundGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id174"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id175"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events44">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events45">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals gdStrings EVENT_AS_STRING_@NODE_ID@ iterationTotal
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdStrings(this, GDStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__uset_iterationTotal(this, 0);
            for jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                GD@NODE_ID@GDNode__uset_iterationTotal(this, jladd(GD@NODE_ID@GDNode__uget_iterationTotal(this), 1));
                if jt(jb(jlrem(GD@NODE_ID@GDNode__uget_iterationTotal(this), 10000) == 0)) {
                    jm_putF_3(GD@NODE_ID@GDNode__uget_logUtil(this), jr_concat(jr_concat(GD@NODE_ID@GDNode__uget_EVENT_AS_STRING_@NODE_ID@(this), jr_strOf(jgetf_LONG_RUNNING_WHILE_LOOP(GD@NODE_ID@GDNode__uget_gdStrings(this)))), jr_strOfLong(GD@NODE_ID@GDNode__uget_iterationTotal(this))), this, jgetf_PROCESS(GD@NODE_ID@GDNode__uget_commonStrings(this)));
                    if jexc != 0 { break; }
                }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
            }
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__uset_iterationTotal(this, 0);
            for jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                GD@NODE_ID@GDNode__uset_iterationTotal(this, jladd(GD@NODE_ID@GDNode__uget_iterationTotal(this), 1));
                if jt(jb(jlrem(GD@NODE_ID@GDNode__uget_iterationTotal(this), 10000) == 0)) {
                    jm_putF_3(GD@NODE_ID@GDNode__uget_logUtil(this), jr_concat(jr_concat(GD@NODE_ID@GDNode__uget_EVENT_AS_STRING_@NODE_ID@(this), jr_strOf(jgetf_LONG_RUNNING_WHILE_LOOP(GD@NODE_ID@GDNode__uget_gdStrings(this)))), jr_strOfLong(GD@NODE_ID@GDNode__uget_iterationTotal(this))), this, jgetf_PROCESS(GD@NODE_ID@GDNode__uget_commonStrings(this)));
                    if jexc != 0 { break; }
                }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { break; }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { break; }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
            }
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__uset_iterationTotal(this, 0);
            for jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                GD@NODE_ID@GDNode__uset_iterationTotal(this, jladd(GD@NODE_ID@GDNode__uget_iterationTotal(this), 1));
                if jt(jb(jlrem(GD@NODE_ID@GDNode__uget_iterationTotal(this), 10000) == 0)) {
                    jm_putF_3(GD@NODE_ID@GDNode__uget_logUtil(this), jr_concat(jr_concat(GD@NODE_ID@GDNode__uget_EVENT_AS_STRING_@NODE_ID@(this), jr_strOf(jgetf_LONG_RUNNING_WHILE_LOOP(GD@NODE_ID@GDNode__uget_gdStrings(this)))), jr_strOfLong(GD@NODE_ID@GDNode__uget_iterationTotal(this))), this, jgetf_PROCESS(GD@NODE_ID@GDNode__uget_commonStrings(this)));
                    if jexc != 0 { break; }
                }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { break; }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { break; }
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
            }
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__uset_iterationTotal(this, 0);
            for jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                GD@NODE_ID@GDNode__uset_iterationTotal(this, jladd(GD@NODE_ID@GDNode__uget_iterationTotal(this), 1));
                if jt(jb(jlrem(GD@NODE_ID@GDNode__uget_iterationTotal(this), 10000) == 0)) {
                    jm_putF_3(GD@NODE_ID@GDNode__uget_logUtil(this), jr_concat(jr_concat(GD@NODE_ID@GDNode__uget_EVENT_AS_STRING_@NODE_ID@(this), jr_strOf(jgetf_LONG_RUNNING_WHILE_LOOP(GD@NODE_ID@GDNode__uget_gdStrings(this)))), jr_strOfLong(GD@NODE_ID@GDNode__uget_iterationTotal(this))), this, jgetf_PROCESS(GD@NODE_ID@GDNode__uget_commonStrings(this)));
                    if jexc != 0 { break; }
                }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { break; }
            }
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events46">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events47">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events48">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events49">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_Invader1GDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_Invader1GDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_Invader1GDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_Invader1GDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 4, l_Invader1GDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id188"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id189"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id190"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events50">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events51">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_size3: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD@NODE_ID@GDNode__uget_globals(this)));
            if jexc != 0 { return 0; }
            if true {
                l_index3: i64 = 0;
                jfirst_N89547 := true;
                for {
                    if !jfirst_N89547 {
                        l_index3 = ji(l_index3 + 1);
                    }
                    jfirst_N89547 = false;
                    if !jt(jb(l_index3 &lt; l_size3)) { break; }
                l_gdGameLayerList: i64 = jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD@NODE_ID@GDNode__uget_globals(this)), l_index3);
                if jexc != 0 { break; }
                jm_processList_1(this, l_gdGameLayerList);
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_size3: i64 = jm_size_0(jgetf_EnemyGDGameLayerListOfList(GD@NODE_ID@GDNode__uget_globals(this)));
            if jexc != 0 { return 0; }
            if true {
                l_index3: i64 = 0;
                jfirst_N90022 := true;
                for {
                    if !jfirst_N90022 {
                        l_index3 = ji(l_index3 + 1);
                    }
                    jfirst_N90022 = false;
                    if !jt(jb(l_index3 &lt; l_size3)) { break; }
                l_gdGameLayerList: i64 = jm_get_1(jgetf_EnemyGDGameLayerListOfList(GD@NODE_ID@GDNode__uget_globals(this)), l_index3);
                if jexc != 0 { break; }
                jm_processList_1(this, l_gdGameLayerList);
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_EnemyGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_EnemyGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 0, l_EnemyGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events52">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events53">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events54">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events55">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events56">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events57">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events58">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events59">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events60">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events61">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events62">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events63">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events64">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events65">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events66">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events67">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events68">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processCreate_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processEnd_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events69">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events70">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events71">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events72">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events73">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_UFOGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return jm_process_0(this); }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            l_gdGameLayerList: i64 = jgetf_UFOGDGameLayerList(GD@NODE_ID@GDNode__uget_globals(this));
            jm_processList_1(this, l_gdGameLayerList);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processList_1 :: proc(this: i64, p_gdGameLayerList: i64) -&gt; i64 {
    l_gdGameLayerList: i64 = p_gdGameLayerList;
            l_UFOGDGameLayer: i64 = 0;
            l_index: i64 = 0;
            for jt(jb(l_index &lt; jm_size_0(l_gdGameLayerList))) {
                l_initialSize: i64 = jm_size_0(l_gdGameLayerList);
                if jexc != 0 { break; }
                l_UFOGDGameLayer = jm_get_1(l_gdGameLayerList, l_index);
                if jexc != 0 { break; }
                jr_aset(jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), 15, l_UFOGDGameLayer);
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id237"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { break; }
                if jt(jb(l_initialSize &gt; jm_size_0(l_gdGameLayerList))) {
                    l_index = ji(l_index - 1);
                }
                l_index = ji(l_index + 1);
            }
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events74">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events75">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), jgetf_tempGameLayerArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events76">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events77">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events78">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD0BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events79">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD1BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_process_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3)) {
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
                jm_processIndex_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_index3);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events80">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD1BuiltIn0GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events81">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals
// jouter GD@NODE_ID@GDNode GD1BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="events82">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>// jclass GD@NODE_ID@GDNode extends GDNode
// jfield GD@NODE_ID@GDNode jouter nullUtil gdUtil gameGlobals gdExtensionGDNodes globals EVENT_AS_STRING_@NODE_ID@
// jouter GD@NODE_ID@GDNode GD1BuiltIn1GDNodes
GD@NODE_ID@GDNode__sinit: i64 = 0;
GD@NODE_ID@GDNode__clinit :: proc() -&gt; i64 {
    if GD@NODE_ID@GDNode__sinit != 0 { return 0; }
    GD@NODE_ID@GDNode__sinit = 1;
    GDNode__clinit();
    return 0;
}
GD@NODE_ID@GDNode__initFields :: proc(this: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD@NODE_ID@GDNode__uset_EVENT_AS_STRING_@NODE_ID@(this, jr_str("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="));
    if jexc != 0 { return 0; }
    return 0;
}
GD@NODE_ID@GDNode__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__uset_jouter(this, p_jouter);
            GDNode__init_1(this, @NODE_ID@);
            if jexc != 0 { return 0; }
            GD@NODE_ID@GDNode__initFields(this);
    return 0;
}
GD@NODE_ID@GDNode__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    GD@NODE_ID@GDNode__clinit();
    this := jnew(jcid_GD@NODE_ID@GDNode, jsize_GD@NODE_ID@GDNode);
    GD@NODE_ID@GDNode__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
GD@NODE_ID@GDNode__m_process_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processIndex_1 :: proc(this: i64, p_index3: i64) -&gt; i64 {
    l_index3: i64 = p_index3;
            GDNode__m_processStats_0(this);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -&gt; i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
            GDNode__m_processMotionStats_1(this, l_motionGestureEvent);
            if jexc != 0 { return 0; }
            if jt(jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput)) {
                jm_processMotion_2(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_motionGestureEvent, l_lastMotionGestureInput);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -&gt; i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
            GDNode__m_processGDStats_1(this, l_gameLayerArray);
            if jexc != 0 { return 0; }
            if jt(jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray)) {
                jm_processGD_1(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))), l_gameLayerArray);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
GD@NODE_ID@GDNode__m_processReleased_0 :: proc(this: i64) -&gt; i64 {
            GDNode__m_processReleasedStats_0(this);
            if jexc != 0 { return 0; }
            if jt(jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))))) {
                jm_processReleased_0(jr_aget(jgetf_nodeArray(GD@NODE_ID@GDNode__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD@NODE_ID@GDNode__uget_gameGlobals(this))));
                if jexc != 0 { return 0; }
                { return 1; }
            }
            { return 0; }
    return 0;
}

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
