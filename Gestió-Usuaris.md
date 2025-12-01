1. <a href="#propi_usuari">Gestió del propi usuari</a>
1. <a href="#altres_usuaris">Gestió altres usuaris (administració)</a>

Un cop ens hem identificat a Ali-Bey amb el nostre usuari i password, tindrem accés a diferents nivells de gestió en funció del nostre usuari. Els usuaris d'Ali-Bey cauen dins de dos grans categories en funció de si tenen el permís d'Administració o no.

-**Usuaris administradors:** tenen el permís d'administrador, de manera que poden concedir qualsevol permís de l'aplicació a qualsevol altre usuari, ells mateixos inclosos. També poden crear, editar i desactivar usuaris.
-**Usuaris no administradors:** no ténen el permís d'administrador. No poden concedir permisos ni canviar permisos d'altres usuaris o propis.

<a name="propi_usuari" />

## Gestió del propi usuari

Si un usuari no és administrador, únicament té accés a dues tasques relacionades amb la gestió d'usuaris:

- **Canviar dades del seu perfil:** se li permet modificar a l'usuari el seu nom, cognom, correu-e, etc.
- **Canviar la clau de pas:** se li permet modificar a l'usuari la seva clau de pas

S'accedeix al menú de gestió a través de l'item de menú "Benvingut, [nom usuari]":

| ![](images/ca/user_management_noadmin_ca.png) | 
|:--:| 
| *Gestió usuaris no administrador* |

### Canviar dades del perfil

Un usuari pot canviar qualsevol dels següents camps d'informació:

- Nom
- Cognom
- Correu electrònic
- Nom d'usuari

El camp d'organització a la qual pertany un usuari es mostra, però no es permet canviar-lo.

| ![](images/ca/user_form_ca.png) | 
|:--:| 
| *Canvi de password* |


### Canviar password

El formulari de canvi de password permet modificar el password actual. És un formulari simple en el qual cal entrar 2 vegades el nou password per evitar la possibilitat que s'escrigui malament el password de manera accidental i l'usuari perdi accés a l'aplicació.

| ![](images/ca/change_password_ca.png) | 
|:--:| 
| *Canvi de password* |

## Gestió altres usuaris (administració)

Els usuaris administradors tenen accés a tot el que pot fer un usuari no administrador, però a més ténen accés a la interfície de gestió d'usuaris. Des d'aquesta poden fer el següent:

- Donar d'alta usuaris nous.
- Modificar les dades d'usuaris.
- Esborrar usuaris.
- Desactivar o activar usuaris.
- Canviar passwords d'altres usuaris.
- Assignar o revocar permisos.

Accedim a aquestes funcionalitats a través de l'item de menú "Gestió usuaris" que està disponible al menú de login de l'aplicatiu. La interfície central de gestió d'usuaris és una taula paginada amb 25 registres per pàgina.

| ![](images/ca/admin_table_ca.png) | 
|:--:| 
| *Taula administració usuaris* |

Aquesta taula funciona com qualsevol altra taula d'Ali-Bey: cada registre de la taula representa un usuari de l'aplicació i podem navegar pels registres, ordenar per columnes i cercar usuaris. Els diferents botons de la taula ens permeten realitzar diferents accions:

- ![](images/ca/add_site_ca.png) Afegir nou usuari.
- ![](images/delete_button.png) Esborrar usuari: aquest és un esborrat autèntic. Si usem aquesta acció, s'elimina l'usuari i es fa un esborrat en cascada de tots els topònims i recursos que l'usuari ha entrat a Ali-Bey. Tal com s'informa a la pantalla de gestió, és una opció que hauria d'usar-se amb molta precaució i en general si volem que un usuari deixi de tenir accés a l'aplicació és millor desactivar-lo.
- ![](images/edit_button.png) Editar usuari: ens permet modificar les dades de l'usuari i els seus permisos (veure permisos, més endavant).
- ![](images/change_password_button.png) Modificar password: ens permet modificar el password d'un altre usuari.
- ![](images/lock_user_button.png) Desactivar/Activar usuari: ens permet desactivar o tornar a activar un usuari.

### Afegir nou usuari

La interfície d'afegir nou usuari té 2 parts, Dades de l'usuari i permisos. La majoria de dades d'usuari són molt simples i no requereixen comentari addicional.

- Dades usuari:
    - Nom
    - Cognom
    - Correu electrònic
    - Nom d'usuari: es recomana posar el nom d'usuari en minúscules, sense accents ni caràcters especials. Per conveniència es recomana que sigui relativament curt.
    - Organització: la organització a la que pertany l'usuari. La llista d'organitzacions disponible es troba al tesaure d'organitzacions. Quan un usuari pertany a una organització, tots els topònims entrats per aquest usuari "pertanyen" a la organització (de manera que es poden filtrar des del filtre de topònims per aquest criteri).
    - Clau de pas: cal repetir la clau per evitar errors.

A la secció de permisos es defineix què podrà i que no podrà fer dins l'aplicatiu l'usuari.

- Permisos:
    - **Administració:** Aquest permís permet que l'usuari pugui modificar (afegir, editar, esborrar) altres usuaris, incloent permisos. **Es recomana concedir aquest permís amb precaució.**
    - **Edició de filtres:** Un usuari amb aquest permís pot carregar i modificar filtres complexos de topònims i recursos.
    - **Edició de tesaures:** Permet editar (afegir, editar i eliminar) tesaures, incloent les descripcions d'aquests.
    - **Edició de recurs cartogràfic:** Permet editar recursos (afegir, editar i eliminar).
    - **Edició de topònims:** Permet editar topònims. Quan s'activa aquest permís, cal seleccionar a partir de quin nivell jeràrquic de topònim l'usuari pot editar. Si es selecciona "Tots els topònims", l'usuari podrà modificar topònims a qualsevol nivell de l'arbre de topònims. Si es tria qualsevol topònim per sota d'aquest, l'usuari podrà editar, però només topònims per sota d'aquest.

>[!NOTE]
> Aquesta edició jeràrquica de topònims permet crear usuaris "responsables" de diferents regions de l'arbre de topònims. Si per exemple tenim un usuari que pot editar "Andorra - Andorra (estat) (terrestre)" això vol dir que si aquest usuari afegeix un topònim nou, a la hora de triar el node superior a la fitxa de topònim podrà triar com a màxim Andorra. Similarment, podrà editar qualsevol topònim per sota d'Andorra, però no podrà modificar res per sobre d'aquest. Per exemple, no podrà afegir ni modificar topònims a "Alemanya".

### Esborrar usuari

Aquesta opció d'esborrat implica esborrar un usuari, i a més totes les referències a aquest usuari a la base de dades. L'usuari desapareix completament, així com tots els topònims i recursos dels que sigui autor. Per aquest motiu, es recomana fer servir aquesta opció amb MOLTA precaució. Un cas possible d'ús relativament segur podria ser que s'ha afegit un usuari per error i aquest usuari encara no ha entrat dades a l'aplicació. 

Si usem aquesta opció, Ali-Bey mostra un diàleg de confirmació amb la llista de tots els esborrats en cascada que es produiran si eliminem l'usuari:

| ![](images/ca/delete_user_ca.png) | 
|:--:| 
| *Esborrat en cascada d'usuari* |

>[!NOTE]
> Com més actiu hagi estat un usuari, més dràstics seran els efectes d'un esborrat en cascada. 

### Editar usuari

Podem canviar qualsevol secció de la fitxa d'usuaris, incloent permisos. L'únic camp que no es permet canviar és el camp d'Organització.

### Modificar password

Aquesta secció permet modificar el password d'un altre usuari. Un cas d'ús útil és si l'usuari oblida el seu password; en aquest cas sempre es pot contactar un administrador per què el canvii.

### Activar/Desactivar usuaris

La desactivació d'usuaris és un esborrat "tou". L'efecte immediat que té el bloqueig és que l'usuari no pot entrar a l'aplicació amb les credencials bloquejades. Aquest sistema es considera un esborrat "tou" per què a tots els efectes l'usuari deixa de funcionar, però totes les referències a l'usuari dins la base de dades es manténen, de manera que no hi ha esborrats en cascada i totes les dades entrades per l'usuari es conserven.

El segon avantatge que té aquest procediment és que és completament reversible; un usuari desactivat es pot tornar a activar si convé.

>[!NOTE]
> Un usuari desactivat es mostra a la taula en gris, i amb la lletra en cursiva.

| ![](images/locked_user.png) | 
|:--:| 
| *Exemple d'usuari desactivat* |

