1. <a href="#generals_tesaurus">Conceptes generals</a>
1. <a href="#llistat_tesaurus">Llista tesaures</a>

Des d'aquest element de menú podem accedir als vocabularis controlats d'Ali-Bey. El concepte de tesaure fa referència a llistes de noms que es poden reutilitzar dins l'aplicatiu. Per exemple, el Tesaure de tipus de topònim conté una llista de topologies de topònims (accidents geogràfics, comarques, etc). El tipus 'comarques' es pot aplicar a múltiples topònims; això evita la necessitat de replicar la informació a la base de dades, i garanteix que si es fa un canvi al tipus aquests canvis es propagaran automàticament a tots els topònims afectats.

| ![](images/ca/menu_tesaurus_ca.png) | 
|:--:| 
| *Menú de tesaures* |

<a name="generals_tesaurus" />

## Conceptes generals

Tots els tesaures funcionen de manera molt similar. Usem el tesaure d'Autors de recursos com exemple per mostrar l'aspecte de la interfície:

| ![](images/ca/tesaure_author_ca.png) | 
|:--:| 
| *Tesaure d'Autors de recursos* |

Les seccions de la interfície són les següents:

- **Descripció del tesaure:** cada tesaure conté una descripció general de la funció del tesaure. Aquesta descripció és editable.
    - **Afegir descripció:** aquest botó ens permet afegir una descripció textual al tesaure. El botó és visible si el tesaure no té descripció; si ja en té la podem editar
    - **Editar descripció:** podem modificar la descripció ja existent del tesaure.
- **Taula:** la taula d'elements és una taula paginada, que mostra 25 elements per pàgina.
    - **Etiqueta número d'elements:** ens informa del rang d'elements que estem veient (p. ex elements de 1 a 25) i el total d'elements.
    - **Controls de paginació:** ![](images/ca/table_site_pagination_ca.png) botons que ens permeten navegar pels registres. Podem accedir directament a una pàgina clicant el número de pàgina, anar a la primera o darrera pàgina, o bé avançar/retrocedir entre pàgines.
    - **Caixa de cerca:** ![](images/search_box.png) ens permet buscar un element a la taula, per coincidència parcial de text no sensible a majúscules.
    - **Ordenació de columnes:** podem ordenar les columnes de la taula en ordre alfabètic ascendent o descendent clicant al nom de la columna.
- **Controls d'edició:** 
    - **Afegir:** ![](images/ca/add_site_ca.png) afegir nous elements al tesaure. Tots els tesaures conténen dos camps d'informació: el nom de l'element i una descripció. Quan afegim un nou element al tesaure, el nom és obligatori mentre que la descripció és opcional.
    - **Editar:** ![](images/edit_button.png) permet modificar elements existents. Cal tenir en compte que si modifiquem un element de tesaure, aquest canvi es propaga a totes les referències d'aquest element. Si canviem el tipus de topònim 'comarques' a 'comarca' qualsevol topònim que sigui d'aquest tipus s'actualitzarà.
    - **Esborrar:** ![](images/delete_button.png) permet eliminar un element del tesaure. Si esborrem un tesaure, totes les referències a aquest element deixen d'existir. Per mantenir la integritat referencial, el que es fa es un esborrat en cascada. Per tant, si intentem esborrar una entrada de tesaure ens apareixerà una caixa demanant la confirmació de l'esborrat, i informant dels elements que s'esborraran si tirem endavant el procés.

    | ![](images/confirm_delete_tesaure.png) | 
    |:--:| 
    | *Confirmació esborrat tesaure* |

## Llista de tesaures

La llista completa de tesaures amb la seva descripció és la següent:

- **Autors:** autors, personals o institucionals, dels recursos cartogràfics; la sintaxi és simple i ratifica la forma en què es presenti el nom de l’autor en el propi recurs cartogràfic.
- **Organitzacions:** institucions a les quals pertanyen les persones que editen continguts d'Ali-Bey. Els topònims queden assignats a l’organització de pertinença de qui hagi afegit l’última versió.
- **Països:** vocabulari inicialment importat per descriure topònims, però que admet modificacions amb les tres funcions d’editar.
- **Paraules clau:** vocabulari en desenvolupament per descriure recursos cartogràfics; sintaxi simple perquè es tracta de conceptes molt clars.
- **Protocols de georeferenciació:** llistat de protocols usats habitualment per descriure un mètode de georeferenciació.
- **Qualificadors de versió:** vocabulari en desenvolupament per descriure versions de topònims; sintaxi simple perquè es tracta de conceptes molt clars.
- **Tipus de contingut:** vocabulari per classificar recursos cartogràfics.
- **Tipus de suport:** vocabulari per descriure com es presenten els recursos cartogràfics.
- **Tipus de topònim:** vocabulari que assenyala el nivell administratiu territorial d’un topònim.
- **Tipus unitats:** vocabulari amb les categories d’unitats en què els recursos cartogràfics proporcionen les coordenades dels topònims.