1. <a href="#cerca_toponims">Cerca topònims</a>
1. <a href="#calcula_centroides">Calcula centroides</a>
1. <a href="#importacio_toponims">Importació de topònims</a>
1. <a href="#importacio_toponims_dwc">Importació de topònims en format Darwin Core</a>
1. <a href="#grafiques">Gràfiques</a>
1. <a href="#edicio_menu_utilitats">Edició menú utilitats</a>

Aquesta secció conté eines que poden ser d'utilitat en el dia a dia d'Ali-Bey. Hi ha 2 grans blocs; la primera secció del menú d'utilitats conté eines "pròpies" que es troben dins d'Ali-Bey, la segona secció conté enllaços externs d'utilitat i és configurable (veure <a href="#edicio_menu_utilitats">Edició menú utilitats</a> més endavant).

<a name="cerca_toponims" />

## Cerca topònims

Aquesta és una de les utilitats primàries d'Ali-Bey; trobar a partir del nom d'un topònim les dades d'ubicació i incertesa del mateix. La interfície de cerca és molt simple i té un únic camp d'entrada (el camp "Cerca"):

| ![](images/ca/site_search_util_ca.png) | 
|:--:| 
| *Interfície de cerca de topònims* |

Escrivint un mínim de tres caràcters al camp «Cerca», l’aplicació retorna un desplegable amb tots els topònims que continguin els tres caràcters en qualsevol posició (principi, final o al mig). A mesura que s’afegeixen caràcters consecutius la llista desplegada es va restringint d’acord amb les noves condicions de filtre. Els topònims que poden tenir modalitat terrestre i aquàtica es presenten diferenciats. Quan es clica sobre un dels topònims del llistat la pantalla proporciona les dades de georeferenciació.

Els resultats subministren la informació següent:
- **Topònim:** Nom complet del topònim. 
- **Coordenada Y centroide (Lat):** Coordenada Y del centroide calculat, en graus decimals.
- **Coordenada X centroide (Lon):** Coordenada X del centroide calculat, en graus decimals.
- **Incertesa de coordenades (m):** Incertesa calculada del centroide, en metres.
- **Incertesa calculadora georeferenciació (m):** Incertesa calculada mitjançant la [calculadora de georeferenciació](https://www.gbif.org/tool/81315/georeferencing-calculator), si està disponible.

Els camps de coordenades i incertesa són camps que es calculen automàticament. Per una descripció en detall del procés de càlcul, veure [Càlcul d'incertesa de coordenades](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#c%C3%A0lcul-dincertesa-de-coordenades).

<a name="calcula_centroides" />

## Calcula centroides

Si es disposa d’una capa cartogràfica d’informació de polígons en format SHP l'eina estima el centroide i incertesa. Aplica exactament el mateix algorisme de càlcul d'incertesa, sobre geometria que no hem afegit necessàriament a Ali-Bey.

| ![](images/ca/centroid_calculation_ca.png) | 
|:--:| 
| *Càlcul de centroides* |

Cal que el fitxer d'entrada sigui un shapefile comprimit en un zip. Altres consideracions que cal tenir en compte:
- El fitxer zip ha de contenir tots els fitxers del shapefile al primer nivell. No es suporten subcarpetes.
- Cal que el shapefile estigui en el sistema de referència EPSG:4326.
- Els atributs que tingui el fitxer shapefile són ignorats. La única cosa que intervé en el càlcul és la geometria.
- La incertesa de coordenades es calcula com el punt més allunyat de la corba del polígon, contant des del centroide. Si la geometria conté múltiples polígons, aquests es fusionen i es considera la geometria resultant com un sol polígon.

<a name="importacio_toponims" />

## Importació de topònims

En determinats processos i circumstàncies és recomanable establir procediments de georeferenciació massiva. La necessitat de posar en funcionament procediments altament eficients és ineludible a la vista del nombre de registres de la base de dades de col·leccions pendents de georeferenciació.

El context de la georeferenciació massiva està a cavall de la base de dades de col·leccions i d'Ali-Bey. Les taules de dades, amb gran nombre de registres participen en processos d’exportació i d’importació que tenen Ali-Bey com a punt de referència. De manera similar a l’eina de càlcul de centroides, és possible que la georeferenciació massiva acumuli un conjunt important de dades de georeferenciació inèdites a Ali-Bey. Resulta molt més indicat i eficient, reunir i estructurar aquesta informació per integrar-la al programa en una simple operació.

El procés d'importació de topònims es resumeix en els següents passos:

1. Prenem un fitxer vàlid (veure què entenem per un fitxer vàlid més avall) i el carreguem a Ali-Bey.
1. Ali-Bey executa una sèrie de comprovacions sobre el fitxer:
    1. Que l'estructura sigui correcta (nombre de columnes)
    1. Que els camps tinguin format correcte (les coordenades siguin números, que els camps obligatoris siguin plens, etc).
1. Si les comprovacions anteriors fallen per algun motiu, s'atura la càrrega i s'emet un informe d'errors. Cal que l'usuari repassi el fitxer i solventi aquests errors.
1. Si el fitxer és vàlid, es creen els topònims a la base de dades.
1. Finalment, s'emet un informe de càrrega amb el llistat de topònims que s'han carregat a la base de dades i els seus corresponents enllaços a l'aplicatiu.

### Requeriments del fitxer

Per tal que considerem un fitxer com a vàlid, ha de complir el següent:

Els formats acceptats són:
- **EXCEL:** Fitxer excel de Microsoft.
- **CSV:** El fitxer ha de ser un csv vàlid, amb el símbol ';' com a separador de columnes. Es considera que el fitxer té una primera fila amb els noms de columnes, de manera que la primera línia del fitxer no es processa mai. Per evitar problemes amb caràcters especials,el fitxer hauria de tenir codificació UTF-8.

>[!NOTE]
>Al nom del fitxer només s’admeten lletres i números, en majúscules i minúscules, i subratllats "_". L’aplicació comprova que el nom sigui correcte. Això es deu a que el fitxer crida serveis web implicats, que presenten problemes amb caràcters especials.

A continuació es mostra el llistat de columnes que ha de contenir el fitxer. Les columnes obligatòries van precedides pel símbol ❌, les opcionals per ✅.
- ❌**Nom**
    - Cadena amb el nom del topònim.
- ❌**Tipus**
    - Tipus de topònim. Cal indicar un valor present al tesaure de tipus de topònims.
- ❌**Aquàtic**
    - Indica si el topònim és aquàtic o terrestre. Es considera aquàtic si en aquest camp hi ha qualsevol dels valors ['true' | 'cert' | 'sí' | 'si' | '1' | 'cierto' | 'verdadero'], terrestre en qualsevol altre cas.
- ❌**Node superior**
    - Nom complet del topònim en el qual està contingut el topònim actual. El nom del topònim ha de ser de la forma: [nom] - [país] ([tipus_topònim]) (Aquàtic|Terrestre).
    - El [nom] pot ser qualsevol cadena de text, per exemple "Calonge de Segarra". No pot estar en blanc.
    - El [país] és opcional. En aquest camp es pot indicar el nom de qualsevol país, que ha d'estar present al tesaure de Països. Si no, es deixa en blanc.
    - El [tipus_topònim] és obligatori. En aquest camp es pot indicar qualsevol valor del tesaure de tipus de topònims.
    - Finalment, cal indicar si el topònim és aquàtic o terrestre.
>[!NOTE]
>Aquesta estructura tant concreta **[nom] - [país] ([tipus_topònim]) (Aquàtic|Terrestre)** dels noms de topònim ens és extremadament útil per identificar per nom un topònim dins de la base de dades, sense necessitat de recòrrer a identificadors numèrics. El nom complet és únic per cada topònim, de manera que ens permet determinar exactament el topònim al que es refereix el nom indicat al fitxer de càrrega. Això permet controlar per exemple que un topònim no s'afegeixi més d'una vegada a la base de dades per accident.
- ❌**Número de versió**
    - El número de versió del topònim actual. Ha de ser un nombre enter vàlid.
- ❌**Qualificador de la versió**
    - El qualificador de versió del topònim actual. Pot tenir qualsevol valor vàlid del tesaure de Qualificadors de versió.
- ❌**Versió capturada del recurs**
    - Nom del recurs de georeferenciació usat en la geolocalització del topònim. Pot tenir com valor qualsevol nom del llistat de Recursos-
- ✅**Nom del topònim al recurs**
    - Nom del topònim en el recurs de georeferenciació usat. Pot ser diferent del nom del topònim a Alibey, camp opcional.
- ✅**Data**
    - Data de la georeferenciació. Admet un rang ample de formats, però es recomana usar DD/MM/YYYY (p.ex 03/05/2009). Aquest camp és opcional, es deixa en blanc si no s'especifica.
- ❌**Coordenada x original**
    - Coordenada x original del topònim, en les unitats originals (ja siguin metres o latitud/longitud)
- ❌**Coordenada y original**
    - Coordenada y original del topònim, en les unitats originals (ja siguin metres o latitud/longitud)
- ✅**Altitud profunditat màxima(m)**
    - Profunditat màxima, en número de metres. Es permeten decimals. Aquest camp no és obligatori.
- ✅**Altitud profunditat mínima(m)**
    - Profunditat mínima, en número de metres. Es permeten decimals. Aquest camp no és obligatori.
- ❌**Incertesa de coordenades(m)**
    - Incertesa de coordenades en metres al voltant de la coordenada original. Aquest camp només és obligatori. 
- ❌**Georeferenciador**
    - Nom del georeferenciador, en la forma [nom cognom].
- ✅**Observacions**
    - Observacions del procés de georeferenciació. No obligatori.

Els errors o incidències en el fitxer d’importació poden ser diversos:
- En general s'ha de vigilar que no hi hagi espais en blanc.
- Noms de països o de nodes superiors erronis o encara inexistents; caldrà revisar-los o crear-los, segons convingui.
- Valors inexistents en els tesaurus.
- Nom de georeferenciador s'ha d’escriure de forma natural; p.ex. «Anna Díaz».

Davant la duplicitat de topònims, l'informe d'errors indicarà que hi ha més d'un identificador a la base de dades per a un mateix topònim. Per resoldre aquests conflictes, la manera més idònia és:
- Copiar el nom del topònim redundant.
- Obrir el cercador de topònims en una pestanya addicional i fer-hi una cerca pel topònim conflictiu, suposem que es tracta de Formentera.
- En el cas de Formentera, la cerca retorna:
    - Formentera - Espanya (illa) (terrestre)
    - Formentera - Espanya (Consell Insular) (terrestre)
- Es tracta de triar entre les múltiples opcions, la que interessi. La cadena de text corresponent, per exemple Formentera - Espanya (illa) (terrestre), és la informació a incloure al fitxer CSV d’importació en els registres problemàtics.
- El darrer pas seria anar al fitxer *.csv i substituir totes les ocurrències de Formentera per Formentera - Espanya (illa) (terrestre) o el que correspongui.

### Exemple de càrrega

Tenim un fitxer amb 2 topònims que volem importar. Aquest fitxer és un csv. Iniciem la càrrega amb el botó "Pujar fitxer". El fitxer puja al servidor correctament, i l'aplicatiu ens dóna el següent missatge:

| ![](images/ca/import_site_error_ca.png) | 
|:--:| 
| *Error al csv* |

El missatge d'error diu:
```
Error general de fitxer:
* 2,No trobo el qualificador de versió 'una versió' a la columna 6
```

Aquest error ens informa de que a la línia 2 del fitxer, a la columna del qualificador de versió, hi ha una etiqueta ('una versió') que no es troba a la base de dades. Si li fem un ull al tesaure de qualificadors de versió, veiem efectivament que aquest qualificador no existeix, o sigui que el canviem per un de vàlid al fitxer csv, el desem i tornem a intentar la pujada:

| ![](images/ca/import_site_success_ca.png) | 
|:--:| 
| *Èxit important topònims* |

Aquesta vegada la importació ha funcionat correctament, i Ali-Bey ens torna un resum dels resultats de la importació:
- **Sumari de resultats:** ens informa del número de topònims que s'han creat. A la taula hi ha una entrada de "Topònims que ja existien"; en aquest cas aquest nombre és zero però podria passar que un dels topònims que volem importar ja fos a la base de dades. Això no es considera un error, però s'informa de que ha passat.
- **Topònims creats:** és un llistat dels topònims que s'han creat, juntament amb un enllaç al topònim acabat de crear dins Ali-Bey.
- **Descarrega fitxer csv de resum:** és un link que ens permet descarregar un csv amb l'informe d'importació. Aquest fitxer té 3 columnes "Nom topònim", "Enllaç al topònim" i "Afegit o existent?". Les dues primeres columnes són les que ja tenim al llistat en pantalla, mentre que la darrera ens informa de si el topònim s'ha creat de nou o s'ha trobat que ja existia en el moment de la importació.

## Importació de topònims en format Darwin Core

Aquesta eina funciona de manera molt similar a la importació de topònims "bàsica" amb dues diferències importants:
- El format del fitxer és lleugerament diferent; l'eina importa un fitxer que està composat per columnes de l'estàndard Darwin Core
- Mentre que la importació bàsica no permet importar geometria, la importació en format Darwin Core sí que ho permet.

Per dur a terme aquest procés, s'ha establert una correspondència entre camps d'Ali-Bey i camps Darwin Core. Aquesta correspondència en alguns casos no és 100% exacta, però és una bona aproximació, i l'estàndard Darwin Core és suficientment flexible com per acomodar sense problemes la informació continguda a Ali-Bey. La correspondència entre camps ja s'ha especificat amb cert detall a les seccions [Topònims - Dades bàsiques](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#dades-b%C3%A0siques) i [Topònims - Versions](https://github.com/aescobarr/alibey_wiki/wiki/Top%C3%B2nims#versions).

A continuació es presenta una taula resum de les correspondències entre camps:

| Camp Ali-Bey | Camp Darwin Core | 
| ------------ | ---------------- |
| Nom del topònim | [locality](https://dwc.tdwg.org/terms/#dwc:locality) |
| Geografies superiors | [higherGeography](https://dwc.tdwg.org/terms/#dwc:higherGeography) |
| Versió capturada del recurs | [georeferenceSources](https://dwc.tdwg.org/terms/#dwc:georeferenceSources) |
| Coordenada x original | [verbatimLongitude](https://dwc.tdwg.org/terms/#dwc:verbatimLongitude) |
| Coordenada y original | [verbatimLatitude](https://dwc.tdwg.org/terms/#dwc:verbatimLatitude) |
| Data | [georeferencedDate](https://dwc.tdwg.org/terms/#dwc:georeferencedDate) |
| Georeferenciador | [georeferencedBy](https://dwc.tdwg.org/terms/#dwc:georeferencedBy) |
| Altitud profunditat màxima | [maximumDepthInMeters](https://dwc.tdwg.org/terms/#dwc:maximumDepthInMeters) |
| Altitud profunditat mínima | [minimumDepthInMeters](https://dwc.tdwg.org/terms/#dwc:minimumDepthInMeters) |
| Observacions | [georeferenceRemarks](https://dwc.tdwg.org/terms/#dwc:georeferenceRemarks) |
| Incertesa de coordenades | [coordinateUncertaintyInMeters](https://dwc.tdwg.org/terms/#dwc:coordinateUncertaintyInMeters) |
| Geometria del topònim | [footprintWKT](https://dwc.tdwg.org/terms/#dwc:footprintWKT) |
| Sistema de referència de la geometria | [footprintSRS](https://dwc.tdwg.org/terms/#dwc:footprintSRS) |

### Requeriments del fitxer

La importació en format Darwin Core permet els formats següents:
- **EXCEL:** Fitxer excel de Microsoft
- **CSV:** El fitxer ha de ser un csv vàlid, amb el símbol ';' com a separador de columnes. Es considera que el fitxer té una primera fila amb els noms de columnes, de manera que la primera línia del fitxer no es processa mai. Per evitar problemes amb caràcters especials,el fitxer hauria de tenir codificació UTF-8.

A continuació es mostra el llistat de columnes que ha de contenir el fitxer. L'ordre no és important, però sí que és important el nom de la columna. El nom correcte de la columna és el que hi ha entre parèntesi. Les columnes obligatòries van precedides pel símbol ❌, les opcionals per ✅.

- ❌**Nom del topònim** ([locality](https://dwc.tdwg.org/terms/#dwc:locality)).
    - El nom del topònim ha de ser de la forma: [nom] - [país] ([tipus_topònim]) (Aquàtic|Terrestre).
    - El [nom] pot ser qualsevol cadena de text, per exemple "Calonge de Segarra". No pot estar en blanc.
    - El [país] és opcional. En aquest camp es pot indicar el nom de qualsevol país, que ha d'estar present al tesaure de Països. Si no, es deixa en blanc.
    - El [tipus_topònim] és obligatori. En aquest camp es pot indicar qualsevol valor del tesaure de tipus de topònims.
    - Finalment, cal indicar si el topònim és aquàtic o terrestre.
- ❌**Geografies superiors** ([higherGeography](https://dwc.tdwg.org/terms/#dwc:higherGeography))
    - Aquest camp és una cadena del llinatge del topònim. És una llista de noms de topònims, separats per el caràcter '|'. El topònim més a la dreta és el topònim immediatament superior al topònim que estem important.
    - Per exemple, si estem important el topònim "Calonge de Segarra", la cadena seria "Europa - (continent) (Terrestre) | Espanya - Espanya (estat) (Terrestre)  Catalunya - Espanya (comunitat autònoma) (Terrestre) | Lleida - Catalunya (província) (Terrestre) | Urgell - Espanya (comarca) (Terrestre)", indicant que "Calonge de Segarra" es troba a l'Anoia. 
- ❌**Versió capturada del recurs** ([georeferenceSources](https://dwc.tdwg.org/terms/#dwc:georeferenceSources))
    - Nom del recurs de georeferenciació usat. Aquest ha d'estar present a la llista de Recursos
- ❌**Coordenada x original** ([verbatimLongitude](https://dwc.tdwg.org/terms/#dwc:verbatimLongitude))
    - Coordenada x original del topònim, en les unitats originals (ja siguin metres o latitud/longitud)
- ❌**Coordenada y original** ([verbatimLatitude](https://dwc.tdwg.org/terms/#dwc:verbatimLatitude))
    - Coordenada y original del topònim, en les unitats originals (ja siguin metres o latitud/longitud)
- ✅**Data** ([georeferencedDate](https://dwc.tdwg.org/terms/#dwc:georeferencedDate))
    - Data de la georeferenciació. Admet un rang ample de formats, però es recomana usar DD/MM/YYYY (p.ex 03/05/2009). Si no s'indica el camp es deixa en blanc.
- ❌**Georeferenciador** ([georeferencedBy](https://dwc.tdwg.org/terms/#dwc:georeferencedBy))
    - Nom del georeferenciador, en la forma [nom cognom].
- ✅**Altitud profunditat màxima(m)** ([maximumDepthInMeters](https://dwc.tdwg.org/terms/#dwc:maximumDepthInMeters))
    - Profunditat màxima, en número de metres. Es permeten decimals. Aquest camp no és obligatori.
- ✅**Altitud profunditat mínima(m)** ([minimumDepthInMeters](https://dwc.tdwg.org/terms/#dwc:minimumDepthInMeters))
    - Profunditat mínima, en número de metres. Es permeten decimals. Aquest camp no és obligatori.
- ✅**Observacions** ([georeferenceRemarks](https://dwc.tdwg.org/terms/#dwc:georeferenceRemarks))
    - Observacions del procés de georeferenciació. No obligatori.
- ❌**Incertesa de coordenades(m)** ([coordinateUncertaintyInMeters](https://dwc.tdwg.org/terms/#dwc:coordinateUncertaintyInMeters))
    - Incertesa de coordenades en metres al voltant de la coordenada original. Aquest camp només és obligatori si la geometria és un punt. En cas contrari, es calcula a partir del radi d'incertesa de la geometria del topònim. 
- ❌**Geometria del topònim** ([footprintWKT](https://dwc.tdwg.org/terms/#dwc:footprintWKT))
    - Geometria en format [WKT](https://es.wikipedia.org/wiki/Well_Known_Text) (well known text) del topònim. Aquesta geometria s'usarà per calcular el centroide del topònim i l'incertesa de coordenades. 
- ❌**Sistema de referència de la geometria** ([footprintSRS](https://dwc.tdwg.org/terms/#dwc:footprintSRS))
    - Identificador amb el codi EPSG del sistema de referència (per exemple, "epsg:4326")

El procés de càrrega és idèntic al cas d'importació de Topònims en format CSV.

<a name="grafiques" />

## Gràfiques

En aquest apartat s'agrupen una sèrie de visualitzacions en format de gràfica de les dades d'Ali-Bey. Les visualitzacions disponibles són les següents:
- **Número de topònims per georeferenciador:** gràfica de barres ordenada de més a menys, amb el nombre de topònims introduït a l'aplicatiu per cadascun dels usuaris.
- **Número de topònims per tipus:** recompte de número de topònims per tipus de topònim, segons les categories del Tesaure de tipus de topònim.
- **Número de topònims per aquàtic/terrestre:** distribució de número de topònims marcats com aquàtics o terrestres.
- **Número de recursos georeferenciació per tipus:** recompte de número de recursos per tipus de recurs, segons les categories del Tesaure de tipus de recurs.
- **Número de topònims per estat:** al tesaure de Tipus de topònims existeix una categoria 'estat'. Aquesta gràfica mostra el número de topònims que estan continguts dins de cadascun dels topònims etiquetats com a tipus "estat".
- **Estats:** aquesta és una visualització interactiva que permet navegar un arbre d'estats. Cada node de l'arbre conté el nom de l'estat, i a la cantonada superior dret un requadre que conté el número de topònims al pis immediatament inferior (els topònims que ténen com a node superior el topònim actual). Si el requadre amb número de topònims no hi és, l'estat no conté més topònims. Si fem clic en una caixa qualsevol, aquesta s'expandeix i ens mostra el contingut. 

## Edició menú utilitats

Tota la part que hi ha per sota de l'item de menú Utilitats -> Edició menú utilitats és configurable. És un llistat d'enllaços a webs externes, que es poden afegir eliminar i modificar.

El menú d'utilitats té estructura de taula, i la interfície d'edició és una taula editable:

| ![](images/ca/util_menu_edit_ca.png) | 
|:--:| 
| *Edició del menú d'utilitats* |

Si cliquem en qualsevol cel·la de la taula, podem escriure o modificar-ne els valors. Els canvis que fem sobre la taula no es fan efectius fins que no fem clic al botó "Desar taula". Addicionalment, podem afegir noves entrades a la taula, o eliminar entrades existents. 

Hi ha vàries seccions que cal comentar:
- **Idioma:** El menú d'utilitats està personalitzat per cadascun dels idiomes de l'aplicació; això vol dir que potencialment el menú en castellà pot ser diferent del menú en anglès o català. Aquesta etiqueta ens informa simplement de l'idioma en el que estem treballant actualment (i que podem canviar) des del selector de menú de l'idioma.
- **Botonera de controls:** 
    - **Afegir fila:** Afegeix una fila en blanc a la taula, que es pot editar.
    - **Desar taula:** Els canvis a la taula no es faran efectius fins que no fem clic a "Desar taula". El moment en què desem, els canvis es persisteixen. 
    - **Desfer canvis:** Si cliquem aquest botó, tornarem la taula a l'estat en què estava el darrer cop que vam clicar "Desar taula". Tots els canvis que haguem fet però no haguem desat es perdran.

Cadascuna de les files de la taula ténen les columnes següents:
- **Ordre:** L'ordre de l'item a la taula. Això ens permet controlar l'ordre en què apareixen els items al menú, on apareixen ordenats per aquesta columna. Quan afegim una nova fila aquesta s'inicialitza automàticament al valor més alt d'ordre però aquest camp es pot editar.
- **Separador?:** Aquest és un camp sí(✅)/no(❌); si cliquem a sobre el camp canviem l'estat. Si el camp val "sí", la fila és un separador. Això vol dir que s'ignoren totes les columnes i al menú es dibuixa un separador, una línia horitzontal. Aquests separadors permeten ordenar el menú en seccions.
- **Text de l'item de menú:** El text que apareixerà al menú
- **Enllaç:** URL amb l'adreça a la que ens porta l'item de menú quan hi cliquem.
- **Obrir en finestra exterior:** Aquest és un camp sí(✅)/no(❌); si cliquem a sobre el camp canviem l'estat. Si el camp val "sí", quan cliquem a l'item corresponent al menú se'ns obrirà una nova pestanya del navegador. Si val "no", sortirem d'Ali-Bey i anirem a la pàgina apuntada per l'enllaç a la mateixa finestra.
- **Botó eliminar fila:** Aquest botó elimina la fila actual en clicar. Altre cop, aquest canvi no es fa efectiu fins que no fem clic a "Desar taula"