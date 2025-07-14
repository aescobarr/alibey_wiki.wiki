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