##############################
# Exemples de programmes R
# Chapitre 4
# Deuxième partie:
# Représentations multivariées
##############################

# 4.1 Principales fonctions graphiques 
#     (graphes multivariés ici)

classe<-read.csv("QuestionnaireNEW.csv", na.strings="",stringsAsFactors=F)
colnames(classe)<-c("Date","Sexe","Taille","Taille_mere","Taille_pere",
                    "Yeux","Cheveux","Ecriture","Pouce","Parents","Distance","Transp_Aut","Transp_Hiv")

###################################
# DIAGRAMMES EN BÂTONS EMPILÈS    #
# fonction barplot
###################################

# On donne comme argument un tableau de fréquences croisées.
freq1 <- with(classe, table(Yeux, Cheveux))
freq1

barplot(freq1)
# personnalisation de la figure
barplot(freq1, xlab = "Couleurs des cheveux",
        ylab = "Couleur des yeux", col = c("gray","blue","brown"),
        main = "Distribution de la couleur des cheveux \n en distinguant la couleur des yeux",
        cex.main = 0.8)
legend("topright",c("Autre","Bleus","Bruns"),
       title = "Couleur des yeux", fill = c("gray","blue","brown"), cex = 0.5)


#############################################################
# Diagramme basé sur les fréquences relatives conditionnelles
# (On préfére les mosaïques...)

freq2 <- prop.table(freq1, margin = 2)
freq2
barplot(freq2)
# personnalisation de la figure

barplot(freq2, xlab = "Couleurs des cheveux",
        ylab = "Frequence relative conditionnellle", col = c("gray","blue","brown"),
        main = "Distribution conditionnelle \n de la coleur des yeux \n en fixant la couleur des cheveux",
        cex.main = 0.5)
legend("topleft",c("Autre","Bleus","Bruns"),
       title = "Couleur des yeux", fill = c("gray","blue","brown"), cex = 0.4)




# pour placer la légende à l'extérieur de la région graphique
# xpd permet l'ajout à l'extérieur
# oma agrandit les marges



###################################
# DIAGRAMMES EN BÂTONS GROUPÈS    #
###################################

# fonction barplot, argument beside = TRUE
barplot(freq1, beside = TRUE, col = c("green","yellow","blue"))


############## Exercice 1 ########################

# Faites le diagramme en bâtons empilés mettant en évidence 
# la distribution marginale de la couleur des yeux, 
# en distinguant pour la couleur des cheveux.
# Ajustez les couleurs et les paramètres

freq <- with(classe, table(Cheveux,Yeux))
barplot(freq, beside = TRUE, col = c("green","yellow","blue"))

### SOLUTION 

################################
# DIAGRAMME EN MOSAÏQUE         #
# fonction mosaicplot           #
#################################

freq3<-with(classe,table(Distance,Transp_Hiv))
freq3

# Il faut réordonner les modalités de Distance
table(classe$Distance)
niveaux <- levels(factor(classe$Distance))
classe$Distance2 <- factor(classe$Distance,
                           levels = niveaux[c(5,2,3,1,4)],
                           labels = c("<2","2-5","5-10","10-15",">15")) 

table(classe$Distance2)

# On peut réordonner les modalités de Transp_Hiv
table(classe$Transp_Hiv)
niveaux2 <- levels(factor(classe$Transp_Hiv))
classe$Transp_Hiv2 <- factor(classe$Transp_Hiv,
                             levels = niveaux2[c(3,1,2)])
table(classe$Transp_Hiv2)

# Tableau de fréquences croisées
freq3b <- table(classe$Distance2,classe$Transp_Hiv2)
freq3b

 # Graphique de base
mosaicplot(freq3b)

# Paramètres personnalisés: 
#     off = 0 pour éliminer l'espace entre les rectangles,
#     col = vecteur de couleurs,
#     las = 1 pour étiquettes horizontales
mosaicplot(freq3b, color = 2:4, off = 0,xlab = "Distance en KM",
           main = "Transport selon \n la distance de l'université",
           las = 1)

# Conditionner sur l'autre variable (à l'horizontale) : sort


############## Exercice 2 #############################


# Créez un diagramme en mosaïque pour voir le lien entre 
# la distance à l'université et le fait d'habiter chez ses parents.

####  SOLUTION
freq3.1 <- table(classe$Distance2, classe$Parents)
freq3.1


# Graphique de base
mosaicplot(freq3.1)

# Paramètres personnalisés
mosaicplot(freq3.1, color = 2:4, off = 0,xlab = "Distance en KM",
           main = "Transport selon \n la distance de l'université",
           las = 1)


#################################
# HISTOGRAMMES JUXTAPOSéS       #
# fonction hist                 #
#################################


# par(mfrow=  ):Pour mettre plus d'un graphique dans la même fenêtre graphique
par(mfrow = c(1,2))
with(classe, hist(as.numeric(Taille)[Sexe == "F"], col = "red"))
with(classe, hist(as.numeric(Taille)[Sexe == "M"], col = "blue"))


# Reformater la fenêtre graphique pour un seul graphe



# En prenant les mêmes échelles pour les axes et les mêmes intervalles




#################################
# DIAGRAMME EN BOÎTE JUXTAPOSÈS #
# fonction boxplot              #
#################################

# Deux façons de procéder:

# 1) Nommer les vecteurs un à la suite de l'autre

classe$Taille_mere <- as.numeric(classe$Taille_mere)
classe$Taille_pere <- as.numeric(classe$Taille_pere)

with(classe, boxplot(as.numeric(Taille_mere)[Sexe == "F"],
             as.numeric(Taille_pere)[Sexe == "F"],
             as.numeric(Taille_mere)[Sexe == "M"],
             as.numeric(Taille_pere)[Sexe == "M"]))


# Pour nommer les boxplots et ajouter de la couleur

with(classe, boxplot(as.numeric(Taille_mere)[Sexe == "F"],
                     as.numeric(Taille_pere)[Sexe == "F"],
                     as.numeric(Taille_mere)[Sexe == "M"],
                     as.numeric(Taille_pere)[Sexe == "M"],
                     ylab = "Taille en pouces",
                     names = c("Mère(filles","Pères(filles","Mères(garçons","Pères(garçon"),
                     cex.lab = 0.6, cex.axis = 0.5,
                     col = c(2,2,4,4)))


# 2) À partir d'un tableau de données dans lequel on a 
# une colonne pour la variable continue et une colonne qui distingue les groupes,
# inscrire une "formule" en argument:
# var_continue ~ var_groupe

with(classe, boxplot(as.numeric(Taille) ~ Sexe, data = classe, 
                     horizontal = T,
                     col = c("salmon","lightgreen"),
                     main = "Taille des étudiants",
                     ylab = "Sexe", xlab = "Taille"))

############## Exercice 3 #################


# a) Lisez le fichier naissances.txt. 
nais <- read.table("naissances.txt",header = TRUE)
head(nais)

# b) Tracer les diagrammes en boîtes juxtaposés des colonnes 2 et 3.
#    Identifiez les deux graphiques correctement.

boxplot(nais[,2], nais[,3],names = c("Québec","Ontario"),
        ylab = "# de naissance")

####  SOLUTION


#################################
# DIAGRAMMES DE DISPERSION    	#
# fonction plot
#################################


# On peut soit fournir deux variables, soit fournir une matrice nx2.
plot(x=classe$Taille_pere, y=classe$Taille_mere,
     xlab = "Taille du père (en pouces)",
     ylab = "Taille de la mère (en pouces)",
     pch = 19, col="red")
abline(a=0,b=1)
abline(h=median(classe$Taille_mere,na.rm = T), lty=4, col="blue")

# option pch: Pour changer les symboles pour représenter les points



#################################
# DIAGRAMMES DE DISPERSION      #
# une troisième variable
#################################

# Deux façons de procéder:
 
# 1) Ajouter les points en deux temps: 
# Attention aux limites du graphique
# si vous voulez voir tous les points!!!

with(classe, plot(Taille_mere[Sexe=="F"], Taille[Sexe == "F"],
                  ylab = "Taille de l'enfant", xlab="Taille de la mère",
                  pch=19, col="red"))

with(classe, plot(Taille_mere[Sexe=="M"], Taille[Sexe == "M"],
                  ylab = "Taille de l'enfant", xlab="Taille du mère",
                  pch=19, col="blue"))

# 2) Créer une matrice des vecteurs x et une autre des vecteurs y:
# Attention, il faut que le nombre d'observations soit le même dans 
# les deux groupes... (bizarre dans le graphique ci-dessous: 
# tous les enfants sont présents 2 fois)
with(classe, matplot(x=cbind(Taille_mere, Taille_pere),
                     y=Taille,
                     xlab = "Taille des parents",ylab = "Taille de l'enfant",
                     main = "Taille de l'enfant en fonction de la taille des parents",
                     pch = 19, col = c("green","blue")))

# pour ajouter la légende
legend("topright", legend = c("Mère","Père"),pch = 19, col = c("green","blue"))


######################################
# Matrice de diagrammes de dispersion
######################################
classe$Taille <- as.numeric(classe$Taille)
classe$Taille_mere <- as.numeric(classe$Taille_mere)
classe$Taille_pere <- as.numeric(classe$Taille_pere)
pairs(classe[,3:5],
      main="Lien entre les tailles des membres de la famille",
      labels = c("Taille enfant","Taille mère","Taille père"))


# Pour ajouter les histogrammes dans la diagonale, 
# voir les exemples du ficher d'aide de la fonction pairs
# argument diag.panel


############## Exercice 4 #######################

# a) Toujours à partir du jeu de données naissances.txt,
#    tracer le nuage de points du nombre de naissances en Ontario 
#    en fonction du nombre de naissances au Québec.

with(nais, matplot(x=Quebec,
                     y=Ontario,
                     xlab = "Années",ylab = "Québec",
                     main = "Nombre de naissance en Ontario en fonction du Quebec",
                     pch = 19, col = "blue"))

legend("topright", legend = c("Mère","Père"),pch = 19, col = c("green","blue"))



# b) Est-ce le meilleur type de graphique pour cette situation?


##  SOLUTION

#################################
# DIAGRAMMES TEMPORELS    		#
# fonction plot
#################################

# option type = "l": uniquement des lignes 
# options type = "b" ou "o": des lignes et des points.

plot(nais[,1:2], type="o",
     main = "Evolution du nombre de naissance au Québec",
     cex.main=0.7,
     ylab="# de naissances",xlab="Année")

# Pour ajouter des droites ou une grille en arrière-plan
# h pour lignes horizontales
# v pour lignes verticales
abline(h=seq(from=50000, to=100000, by=1000), col = 2)
abline(v=seq(from=1970, to=2015, by=1), col = 4)


# a = ordonnee a l'origine
# b = pente

abline(a=mean(nais[,2]),b=0,col="green")


#################################
# DIAGRAMMES TEMPORELS GROUPéS 	#
# fonctions plot, lines, text
#################################


plot(nais[,1:2], type="o",
     main = "Evolution du nombre de naissance au Québec",
     cex.main=0.7,
     ylab="# de naissances",xlab="Année", col = "black",cex.axis=0.4,
     ylim = c(70000,150000))

# ajouter d'autres points en superposant un 2e graphique 
# ou avec la fonction lines
par(new= T)
plot(nais[,c(1,3)], type="o",
     main = "",
     ylab="",xlab="", col = "red", cex.axis=0.4,
     ylim = c(70000,150000))



# Pour identifer les coordonnées de deux points sur le graphique
matplot(nais[,1],nais[,2:3],type = "l",
        lty=1:2,col=c("black","red"),lwd = 3,
        main="Evolution du nombre de naissances",
        ylab = "# de naissances",xlab = "Année")
text(c(2001,2001),c(90000,140000),c("Québec","Ontario"))

