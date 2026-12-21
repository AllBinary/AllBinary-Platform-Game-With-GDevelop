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
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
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
<xsl:variable name="node17658" select="number(substring(generate-id($events[11]),2)) - 65536"/>
<xsl:variable name="node17688" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="node17722" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="node17727" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="node17748" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="node17773" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="node17778" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="node17801" select="number(substring(generate-id($events[15]),2)) - 65536"/>
<xsl:variable name="node17831" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="node17859" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="node17864" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="node17885" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="node17910" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="node17915" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="node17933" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="node17956" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="node17961" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="node17979" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="node17981" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="node18027" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="node18045" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18067" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="node18085" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="node18107" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="node18127" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="node18132" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="node18150" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="node18168" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="node18188" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="node18211" select="number(substring(generate-id($events[23]),2)) - 65536"/>
<xsl:variable name="node18241" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="node18246" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="node18264" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="node18282" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="node18301" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="node18306" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="node18324" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="node18338" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="node18350" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="node18362" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="node18375" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="node18380" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="node18397" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18402" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="node18420" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="node18438" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="node18456" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="node18461" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="node18551" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="node18574" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="node18592" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="node18610" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="node18615" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="node18701" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="node18711" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node18716" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="node18734" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="node18752" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="node18770" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="node18775" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="node18890" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="node18895" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="node18909" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="node18935" select="number(substring(generate-id($events[35]),2)) - 65536"/>
<xsl:variable name="node18965" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="node18970" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="node18975" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="node18993" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="node19011" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="node19029" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="node19034" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="node19052" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="node19072" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="node19077" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="node19095" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="node19113" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="node19136" select="number(substring(generate-id($events[40]),2)) - 65536"/>
<xsl:variable name="node19166" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="node19171" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="node19190" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="node19206" select="number(substring(generate-id($events[42]),2)) - 65536"/>
<xsl:variable name="node19236" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="node19241" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="node19259" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="node19277" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="node19296" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="node19301" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="node19319" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="node19337" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="node19356" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="node19361" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="node19379" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="node19397" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="node19416" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="node19421" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="node19439" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="node19457" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="node19476" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="node19481" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="node19499" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="node19517" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="node19559" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="node19564" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="node19578" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="node19592" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="node19606" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="node19620" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="node19634" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="node19652" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="node19657" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="node19676" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="node19681" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19699" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="node19719" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="node19724" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="node19743" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="node19748" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="node19786" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="node19791" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="node19810" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="node19815" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="node19833" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="node19855" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="node19883" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="node19906" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="node19911" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node19925" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="node19930" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="node19948" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="node19968" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="node19973" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="node19987" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="node19992" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="node20010" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="node20030" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="node20035" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="node20049" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="node20054" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="node20072" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="node20094" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="node20121" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="node20144" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node20149" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="node20168" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="node20182" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="node20196" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="node20232" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="node20258" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="node20263" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="node20282" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="node20296" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="node20328" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="node20354" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="node20359" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20378" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="node20392" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="node20406" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="node20432" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="node20437" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="node20455" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="node20460" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="node20478" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="node20497" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="node20520" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="node20525" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="node20543" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="node20548" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="node20566" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="node20580" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="node20603" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="node20608" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="node20627" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="node20641" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="node20655" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="node20673" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="node20699" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="node20722" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="node20727" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="node20744" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="node20749" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="node20767" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="node20789" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="node20805" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="node20810" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="node20828" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="node20833" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="node20847" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="node20877" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="node20882" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="node20901" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="node20915" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="node20929" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="node20947" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="node20965" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="node20991" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="node21014" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="node21019" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="node21037" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="node21072" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="node21095" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="node21100" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="node21142" select="number(substring(generate-id($events[84]),2)) - 65536"/>
<xsl:variable name="node21172" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="node21177" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="node21241" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="node21267" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="node21272" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="node21290" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
<xsl:variable name="node22250" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node22255" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node22266" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node22284" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node22302" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node22320" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node22338" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node22357" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node22387" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node22392" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="node22406" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node22424" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node22429" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node22440" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0 and $partition=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12136"/>
<xsl:call-template name="part24218"/>
<xsl:call-template name="part36290"/>
<xsl:call-template name="part48407"/>
<xsl:call-template name="part60489"/>
<xsl:call-template name="part72565"/>
<xsl:call-template name="part84658"/>
<xsl:call-template name="part98045"/>
<xsl:call-template name="part110309"/>
<xsl:call-template name="part122491"/>
<xsl:call-template name="part134840"/>
<xsl:call-template name="part146957"/>
<xsl:call-template name="part159051"/>
<xsl:call-template name="part171144"/>
<xsl:call-template name="part183301"/>
<xsl:call-template name="part195400"/>
<xsl:call-template name="part207594"/>
<xsl:call-template name="part219697"/>
<xsl:call-template name="part231854"/>
<xsl:call-template name="part244022"/>
<xsl:call-template name="part256184"/>
<xsl:call-template name="part268268"/>
<xsl:call-template name="part280350"/>
<xsl:call-template name="part292479"/>
</xsl:when>
<xsl:when test="$index=0 and $partition=1">
<xsl:call-template name="part297258"/>
<xsl:call-template name="part309360"/>
<xsl:call-template name="part321572"/>
<xsl:call-template name="part333706"/>
<xsl:call-template name="part345875"/>
<xsl:call-template name="part358034"/>
<xsl:call-template name="part370154"/>
<xsl:call-template name="part382231"/>
<xsl:call-template name="part394344"/>
<xsl:call-template name="part407359"/>
<xsl:call-template name="part419440"/>
<xsl:call-template name="part431514"/>
<xsl:call-template name="part443671"/>
<xsl:call-template name="part455816"/>
<xsl:call-template name="part467940"/>
<xsl:call-template name="part480092"/>
<xsl:call-template name="part492297"/>
<xsl:call-template name="part504386"/>
<xsl:call-template name="part516505"/>
<xsl:call-template name="part528596"/>
<xsl:call-template name="part540776"/>
<xsl:call-template name="part552853"/>
<xsl:call-template name="part564955"/>
<xsl:call-template name="part577079"/>
<xsl:call-template name="part589244"/>
<xsl:call-template name="part601372"/>
<xsl:call-template name="part613504"/>
</xsl:when>
<xsl:when test="$index=1 and $partition=0">
<xsl:call-template name="part619337"/>
<xsl:call-template name="part631454"/>
<xsl:call-template name="part643594"/>
</xsl:when>
<xsl:when test="$index=1 and $partition=1">
<xsl:call-template name="part648936"/>
<xsl:call-template name="part661068"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
#include &lt;java/lang/JavaInnerConstruction.h&gt;

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        




class GameGlobalsFactory;
class GDGameGlobals;

class GD0GDObjectsFactory;
class GD0SpecialAnimationGlobals;
class GD0SpecialAnimationImageResources;
class GDExtensionGDNodes;

class GDGameLayer;

#include &lt;org/allbinary/game/layout/GDNode.h&gt;




class GameTickDisplayInfoSingleton;
class MotionGestureInput;
class MotionGestureEvent;
class SmallIntegerSingletonFactory;
class CommonStrings;

class LogUtil;



class BasicArrayList;

class NullUtil;

class ArrayUtil;
class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //selectedNodeIdSet=1
class GD0BuiltIn0GDNodes
            : public virtual Object
             {
public: class GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode;

    private: static Object* instance;

    public: static GD0BuiltIn0GDNodes* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0SpecialAnimationImageResources* imageResources;

public: GD0BuiltIn0GDNodes();
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>;
</xsl:text>
</xsl:template>

<xsl:template name="part12136">
<xsl:text>//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17722"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17722"/><xsl:text> = "Event - nodeId=N83258 - </xsl:text><xsl:value-of select="$node17722"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17722"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17773"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17773"/><xsl:text> = "Event - nodeId=N83309 - </xsl:text><xsl:value-of select="$node17773"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17773"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17801"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17801"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17831"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17831"/><xsl:text> = "Event - nodeId=N83367 - </xsl:text><xsl:value-of select="$node17831"/><xsl:text> position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17910"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17910"/><xsl:text> = "Event - nodeId=N83446 - </xsl:text><xsl:value-of select="$node17910"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node18211"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18211"/><xsl:text>;
</xsl:text>
</xsl:template>

<xsl:template name="part24218">
<xsl:text>//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18241"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18241"/><xsl:text> = "Event - nodeId=N83777 - </xsl:text><xsl:value-of select="$node18241"/><xsl:text> position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18241"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18301"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18301"/><xsl:text> = "Event - nodeId=N83837 - </xsl:text><xsl:value-of select="$node18301"/><xsl:text> position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18301"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node18551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18551"/><xsl:text> = "Event - nodeId=N84087 - </xsl:text><xsl:value-of select="$node18551"/><xsl:text> position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18610"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18610"/><xsl:text> = "Event - nodeId=N84146 - </xsl:text><xsl:value-of select="$node18610"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18610"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18701"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18701"/><xsl:text> = "Event - nodeId=N84237 - </xsl:text><xsl:value-of select="$node18701"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18701"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node18711"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18711"/><xsl:text> = "Event - nodeId=N84247 - </xsl:text><xsl:value-of select="$node18711"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18770"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18770"/><xsl:text> = "Event - nodeId=N84306 - </xsl:text><xsl:value-of select="$node18770"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="part36290">
<xsl:text>
                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18770"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18890"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18890"/><xsl:text> = "Event - nodeId=N84426 - </xsl:text><xsl:value-of select="$node18890"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18970"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18970"/><xsl:text> = "Event - nodeId=N84506 - </xsl:text><xsl:value-of select="$node18970"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18970"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19072"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19072"/><xsl:text> = "Event - nodeId=N84608 - </xsl:text><xsl:value-of select="$node19072"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19072"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19652"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19652"/><xsl:text> = "Event - nodeId=N85188 - </xsl:text><xsl:value-of select="$node19652"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19743"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19743"/><xsl:text> = "Event - nodeId=N85279 - </xsl:text><xsl:value-of select="$node19743"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19810"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19810"/><xsl:text> = "Event - nodeId=N85346 - </xsl:text><xsl:value-of select="$node19810"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19883"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="part48407">
<xsl:text>
    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19883"/><xsl:text> = "Event - nodeId=N85419 - </xsl:text><xsl:value-of select="$node19883"/><xsl:text> position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19883"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20030"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20030"/><xsl:text> = "Event - nodeId=N85566 - </xsl:text><xsl:value-of select="$node20030"/><xsl:text> position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20030"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node20121"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20121"/><xsl:text> = "Event - nodeId=N85657 - </xsl:text><xsl:value-of select="$node20121"/><xsl:text> position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20121"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20144"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20144"/><xsl:text> = "Event - nodeId=N85680 - </xsl:text><xsl:value-of select="$node20144"/><xsl:text> position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20144"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20354"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20354"/><xsl:text> = "Event - nodeId=N85890 - </xsl:text><xsl:value-of select="$node20354"/><xsl:text> position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20354"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node20432"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20432"/><xsl:text> = "Event - nodeId=N85968 - </xsl:text><xsl:value-of select="$node20432"/><xsl:text> position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20432"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node20520"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20520"/><xsl:text> = "Event - nodeId=N86056 - </xsl:text><xsl:value-of select="$node20520"/><xsl:text> position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20520"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20543"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode: public GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="part60489">
<xsl:text>
    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20543"/><xsl:text> = "Event - nodeId=N86079 - </xsl:text><xsl:value-of select="$node20543"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20543"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20603"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20603"/><xsl:text> = "Event - nodeId=N86139 - </xsl:text><xsl:value-of select="$node20603"/><xsl:text> position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20603"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20722"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20722"/><xsl:text> = "Event - nodeId=N86258 - </xsl:text><xsl:value-of select="$node20722"/><xsl:text> position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20722"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20744"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20744"/><xsl:text> = "Event - nodeId=N86280 - </xsl:text><xsl:value-of select="$node20744"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node20991"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20991"/><xsl:text> = "Event - nodeId=N86527 - </xsl:text><xsl:value-of select="$node20991"/><xsl:text> position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20991"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node21014"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21014"/><xsl:text> = "Event - nodeId=N86550 - </xsl:text><xsl:value-of select="$node21014"/><xsl:text> position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21014"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21072"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21072"/><xsl:text> = "Event - nodeId=N86608 - </xsl:text><xsl:value-of select="$node21072"/><xsl:text> position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
</xsl:text>
</xsl:template>

<xsl:template name="part72565">
<xsl:text>            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21072"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node21142"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21142"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node21172"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21172"/><xsl:text> = "Event - nodeId=N86708 - </xsl:text><xsl:value-of select="$node21172"/><xsl:text> position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21172"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21241"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21241"/><xsl:text> = "Event - nodeId=N86777 - </xsl:text><xsl:value-of select="$node21241"/><xsl:text> position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true";


};

            
    public: GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21241"/><xsl:text>;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_H_COMPLETE
        



#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif




#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h"
        
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDStrings.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part84658">
<xsl:text>
      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode.h"
//selectedNodeIdSet=1
decltype(GD0BuiltIn0GDNodes::instance) GD0BuiltIn0GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0BuiltIn0GDNodes::getInstance() -&gt; GD0BuiltIn0GDNodes* { static std::unique_ptr&lt;GD0BuiltIn0GDNodes&gt; value(new GD0BuiltIn0GDNodes()); return value.get(); }


GD0BuiltIn0GDNodes::GD0BuiltIn0GDNodes() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), imageResources(GD0SpecialAnimationImageResources::getInstance()), NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17722"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17773"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17801"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18211"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18241"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18301"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18610"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18701"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18770"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18970"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19072"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19883"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20030"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20121"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20144"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20354"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20432"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20520"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20543"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20603"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20722"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20991"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21014"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21072"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21142"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21172"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21241"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode(); }, this)){
</xsl:text>
</xsl:template>

<xsl:template name="part98045">
<xsl:text>}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
</xsl:text>
</xsl:template>

<xsl:template name="part110309">
<xsl:text>                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>]-&gt;processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="part122491">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;RightGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;RightGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* RightGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
RightGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[11]= RightGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;ShipGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;ShipGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* ShipGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
ShipGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[7]= ShipGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17722"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BackgroundGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BackgroundGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17722"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* BackgroundGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
BackgroundGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[8]= BackgroundGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17727"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17748"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17773"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){
</xsl:text>
</xsl:template>

<xsl:template name="part134840">
<xsl:text>
                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17773"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* BaseGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
BaseGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[19]= BaseGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17778"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17801"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17801"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17831"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17831"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17910"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node17910"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* BaseGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
BaseGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[19]= BaseGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17915"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="part146957">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17933"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18211"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18211"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18241"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18241"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18301"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="part159051">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18301"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18551"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;Invader2GDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;Invader2GDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18551"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* Invader2GDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
Invader2GDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[5]= Invader2GDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18574"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18592"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18610"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18701"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18610"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18610"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18701"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){
</xsl:text>
</xsl:template>

<xsl:template name="part171144">
<xsl:text>
                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18701"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18711"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;Invader3GDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;Invader3GDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18711"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* Invader3GDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
Invader3GDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[6]= Invader3GDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18716"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18734"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18752"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18770"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18770"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18770"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18890"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>]-&gt;processIndex(index3);
</xsl:text>
</xsl:template>

<xsl:template name="part183301">
<xsl:text>    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18890"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18970"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node18970"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19072"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>]-&gt;processIndex(index3))
</xsl:text>
</xsl:template>

<xsl:template name="part195400">
<xsl:text>                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19072"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19652"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19652"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19743"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
</xsl:text>
</xsl:template>

<xsl:template name="part207594">
<xsl:text>                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19743"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19810"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19810"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19883"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="part219697">
<xsl:text>    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node19883"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20030"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20030"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20121"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20121"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20144"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part231854">
<xsl:text>                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20144"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20354"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20354"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>]-&gt;processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="part244022">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20432"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20432"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* BulletGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
BulletGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[9]= BulletGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20437"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20455"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20520"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20520"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* BombGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
BombGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[16]= BombGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20525"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20543"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20543"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
</xsl:text>
</xsl:template>

<xsl:template name="part256184">
<xsl:text>GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20543"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20603"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20603"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20722"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
</xsl:text>
</xsl:template>

<xsl:template name="part268268">
<xsl:text>}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20722"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20744"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20744"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20991"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
</xsl:text>
</xsl:template>

<xsl:template name="part280350">
<xsl:text>    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node20991"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21014"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21014"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21072"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21072"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21142"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21142"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){
</xsl:text>
</xsl:template>

<xsl:template name="part292479">
<xsl:text>
                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21172"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21172"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21241"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21241"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN0GDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part297258">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
#include &lt;java/lang/JavaInnerConstruction.h&gt;

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        




class GameGlobalsFactory;
class GDGameGlobals;

class GD0GDObjectsFactory;
class GD0SpecialAnimationGlobals;
class GD0SpecialAnimationImageResources;
class GDExtensionGDNodes;

class GDGameLayer;

#include &lt;org/allbinary/game/layout/GDNode.h&gt;

class GDStrings;


class GameTickDisplayInfoSingleton;
class MotionGestureInput;
class MotionGestureEvent;
class SmallIntegerSingletonFactory;
class CommonStrings;

class LogUtil;



class BasicArrayList;

class NullUtil;

class ArrayUtil;
class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //selectedNodeIdSet=7
class GD0BuiltIn1GDNodes
            : public virtual Object
             {
public: class GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode;

    private: static Object* instance;

    public: static GD0BuiltIn1GDNodes* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0SpecialAnimationImageResources* imageResources;

public: GD0BuiltIn1GDNodes();
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="part309360">
<xsl:text>
    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";


};

            
    public: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17658"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17658"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17688"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17688"/><xsl:text> = "Event - nodeId=N83224 - </xsl:text><xsl:value-of select="$node17688"/><xsl:text> position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";


};

            
    public: GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17859"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17859"/><xsl:text> = "Event - nodeId=N83395 - </xsl:text><xsl:value-of select="$node17859"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17956"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17956"/><xsl:text> = "Event - nodeId=N83492 - </xsl:text><xsl:value-of select="$node17956"/><xsl:text> position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>;
//BuiltinCommonInstructions::While - //nodeId=</xsl:text><xsl:value-of select="$node17979"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode();

    public: GDStrings* gdStrings;

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17979"/><xsl:text> = "Event - nodeId=N83515 - </xsl:text><xsl:value-of select="$node17979"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=";

    public: int64_t iterationTotal= 0;

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);


};

            
    public: GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18127"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="part321572">
<xsl:text>//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18127"/><xsl:text> = "Event - nodeId=N83663 - </xsl:text><xsl:value-of select="$node18127"/><xsl:text> position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node18188"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18188"/><xsl:text> = "Event - nodeId=N83724 - </xsl:text><xsl:value-of select="$node18188"/><xsl:text> position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18188"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18375"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18375"/><xsl:text> = "Event - nodeId=N83911 - </xsl:text><xsl:value-of select="$node18375"/><xsl:text> position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18375"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node18397"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18397"/><xsl:text> = "Event - nodeId=N83933 - </xsl:text><xsl:value-of select="$node18397"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node18456"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18456"/><xsl:text> = "Event - nodeId=N83992 - </xsl:text><xsl:value-of select="$node18456"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18456"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node18935"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18935"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node18965"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18965"/><xsl:text> = "Event - nodeId=N84501 - </xsl:text><xsl:value-of select="$node18965"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19029"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="part333706">
<xsl:text>
    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19029"/><xsl:text> = "Event - nodeId=N84565 - </xsl:text><xsl:value-of select="$node19029"/><xsl:text> position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node19136"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19136"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19166"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19166"/><xsl:text> = "Event - nodeId=N84702 - </xsl:text><xsl:value-of select="$node19166"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>;
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node19206"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19206"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19236"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19236"/><xsl:text> = "Event - nodeId=N84772 - </xsl:text><xsl:value-of select="$node19236"/><xsl:text> position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19236"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19296"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19296"/><xsl:text> = "Event - nodeId=N84832 - </xsl:text><xsl:value-of select="$node19296"/><xsl:text> position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19296"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19356"/><xsl:text> = "Event - nodeId=N84892 - </xsl:text><xsl:value-of select="$node19356"/><xsl:text> position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19356"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19416"/><xsl:text> = "Event - nodeId=N84952 - </xsl:text><xsl:value-of select="$node19416"/><xsl:text> position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19416"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19476"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="part345875">
<xsl:text>//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19476"/><xsl:text> = "Event - nodeId=N85012 - </xsl:text><xsl:value-of select="$node19476"/><xsl:text> position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19476"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19559"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19559"/><xsl:text> = "Event - nodeId=N85095 - </xsl:text><xsl:value-of select="$node19559"/><xsl:text> position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19559"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19676"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19676"/><xsl:text> = "Event - nodeId=N85212 - </xsl:text><xsl:value-of select="$node19676"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19719"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19719"/><xsl:text> = "Event - nodeId=N85255 - </xsl:text><xsl:value-of select="$node19719"/><xsl:text> position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19786"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19786"/><xsl:text> = "Event - nodeId=N85322 - </xsl:text><xsl:value-of select="$node19786"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19906"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19906"/><xsl:text> = "Event - nodeId=N85442 - </xsl:text><xsl:value-of select="$node19906"/><xsl:text> position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="part358034">
<xsl:text>
                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19906"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19925"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19925"/><xsl:text> = "Event - nodeId=N85461 - </xsl:text><xsl:value-of select="$node19925"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19968"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19968"/><xsl:text> = "Event - nodeId=N85504 - </xsl:text><xsl:value-of select="$node19968"/><xsl:text> position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19968"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node19987"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19987"/><xsl:text> = "Event - nodeId=N85523 - </xsl:text><xsl:value-of select="$node19987"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20049"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20049"/><xsl:text> = "Event - nodeId=N85585 - </xsl:text><xsl:value-of select="$node20049"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20258"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20258"/><xsl:text> = "Event - nodeId=N85794 - </xsl:text><xsl:value-of select="$node20258"/><xsl:text> position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20258"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20455"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20455"/><xsl:text> = "Event - nodeId=N85991 - </xsl:text><xsl:value-of select="$node20455"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20455"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node20497"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode();
</xsl:text>
</xsl:template>

<xsl:template name="part370154">
<xsl:text>
    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20497"/><xsl:text> = "Event - nodeId=N86033 - </xsl:text><xsl:value-of select="$node20497"/><xsl:text> position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20497"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node20699"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20699"/><xsl:text> = "Event - nodeId=N86235 - </xsl:text><xsl:value-of select="$node20699"/><xsl:text> position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20699"/><xsl:text>;
//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node20805"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20805"/><xsl:text> = "Event - nodeId=N86341 - </xsl:text><xsl:value-of select="$node20805"/><xsl:text> position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: void processList(BasicArrayList* gdGameLayerList);


};

            
    public: GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20805"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20828"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20828"/><xsl:text> = "Event - nodeId=N86364 - </xsl:text><xsl:value-of select="$node20828"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20828"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node20877"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20877"/><xsl:text> = "Event - nodeId=N86413 - </xsl:text><xsl:value-of select="$node20877"/><xsl:text> position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node20877"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node21095"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21095"/><xsl:text> = "Event - nodeId=N86631 - </xsl:text><xsl:value-of select="$node21095"/><xsl:text> position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21095"/><xsl:text>;
//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node21267"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="part382231">
<xsl:text>//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode: public GDNode {

    public: GD0BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD0SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21267"/><xsl:text> = "Event - nodeId=N86803 - </xsl:text><xsl:value-of select="$node21267"/><xsl:text> position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node21267"/><xsl:text>;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_H_COMPLETE
        



#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDStrings.h&gt;)
#include &lt;org/allbinary/game/layout/GDStrings.h&gt;
#endif


#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h"
        
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDStrings.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode.h"
</xsl:text>
</xsl:template>

<xsl:template name="part394344">
<xsl:text>//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode.h"
//selectedNodeIdSet=7
decltype(GD0BuiltIn1GDNodes::instance) GD0BuiltIn1GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0BuiltIn1GDNodes::getInstance() -&gt; GD0BuiltIn1GDNodes* { static std::unique_ptr&lt;GD0BuiltIn1GDNodes&gt; value(new GD0BuiltIn1GDNodes()); return value.get(); }


GD0BuiltIn1GDNodes::GD0BuiltIn1GDNodes() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), imageResources(GD0SpecialAnimationImageResources::getInstance()), NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17658"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18188"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18375"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18456"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18935"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19136"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19206"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19236"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19296"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19356"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19416"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19476"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19559"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19906"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19968"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20258"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20455"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20497"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20699"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20805"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20828"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node20877"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21095"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node21267"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode(); }, this)){
</xsl:text>
</xsl:template>

<xsl:template name="part407359">
<xsl:text>}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;LeftGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;LeftGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* LeftGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
LeftGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[10]= LeftGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;FireGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;FireGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* FireGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
FireGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[12]= FireGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17658"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17658"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17688"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17688"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17859"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode::process() -&gt; bool{
</xsl:text>
</xsl:template>

<xsl:template name="part419440">
<xsl:text>GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BackgroundGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BackgroundGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17859"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* BackgroundGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
BackgroundGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[8]= BackgroundGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17864"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17885"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17956"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17956"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node17979"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdStrings(GDStrings::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;iterationTotal= 0;
    

        while(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>]-&gt;process())
        {
this-&gt;iterationTotal++;
    

                        if(this-&gt;iterationTotal % 10000 == 0)
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(this-&gt;EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17979"/><xsl:text> +this-&gt;gdStrings-&gt;LONG_RUNNING_WHILE_LOOP +this-&gt;iterationTotal, this, this-&gt;commonStrings-&gt;PROCESS);
    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18027"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18067"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18107"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processEnd();
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;iterationTotal= 0;
    

        while(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>]-&gt;processIndex(index3))
</xsl:text>
</xsl:template>

<xsl:template name="part431514">
<xsl:text>        {
this-&gt;iterationTotal++;
    

                        if(this-&gt;iterationTotal % 10000 == 0)
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(this-&gt;EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17979"/><xsl:text> +this-&gt;gdStrings-&gt;LONG_RUNNING_WHILE_LOOP +this-&gt;iterationTotal, this, this-&gt;commonStrings-&gt;PROCESS);
    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18027"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18067"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18107"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processEnd();
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;iterationTotal= 0;
    

        while(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
        {
this-&gt;iterationTotal++;
    

                        if(this-&gt;iterationTotal % 10000 == 0)
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(this-&gt;EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17979"/><xsl:text> +this-&gt;gdStrings-&gt;LONG_RUNNING_WHILE_LOOP +this-&gt;iterationTotal, this, this-&gt;commonStrings-&gt;PROCESS);
    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18027"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18067"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18107"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processEnd();
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node17979"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;iterationTotal= 0;
    

        while(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>]-&gt;processGD(gameLayerArray))
        {
this-&gt;iterationTotal++;
    

                        if(this-&gt;iterationTotal % 10000 == 0)
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(this-&gt;EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17979"/><xsl:text> +this-&gt;gdStrings-&gt;LONG_RUNNING_WHILE_LOOP +this-&gt;iterationTotal, this, this-&gt;commonStrings-&gt;PROCESS);
    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18027"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18067"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18107"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]-&gt;processEnd();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]-&gt;processEnd();
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18127"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18127"/><xsl:text>GDNode::processReleased() -&gt; bool{
</xsl:text>
</xsl:template>

<xsl:template name="part443671">
<xsl:text>GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18188"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18188"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18375"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18375"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>]-&gt;processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="part455816">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18397"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;Invader1GDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;Invader1GDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18397"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* Invader1GDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
Invader1GDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[4]= Invader1GDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18402"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18420"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18438"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18456"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18456"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18456"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18935"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18935"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node18965"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    int32_t size3 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t index3 = 0;index3 &lt; size3; index3++)
        {

    BasicArrayList* gdGameLayerList = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(index3));;
    
this-&gt;processList(gdGameLayerList);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    int32_t size3 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t index3 = 0;index3 &lt; size3; index3++)
</xsl:text>
</xsl:template>

<xsl:template name="part467940">
<xsl:text>        {

    BasicArrayList* gdGameLayerList = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(index3));;
    
this-&gt;processList(gdGameLayerList);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node18965"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* EnemyGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
EnemyGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= EnemyGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18970"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19072"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19029"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19029"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19136"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19136"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19166"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>]-&gt;processGD(gameLayerArray))
</xsl:text>
</xsl:template>

<xsl:template name="part480092">
<xsl:text>                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19166"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19206"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19206"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19236"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19236"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19296"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
</xsl:text>
</xsl:template>

<xsl:template name="part492297">
<xsl:text>                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19296"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19356"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19356"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19416"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>]-&gt;processIndex(index3);
</xsl:text>
</xsl:template>

<xsl:template name="part504386">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19416"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19476"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19476"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part516505">
<xsl:text>                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19559"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19559"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19676"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                
</xsl:text>
</xsl:template>

<xsl:template name="part528596">
<xsl:text>


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19676"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19719"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19719"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19786"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19786"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>]-&gt;processReleased())
</xsl:text>
</xsl:template>

<xsl:template name="part540776">
<xsl:text>                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19906"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19906"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19925"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19925"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19968"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
</xsl:text>
</xsl:template>

<xsl:template name="part552853">
<xsl:text>


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19968"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node19987"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node19987"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20049"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processCreate();
</xsl:text>
</xsl:template>

<xsl:template name="part564955">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processEnd();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20049"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20258"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20258"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>]-&gt;processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="part577079">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20455"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20455"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20497"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20497"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20699"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20699"/><xsl:text>GDNode::processReleased() -&gt; bool{
</xsl:text>
</xsl:template>

<xsl:template name="part589244">
<xsl:text>GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20805"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;UFOGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;UFOGDGameLayerList;;
    
this-&gt;processList(gdGameLayerList);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20805"/><xsl:text>GDNode::processList(BasicArrayList* gdGameLayerList) -&gt; void{

    GDGameLayer* UFOGDGameLayer;;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    
UFOGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[15]= UFOGDGameLayer;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20810"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20828"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20828"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20828"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node20877"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
</xsl:text>
</xsl:template>

<xsl:template name="part601372">
<xsl:text>GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node20877"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21095"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21095"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
</xsl:text>
</xsl:template>

<xsl:template name="part613504">
<xsl:text>GDNode::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node21267"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>]-&gt;processIndex(index3);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>]-&gt;processGD(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD0BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node21267"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD0BUILTIN1GDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part619337">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
#include &lt;java/lang/JavaInnerConstruction.h&gt;

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        




class GameGlobalsFactory;
class GDGameGlobals;

class GD1GDObjectsFactory;
class GD1SpecialAnimationGlobals;
class GD1SpecialAnimationImageResources;
class GDExtensionGDNodes;

class GDGameLayer;

#include &lt;org/allbinary/game/layout/GDNode.h&gt;




class GameTickDisplayInfoSingleton;
class MotionGestureInput;
class MotionGestureEvent;
class SmallIntegerSingletonFactory;
class CommonStrings;

class LogUtil;





class NullUtil;

class ArrayUtil;
class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //selectedNodeIdSet=4
class GD1BuiltIn0GDNodes
            : public virtual Object
             {
public: class GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode;

    private: static Object* instance;

    public: static GD1BuiltIn0GDNodes* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1SpecialAnimationImageResources* imageResources;

public: GD1BuiltIn0GDNodes();
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node22250"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode: public GDNode {

    public: GD1BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD1SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node22250"/><xsl:text> = "Event - nodeId=N87786 - </xsl:text><xsl:value-of select="$node22250"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node22250"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node22424"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode: public GDNode {

    public: GD1BuiltIn0GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD1SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node22424"/><xsl:text> = "Event - nodeId=N87960 - </xsl:text><xsl:value-of select="$node22424"/><xsl:text> position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node22424"/><xsl:text>;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_H_COMPLETE
        



#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif




#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.h"
        
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part631454">
<xsl:text>
      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDStrings.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode.h"
//selectedNodeIdSet=4
decltype(GD1BuiltIn0GDNodes::instance) GD1BuiltIn0GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1BuiltIn0GDNodes::getInstance() -&gt; GD1BuiltIn0GDNodes* { static std::unique_ptr&lt;GD1BuiltIn0GDNodes&gt; value(new GD1BuiltIn0GDNodes()); return value.get(); }


GD1BuiltIn0GDNodes::GD1BuiltIn0GDNodes() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), imageResources(GD1SpecialAnimationImageResources::getInstance()), NODE_</xsl:text><xsl:value-of select="$node22250"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node22424"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode(); }, this)){
}


GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node22250"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>]-&gt;process())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>]-&gt;process();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>]-&gt;processIndex(index3))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>]-&gt;processIndex(index3);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>]-&gt;processIndex(index3);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22250"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>]-&gt;processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="part643594">
<xsl:text>    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node22424"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn0GDNodes::GD</xsl:text><xsl:value-of select="$node22424"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN0GDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part648936">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
#include &lt;java/lang/JavaInnerConstruction.h&gt;

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        




class GameGlobalsFactory;
class GDGameGlobals;

class GD1GDObjectsFactory;
class GD1SpecialAnimationGlobals;
class GD1SpecialAnimationImageResources;
class GDExtensionGDNodes;

class GDGameLayer;

#include &lt;org/allbinary/game/layout/GDNode.h&gt;




class GameTickDisplayInfoSingleton;
class MotionGestureInput;
class MotionGestureEvent;
class SmallIntegerSingletonFactory;
class CommonStrings;

class LogUtil;





class NullUtil;

class ArrayUtil;
class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode;
//class GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //selectedNodeIdSet=7
class GD1BuiltIn1GDNodes
            : public virtual Object
             {
public: class GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode;
public: class GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode;

    private: static Object* instance;

    public: static GD1BuiltIn1GDNodes* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1SpecialAnimationImageResources* imageResources;

public: GD1BuiltIn1GDNodes();
//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node22357"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode: public GDNode {

    public: GD1BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD1SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode();


};

            
    public: GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node22357"/><xsl:text>;
//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node22387"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
//inner= member=true isStatic=
public: class GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode: public GDNode {

    public: GD1BuiltIn1GDNodes* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: NullUtil* nullUtil;

    public: GDUtil* gdUtil;

    public: GDGameGlobals* gameGlobals;

    public: GDExtensionGDNodes* gdExtensionGDNodes;

    public: GD1SpecialAnimationGlobals* globals;

public: GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode();

    public: const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node22387"/><xsl:text> = "Event - nodeId=N87923 - </xsl:text><xsl:value-of select="$node22387"/><xsl:text> position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";

                //@Throws(Exception.constructor)
            
    public: bool process();

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processReleased();


    public: using GDNode::processReleased;
};

            
    public: GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode* NODE_</xsl:text><xsl:value-of select="$node22387"/><xsl:text>;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_H_COMPLETE
        



#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif




#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDStrings.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode.h"
//#include "org/allbinary/game/canvas/node/builtin/GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode.h"
//selectedNodeIdSet=7
decltype(GD1BuiltIn1GDNodes::instance) GD1BuiltIn1GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1BuiltIn1GDNodes::getInstance() -&gt; GD1BuiltIn1GDNodes* { static std::unique_ptr&lt;GD1BuiltIn1GDNodes&gt; value(new GD1BuiltIn1GDNodes()); return value.get(); }
</xsl:text>
</xsl:template>

<xsl:template name="part661068">
<xsl:text>

GD1BuiltIn1GDNodes::GD1BuiltIn1GDNodes() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), imageResources(GD1SpecialAnimationImageResources::getInstance()), NODE_</xsl:text><xsl:value-of select="$node22357"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode(); }, this)), NODE_</xsl:text><xsl:value-of select="$node22387"/><xsl:text>(javaConstructInner([&amp;]() { return new GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode(); }, this)){
}


GD1BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node22357"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node22357"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD1BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode::GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode() : GDNode(</xsl:text><xsl:value-of select="$node22387"/><xsl:text>), nullUtil(NullUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode::process() -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode::processIndex(int32_t index3) -&gt; bool{
GDNode::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -&gt; bool{
GDNode::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode::processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray) -&gt; bool{
GDNode::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>]-&gt;processGD(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GD1BuiltIn1GDNodes::GD</xsl:text><xsl:value-of select="$node22387"/><xsl:text>GDNode::processReleased() -&gt; bool{
GDNode::processReleasedStats();
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>]-&gt;processReleased())
                        
                                    {
                                    this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_BUILTIN_GD1BUILTIN1GDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
