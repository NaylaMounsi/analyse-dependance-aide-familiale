
*-*-*-*-*-*-*-*--*-*-*-*-*-*--*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*
*-*-*-*-*-*-*-*-*-*-*-*-*-*-*Analyse de la contribution familiale en santé : Analyse descriptive et économétrique *-*-*-*-*-*-*-*-*-*-*
*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*

********Chargement des données***********
cd "F:\Projet aidant familaux\STATA\lil-0181.dta"

*************************************************************************************************************************
**************************************1.Appariement des fichiers*********************************************************
*************************************************************************************************************************

use modg, clear
keep numhid gestim gaide5 gassoc gslois
sort numhid
save modgtemp, replace


use modc, clear
keep numhid ccoupl cconta cautrl caidme caipay caipfa caidki caiaff caidfa1 caidfa2 caidfa3 caidfa4 caidfa5 cevmal cevheu cmatri csoeur cfrere cfils cfille cmervi cpervi cptenf 
sort numhid
save modctemp, replace

use modindiv, clear
keep numhid sexe traged age nbpers cs011 r_inval region c_pnais
sort numhid
save modindivtemp, replace

use modcrel, clear
sort numhid crlien 

**On garde le chef du ménage (=répondant principal)**
by numhid : gen rk=_n
keep if rk==1
keep numhid crlien crvisit crdom crcohab 
sort numhid 
save modcreltemp, replace

use modr , clear 
keep numhid ralloc
sort numhid 
save modrtemp, replace

use modb , clear 
keep numhid btoi1 bhab1 bali3 b1amenb b1amcfa
sort numhid 
save modbtemp, replace 

use modcaid, clear 
keep numhid casexe calien caprofes caikoa1 caikoa2 caikoa3 caikoa4 caikoa5 caikoa6 caikoa7 caikoa8 caikoa9 caikoa10 caipaya capro 
sort numhid
save modcaidtemp, replace 

*on joint les fichiers par identifiant individuel (chef du ménage)*
use modgtemp, clear
merge 1:1 numhid using modctemp
tab _merge
keep if _merge==3
drop _merge
sort numhid
merge 1:1 numhid using modindivtemp
tab _merge
keep if _merge==3
drop _merge
sort numhid
merge 1:1 numhid using modrtemp
tab _merge
keep if _merge==3
drop _merge
sort numhid
merge 1:1 numhid using modbtemp
tab _merge
keep if _merge==3
drop _merge
sort numhid
merge 1:1 numhid using modcreltemp
tab _merge
keep if _merge==3
drop _merge

************
sort numhid
merge 1:m numhid using modcaidtemp
tab _merge 
drop _merge 
save modalltemp, replace
************

****Chargement du fichier final***
use modalltemp , clear


*********************************************************************************
****************************2. Construction des variables************************
*********************************************************************************


* Manque d'aide*
destring gaide5 , replace 
drop if gaide5==9

*csp*
destring cs011 , replace 
drop if cs011==9

*aide du conjoint* 
destring caidfa1, replace
gen aidconjoint=caidfa1==1

*aide des parents*
destring caidfa2 ,replace 
gen aidparent=caidfa2==1

*aide des fraterie*
destring caidfa3 , replace 
gen aidfrat=caidfa3==1

*aide des enfants 
destring caidfa4 , replace 
gen aidenfant=caidfa4==1

*aide des petits enfant 
destring caidfa5 , replace 
gen aidpetitenfant=caidfa5==1

*Aide professionnelle**
destring caprofes , replace 

*Reconnaissance invalidité**
destring r_inval , replace 
drop if r_inval==9

* aide reguliére tache quotidienne*
destring caidki , replace

*sexe aidant*
destring casexe, replace 
gen sexefemme=casexe==2

*evolution des pathologie*
destring b1amcfa , replace 
drop if b1amcfa==9

*aide prof ou informelle*
destring capro , replace 

*age*
destring age , replace 
* aide famillial *
destring calien , replace 
gen aidantfamiliau=.
replace aidantfamiliau=1 if calien==2 | calien==3 | calien==5 | calien==6 | calien==7 | calien==4
replace aidantfamiliau=0 if calien==8 | capro==1

*actes dispensé par les aidants*
destring caikoa1 caikoa2 caikoa3 caikoa4 caikoa5 caikoa6 caikoa7 caikoa8 caikoa9 caikoa10 , replace 
drop if caikoa1==7
drop if caikoa2==7 | caikoa2==9| caikoa2==8
drop if caikoa3==7 | caikoa3==9| caikoa3==8
drop if caikoa4==7 | caikoa4==9| caikoa4==8
drop if caikoa5==7 | caikoa5==9| caikoa5==8
drop if caikoa6==7 | caikoa6==9| caikoa6==8
drop if caikoa7==7 | caikoa7==9| caikoa7==8
drop if caikoa8==7 | caikoa8==9| caikoa8==8
drop if caikoa9==7 | caikoa9==9| caikoa9==8
drop if caikoa10==7 | caikoa10==9| caikoa10==8

*sexe*
destring sexe , replace 

*contact famille *
destring cconta , replace 

*aides informelle et pro *


gen aidinform=capro==2 
gen aidepro=capro==1

*âge décennal de l'individu*
destring traged , replace 

*supression des 0 à 20ans
drop if traged==0| traged==1 | traged==10

gen aidfinfamiliale=caidfa1==1 |caidfa2==1 | caidfa3==1 | caidfa4==1 | caidfa5==1 
tab aidfinfamiliale 
tab ralloc


****type d'actes dispensé****
destring calien , replace

 gen actesfam=.
replace actesfam=1 if caikoa1==1
replace actesfam=2 if caikoa2==1 
replace actesfam=3 if caikoa3==1 
replace actesfam=4 if caikoa4==1 
replace actesfam=5 if caikoa5==1 
replace actesfam=6 if caikoa6==1 
replace actesfam=7 if caikoa7==1 
replace actesfam=8 if caikoa8==1
replace actesfam=9 if caikoa9==1

*********************************************************************************
****************************3. Analyse descriptive*******************************
*********************************************************************************

*Composition de l'échantillion: personnes adultes en situation de dépendance *
gen depandant=caidki==1
sum depandant , detail

******************A.aide financière famillale et csp****************

***Relation aide fiancière familiale***

*graph âge et aide fincanciére*

preserve 
collapse (mean) aidfinfamiliale, by(ag)
scatter aidfinfamiliale ag, connect(line)
gr_edit .yaxis1.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .xaxis1.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .yaxis1.title.text = {}
gr_edit .yaxis1.title.text.Arrpush Taux d'aide financiére familiale
gr_edit .xaxis1.title.style.editstyle size(small) editcopy
gr_edit .yaxis1.title.style.editstyle size(small) editcopy
gr_edit .plotregion1.plot1.style.editstyle marker(symbol(none)) editcopy
gr_edit .title.text = {}
gr_edit .title.text.Arrpush Taux d'aide financiére familiale selon l'age 
gr_edit .title.style.editstyle size(medlarge) editcopy
gr_edit .xaxis1.title.DragBy -1.685101679035313 49.71049953154177

restore  

***csp et aide famille financiére ***


graph bar (mean) aidfinfamiliale , over(cs011, relabel(1 "Agriculteurs" 2 " Art,comm,chefs d'ent" 3 "Cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7"Sans profession" ))blabel(bar) title("L'aide financiére familiale selon la CSP") 
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(vertical)) editcopy 
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Taux moyen d'aide financiére familiale
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .plotregion1.barlabels[3].style.editstyle size(vsmall) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy

*Aide financiére famille et reconnaissance de l'invalidité par la SS *

*tableau*
tab aidfinfamiliale r_inval , nofreq row
 
*test de chi-deux : association aide financière de la famille et reconnaissance de l'invalidité par la SS*

tab  r_inval aidfinfamiliale, nofreq row chi2


destring ralloc , replace 
tab r_inval ralloc 

*********B.Analyse des aidants ************************************

**Etude du genre de l'aidant**

*tableau genre de l'aidant*
tab casexe

*genre et aide familiale (test de proportion)*
prtest aidinform , by (casexe)
*-Significatif : aide familiale genrée, plus representer chez les femmes 

***Graph répartion aide informel et pro********:


graph pie, over(capro) plabel(_all percent)
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Aidant professionel
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Aidant informel
gr_edit .title.text = {}
gr_edit .title.text.Arrpush Répartition des aidants professionels et informels
gr_edit .style.editstyle aspect_pos() editcopy
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy

*Répartition des aidants en fonction du lien avec la personne aidée****
 
 graph pie, over(calien) plabel(_all percent)
gr_edit .plotregion1.pielabel[9].DragBy 8.830163629010702 -.5194213899418171
gr_edit .plotregion1.pielabel[8].DragBy -8.570452934039816 1.038842779883622
gr_edit .plotregion1.pielabel[8].style.editstyle size(vsmall) editcopy
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Conjoint
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Enfant
gr_edit .legend.plotregion1.label[3].text = {}
gr_edit .legend.plotregion1.label[3].text.Arrpush Petit enfant
gr_edit .legend.plotregion1.label[4].text = {}
gr_edit .legend.plotregion1.label[4].text.Arrpush Ascandant
gr_edit .legend.plotregion1.label[5].text = {}
gr_edit .legend.plotregion1.label[5].text.Arrpush Frére ou soeur
gr_edit .legend.plotregion1.label[6].text = {}
gr_edit .legend.plotregion1.label[6].text.Arrpush Parent éloigné (neveu, niéce, cousin(e), tante, oncle  belle famille)
gr_edit .legend.plotregion1.label[7].text = {}
gr_edit .legend.plotregion1.label[7].text.Arrpush Ami, voisin
gr_edit .legend.plotregion1.label[8].text = {}
gr_edit .legend.plotregion1.label[8].text.Arrpush Pensionnaire, sous locataire
gr_edit .legend.plotregion1.label[9].text = {}
gr_edit .legend.plotregion1.label[9].text.Arrpush Domestique  ou salarié logé
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[3].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[5].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[7].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[9].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[8].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[6].DragBy 0 -23.59142350649437
gr_edit .legend.plotregion1.label[6].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[6].DragBy 0 20.22122014842378
gr_edit .legend.plotregion1.key[6].DragBy -.1685101679035324 -2.02212201484239
gr_edit .legend.plotregion1.key[6].DragBy .1685101679035266 -2.02212201484239
gr_edit .legend.plotregion1.key[8].DragBy .5055305037105973 -4.044244029684771
gr_edit .legend.plotregion1.key[4].DragBy -.8425508395176564 -3.875733861781197
gr_edit .legend.plotregion1.key[2].DragBy -.6740406716141256 -3.875733861781197
gr_edit .legend.plotregion1.label[6].DragBy 0 -2.022122014842381
gr_edit .legend.plotregion1.label[8].DragBy .8425508395176564 -5.055305037105923
gr_edit .legend.plotregion1.label[4].DragBy -.5055305037105952 -4.549774533395364
gr_edit .legend.plotregion1.label[4].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].DragBy -.8425508395176602 -4.718284701298862
gr_edit .legend.plotregion1.key[6].DragBy -.1685101679035266 -1.34808134322826
gr_edit .legend.plotregion1.key[8].DragBy .5055305037105913 -1.179571175324725
gr_edit .legend.plotregion1.key[8].DragBy -.8425508395176564 0
gr_edit .legend.plotregion1.key[4].DragBy 0 -1.34808134322826
gr_edit .legend.plotregion1.key[2].DragBy -.1685101679035305 -1.34808134322826
gr_edit .legend.plotregion1.label[6].DragBy -.3370203358070648 -.6740406716140828
gr_edit .legend.plotregion1.label[8].DragBy -.3370203358070648 -1.011061007421199
gr_edit .legend.plotregion1.label[4].DragBy -.6740406716141216 -1.011061007421191
gr_edit .legend.plotregion1.label[2].DragBy -.505530503710599 -1.011061007421191
gr_edit .title.text = {}
gr_edit .title.text.Arrpush `"Répartition des aidants informels selon le lien avec le proche aidé"'
gr_edit .style.editstyle aspect_pos() editcopy
gr_edit .title.style.editstyle size(medsmall) editcopy
gr_edit .legend.plotregion1.key[6].DragBy -.4676260160648161 -5.602036070866283
gr_edit .legend.plotregion1.key[8].DragBy -.1685101679035324 -5.897855876623579
gr_edit .legend.plotregion1.key[4].DragBy -.1685101679035305 -5.729345708720051
gr_edit .legend.plotregion1.key[2].DragBy 0 -5.560835540816519
gr_edit .legend.plotregion1.label[8].DragBy -1.179571175324721 -5.055305037105961
gr_edit .legend.plotregion1.label[6].DragBy -.8425508395176522 -5.392325372912991
gr_edit .legend.plotregion1.label[4].DragBy -.6740406716141216 -5.897855876623626
gr_edit .legend.plotregion1.label[2].DragBy 0 -5.392325372913029
gr_edit .legend.plotregion1.label[8].DragBy 0 -.67404067161413



*graphique : aide professionelle selon la csp* 

graph bar (mean) aidepro,  over(cs011, relabel(1 "Agriculteurs" 2 " Art,comm,chefs d'ent" 3 "Cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7"sans profession" ))blabel(bar) title("L'aide professionnelle selon la CSP") 
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Taux moyen d'aide professionnelle 
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .plotregion1.barlabels[3].text = {}
gr_edit .plotregion1.barlabels[3].text.Arrpush .2108
gr_edit .plotregion1.barlabels[4].text = {}
gr_edit .plotregion1.barlabels[4].text.Arrpush .1493
gr_edit .plotregion1.barlabels[5].text = {}
gr_edit .plotregion1.barlabels[5].text.Arrpush .1558
gr_edit .plotregion1.barlabels[6].text = {}
gr_edit .plotregion1.barlabels[6].text.Arrpush .1553
gr_edit .plotregion1.barlabels[7].text = {}
gr_edit .plotregion1.barlabels[7].text.Arrpush .1851
gr_edit .plotregion1.barlabels[2].text = {}
gr_edit .plotregion1.barlabels[2].text.Arrpush .2140
gr_edit .title.style.editstyle size(medlarge) editcopy


*Graphique: participation financière familiale au financement de l'aide pro *

destring caipaya , replace
 
graph pie, over(caipaya) plabel(_all percent)
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Famille
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Autre
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .plotregion1.pielabel[1].style.editstyle size(medsmall) editcopy
gr_edit .plotregion1.pielabel[1].style.editstyle color(white) editcopy
gr_edit .title.style.editstyle size(medsmall) editcopy
gr_edit .title.text = {}
gr_edit .title.text.Arrpush Répartition des aidants selon la participation de la famille à la rémuneration
gr_edit .style.editstyle aspect_pos() editcopy

*Graphique: aide informelle selon la csp*

graph bar (mean) aidantfamiliau,  over(cs011, relabel(1 "Agriculteurs" 2 " Art,comm,chefs d'ent" 3 "Cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7"sans profession" )) /*
*/blabel(bar) title("L'aide familiale selon la CSP") 
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush taux moyen d'aide informelle 
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy



*graphique: aide informelle et csp*

graph bar (mean) age  ,  over (capro)/* 
*/ over (cs011, relabel(1 "Agriculteurs" 2 " Art,comm,chefs d'ent" 3 "Cadres" 4 "Profession intermédiaire" 5 "Employés" 6 "Ouvriers" 7"sans profession" )) /*
*/ blabel(bar) bargap(10) asy  title(" Age moyen selon la CSP et la nature de l'aide apportée")
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Aide professionel
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Aide informelle
gr_edit .title.style.editstyle size(medlarge) editcopy
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Age moyen 
gr_edit .plotregion1.barlabels[8].DragBy -.1930770745500275 1.181221932976061
gr_edit .plotregion1.barlabels[12].DragBy .1930770745500275 1.033569191354052
gr_edit .plotregion1.barlabels[6].DragBy -.3861541491000011 1.328874674598064
gr_edit .plotregion1.barlabels[1].text = {}
gr_edit .plotregion1.barlabels[1].text.Arrpush 81.06
gr_edit .plotregion1.barlabels[2].text = {}
gr_edit .plotregion1.barlabels[2].text.Arrpush 77.97
gr_edit .plotregion1.barlabels[3].text = {}
gr_edit .plotregion1.barlabels[3].text.Arrpush 79.07
gr_edit .plotregion1.barlabels[4].text = {}
gr_edit .plotregion1.barlabels[4].text.Arrpush 72.43
gr_edit .plotregion1.barlabels[5].text = {}
gr_edit .plotregion1.barlabels[5].text.Arrpush 76.43
gr_edit .plotregion1.barlabels[6].text = {}
gr_edit .plotregion1.barlabels[6].text.Arrpush 70.4
gr_edit .plotregion1.barlabels[7].text = {}
gr_edit .plotregion1.barlabels[7].text.Arrpush 72.85
gr_edit .plotregion1.barlabels[8].text = {}
gr_edit .plotregion1.barlabels[8].text.Arrpush 64.81
gr_edit .plotregion1.barlabels[9].text = {}
gr_edit .plotregion1.barlabels[9].text.Arrpush 73.42
gr_edit .plotregion1.barlabels[10].text = {}
gr_edit .plotregion1.barlabels[10].text.Arrpush 64.58
gr_edit .plotregion1.barlabels[11].text = {}
gr_edit .plotregion1.barlabels[11].text.Arrpush 70.84
gr_edit .plotregion1.barlabels[12].text = {}
gr_edit .plotregion1.barlabels[12].text.Arrpush 63.70
gr_edit .plotregion1.barlabels[13].text = {}
gr_edit .plotregion1.barlabels[13].text.Arrpush 57.87
gr_edit .plotregion1.barlabels[14].text = {}
gr_edit .plotregion1.barlabels[14].text.Arrpush 43.95
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy



** graphique : Les types d'actes dispensé par la famille au proche aidé*

graph bar (mean) aidantfamiliau, over(actesfam , relabel(1"Soins personels" 2" Déplacement dans le logement" 3"Sortir du logement" 4"Défense des droits et des interets" 5"Soins de santé" 6"Démarches aministratives" 7"Courses et achats de médicaments" 8"Tâches ménagéres" 9"Assurer une compagnie")) blabel(bar) title("Aidants familliaux et actes réalisés") 
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Aidants familliaux
gr_edit .plotregion1.barlabels[1].text = {}
gr_edit .plotregion1.barlabels[1].text.Arrpush .1824
gr_edit .plotregion1.barlabels[2].text = {}
gr_edit .plotregion1.barlabels[2].text.Arrpush .1481
gr_edit .plotregion1.barlabels[4].text = {}
gr_edit .plotregion1.barlabels[4].text.Arrpush .5285
gr_edit .plotregion1.barlabels[5].text = {}
gr_edit .plotregion1.barlabels[5].text.Arrpush .4267
gr_edit .plotregion1.barlabels[6].text = {}
gr_edit .plotregion1.barlabels[6].text.Arrpush .640
gr_edit .plotregion1.barlabels[6].text = {}
gr_edit .plotregion1.barlabels[6].text.Arrpush .6405
gr_edit .plotregion1.barlabels[7].text = {}
gr_edit .plotregion1.barlabels[7].text.Arrpush .8118
gr_edit .plotregion1.barlabels[8].text = {}
gr_edit .plotregion1.barlabels[8].text.Arrpush .3458
gr_edit .plotregion1.barlabels[9].text = {}
gr_edit .plotregion1.barlabels[9].text.Arrpush .8140
gr_edit .plotregion1.barlabels[4].style.editstyle size(vsmall) editcopy
gr_edit .plotregion1.barlabels[4].style.editstyle size(small) editcopy
gr_edit .title.style.editstyle size(medlarge) editcopy


*Relation aide informelle et évolution de l'état de santé du proche aidé  (test de chi-deux)*

tab aidinform b1amcfa , nofreq row
tab aidinform b1amcfa ,nofreq row chi2


****************************************************************************************************************
**********************************Analyse économétrique*********************************************************
****************************************************************************************************************

*Préparation des variables*

destring gestim ,  replace 
drop if gestim==9
drop if csoeur==11
drop if aidantfamiliau==.

*Nombre de personne dans le ménage*
destring nbpers , replace 
drop if nbpers==14| nbper==15 | nbpers==16

* perception d'allocation liée a la maladie" 
destring ralloc , replace 
drop if ralloc==9 | ralloc==8

destring cfrere, replace 
drop if cfrere==98 | cfrere==99 

*nombre de soeurs dans la famille*

destring csoeur , replace 
drop if csoeur==98 | csoeur==99

*nombre de fils dans la famille*

destring cfils , replace 
drop if cfils==98 | cfils==99

*nombre de filles dans la famille*

destring cfille , replace 
drop if cfille==98 | cfille==99

* région* 
destring region , replace 
drop if region==94 

*être un couple*
destring cmatri , replace 


*reconnaissance d'un taux d'invalidité par un organisme de protection sociale *

destring r_inval , replace 
drop if r_inval==9 

*contact famille**

destring r_inval , replace 
drop if r_inval==8 | r_inval==9

destring sexefemme cs011 r_inval traged aidfinfamiliale nbpers gestim ralloc cmatri region cfils csoeur cfrere cfille , replace 

*****Construction du modèle****

logit aidantfamiliau sexe ib(7).traged ib(3).cs011 nbpers r_inval i.cmatri i.gestim i.region cfils csoeur cfrere cfille i.aidfinfamiliale ralloc i.actesfam  , or

