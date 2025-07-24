1. <a href="#toponims">Topònims</a>
1. <a href="#llistat">Llistat de topònims</a>
1. <a href="#afegir_toponims">Afegir nou topònim</a>
1. <a href="#arbre">Arbre</a>
1. <a href="#llistat_filtres_toponims">Llistat de filtres de topònims</a>

<a name="toponims" />

## Topònims

La pestanya de Topònims està plenament orientada a la gestió del projecte de georeferenciació de col·leccions del museu. Per aquesta raó, els topònims tractats provénen de les localitats amb mostres de col·leccions i s’estableixen camps d’enllaç entre les dues bases de dades: la de col·leccions i la de topònims d'Ali-Bey.

Per topònim es pot considerar el concepte estricte i també combinacions de text en relació a un topònim. Per exemple, “al cim del Puigmal” representa una
combinació de text que restringeix de forma néta i interpretable sobre cartografia l’extensió del topònim Puigmal. Poder distingir entre assignar la georeferenciació d’una localitat a un cim o a tota la muntanya incidirà en l’afinació de les anàlisis de distribució geogràfica dels organismes associats a aquesta localitat de recol·lecció.

Davant la gran casuística de localitats indicades amb textos referits a topònims, les prioritats per assignar-hi fitxa de georeferenciació a Georef són:
- Referència explícita a la base de dades de col·leccions.
- La interpretació geomètrica de la georeferenciació respecte el topònim resulti suficientment repetible en el seu càlcul.

Davant de localitats que ofereixen dubtes considerables és preferible partir de la georeferenciació del(s) topònims(s) disponibles a Ali-Bey i estimar la
georeferenciació de la localitat al registre de la base de dades de col·leccions com una estimació singular, les precisions de la qual s’haurien de documentar només a la fitxa de la BD de col·leccions.

Accedim a les funcionalitats de topònims a través del menú -> Topònims. Tenim disponibles les accions següents:

| ![](images/ca/menu_sites.png) | 
|:--:| 
| *Elements del menú de topònims* |


- **Llistat:** el llistat de topònims es composa d'un llistat tabular, a més d'un mapa que mostra la geometria associada a les darreres versions dels topònims.
- **Afegir nou topònim:** Accés directe a donar d'alta un nou topònim a la base de dades.
- **Arbre:** representació jeràrquica del llistat de topònims. 
- **Llistat de filtres de topònims:** l'eina de llistat de topònims disposa d'un filtre que permet desar les configuracions del filtre. Aquest llistat de filtres es pot consultar en aquesta secció.

>[!NOTE]
>Cada topònim present a la base de dades conté una referència al topònim que el conté ( per exemple, el municipi d'<i>Abadiño</i> està contingut dins de la província de <i>Bizkaia</i> ), de manera que això permet representar el llistat en forma d'arbre amb els contenidors als nivells superiors i els continguts als nivells inferiors i descendents.

<a name="llistat" />

## Llistat de topònims

| ![](images/ca/site_list_screen.png) | 
|:--:| 
| *Pantalla principal de la llista de topònims* |

La pantalla principal mostra per defecte les geometries associades a les darreres versions de topònims. Si fem clic al botó de la part superior dreta ![](images/hamburger.png) es desplegarà la llista tabular de topònims. 

| ![](images/site_list_tabular.png) | 
|:--:| 
| *Llistat tabular de topònims* |

El llistat tabular conté 4 subseccions, que es detallen a continuació:

1. Exportació del llistat
1. Filtre d'organització
1. Filtre de topònims
1. Llistat

### 1. Exportació del llistat

Aquest llistat d'icones permet fer una exportació de la vista actual de la taula, amb els filtres aplicats, a una varietat de formats:

1. ![](images/page_shp.png) Shapefile
1. ![](images/kml.png) KML (Google Maps)
1. ![](images/xls16x16.png) Excel
1. ![](images/csv_text.png) CSV
1. ![](images/pdf16x16.png) PDF
1. ![](images/gbif-dot-org-green-logo.png) Darwin Core (CSV)

>[!NOTE]
>Cal tenir present que la importació es farà a partir dels topònims actualment filtrats. Si no hi ha cap filtre aplicat, la exportació pot portar una estona!

### 2. Filtre d'organització

Les fitxes de topònims queden assignades a organitzacions. En crear un usuari, es demana l’organització a la qual pertany (veure [Gestió d'usuaris](https://github.com/aescobarr/alibey_wiki/wiki/Gesti%C3%B3-Usuaris#afegir-nou-usuari)). Les organitzacions es poden donar d'alta com un tesaurus més de l'aplicació. En conseqüència cada usuari pot gestionar els topònims en què hagi creat una versió. Quan un topònim es dona d'alta, queda assignat a l’organització a la qual pertany l'usuari que va entrar la darrera versió del topònim.

Aquest botó permet filtrar de manera ràpida els topònims que han incorporat usuaris que pertanyen a la organització que posa al text del botó, o eliminar el filtre amb el botó "Tots". Això està pensat per facilitar que els usuaris treballin amb subconjunts de topònims, i permet organitzar-los en grups de treball.

>[!NOTE]
>El filtre d'organització no es desa com a part del filtre de topònims. Està pensat més aviat com una drecera ràpida per separar grups de topònims.

<a name="filtre_toponims" />

### 3. Filtre de topònims

El filtre de topònims permet crear filtres sobre el llistat de topònims mitjançant expressions lògiques. Aquests filtres poden ser relativament complexos, i per aquest motiu es poden desar i recuperar posteriorment.

>[!NOTE] 
>Els filtres aplicats es manifesten tant a la vista tabular, com al mapa. El mapa només mostrarà la geometria associada a les darreres versions dels topònims que compleixen les condicions de filtre.

- Quan es clica el botó ![](images/ca/add_condition_site_filter_ca.png), s'afegeix una condició en blanc a la llista de condicions. 
- Per eliminar una condició, simplement fem clic al botó ![](images/ca/delete_condition_site_filter_ca.png) de la llista de condicions. 
- Quan tenim un filtre construit, fem ![](images/ca/apply_filter_site_ca.png) per aplicar-lo. 
- Per resetejar el filtre i deixar-lo net (eliminem totes les condicions), cliquem a ![](images/ca/clear_filter_site_ca.png).

| ![](images/ca/filtre_sites.png) | 
|:--:| 
| *Afegint condició en blanc* |

Cada condició afegida té les columnes:

#### Operador

A la primera condició que afegim, aquesta columna està en blanc. Serveix per concatenar condicions, i ens permet concatenar-les amb els operadors lògics AND ò OR. Si concatenem dues condicions amb AND, només es mostraran els topònims que compleixin les dues condicions. Si usem l'operador OR, es mostraran els topònims que compleixin qualsevol de les dues condicions.

#### NOT

Aquesta columna permet negar la condició. Si s'activa, la condició actual s'inverteix. Per exemple, si tenim una condició geogràfica definida, i la neguem, la condició passa de ser "topònims dins del polígon digitalitzat" a "topònims NOT a dins del polígon digitalitzat", o dit d'una manera més senzilla, "topònims fora del polígon digitalitzat".

#### Condició i Valor

La llista de condicions (i valors de les mateixes) per les quals podem aplicar un filtre. Per cadascuna de les condicions anteriors, podem especificar un valor. En alguns casos el valor es tria d'una llista, en altres casos s'escriu o es digitalitza un element geogràfic sobre el mapa. La llista de condicions/valors són:

1. **Nom:** El nom del topònim. Aquest camp accepta una cadena de text, que pot ser parcial. Per exemple, si afegim 'aba' com a condició de nom, això ens tornarà "Abadiño", "Abanga-Bigne", "Abanto" ...
1. **Autor:** L'autor del topònim, a triar de la llista d'usuaris de l'aplicació.
1. **Tipus:** El tipus de topònim, a triar del tesaure de Tipus de topònims.
1. **Aquàtic?:** Ens permet triar topònims aquàtics i terrestres. Els valors possibles són "Sí" (per seleccionar topònims Aquàtics) o "No" (per terrestres).
1. **Versió:** Qualificador de Versió del topònim. Es tria de la llista del Tesaure de Qualificadors de versió.
1. **Filtre geogràfic:** Ens permet delimitar sobre el mapa un àrea, i ens tornarà els topònims inclosos en aquesta àrea.
1. **Inclosos a:** Ens permet fer una selecció jeràrquica. Per exemple, si triem "Europa", ens retornarà tots els topònims dins d'Europa.

#### Filtres geogràfics

Si es tria una condició de Filtre geogràfic, el filtre inspecciona el mapa per trobar la geometria definida per l'usuari i torna tots els topònims continguts dins del polígon del filtre. Hi ha dues maneres possibles d'aplicar aquest filtre:

- Digitalitzar manualment una geometria sobre el mapa usant les eines d'edició:
    Per digitalitzar manualment sobre el mapa, fem servir els controls que hi ha a la part esquerra del mapa:

    - ![](images/map_zoom.png) Controls de zoom. Permeten allunyar i apropar el mapa.

    - ![](images/map_edit.png) Controls de dibuix. Habitualment usarem el control de polígon; quan fem clic sobre aquest control, cada clic que fem sobre el mapa colocarà un vèrtex del polígon. Quan tornem a fer clic sobre el primer vèrtex, es tancarà el polígon.

    - ![](images/map_delete_edit.png) Controls d'edició/esborrat. Aquests controls ens permeten ajustar geometries ja creades, o eliminar-les. En el cas de l'edició, podem fer clic i arrossegar per moure vèrtexs ja existents, o crear vèrtexs nous clicant sobre els vèrtexs intermitjos. Per eliminar, només cal clicar la icona d'eliminar i fer "Save".

- Importar un shapefile usant el botó ![](images/ca/import_shapefile_site_ca.png) al peu del mapa:
    Aquesta opció ens permet importar directament un polígon sobre el mapa. Hi ha 2 requisits importants per usar aquest control:
    - Cal pujar el shapefile com un únic fitxer *.zip que contingui tots els fitxers del shapefile.
    - El fitxer .zip no pot contenir subcarpetes; tots els fitxers del fitxer shapefile (*.dbf, *.shp, etc) han d'estar directament dins del zip.
    - El shapefile ha de contenir una geometria vàlida, i ha d'estar en el sistema de referència [EPSG:4326](https://epsg.io/4326).

#### Desar i recuperar filtres

Pot convenir desar les condicions d’una cerca de manera que les condicions d’una determinada cerca siguin disponibles per a futures consultes de forma fàcil i ràpida. Això pot interessar quan s’han creat filtres amb moltes condicions i/o s’espera repetir la consulta amb certa freqüència. Què cal fer:

| ![](images/ca/save_filter_site_ca.png) | 
|:--:| 
| *Control de desat i càrrega de filtres* |

- Per desar una selecció de condicions, cal assignar-li un nom a la finestreta *Carregar filtre* i a continuació clicar el botó *Desar i filtrar*. Amb aquesta
operació s’obtenen els resultats de la consulta i alhora es desen les condicions de la mateixa sota el nom assignat.
- Per activar un filtre desat s’escriu el nom d’aquest a la finestreta *Carregar filtre*; els tres primers caràcters escrits obren la llista dels filtres desats coincidents. A continuació es despleguen les condicions del filtre escollit i només cal executar la cerca.
- En cas d’oblit del nom del filtre desat que es vol activar, es pot obrir el llistat complert clicant Llista de filtres de topònims situada a la pestanya de Topònims.
- Per editar un filtre desat, primer el carreguem. Aleshores es modifica com convingui (afegint o traient condicions, etc). Finalment es clica Desar i filtrar. L’aplicació donarà un avís de Ja existeix un filtre amb aquest nom; només cal confirmar que es vol desar el filtre per salvar els canvis fets

### 4. Llistat tabular de topònims

En aquesta taula es mostra el llistat de topònims que compleixen les condicions de filtre actuals, o tots si no hi ha cap filtre aplicat. La taula està paginada, i cada pàgina mostra 25 registres. A sobre la taula tenim una etiqueta que ens informa sobre els topònims que estem mostrant a la taula, i el total de registres.

Els controls de la taula ens permeten realitzar les accions següents:
- ![](images/ca/add_site_ca.png) Ens permet afegir un nou topònim
- ![](images/search_box.png) Ens permet fer una cerca ràpida sobre els topònims de la taula. 
- ![](images/ca/table_site_pagination_ca.png) Controls de paginació de la taula. Ens permeten desplaçar-nos pels registres, saltar a pàgines arbitràries o avançar i retrocedir per les pàgines.
- Els botons al costat de cada registre de topònim ens permeten:
    - ![](images/edit_button.png) Editar un topònim
    - ![](images/delete_button.png) Eliminar un topònim
    - ![](images/seek_button.png) Fer zoom al mapa sobre el topònim seleccionat

<a name="afegir_toponims" />

## Afegir nou topònim

Clicant en aquest element de menú, podem donar d'alta un nou topònim al sistema. La fitxa del topònim està dividida en varis apartats:
- Dades bàsiques: la informació descriptiva i d’autoria del topònim.
- Versions: llistat de versions de georeferenciació del mateix topònim.
- Dades versió: informació referida cadascuna de les versions.
- Mapa: mostra la geometria associada a cada versió, així com la informació del centroide/incertesa si aplica.

### Dades bàsiques

Conté dos botons essencials que es repeteixen al final de la pàgina:
- Desar topònim: desar la nova fitxa o els canvis en una fitxa editada.
- Tornar al llistat: retorna al llistat de topònims sense desar canvis o després de desar-los.

| ![](images/ca/basic_data_site_ca.png) | 
|:--:| 
| *Dades bàsiques del topònim* |

Els camps d'informació són els següents:
- **Nom:** cadena de text amb el nom del topònim a la base de dades de col·leccions. Camp OBLIGAT. Aquest camp es correspon amb el camp [dwc:locality](https://dwc.tdwg.org/terms/#dwc:locality) de l'estàndard Darwin Core.
- **Tipus:** categoria administrativa o d’accident geogràfic del topònim segons un desplegable associat al tesaurus Tipus topònim d'Ali-Bey. Camp OBLIGAT.
- **Aquàtic?:** marcar sí o no. Per aquàtic s’entén l’àrea d’aigua dolça (de suficient entitat) o salada que és contigua a un topònim terrestre; per exemple quan es parla d’un gran llac o del mar davant d’un municipi. No confondre amb una versió del topònim, ja que en realitat el topònim terrestre i l’aquàtic són espais geogràfics diferents.
- **Sinònims:** llista de noms equivalents del topònim actual.
- **Topònim pare:** aquest camp actua d’organitzador de la presentació en Arbre dels topònims ja que crea els enllaços entre nodes i derivats. Indica el topònim que "conté" el topònim actual; per exemple per a un Municipi, en aquest control es seleccionaria la Comarca que conté aquest municipi. Camp OBLIGAT. Aquest camp es correspon amb el camp [dwc:higherGeography](https://dwc.tdwg.org/terms/#dwc:higherGeography) de l'estàndard Darwin Core.

El control de Topònim pare és una mica complex i requereix una mica d'informació addicional. Hi ha dues maneres possibles de seleccionar el topònim superior:
- Navegar manualment per l'arbre de topònims i seleccionar el topònim clicant a la casella de selecció
- El control incorpora una casella de cerca, que permet cercar per nom (no és sensible a majúscules, i pot buscar parts de noms). Quan escriguim una cadena de cerca, apareixerà un desplegable amb totes les possibles coincidències. Quan trobem el topònim que cerquem, si el seleccionem al desplegable quedarà automàticament al control.

En qualsevol dels dos casos, un cop s'ha fet una selecció al control a la part superior apareix un llistat de topònims amb la jerarquia completa. Per exemple, si seleccionem el topònim "Alemanya - Alemanya (estat) (Terrestre)" veurem el següent:

| ![](images/germany_selection_site.png) | 
|:--:| 
| *Control de selecció de topònim pare* |

En seleccionar el topònim, el control mostra una etiqueta informant de la selecció i just a sota apareix el missatge "Europa <- Alemanya", que indica la jerarquia des del topònim actual fins al topònim més alt a la jerarquia (habitualment un continent).

Per crear un nou topònim, cal omplir els camps obligatoris (Nom, Tipus i Topònim pare) i clicar en "Desar". Això crea el topònim, i el deixa preparat per afegir-hi versions.

### Versions

Quan hem acabat d'afegir les dades bàsiques, ens apareix el formulari de versions i un missatge indicant que el topònim no té versions i que cal afegir-les.

>[!NOTE]
>Quan hem afegit les dades bàsiques, tenim dos botons diferents per desar: "Desar Topònim" i "Desar Versió". Aquests botons fan coses diferents: si cliquem a "Desar Topònim"
>desarem les dades bàsiques. Si cliquem a "Desar Versió", desarem les dades de la versió.

Les versions poden obeir a diverses raons. Una discriminació notable entre versions o categories d’un mateix topònim podria ser la referida a l’àmbit marí o terrestre, quan això és possible. Tanmateix aquesta divisió en realitat representa dos àmbits geogràfics diferents, per la qual cosa ja està previst que un sol qualificador (terrestre/aquàtic) sigui suficient per distingir les dues àrees d’un mateix topònim. Aquests dos àmbits es resolen a Ali-Bey mitjançant dues fitxes separades.

Per a una mateixa fitxa de topònim, l’existència de versions pot respondre a:
- A una **diversitat de recursos cartogràfics** externs emprats per estimar la georeferenciació d’un mateix topònim o perquè s’ha calculat segons les eines disponibles en cada moment i per tant s’obtenen versions millorades.
- **Variacions històriques** en la superfície assignada al topònim habitualment per raons polítiques i administratives o bèl·liques.
- **Consideracions particulars** pròpies de localitats difuses que s’hagin descrit per part de més d’un autor i que suposin extensions entitats cartogràfiques amb diferències relatives.

Els camps d'informació de la versió són els següents:
- **Número versió:** identificador numèric de la versió que s’assigna manualment de forma que s’espera que sigui correlativa, començant per el número 1. El codi de la versió té valor per a la gestió de la base de dades de topònims georeferenciats. Camp OBLIGAT.
- **Qualificador versió:** una informació idònia per destacar les versions preferents per la seva qualitat i/o segons la variació històrica de l’extensió del topònim; s’informa d’acord amb un desplegable associat al tesaure Qualificadors de versió d'Ali-Bey.
- **Versió capturada del recurs:** cal seleccionar un dels recursos documentats a Ali-Bey ( Recursos cartogràfics ); per informar la fitxa n’hi ha prou en escriure al caixetí al menys tres caràcters del nom del recurs per aconseguir el desplegament dels recursos que contenen els caràcters introduïts i seleccionar el que s’escau. Aquest camp es correspon amb el camp [dwc:georeferenceSources](https://dwc.tdwg.org/terms/#dwc:georeferenceSources) de l'estàndard Darwin Core.
- **Protocol de georeferenciació:** Indica el protocol exacte que s'ha seguit per georeferenciar la versió. Els protocols es poden trobar al tesaure de Protocols de Georeferenciació. Aquest camp es correspon amb el camp [dwc:georeferenceProtocol](https://dwc.tdwg.org/terms/#dwc:georeferenceProtocol) de l'estàndard Darwin Core.
- **Nom del topònim al recurs:** expressió literal del topònim al recurs de referència; no ha de ser necessàriament coincident amb la forma continguda a la base de dades de col·leccions per variacions ortogràfiques, de llengua, errors, etc.Facilita la traçabilitat del procediment seguit de georeferenciació. Camp OBLIGAT. El nom és obligatori perquè permet assignar-li una etiqueta de text a la versió d’un topònim.
- **Data:** La data en què s'ha estimat la versió de georeferenciació. Aquest és un control de calendari, que per defecte subministra la data actual. La data és en format DD/MM/YYYY, on per exemple 10/07/2025 es correspon al 10 de Juliol de 2025. Es pot fer servir el control de calendari, o bé escriure directament la data en aquest format a la casella. Aquest és un camp OBLIGAT. Aquest camp es correspon amb el camp [dwc:georeferencedDate](https://dwc.tdwg.org/terms/#dwc:georeferencedDate) de l'estàndard Darwin Core.

Els camps llistats a continuació són els camps que temàticament fan referència a les dades de georeferenciació:
- **Coordenada X original:** valor de la coordenada del topònim a l’eix de les X (abscisses) segons el recurs emprat; dependrà del sistema de referència del propi recurs. La notació decimal serà l’europea, amb la coma «,» (p.e. 1,12345), amb independència que s’introdueixin les dades amb punt o coma decimal.
- **Coordenada Y original:** valor de la coordenada del topònim a l’eix de les Y (ordenades) segons el recurs emprat; dependrà del sistema de referència del propi recurs. La notació decimal serà la coma «,» (p.e.: 41,12345), amb independència que s’introdueixin les dades amb punt o coma decimal.
- **Coordenada X centroide:** Coordenada Y centroide i Incertesa coordenades: Aquests tres camps es mostren desactivats per què es calculen directament a partir de la geometria que s'introdueixi al control de mapa (veure més endavant). Les coordenades X i Y es donaran respectivament en Longitud i Latitud en graus decimals, mentre que la incertesa es representa en metres. Aquests camps X, Y i incertesa es corresponen respectivament amb els camps [dwc:decimalLongitude](https://dwc.tdwg.org/terms/#dwc:decimalLongitude), [dwc:decimalLatitude](https://dwc.tdwg.org/terms/#dwc:decimalLatitude) i [dwc:coordinateUncertaintyInMeters](https://dwc.tdwg.org/terms/#dwc:coordinateUncertaintyInMeters) de l'estàndard Darwin Core.
- **Altura profunditat màxima(m):** La màxima profunditat d'un rang de profunditat per sota la superfície, en metres. Es correspon amb el camp [dwc:maximumDepthInMeters](https://dwc.tdwg.org/terms/#dwc:maximumDepthInMeters) de l'estàndard Darwin Core.
- **Altura profunditat mínima(m):** La mínima profunditat d'un rang de profunditat per sota la superfície, en metres. Es correspon amb el camp [dwc:minimumDepthInMeters](https://dwc.tdwg.org/terms/#dwc:minimumDepthInMeters) de l'estàndard Darwin Core.
- **Cadena metadades calculadora georeferenciació:** En aquest camp enganxarem la informació obtinguda a la (Georeferencing calculator)[https://georeferencing.org/georefcalculator/gc.html], després d'omplir la calculadora i clicar en els botons "Calculate" i "Copy".
- **Incertesa calculadora georeferenciació (m):** En aquesta casella hi posarem únicament el valor d'incertesa extret de la (Georeferencing calculator)[https://georeferencing.org/georefcalculator/gc.html].
- **Observacions:** camp de notes lliure per deixar constància de particularitats en el procés de georeferenciació. És un camp rellevant per informar de decisions preses o de les assumpcions suposades per delimitar l’àmbit geogràfic de la localitat o per estimar-ne finalment la georeferenciació. Aquest camp es correspon amb el camp [dwc:georeferenceRemarks](https://dwc.tdwg.org/terms/#dwc:georeferenceRemarks) de l'estàndard Darwin Core.

### Geometria de versions

El mapa mostra la cartografia de la versió del topònim. En vermell es mostra una geometria de prova digitalitzada, en aquest cas un polígon. El cercle blau representa el cercle mínim contenidor [Smallest Enclosing Circle](https://en.wikipedia.org/wiki/Smallest-circle_problem), mentre que el marcador de punt ens indica la ubicació del centroide. Per més detall sobre el càlcul de centroides, veieu la secció [Càlcul d'incertesa de coordenades](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#c%C3%A0lcul-dincertesa-de-coordenades).

| ![](images/site_version_map.png) | 
|:--:| 
| *Control de mapes de versions de topònims* |

El camp de mapa permet afegir informació geomètrica a la versió, i aquesta informació s'usa per calcular els camps:
- Coordenada Y centroide (lat), expressada en graus decimals.
- Coordenada X centroide (long), expressada en graus decimals.
- Incertesa de coordenades, expressada en metres.

Hi ha 2 vies possibles per incorporar aquesta informació:
- Digitalització manual al mapa de la informació geogràfica, usant els controls de digitalització
- Importació de la geometria en format shapefile i sistema de referència EPSG:4326

#### Digitalització manual

La digitalització manual permet 3 tipus de geometries: punts, línies i polígons. En el cas de línies i polígons, la incertesa de coordenades es deriva de la pròpia geometria a partir del càlcul del Cercle Mínim Contenidor(veure [Càlcul d'incertesa de coordenades](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#c%C3%A0lcul-dincertesa-de-coordenades)). En el cas de punts, s'ha d'especificar la incertesa manualment.

#### Punts

En aquest cas, es fa l'entrada de coordenades via teclat. Per activar aquesta funció, cliquem al botó ![](images/site_keyboard_coords.png). Això farà que ens aparegui un diàleg com aquest:

| ![](images/ca/site_keyboard_capture_ca.png) | 
|:--:| 
| *Captura de coordenades per teclat* |

Els valors informats als camps de coordenades originals són literalment els que s’han trobat en el recurs. Si es consideren vàlids i corresponen amb l’estàndard del Museu són els valors a introduir en els camps definitius. En cas contrari, caldrà reprojectar els valors per disposar dels que finalment s’incorporin a la fitxa. En qualsevol cas, aquests valors s'informen en coordenades en latitud/longitud en graus decimals (p.ex Lng: 1.66, Lat: 42.02) projectats al sistema de referència EPSG:4326.

És imprescindible anotar un valor d’Incertesa de coordenades . En cas que no es conegui li correspon un valor “-1”. El valor “0” queda reservat per indicar la incertesa nul·la.

Ocasionalment es pot jutjar que hi ha discrepància entre la posició obtinguda segons les coordenades del recurs emprat i la posició del topònim al mapa; en aquest cas el procés de georeferenciació s'inicia en una primera fase de localització gràcies a un recurs cartogràfic que després s'ajusta sobre el mapa. La documentació d'aquest procés parteix de les dades proporcionades pel recurs i es completa amb l'anotació corresponent al camp Observacions del topònim per informar de l'ajustament seguit: raons, referències, etc.

#### Línies, Polígons

La digitalització manual de línies i polígons és aproximada, però Ali-Bey proporciona eines per fer-la el més precisa possible. El primer que cal fer abans de començar a digitalitzar és situar-nos a l'àrea d'interès. Per aconseguir això, podem usar els controls de navegació del mapa:

- Per desplaçar el mapa podem usar la mà; si desplacem el punter del mouse sobre el mapa el cursor canviarà a una icona de mà. Si fem clic amb el botó esquerre "agafem" el mapa, i si fem lliscar el mapa el desplacem.
- Per acostar o allunyar el mapa podem posar els controls de zoom:
    - ![](images/map_zoom.png)
    - O també podem usar la roda del mouse si està disponible.

Un cop estem situats a la zona desitjada, ens interessa tenir referències al mapa que ens ajudin a delimitar el topònim de la manera més acurada possible. Per aquest propòsit, podem usar el control de capes ![](images/map_layer_control.png). Les capes de referència disponibles són:
- **Open Street Map:** És una capa de carrers, amb certa informació topogràfica.
- **Bing Maps Aerial:** Ortofotos del servei Bing de Microsoft. Té prou resolució com per aïllar elements de manera visual sobre el terreny.
- **Bing Maps Aerial+Roads:** És la mateixa capa d'ortofotos, amb informació addicional sobre vies de comunicació.
- **Bing Maps Roads:** Capa de vies de comunicació, sense ortofotos.
- **Bing Maps Roads Dark:** Capa de vies de comunicació, sense ortofotos i amb una paleta fosca d'alt contrast.

Per iniciar la digitalització, fem clic a la icona apropiada. 
- ![](images/edit_line.png) per línies
- ![](images/edit_polygon.png) per polígons

Quan fem clic ens apareix l'interfície següent:

| ![](images/polygon_edit_site.png) | 
|:--:| 
| *Inici digitalització* |

Cada clic afegeix un vèrtex al polígon. Si un vèrtex queda mal situat, podem eliminar-lo fent clic al botó "Delete last point". Per finalitzar la digitalització, tornem a clicar al vèrtex inicial, o bé fem clic al botó "Finish".

| ![](images/polygon_edit_in_progress_polygon.png) | 
|:--:| 
| *Digitalització en curs* |

Quan fem clic en el darrer vèrtex, es tanca el polígon i es calculen el centroide i la incertesa.

| ![](images/polygon_edit_finished_polygon.png) | 
|:--:| 
| *Digitalització finalitzada* |

La geometria no és definitiva i es pot modificar (eliminar o editar):
- ![](images/delete_geometry_button.png) per esborrar
- ![](images/edit_geometry_button.png) per editar

Si fem clic en editar, la geometria canvia. Els vèrtexs apareixen, i la vora del polígon canvia a una línia discontínua. Apareixen dos botons "Save" i "Cancel" al costat del botó d'editar. El botó "Save" aplica els canvis, mentre que "Cancel" descarta tots els canvis i ens deixa la geometria tal com la teníem abans de començar a modificar.

Podem modificar els vèrtexs clicant i arrossegant. Entre els vèrtexs reals apareixen vèrtexs translúcids, que ens permeten si hi fem clic crear un vèrtex intermedi addicional. 

| ![](images/edit_polygon_drag_vertex.png) | 
|:--:| 
| *Edició de geometria* |

En el moment en que fem "Save", es modificarà la geometria, però també es recalcularà el centroide i la incertesa d'acord a aquesta nova geometria.

#### Importació de shapefiles

La importació de shapefiles és més simple, i permet la importació de geometries externes, com podrien ser uns límits administratius. Per importar un shapefile cal tenir els requisits següents:
- Fitxer shapefile amb geometria vàlida, en el sistema de referència EPSG:4326.
- Un shapefile està constituit per varis fitxers. Cal crear un fitxer zip amb tots els fitxers del shapefile. El fitxer zip no pot contenir subcarpetes; és un fitxer d'un sol nivell de fondària amb tots els fitxers del shapefile original a l'arrel

Per importar, només cal clicar el botó ![](images/import_shapefile_site_ca.png). Ens apareixerà un explorador de fitxers; en el qual seleccionem el fitxer zip amb el shapefile. Si tot va bé, s'importarà la geometria i es calcularà el centroide i incertesa.

>[!NOTE]
>Si és necessari, es pot modificar una geometria importada tal com s'ha descrit a l'apartat anterior.

#### Càlcul d'incertesa de coordenades

Quan s'afegeix geometria a una versió, es calcula un centre un i un radi d'incertesa. El mètode de càlcul del centre ha patit una evolució al llarg del desenvolupament d'Ali_Bey. L'algorisme original usava el mètode de Punt-Radi, en el qual el punt es considerava el [centroide](https://ca.wikipedia.org/wiki/Baricentre) de la geometria, i el radi es determinava a partir del vèrtex sobre la geometria més allunyat del centroide.

Aquest mètode té dos problemes:
- En cas de geometries convexes (per exemple un polígon amb forma aproximada de lletra "c") el centroide cau fora de la geometria. Aquesta situació no és massa apropiada per al tractament de topònims.
- En alguns casos, la distància entre el centroide i el vèrtex més allunyat té certa tendència a sobreestimar l'error. 

Per solventar aquests problemes, es va proposar un nou algorisme per calcular la incertesa de coordenades. L'algorisme funciona de la manera següent:
- Es calcula el centroide de la geometria original, en projecció EPSG:4326
- La geometria es transforma a una projecció [Azimutal Equidistant](https://ca.wikipedia.org/wiki/Projecci%C3%B3_azimutal_equidistant), amb el centre de la nova projecció al centroide calculat al pas anterior. Aquesta transformació és necessària per calcular sense distorsions el cercle mínim que conté la geometria.
- Es calcula el centre mínim. El punt central d'aquest cercle mínim es considera el centroide; aquest centroide pot caure a dins o a fora de la geometria
    - Si cau a dins, ja hem acabat. Tenim com a centroide el centre del cercle mínim, i com a incertesa el radi d'aquest cercle mínim
    - Si cau a fora, continuem
- Cal corregir el centre per tal que caigui dins de la geometria. Per fer això,
- Es seleccionen a l'atzar 50 vèrtexs de la geometria, espaiats de manera homogènia
- Es determina el punt més proper al centre del cercle mínim, sobre la geometria. Si es correspon amb un vèrtex, s'inclou a la mostra de 50 presa en el pas anterior. Si no, es crea un vèrtex imaginari i s'afegeix.
- Es recalculen centres mínims contenidors des del punt més proper al cercle mínim original, i vèrtexs adjacents. S'acaba triant com a centroide definitiu el que dóna la incertesa més baixa.

Aquest és el mateix algorisme que fa servir l'aplicatiu de GBIF [Geopick](https://geopick.gbif.org/). La descripció en detall de l'algorisme es pot trobar en aquest [Jupyter Notebook](https://github.com/rtdeb/GeoPickNB/blob/main/notebooks/geopick_uncertainty.ipynb).

### Finalitzant edició de versió, i versions següents

Un cop tenim tots els camps de la fitxa plens i la geometria afegida, fem clic al botó "Desar versió". En aquest moment ja tenim el que es considera un topònim complet, amb les dades bàsiques i una versió.

Ens apareix un bloc addicional a la fitxa que no estava present mentre afegíem la primera versió. 

| ![](images/ca/site_versions_bar_ca.png) | 
|:--:| 
| *Secció de versions* |

La taula ens mostra totes les versions d'un topònim donat. Per defecte, i si arribem a aquesta pantalla a través del llistat de topònims, la versió que es mostra per defecte és la darrera. Però podem editar qualsevol versió usant el botó d'edició de la taula ![](images/edit_button.png). El mateix per l'esborrat; si volem esborrar una versió concreta podem fer clic al botó d'esborrar al costat del la versió ![](images/delete_button.png).

A la hora d'afegir noves versions, tenim dues opcions:

- Podem afegir una nova versió des de zero, usant el botó "Afegir nova versió"
- Podem fer una còpia de la darrera versió del topònim amb el botó "Copiar darrera versió". Això ens copiarà tots els camps a una nova versió, que podem editar per introduïr les diferències amb la versió prèvia. 

>[!NOTE]
>En cas de copiar una versió, es repliquen tots els camps exactament excepte la Data, que s'estableix per defecte a la data actual (aquest camp també es pot modificar a posteriori)

<a name="arbre" />

## Arbre

L'arbre de topònims és una visualització de tots els topònims que estan presents a la base de dades, que s'aprofita de l'estructura jeràrquica dels topònims. Tots els topònims estan continguts dins d'un altre topònim (per exemple, els municipis estan dins de comarques). A nivell de l'aplicació, això vol dir que quan donem d'alta un nou topònim especifiquem quin és el topònim superior. 
D'aquesta manera, cada topònim té un sol topònim superior, i a la inversa cada topònim pot contenir múltiples topònims. Aquesta és una estructura clàssica d'arbre.

| ![](images/ca/site_tree_ca.png) | 
|:--:| 
| *Arbre de topònims* |

L'Arbre es mostra originalment plegat. Fent clic en diferents elements de l'arbre podem fer:
- Si cliquem en el triangle ![](images/site_tree_triangle.png) a l'esquerra d'un topònim despleguem el nivell actual de l'arbre
- Si cliquem directament al nom del topònim, aquest es selecciona i apareix una icona de llapis a la dreta del nom ![](images/site_tree_edit.png). Si cliquem aquesta icona anirem directament a la fitxa del topònim.

Per a una estructuració més còmode de l'arbre pot convenir crear en algun moment nodes que permetin ordenar topònims subordinats. Aquests nodes no necessàriament tenen sentit en la georeferenciació i per tant la fitxa pot quedar incompleta i limitada a les dades imprescindibles: nom del topònim (el sabem), número de versió (la 1 per defecte) i nom del topònim al recurs (repetiríem el nom). Tanmateix convé qualificar la versió amb el terme “Pendent”, per controlar que topònims buits de dades apareguin en llistats de cerques on no aportin valor.

<a name="llistat_filtres_toponims" />

## Llistat de filtres de topònims

A l'apartat <a href="#filtre_toponims">Filtre de topònims</a> ja hem descrit com crear filtres de topònims. Aquests filtres es poden desar de tal manera que sigui senzill recuperar de manera ràpida un filtre més o menys complex.

Al llistat de filtres tenim la col·lecció completa de filtres, amb el seu nom i descripció. 

| ![](images/ca/site_filters_list_ca.png) | 
|:--:| 
| *Llistat de filtres de topònim* |

La taula és un control paginat, que mostra fins a 25 registres per pàgina. Aquesta taula permet:
- Ordenar els resultats per nom de filtre.
- Cercar filtres per nom amb la icona de lupa

També permet esborrar filtres amb el botó "Esborrar".