1. <a href="#toponims">Topònims</a>
1. <a href="#llistat">Llistat de topònims</a>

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


- <b>Llistat:</b> el llistat de topònims es composa d'un llistat tabular, a més d'un mapa que mostra la geometria associada als topònims.
- <b>Afegir nou topònim:</b> Accés directe a donar d'alta un nou topònim a la base de dades.
- <b>Arbre:</b> representació jeràrquica del llistat de topònims. 
- <b>Llistat de filtres de topònims:</b> l'eina de llistat de topònims disposa d'un filtre que permet desar les configuracions del filtre. Aquest llistat de filtres es pot consultar en aquesta secció.

>[!NOTE]
>Cada topònim present a la base de dades conté una referència al topònim que el conté ( per exemple, el municipi d'<i>Abadiño</i> està contingut dins de la >província de <i>Bizkaia</i> ), de manera que això permet representar el llistat en forma d'arbre amb els contenidors als nivells superiors i els continguts als >nivells inferiors i descendents.

<a name="llistat" />

## Llistat de topònims

| ![](images/ca/site_list_screen.png) | 
|:--:| 
| *Pantalla principal de la llista de topònims* |

Si fem clic al botó de la part superior dreta ![](images/hamburger.png) es desplegarà la llista tabular de topònims. 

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

Les fitxes de topònims queden assignades a organitzacions. En crear un usuari, es demana l’organització a la qual pertany. Les organitzacions es poden donar d'alta
com un tesaurus més de l'aplicació. En conseqüència cada usuari pot gestionar els topònims en què hagi creat una versió. Quan un topònim es dona d'alta, queda assignat a l’organització a la qual pertany l'usuari que va entrar la darrera versió del topònim.

Aquest botó permet filtrar de manera ràpida els topònims que han incorporat usuaris que pertanyen a la organització que posa al text del botó, o eliminar el filtre amb el botó "Tots". Això està pensat per facilitar que els usuaris treballin amb subconjunts de topònims, i permet organitzar-los en grups de treball.

>[!NOTE]
>El filtre d'organització no es desa com a part del filtre de topònims. Està pensat més aviat com una drecera ràpida per separar grups de topònims.

### 3. Filtre de topònims

El filtre de topònims permet crear filtres sobre el llistat de topònims mitjançant expressions lògiques. Aquests filtres poden ser relativament complexos, i per aquest motiu es poden desar i recuperar posteriorment.

>[!NOTE] 
>Els filtres aplicats es manifesten tant a la vista tabular, com al mapa. El mapa només mostrarà la geometria associada a les darreres versions dels >topònims que >compleixen les condicions de filtre.

- Quan es clica el botó ![](images/ca/add_condition_site_filter_ca.png), s'afegeix una condició en blanc a la llista de condicions. 
- Per eliminar una condició, simplement fem clic al botó ![](images/ca/delete_condition_site_filter_ca.png) de la llista de condicions. 
- Quan tenim un filtre construit, fem ![](images/ca/apply_filter_site_ca.png) per aplicar-lo. 
- Per elminar el filtre, cliquem a ![](images/ca/clear_filter_site_ca.png).

| ![](images/ca/filtre_sites.png) | 
|:--:| 
| *Afegint condició en blanc* |

Cada condició afegida té les columnes:

#### 3.1 Operador

A la primera condició que afegim, aquesta columna està en blanc. Serveix per concatenar condicions, i ens permet concatenar-les amb els operadors lògics AND ò OR. Si concatenem dues condicions amb AND, només es mostraran els topònims que compleixin les dues condicions. Si usem l'operador OR, es mostraran els topònims que compleixin qualsevol de les dues condicions.

#### 3.2 NOT

Aquesta columna permet negar la condició. Si s'activa, la condició actual s'inverteix.

#### 3.3 Condició i Valor

La llista de condicions (i valors de les mateixes) per les quals podem aplicar un filtre. Per cadascuna de les condicions anteriors, podem especificar un valor. En alguns casos el valor es tria d'una llista, en altres casos s'escriu o es digitalitza un element geogràfic sobre el mapa. La llista de condicions/valors són:

1. <b>Nom:</b> El nom del topònim. Aquest camp accepta una cadena de text, que pot ser parcial. Per exemple, si afegim 'aba' com a condició de nom, això ens tornarà "Abadiño", "Abanga-Bigne", "Abanto" ...
1. <b>Autor:</b> L'autor del topònim, a triar de la llista d'usuaris de l'aplicació.
1. <b>Tipus:</b> El tipus de topònim, a triar del tesaure de Tipus de topònims.
1. <b>Aquàtic?:</b> Ens permet triar topònims aquàtics i terrestres. Els valors possibles són "Sí" (per seleccionar topònims Aquàtics) o "No" (per terrestres).
1. <b>Versió:</b> Qualificador de Versió del topònim. Es tria de la llista del Tesaure de Qualificadors de versió.
1. <b>Filtre geogràfic:</b> Ens permet delimitar sobre el mapa un àrea, i ens tornarà els topònims inclosos en aquesta àrea.
1. <b>Inclosos a:</b> Ens permet fer una selecció jeràrquica. Per exemple, si triem "Europa", ens retornarà tots els topònims dins d'Europa.

#### 3.4 Filtres geogràfics

Si es tria una condició de Filtre geogràfic, el filtre inspecciona el mapa per trobar la geometria definida per l'usuari i aplicar el filtre. Hi ha dues maneres possibles d'aplicar aquest filtre:

- Digitalitzar manualment una geometria sobre el mapa usant les eines d'edició.
- Importar un shapefile usant el botó ![](images/ca/import_shapefile_site_ca.png) al peu del mapa.

Per digitalitzar manualment sobre el mapa, fem servir els controls que hi ha a la part esquerra del mapa:

- ![](images/map_zoom.png) Controls de zoom. Permeten allunyar i apropar el mapa.

- ![](images/map_edit.png) Controls de dibuix. Habitualment usarem el control de polígon; quan fem clic sobre aquest control, cada clic que fem sobre el mapa colocarà un vèrtex del polígon. Quan tornem a fer clic sobre el primer vèrtex, es tancarà el polígon.

- ![](images/map_delete_edit.png) Controls d'edició/esborrat. Aquests controls ens permeten ajustar geometries ja creades, o eliminar-les. En el cas de l'edició, podem fer clic i arrossegar per moure vèrtexs ja existents, o crear vèrtexs nous clicant sobre els vèrtexs intermitjos. Per eliminar, només cal clicar la icona d'eliminar i fer "Save".

#### 3.5 Desar i recuperar filtres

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