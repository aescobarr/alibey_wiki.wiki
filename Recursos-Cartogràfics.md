1. <a href="#recursos">Recursos</a>
1. <a href="#llistat">Llistat de recursos</a>
1. <a href="#afegir_recurs">Afegir nou recurs</a>
1. <a href="#llistat_filtres_recursos">Llistat de filtres de recursos</a>
1. <a href="#capes_wms_pròpies">Càrrega de capes WMS pròpies</a>
1. <a href="#prefs_wms">Preferències visualització capes WMS</a>

<a name="recursos" />

## Recursos

En aquest apartat trobem eines per editar i cercar recursos orientats a la georeferenciació o altres aplicacions cartogràfiques.

| ![](images/ca/menu_resources_ca.png) | 
|:--:| 
| *Elements del menú de recursos* |

- **Llistat:** permet consultar i iniciar els procediments per editar els recursos informats a Ali-Bey.
- **Afegir nou recurs:** Accés directe a donar d'alta un nou recurs a la base de dades.
- **Llistat de filtres de recursos:** l'eina de llistat de recursos disposa d'un filtre que permet desar les configuracions del filtre. Aquest llistat de filtres es pot consultar en aquesta secció.
- **Càrrega de capes WMS pròpies:** gestió de les capes WMS creades per els usuaris.
- **Preferències visualització capes WMS:** selecció de les capes WMS visibles als mapes

<a name="llistat" />

## Llistat de recursos

| ![](images/ca/resources_list_ca.png) | 
|:--:| 
| *Pantalla principal de la llista de recursos* |

La pantalla de recursos mostra per defecte la capa de Límits digitalitzats de recursos. Cadascun dels polígons en verd es correspon amb recursos que ténen un àmbit espacial limitat i definible mitjançant un límit cartogràfic. Si fem clic al botó de la part superior dreta ![](images/hamburger.png) es desplegarà la llista tabular de recursos. 

| ![](images/resource_list_tabular.png) | 
|:--:| 
| *Llistat tabular de recursos* |

El llistat tabular conté 3 subseccions, que es detallen a continuació:

1. Exportació del llistat
1. Filtre de recursos
1. Llistat

### 1. Exportació del llistat

Permet fer una exportació de la vista actual de la taula, amb els filtres aplicats, als formats següents:

1. ![](images/xls16x16.png) Excel
1. ![](images/csv_text.png) CSV
1. ![](images/pdf16x16.png) PDF

### 2. Filtre de recursos

El filtre de recursos funciona de manera anàloga al [filtre de topònims](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#3-filtre-de-top%C3%B2nims), i en general és una mica més simple. Els tipus de condicions de filtre són lleugerament diferents.

#### Condicions i valors del filtre de recursos:

1. **Nom:** El nom del recurs. Aquest camp accepta una cadena de text, que pot ser parcial. Per exemple, si afegim 'admin' com a condició de nom, això ens tornarà "Administrative divisions of countries", "Límits administratius Amèrica Central", "Unitats administratives d'Espanya" ...
1. **Acrònim:** La cerca funciona de manera similar al nom, però amb el camp d'acrònims.
1. **Paraula clau:** Cerca per paraula clau. Similar a com passa amb Nom i Acrònim, la coincidència pot ser parcial i no sensible a majúscules.
1. **Tipus:** Ens permet triar un terme del tesaure de Tipus de suport. 
1. **Filtre geogràfic:** Ens permet delimitar sobre el mapa un àrea, i ens tornarà els recursos inclosos en aquesta àrea.

### 2. Llistat de recursos cartogràfics

Aquesta taula mostra el llistat de recursos cartogràfics que compleixen les condicions de filtre actual, o tots si no hi ha filtre aplicat. La taula està paginada, i mostra pàgines amb 25 recursos per pàgina. A sobre la taula tenim una etiqueta que ens informa sobre els registres que estem mostrant, i el total de registres.

Els controls de la taula ens permeten realitzar les accions següents:
- ![](images/ca/add_site_ca.png) Ens permet afegir un nou recurs
- ![](images/search_box.png) Ens permet fer una cerca ràpida sobre els recursos de la taula. 
- ![](images/ca/table_site_pagination_ca.png) Controls de paginació de la taula. Ens permeten desplaçar-nos pels registres, saltar a pàgines arbitràries o avançar i retrocedir per les pàgines.
- Els botons al costat de cada registre de recurs ens permeten:
    - ![](images/edit_button.png) Editar un recurs

>[!NOTE] El control de cerca no és un filtre, sinò que és una eina de cerca ràpida. El filtre típicament torna un conjunt de recursos, mentre que la cerca acostuma a tornar-ne un. Donat que no és un filtre, si exportem recursos a Excel, CSV ò PDF aquesta cerca s'ignora.

<a name="afegir_recurs" />

## Afegir nou recurs

Si fem clic en aquest control, podem donar d'alta un nou recurs de georeferenciació. La fitxa del recurs està dividida en vàries seccions:
- **Capçalera:** per desar canvis i tornar al llistat (igual que al peu de la fitxa).
- **Dades bàsiques:** la informació descriptiva i d’autoria del recurs.
- **Mapa:** visualització dels topònims (o versions de topònims) que s’han
documentat a Ali-Bey en base al recurs que es descriu a la fitxa.
- **Toponímia:** indicacions per localitzar la font d’informació original.
- **Sistema de referència:** datum i projecció del recurs.
- **Recursos WMS:** gestió de capes associades al recurs.
- **Fonts:** disponibilitat del recurs.
- **Comentaris:** valoracions i notes.

### Capçalera

Conté dos botons, que estan replicats al final de la pàgina per millorar-ne l'accessibilitat:
- **Tornar al llistat:** Torna al llistat de recursos sense aplicar canvis.
- **Desar:** Desa els canvis sobre la fitxa en el seu estat actual.

### Dades bàsiques

Els camps d'informació de les dades bàsiques són els següents:
- **Nom:** indicació literal de com es coneix el recurs en la seva forma més completa i oficial. No es pot deixar en blanc.
- **Acrònim:** text normalment en majúscules de l’acrònim si consta en el propi recurs o si es coneix el seu ús en publicacions reconegudes.
- **Tipus de contingut:** es selecciona una categoria del tesaurus desplegable. Aquest camp informa sobre el tipus de recurs (p.ex: un atles, o una guia de carrers)
- **Versió:** text que informa de l’edició en paper o versió electrònica del recurs.
- **Paraules clau:** característiques rellevants del recurs; el llistat complet de paraules clau es troba al Tesaure de paraules clau. Per afegir una paraula clau s'escriuen tres lletres consecutives, i llavors es mostra un desplegable amb les coincidències; no cal que siguin les tres primeres lletres del terme o paraula clau. Quan es troben una o més coincidències es mostra una llista, si es selecciona l'element de la llista aquest s'afegeix a la caixa de paraules clau. Es poden afegir diverses paraules clau. En el cas que la paraula clau no sigui al tesaurus s'escriu la nova paraula clau al caixetí. Quan desem el recurs, s'afegirà automàticament aquesta paraula clau al tesaure. Si cal eliminar alguna paraula clau prèviament associada al recurs es clica la corresponent marca en forma de creu sobre la mateixa paraula clau. Aquesta eliminació no afecta el tesaurus.
- **Autor:** persona i/o institució que es manifesta com a posseïdora de l’autoria del recurs. La informació es tracta de la mateixa manera que per a les paraules clau, però ara es vincula al tesaurus d’autors.

### Mapa

Al mapa es pot afegir la delimitació o envolupant del recurs de georeferenciació, fent servir les eines de digitalització ja descrites a les seccions [Línies i polígons](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#l%C3%ADnies-pol%C3%ADgons) i [Importació de shapefiles](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#importaci%C3%B3-de-shapefiles).

Quan el recurs ja ha estat creat, en aquest mapa es mostren, a part de la delimitació del recurs, les geometries corresponents a les darreres versions de topònims que s'han georeferenciat usant aquest recurs.

Al peu del mapa es mostra un camp d'informació anomenat 'Versions de topònims basats en el recurs'. És un llistat de totes les versions de topònims que han usat el recurs present en la seva georeferenciació:

| ![](images/ca/sites_based_in_resource_ca.png) | 
|:--:| 
| *Versions de topònims basats en el recurs* |

Cadascun dels elements de la llista és un enllaç al topònim corresponent. Aquesta llista es mostra abreujada; si al final de la llista apareix un botó "..." això vol dir que hi ha topònims que no s'estan ensenyant per motius d'espai. Si fem clic al botó s'obrirà un diàleg amb la llista completa.

### Toponímia

Conté els camps:
- **Camp identificador de toponímia:** és el camp d’informació (nom del camp en el recurs) que conté la informació toponímica orientada a la georeferenciació de topònims; aquesta dada serveix per facilitar la traçabilitat del càlcul de georeferenciació.
- **Fitxer gràfic de base:** indica els límits de la base gràfica que permeten obtenir les coordenades en recursos digitals; és un camp d’ús poc freqüent.

### Sistema de referència

Aquest apartat reuneix la informació indispensable per garantir la coherència de dades entre diverses fonts (recursos) d’informació.

Dos camps de dades:
- **Sistema de referència:** datum i projecció seleccionats a partir d’un desplegable; el web [Georepository](https://epsg.org/home.html) proporciona informació de tots els sistemes de referència.
- **Unitats:** les unitats se seleccionen també des d’un desplegable que comunica amb un tesaurus controlat pel mateix GeoRef.

### Recursos WMS

Aquesta secció de la fitxa permet associar un servidor de cartografia WMS a un recurs i afegir capes individuals d'aquest servidor a la fitxa del recurs.

| ![](images/ca/wms_resources_ca.png) | 
|:--:| 
| *Recursos WMS* |

Per afegir un recurs WMS, cal indicar l'adreça base d'un servidor WMS a la casella Servidor WMS. A continuació es clica "Connectar". És important que l'adreça base estigui ben escrita o la connexió fallarà. Algunes adreces base es presenten amb un caràcter “?” al final; aquest caràcter l'afegeix la pròpia aplicació i per tant no cal que s’escrigui.

Si la connexió amb el servidor WMS funciona, es mostrarà un llistat de les capes WMS disponibles al servidor. Podem seleccionar individualment les capes que ens interessin, que s'incorporaran a la llista de capes. Si volem eliminar una de les capes de la llista, fem clic a la "x" després del nom de la capa.

Les dades afegides es desaran i quedaran associades al recurs en el moment en què cliquem al botó "Desar" de la fitxa.

### Fonts

Els camps d'aquesta secció són:
- **Tipus de suport:** les característiques del recurs seleccionades a partir d’un desplegable que comunica amb un tesaurus controlat pel mateix Ali-Bey.
- **URL o directori:** en recursos electrònics s’indica l’adreça d’Internet o el path a un directori intern on es troba el recurs; un botó (Anar-hi)permet accedir directament al recurs.
- **Altres webs:** ocasionalment el recurs web pot presentar una adreça específica d’actualitzacions que es fixaria en aquest camp o altres adreces web complementàries; l’accés directe es resol com en el camp anterior.
- **Ubicació del recurs:** en recursos no electrònics s’indica la ubicació física del recurs; de moment no s’ha creat un diccionari associat, de manera que es prega una descripció concisa però objectiva de la ubicació.

### Comentaris

Un espai de notes estructurat en diversos àmbits:
- **Informació:** descripció de caràcter general sobre aspectes a considerar del recurs que no s’han integrat en altres apartats de la fitxa; per exemple: nombre de topònims, ritme d’actualització, idiomes, etc.
- **Consulta:** consells per a una consulta òptima/eficient del recurs; per exemple indicar una preconfiguració de la pàgina web del recurs web segons el tipus de dada a recuperar, índexs disponibles, etc.
- **Qualitat:** el sentit d’aquest camp de notes és facilitar la idoneïtat o interès del recurs quan per a un mateix territori es disposa de més d’un recurs cartogràfic.
- **Divisió política administrativa:** descripció dels nivells administratius tractats.

<a name="llistat_filtres_recursos" />

## Llistat de filtres de recursos

Aquesta secció permet gestionar els filtres desats per cercar recursos. 

| ![](images/ca/resource_filter_list_ca.png) | 
|:--:| 
| *Llistat de filtres de recursos de georeferenciació* |

La taula és un control paginat, que mostra fins a 25 registres per pàgina. Aquesta taula permet:
- Ordenar els resultats per nom de filtre.
- Cercar filtres per nom amb la icona de lupa

També permet esborrar filtres amb el botó "Esborrar". L’única funció possible prevista aquí és l’eliminació de filtres, ja que la seva creació o modificació s’executa des de la secció de filtres de recursos de la pàgina Llistat de recursos.

<a name="capes_wms_pròpies" />

## Càrrega de capes WMS pròpies

Amb un sentit semblant al d’associar capes WMS externes a l’inventari de recursos, també es poden carregar capes shape SHP (comprimides en ZIP) i
ràsters TIFF al servidor de cartografia locals i mostrar-les a l'aplicació. Ali-Bey disposa d'una instància de [Geoserver](https://geoserver.org/), que pot servir cartografia seguint l'estàndard WMS. Podem aprofitar aquest servidor per carregar-hi capes de cartografia, i servir-les via WMS el que permet visualitzar-les com capes transparents en molts components de cartografia.

| ![](images/ca/custom_wms_layers_ca.png) | 
|:--:| 
| *Interfície de càrrega de capes WMS* |

Recomanacions respecte el fitxer a pujar:
- Les capes han d’estar en la projecció EPSG:4326 (WGS84).L’aplicació avisa de la incongruència abans de la càrrega efectiva final, però no al principi del procés de pujar l’arxiu.
- Es recomana que el nom del fitxer (Nom de la capa) a carregar resulti tant planer com sigui possible. Cal evitar espais, accents i caràcters especials.
- Si bé no hi ha cap limitació de mida del fitxer, es recomana precaució. De l'ordre de desenes o centenars de Megabytes (una mica menys d'un Gb) funciona correctament. Mides més grans de fitxer poden causar problemes de capacitat del servidor.

Per afegir una capa cal:
- Donar un títol a la capa al caixetí de Títol de la capa. Cal tenir en compte que el mode de filtrar entre capes serà a partir del nom de la mateixa.
- Fer clic al botó Fitxer zip o tiff. Aquest control admet dues entrades possibles:
    - Els fitxers d’un mapa shapefile comprimits en un zip.
    - Un fitxer ràster de tipus TIFF.
En el moment de seleccionar el fitxer es clica el botó Crear capa WMS i l'aplicació el pujarà al servidor. Aquest procés pot requerir un cert temps en funció de la velocitat de la nostra connexió(p.e. per 15 minuts per pujar un arxiu de 250MB). Apareixerà un indicador d'activitat al costat del control. Quan el fitxer hagi acabat de pujar, si tot ha anat bé, al costat del botó apareixerà una entrada amb el nom del fitxer I la mida. Finalment en quedarà constància a la taula.
Aquest procés és similar al seguit quan afegim una capa WMS externa a un recurs; la diferència és que prèviament es crea una capa WMS al servidor local, a partir del shapefile o Tiff adjuntat. Aquesta capa WMS s'associa a un recurs cartogràfic especial de Ali-Bey nomenat "Servidor local geoserver de GeoRef". Aquest recurs cartogràfic es pot editar com la resta de recursos i totes les capes pròpies WMS que es creïn per aquesta via s’hi s'associaran. El recurs addicional serveix per vincular-hi capes que no estan disponibles a través de serveis WMS convencionals i que siguin d’ús freqüent al Museu.

De la mateixa manera que amb la resta de capes WMS, un cop feta la càrrega al servidor la capa encara no està disponible al control de capes de les diverses seccions d'Ali-Bey. Per fer-la disponible, cal anar a Edició de recursos cartogràfics i activar-la des de Preferències visualització capes WMS (veure la secció següent). La capa apareixerà automàticament associada al recurs “Servidor local geoserver de GeoRef” i estarà disponible per ser visualitzada als llistats de recursos i de topònims, així com a l’edició d’aquests.

<a name="prefs_wms" />

## Preferències visualització capes WMS

En aquest apartat l'aplicació mostra un llistat de totes les capes WMS associades
als recursos cartogràfics descrits així com les capes WMS pròpies que s’hagin
carregat.

| ![](images/ca/wms_layers_prefs_ca.png) | 
|:--:| 
| *Preferències visualització WMS* |

Les preferències queden reflectides a la columna Mostrar capa. Les preferències es desen de manera individual per a cada usuari registrat a Ali-Bey. Sempre que un usuari afegeix una capa WMS a un recurs, aquesta apareix en el llistat amb el camp Mostrar capa informat per defecte amb un "no". Per fer que una capa aparegui al control de capes, cal fer clic directament a la informació de disponibilitat de la capa; això canviarà el valor de la capa i si està activat permetrà visualitzar la capa al control de capes:

Les capes WMS marcades com a visibles apareixen al control de capes de les seccions:
- Recursos cartogràfics
- Llistat (topònims)
- Fitxa de topònim