1. <a href="#cerca_toponims">Cerca topònims</a>
1. <a href="#calcula_centroides">Calcula centroides</a>
1. <a href="#importacio_toponims">Importació de topònims</a>
1. <a href="#importacio_toponims_dwc">Importació de topònims en format Darwin Core</a>
1. <a href="#grafiques">Gràfiques</a>
1. <a href="#edicio_menu_utilitats">Edició menú utilitats</a>

Aquesta secció conté eines que poden ser d'utilitat en el dia a dia d'Ali-Bey. Hi ha 2 grans blocs; la primera secció del menú d'utilitats conté eines "pròpies" que es troben dins d'Ali-Bey, la segona secció conté enllaços externs d'utilitat i és configurable (veure (Edició menú utilitats)[#edicio_menu_utilitats] més endavant).

<a name="cerca_toponims" />

## Cerca topònims

Aquesta és una de les utilitats primàries d'Ali-Bey; trobar a partir del nom d'un topònim les dades d'ubicació i incertesa del mateix. La interfície de cerca és molt simple i té un únic camp d'entrada (el camp "Cerca"):

| ![](images/ca/site_search_util_ca.png) | 
|:--:| 
| *Interfície de cerca de topònims* |

Escrivint un mínim de tres caràcters al camp «Cerca», l’aplicació retorna un desplegable amb tots els topònims que continguin els tres caràcters en qualsevol posició (principi, final o al mig). A mesura que s’afegeixen caràcters consecutius la llista desplegada es va restringint d’acord amb les noves condicions de filtre. Els topònims que poden tenir modalitat terrestre i aquàtica es presenten diferenciats. Quan es clica sobre un dels topònims del llistat la pantalla proporciona les dades de georeferenciació.

Els resultats subministren la informació següent:
- Topònim: Nom complet del topònim. 
- Coordenada Y centroide (Lat): Coordenada Y del centroide calculat, en graus decimals.
- Coordenada X centroide (Lon): Coordenada X del centroide calculat, en graus decimals.
- Incertesa de coordenades (m): Incertesa calculada del centroide, en metres.
- Incertesa calculadora georeferenciació (m): Incertesa calculada mitjançant la [calculadora de georeferenciació](https://www.gbif.org/tool/81315/georeferencing-calculator), si està disponible.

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

