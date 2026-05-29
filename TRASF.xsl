<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="tei xs">

    <xsl:output method="html" indent="yes" encoding="UTF-8"/>

    <!-- ROOT TEMPLATE -->
    <xsl:template match="/">
        <html>
            <head>
                <title>La Rassegna Settimanale</title>
                <meta charset="UTF-8"/>
                <link rel="stylesheet" href="stile.css"/>
                <script src="https://code.jquery.com/jquery-3.7.1.js"></script>
                <script src="https://code.jquery.com/ui/1.13.1/jquery-ui.js"></script>
                <script src="rass.js"></script>
            </head>
            <body>

                <!-- NAVBAR CON RELATIVI BOTTONI DROPDOWN -->
                <div class="navbar">
                    <div class="dropdown">
                        <a class="drop-link" href="#">Articoli</a>
                        <div class="contenutoNavBar">
                            <xsl:for-each select="//tei:div[@xml:id='articolo_1' or @xml:id='articolo_2']">
                                <xsl:variable name="targetID" select="@xml:id"/>
                                
                                <a href="#{$targetID}">
                                    <xsl:choose>
                                        <xsl:when test="$targetID='articolo_1'">L'EMIGRAZIONE E LE CLASSI DIRIGENTI IN ITALIA</xsl:when>
                                        <xsl:when test="$targetID='articolo_2'">LE CLASSI POVERE E LO STATO ITALIANO</xsl:when>
                                        <xsl:otherwise>
                                            <xsl:value-of select=".//tei:head[1]"/>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </a>
                            </xsl:for-each>
                        </div>
                    </div>

                    <div class="dropdown">
                        <a class="drop-link" href="#">Bibliografie</a>
                        <div class="contenutoNavBar">
                            <xsl:for-each select="//tei:div[@type='biblItem'][.//tei:persName[@role='author']]">
                                <a href="#{@xml:id}">
                                    <xsl:value-of select="normalize-space(.//tei:persName[@role='author'][1])"/>
                                </a>
                            </xsl:for-each>
                        </div>
                    </div>

                    <div class="dropdown">
                        <a class="drop-link" href="#news">Notizie</a>
                    </div>

                    <div class="dropdown">
                        <a class="drop-link" href="#glossario">Glossario</a>
                    </div>

                    <div class="dropdown">
                        <a class="drop-link" href="#info">Informazioni</a>
                    </div>
                
                </div>

                <!-- SIDEBAR -->
                <div class="sideBar">
                    <div class="bottoniTesto">
                        <button id="diplomatica">Mostra versione diplomatica</button> 
                        <button id="interpretativa">Mostra versione interpretativa</button>
                    </div>
                    <div class="dropdown-sidebar">
                        <button class="drop-bottoni">Filtri</button>
                        <div class="contenuto-sideBar">
                            <button id="btn-luoghi" class="btn-luoghi-non-evidenziato" onclick="toggleCategoria('luoghi')">Luoghi (<xsl:value-of select="count(//tei:placeName)"/>)</button>
                            <button id="btn-persone" class="btn-persone-non-evidenziato" onclick="toggleCategoria('persone')">Persone (<xsl:value-of select="count(//tei:persName)"/>)</button>
                            <button id="btn-titoli" class="btn-titoli-non-evidenziato" onclick="toggleCategoria('titoli')">Titoli (<xsl:value-of select="count(//tei:title)"/>)</button>
                            <button id="btn-organizzazioni" class="btn-organizzazioni-non-evidenziato" onclick="toggleCategoria('organizzazioni')">Organizzazioni (<xsl:value-of select="count(//tei:orgName)"/>)</button>
                            <button id="btn-citazioni" class="btn-citazioni-non-evidenziato" onclick="toggleCategoria('citazioni')">Citazioni (<xsl:value-of select="count(//tei:q)"/>)</button>
                            <button id="btn-ruoli" class="btn-ruoli-non-evidenziato" onclick="toggleCategoria('autori')">Autori (<xsl:value-of select="count(//tei:persName[@role='author'])"/>)</button>
                            <button id="btn-appe" class="btn-rolename-non-evidenziato" onclick="toggleCategoria('appellativo')">Appellativo (<xsl:value-of select="count(//tei:roleName)"/>)</button>
                            
                        </div>
                    </div>
                </div>

                <main>
    
                    <h1><xsl:value-of select="//tei:titleStmt/tei:title"/></h1>

                    <p>
                        Edizione digitale de<strong> La Rassegna Settimanale</strong>.
                        <br/>
                        Progetto di esame per il corso di Codifica di Testi tenuto dal <strong>Professore Angelo Mario Del Grosso</strong>.
                        <br/>
                        A cura di <strong>Emanuele Biasci</strong>.
                        <br/>
                    </p>

                    <p>
                        In questo progetto sono stati codificati 2 articoli, 2 bibliografie e 2 notizie.
                        Tutto il materiale è stato reperito dal sito de La Rassegna Settimanale.
                        <br/>
                        Di seguito la lista del materiale scelto come oggetto di codifica:
                        <br/><br/>
                        Articoli (2):
                        <br/>
                            -volume 3 fascicolo 64: “L'emigrazione e le classi dirigenti in Italia” pg 213-215
                            <br/>
                            -volume 3 fascicolo 75: "Le classi povere e lo Stato italiano" pg 429-431
                            <br/><br/>

                        Bibliografia (2):
                        <br/>
                            -volume 3 fascicolo 77: Luigi Gualdo
                            <br/>
                            -volume 3 fascicolo 77: Ferdinando Gregorovius
                            <br/><br/>

                        Notizie (2):
                        <br/>
                            -volume 3 fascicolo 70
                            <br/>
                    </p>

                    <p>
                        Per quanto riguarda i fenomeni analizzati sono stati evidenziati nei testi:
                        <br/>
                        <strong>organizzazioni, luoghi e persone</strong> nominate nel testo, ma anche <strong>eventi, ruoli, titoli di opere</strong> e altri fenomeni che arricchiscono il contenuto del testo.
                        <br/> 
                    </p>

                    <p>
                        Per ulteriori informazioni, in fondo alla pagina è possibile consultare un <strong>glossario</strong> dei termini evidenziati e delle categorie 
                        analizzate.
                        <br/>
                    </p>

                    <p>
                        Sulla destra sono presenti due pulsanti che permettono di visualizzare:
                        <br/><br/>
                        -la versione diplomatica o la versione interpretativa
                        <br/>
                        Inoltre cliccando su <strong>"filtri"</strong> è possibile scegliere quali filtri attivare/disattivare.
                        <br/>
                    </p>
                    <br/>

                    <xsl:apply-templates select="tei:TEI/tei:text"/>

                    <!-- GLOSSARIO -->
                    <div id="glossario">
                        <h2>GLOSSARIO</h2>
                        <ul>
                            <li>   <!-- CATEGORIE GLOSSARIO -->
                                <div class="glossario-lista">
                                    <div class="dropdown-glossarioLista">
                                        <button class="drop-glossarioOrg" onclick="toggleGlossario('contenuto-org')">Organizzazioni</button>
                                        <div id="contenuto-org" class="contenuto-org">
                                            <ul>
                                                <xsl:for-each select="//tei:listOrg/tei:org">
                                                    <xsl:variable name="orgID" select="@xml:id" />
                                                    <xsl:variable name="occorrenzaText" select="(//tei:body//tei:orgName[@ref=concat('#', $orgID)])[1]" />
                                                    <xsl:variable name="paragrafoTarget" select="$occorrenzaText/ancestor::tei:p" />
                                                    <li>
                                                        <strong><xsl:value-of select="tei:orgName" /></strong>
                                                        
                                                        <xsl:if test="$paragrafoTarget">
                                                            <xsl:variable name="numPagina" select="$occorrenzaText/preceding::tei:pb[1]/@n" />
                                                            <xsl:variable name="numRiga" select="$occorrenzaText/preceding::tei:lb[1]/@n" />
                                                            
                                                            <a href="#{generate-id($paragrafoTarget)}" class="link-glossario-testo">
                                                                <xsl:value-of select="concat(' [→ Pag. ', $numPagina, ', Rigo ', $numRiga, ']')" />
                                                            </a>
                                                        </xsl:if>
                                                    </li>
                                                </xsl:for-each>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            <li>
                                <div class="glossario-lista">
                                    <div class="dropdown-glossarioLista">
                                        <button class="drop-glossarioLuo" onclick="toggleGlossario('contenuto-luo')">Luoghi</button>
                                        <div id="contenuto-luo" class="contenuto-luo">
                                            <ul>
                                                <xsl:for-each select="//tei:listPlace/tei:place">
                                                    <xsl:variable name="placeID" select="@xml:id" />
                                                    <xsl:variable name="occorrenzaText" select="(//tei:body//tei:placeName[@ref=concat('#', $placeID)])[1]" />
                                                    <xsl:variable name="paragrafoTarget" select="$occorrenzaText/ancestor::tei:p" />
                                                    <li>
                                                        <strong><xsl:value-of select="tei:placeName" /></strong>

                                                        <xsl:if test="$paragrafoTarget">
                                                            <xsl:variable name="numPagina" select="$occorrenzaText/preceding::tei:pb[1]/@n" />
                                                            <xsl:variable name="numRiga" select="$occorrenzaText/preceding::tei:lb[1]/@n" />
                                                            
                                                            <a href="#{generate-id($paragrafoTarget)}" class="link-glossario-testo">
                                                                <xsl:value-of select="concat(' [→ Pag. ', $numPagina, ', Rigo ', $numRiga, ']')" />
                                                            </a>
                                                        </xsl:if>
                                                    </li>
                                                </xsl:for-each>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            <li>
                               <div class="glossario-lista">
                                    <div class="dropdown-glossarioLista">
                                        <button class="drop-glossarioPer" onclick="toggleGlossario('contenuto-per')">Persone</button>
                                        <div id="contenuto-per" class="contenuto-per">
                                            <ul>
                                                <xsl:for-each select="//tei:listPerson/tei:person">
                                                    <xsl:variable name="persID" select="@xml:id" />
                                                    <xsl:variable name="occorrenzaText" select="(//tei:body//tei:persName[@ref=concat('#', $persID)])[1]" />
                                                    <xsl:variable name="paragrafoTarget" select="$occorrenzaText/ancestor::tei:p" />
                                                    <li>
                                                        <strong>
                                                            <xsl:choose>
                                                                <xsl:when test="tei:persName/tei:forename">
                                                                    <xsl:value-of select="concat(tei:persName/tei:forename[1], ' ', tei:persName/tei:surname[1])"/>
                                                                </xsl:when>
                                                                <xsl:otherwise>
                                                                    <xsl:value-of select="tei:persName"/>
                                                                </xsl:otherwise>
                                                            </xsl:choose>
                                                        </strong>
                                                        
                                                        <xsl:if test="$paragrafoTarget">
                                                            <xsl:variable name="numPagina" select="$occorrenzaText/preceding::tei:pb[1]/@n" />
                                                            <xsl:variable name="numRiga" select="$occorrenzaText/preceding::tei:lb[1]/@n" />
                                                            
                                                            <a href="#{generate-id($paragrafoTarget)}" class="link-glossario-testo">
                                                                <xsl:value-of select="concat(' [→ Pag. ', $numPagina, ', Rigo ', $numRiga, ']')" />
                                                            </a>
                                                        </xsl:if>
                                                    </li>
                                                </xsl:for-each>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            <li>
                                <div class="glossario-lista">
                                    <div class="dropdown-glossarioLista">
                                        <button class="drop-glossarioRuo" onclick="toggleGlossario('contenuto-app')">Appellativi</button>
                                        <div id="contenuto-app" class="contenuto-app">
                                            <ul>
                                                <xsl:variable name="root" select="/" />

                                                <xsl:for-each select="distinct-values(//tei:roleName)">
                                                    <xsl:variable name="currentVal" select="." />
                                                    <xsl:variable name="occorrenzaText" select="($root//tei:body//tei:roleName[. = $currentVal])[1]" />
                                                    <xsl:variable name="paragrafoTarget" select="$occorrenzaText/ancestor::tei:p" />
                                                    <li>
                                                        <xsl:value-of select="$currentVal"/>
                                                        
                                                        <xsl:variable name="paragrafoTarget" select="($root//tei:body//tei:roleName[. = $currentVal]/ancestor::tei:p)[1]" />
                                                        
                                                        <xsl:if test="$paragrafoTarget">
                                                            <xsl:variable name="numPagina" select="$occorrenzaText/preceding::tei:pb[1]/@n" />
                                                            <xsl:variable name="numRiga" select="$occorrenzaText/preceding::tei:lb[1]/@n" />
                                                            
                                                            <a href="#{generate-id($paragrafoTarget)}" class="link-glossario-testo">
                                                                <xsl:value-of select="concat(' [→ Pag. ', $numPagina, ', Rigo ', $numRiga, ']')" />
                                                            </a>
                                                        </xsl:if>
                                                    </li>
                                                </xsl:for-each>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            <li>
                                <div class="glossario-lista">
                                    <div class="dropdown-glossarioLista">
                                        <button class="drop-glossarioCit" onclick="toggleGlossario('contenuto-cit')">Citazioni</button>
                                        <div id="contenuto-cit" class="contenuto-cit">
                                            <ul>
                                                <xsl:for-each select="//tei:q">
                                                <xsl:variable name="occorrenzaText" select="." />
                                                <xsl:variable name="paragrafoTarget" select="$occorrenzaText/ancestor::tei:p[1]" />
                                                    <li>
                                                        <xsl:value-of select="substring(., 1, 50)"/>... <xsl:variable name="paragrafoTarget" select="ancestor::tei:p[1]" />

                                                        <xsl:if test="$paragrafoTarget">
                                                            <xsl:variable name="numPagina" select="$occorrenzaText/preceding::tei:pb[1]/@n" />
                                                            <xsl:variable name="numRiga" select="$occorrenzaText/preceding::tei:lb[1]/@n" />
                                                            
                                                            <a href="#{generate-id($paragrafoTarget)}" class="link-glossario-testo">
                                                                <xsl:value-of select="concat(' [→ Pag. ', $numPagina, ', Rigo ', $numRiga, ']')" />
                                                            </a>
                                                        </xsl:if>
                                                    </li>
                                                </xsl:for-each>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            <li>
                                <div class="glossario-lista">
                                    <div class="dropdown-glossarioLista">
                                        <button class="drop-glossarioTitoli" onclick="toggleGlossario('contenuto-tit')">Titoli</button>
                                        <div id="contenuto-tit" class="contenuto-tit">
                                            <ul>
                                                <xsl:variable name="root" select="/" />

                                                <xsl:for-each select="distinct-values(//tei:title[not(@xml:id = 'NOgloss1' or @xml:id = 'NOgloss2')])">
                                                    <xsl:variable name="currentTitle" select="." />
                                                    <xsl:variable name="occorrenzaText" select="($root//tei:body//tei:title[. = $currentTitle])[1]" />
                                                    <xsl:variable name="paragrafoTarget" select="$occorrenzaText/ancestor::tei:p" />
                                                    <li>
                                                        <xsl:value-of select="$currentTitle"/>
                                                        
                                                        <xsl:variable name="paragrafoTarget" select="($root//tei:body//tei:title[. = $currentTitle]/ancestor::tei:p)[1]" />
                                                        
                                                        <xsl:if test="$paragrafoTarget">
                                                            <xsl:variable name="numPagina" select="$occorrenzaText/preceding::tei:pb[1]/@n" />
                                                            <xsl:variable name="numRiga" select="$occorrenzaText/preceding::tei:lb[1]/@n" />
                                                            
                                                            <a href="#{generate-id($paragrafoTarget)}" class="link-glossario-testo">
                                                                <xsl:value-of select="concat(' [→ Pag. ', $numPagina, ', Rigo ', $numRiga, ']')" />
                                                            </a>
                                                        </xsl:if>
                                                    </li>
                                                </xsl:for-each>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </li>
                        </ul>
                    </div>

                    <!-- INFO. BIBLIOGRAFICHE -->
                    <div id="info">
                        
                        <h2>Informazioni bibliografiche</h2>

                        <p>
                            <strong>Titolo:</strong>
                            <xsl:value-of select="//tei:titleStmt/tei:title"/>
                        </p>

                        <p>
                            <strong>Edizione:</strong>
                            <xsl:value-of select="//tei:editionStmt/tei:edition/tei:date"/>
                        </p>

                        <p>
                            <strong>A cura di:</strong>
                            <xsl:value-of select="//tei:editionStmt/tei:respStmt/tei:name"/> 
                        </p>

                        <p>
                            <strong>Pubblicato da:</strong>
                            <xsl:value-of select="//tei:publicationStmt/tei:publisher"/>
                            <xsl:text>, </xsl:text>
                            <xsl:value-of select="//tei:publicationStmt/tei:date"/>
                        </p>
                    </div>

                </main>

            </body>
        </html>

    </xsl:template>

    <!-- TEMPLATE MATCH -->
    <xsl:template match="tei:body">
        <div class="testo-completo">
            <xsl:apply-templates select=".//tei:pb" />
            
            <div style="display:none;">
                <xsl:apply-templates select="tei:div" mode="ancora-nascosta" />
            </div>
        </div>
    </xsl:template>

    <xsl:template match="tei:div[@type='bibliography']">
        <span id="{@xml:id}" class="anchor-punto-inizio"></span>
        <div class="testo-bibliografia">
            <xsl:apply-templates />
        </div>
    </xsl:template>

    <xsl:template match="tei:div[@type='news']">
        <div id="news" class="sezione-notizie">
            <h2><xsl:value-of select="tei:head"/></h2>
            
            <xsl:for-each select="tei:p">
                <div class="blocco-notizia">
                    <xsl:apply-templates/>
                </div>
            </xsl:for-each>
        </div>
    </xsl:template>

    <xsl:template match="tei:div" mode="stampa-colonna">
        <xsl:variable name="inizioInQuestaPagina" select="generate-id(preceding-sibling::tei:pb[1]) = generate-id(ancestor::tei:pb[1]) or not(preceding-sibling::tei:pb)"/>
        
        <div class="sezione-{@type}">
            <xsl:if test="@xml:id">
                <xsl:attribute name="id"><xsl:value-of select="@xml:id"/></xsl:attribute>
            </xsl:if>
            
            <xsl:apply-templates mode="stampa-colonna" 
                select="*[(not(self::tei:pb) and generate-id(preceding-sibling::tei:pb[1]) = generate-id(ancestor::tei:pb[1])) or (not(preceding-sibling::tei:pb) and generate-id(ancestor::tei:pb[1]) = '')]"/>
        </div>
    </xsl:template>

    <xsl:template match="tei:pb" priority="10">
        <xsl:variable name="n-pagina" select="@n"/>
        <xsl:variable name="facsValue" select="translate(@facs, '#', '')"/>
        
        <xsl:variable name="surfaceTarget">
            <xsl:choose>
                <xsl:when test="//tei:surface[tei:graphic/@url = $facsValue]">
                    <xsl:copy-of select="//tei:surface[tei:graphic/@url = $facsValue]"/>
                </xsl:when>
                <xsl:when test="//tei:surface[@xml:id = $facsValue]">
                    <xsl:copy-of select="//tei:surface[@xml:id = $facsValue]"/>
                </xsl:when>
                <xsl:when test="//tei:surface[@n = $n-pagina]">
                    <xsl:copy-of select="//tei:surface[@n = $n-pagina]"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:copy-of select="//tei:surface[1]"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

        <xsl:variable name="wNative" select="translate($surfaceTarget/tei:surface/tei:graphic/@width, 'px', '')"/>
        <xsl:variable name="hNative" select="translate($surfaceTarget/tei:surface/tei:graphic/@height, 'px', '')"/>

        <div class="page-container" id="page-{@n}">
            <div class="immagine-col">
                <div class="contenitore-mappa-interattiva" 
                     style="position: relative; display: inline-block; width: 100%;"
                     data-xmlwidth="{$wNative}"
                     data-xmlheight="{$hNative}">
                     
                    <img>
                        <xsl:attribute name="class">foto-interattiva</xsl:attribute>
                        <xsl:attribute name="style">display: block; width: 100%; height: auto;</xsl:attribute>
                        <xsl:attribute name="src">
                            <xsl:choose>
                                <xsl:when test="contains($facsValue, '/') or contains($facsValue, '.')">
                                    <xsl:value-of select="$facsValue"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of select="$surfaceTarget/tei:surface/tei:graphic/@url"/>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:attribute>
                    </img>
                    
                    <xsl:for-each select="$surfaceTarget/tei:surface/tei:zone">
                        <div class="zona-evidenziata" id="{@xml:id}" 
                             data-ulx="{@ulx}" data-uly="{@uly}" data-lrx="{@lrx}" data-lry="{@lry}">
                        </div>
                    </xsl:for-each>
                </div>
            </div>
            <div class="testo-col">
                <span class="label-pagina">Pagina <xsl:value-of select="@n"/></span>
                
                <xsl:variable name="currID" select="generate-id(.)"/>

                <xsl:apply-templates mode="stampa-colonna" 
                    select="following-sibling::*[generate-id(preceding-sibling::tei:pb[1]) = $currID] | 
                            following-sibling::tei:div//tei:*[not(self::tei:pb) and generate-id(preceding::tei:pb[1]) = $currID and not(ancestor::*[generate-id(preceding::tei:pb[1]) = $currID])]"/>
            </div>
        </div>
    </xsl:template>

    <xsl:template match="tei:head" mode="stampa-colonna" priority="10">
        <xsl:variable name="zonaID" select="translate(@facs, '#', '')"/>
        
        <h2 id="{parent::tei:div/@xml:id}" class="titolo-articolo">
            <xsl:if test="$zonaID != ''">
                <xsl:attribute name="onmouseover">accendiZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
                <xsl:attribute name="onmouseout">spegniZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
            </xsl:if>
            <xsl:apply-templates/>
        </h2>
    </xsl:template>


    <!-- TEMPLATE SPECIFICI -->
    <xsl:template match="tei:placeName[@ref]" priority="2">
        <xsl:variable name="id-rif" select="substring-after(@ref, '#')"/>
        
        <xsl:variable name="luogo" select="//tei:listPlace/tei:place[@xml:id = $id-rif]"/>
        
        <xsl:variable name="tooltip-text">
            <xsl:value-of select="concat(
                $luogo/tei:placeName[1], 
                ' (', $luogo/tei:location/tei:bloc[1], ' - ', $luogo/tei:location/tei:country[1], ') ',
                '| ', $luogo/tei:desc[1]
            )"/>
        </xsl:variable>

        <span class="cont-luoghi" data-tooltip="{$tooltip-text}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:placeName" priority="1">
        <span class="cont-luoghi">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:orgName[@ref]" priority="2">
        <xsl:variable name="id-rif" select="substring-after(@ref, '#')"/>
        
        <xsl:variable name="organizzazione" select="//tei:listOrg/tei:org[@xml:id = $id-rif] | //tei:listOrg/org[@xml:id = $id-rif]"/>
        
        <xsl:variable name="tooltip-text">
            <xsl:value-of select="concat(
                $organizzazione/tei:orgName[1], 
                ' (Sede: ', $organizzazione/tei:location/tei:placeName[1], ') ',
                '| ', $organizzazione/tei:desc[1]
            )"/>
        </xsl:variable>

        <span class="cont-org" data-tooltip="{$tooltip-text}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:orgName" priority="1">
        <span class="cont-org">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:persName[@ref]" priority="1">
        <xsl:variable name="id-rif" select="substring-after(@ref, '#')"/>
        <xsl:variable name="persona" select="//tei:listPerson/tei:person[@xml:id = $id-rif]"/>
        
        <xsl:variable name="tooltip-text">
            <xsl:value-of select="concat(
                $persona/tei:persName/tei:forename[1], ' ', 
                $persona/tei:persName/tei:surname[1], 
                ' (', substring($persona/tei:birth/@when, 1, 4), ' - ', substring($persona/tei:death/@when, 1, 4), ') ',
                '| Professione: ', $persona/tei:occupation[1]
            )"/>
        </xsl:variable>
        <span class="cont-pers" data-tooltip="{$tooltip-text}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:persName[@role and @ref]" priority="2">
        <xsl:variable name="id-rif" select="substring-after(@ref, '#')"/>
        <xsl:variable name="persona" select="//tei:listPerson/tei:person[@xml:id = $id-rif]"/>
        
        <xsl:variable name="tooltip-text">
            <xsl:value-of select="concat(
                $persona/tei:persName/tei:forename[1], ' ', 
                $persona/tei:persName/tei:surname[1], 
                ' (', substring($persona/tei:birth/@when, 1, 4), ' - ', substring($persona/tei:death/@when, 1, 4), ') ',
                '| Professione: ', $persona/tei:occupation[1]
            )"/>
        </xsl:variable>
        <span class="cont-ruoli" data-tooltip="{$tooltip-text}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:roleName">
        <span class="cont-app"><xsl:apply-templates/></span>
    </xsl:template>

    <xsl:template match="tei:foreign">
        <i lang="fr" class="cont-citazione"><xsl:apply-templates/></i>
    </xsl:template>

    <xsl:template match="tei:q">
        <q class="cont-citazione">
            <xsl:apply-templates/>
        </q>
    </xsl:template>

    <xsl:template match="tei:title">
        <span class="titoli-non-evidenziato" lang="{@lang}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:hi">
        <i><xsl:apply-templates/></i>
    </xsl:template>

    <xsl:template match="tei:lb">
        <xsl:choose>
            <xsl:when test="@rend='hyphen'">
                <xsl:text>-</xsl:text><br/>
            </xsl:when>
            <xsl:otherwise><br/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <xsl:template match="tei:p" mode="stampa-colonna" priority="10">
        <xsl:variable name="zonaID" select="translate(@facs, '#', '')"/>

        <p id="{generate-id(.)}" class="paragrafo">
            <xsl:if test="$zonaID != ''">
                <xsl:attribute name="onmouseover">accendiZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
                <xsl:attribute name="onmouseout">spegniZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
            </xsl:if>
            <xsl:apply-templates/>
        </p>
    </xsl:template>

    <xsl:template match="tei:choice">
        <xsl:choose>
            <xsl:when test="tei:sic and tei:corr">
                <span class="sic-on" style="display:inline">
                    <xsl:value-of select="tei:sic"/>
                </span>
                <span class="corr-off" style="display:none">
                    <xsl:value-of select="tei:corr"/>
                </span>
            </xsl:when>

            <xsl:when test="tei:orig and tei:reg">
                <span class="orig-on" style="display:inline">
                    <xsl:value-of select="tei:orig"/>
                </span>
                <span class="corr-off" style="display:none"> <xsl:value-of select="tei:reg"/>
                </span>
            </xsl:when>
        </xsl:choose>
    </xsl:template>
    
    <xsl:template match="tei:ptr" priority="10">
        <xsl:variable name="zonaID" select="translate(@facs, '#', '')"/>
        
        <a href="#par{substring-after(@target, '#')}" class="asterisco">
            <xsl:if test="$zonaID != ''">
                <xsl:attribute name="onmouseover">accendiZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
                <xsl:attribute name="onmouseout">spegniZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
            </xsl:if>
            <xsl:value-of select="@n"/>
        </a>
    </xsl:template>

    <xsl:template match="tei:note" mode="stampa-colonna" priority="10">
        <xsl:variable name="zonaID" select="translate(@facs, '#', '')"/>

        <div id="par{substring-after(@facs, '#')}" class="nota-testo">
            <xsl:if test="$zonaID != ''">
                <xsl:attribute name="onmouseover">accendiZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
                <xsl:attribute name="onmouseout">spegniZona('<xsl:value-of select="$zonaID"/>')</xsl:attribute>
            </xsl:if>
            
            <span class="esponente-nota">Note: </span>
            
            <xsl:value-of select="."/>
        </div>
    </xsl:template>

    <xsl:template match="tei:div" mode="ancora-nascosta">
        <a id="{@xml:id}"></a>
    </xsl:template>

    <xsl:template match="tei:div" />
    <xsl:template match="tei:p" />
    <xsl:template match="tei:head" />
    <xsl:template match="tei:note" />
    <xsl:template match="tei:teiHeader"/>
    <xsl:template match="tei:surface"/>
    <xsl:template match="tei:facsimile"/>
    <xsl:template match="tei:div[@type='news']" />

</xsl:stylesheet>