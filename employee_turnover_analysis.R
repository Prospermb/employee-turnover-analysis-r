# Import dataset and packages
finalprojectdata2<-read.csv(file="finalAssignmentData.csv",header = TRUE,sep = ",")

# Sub-task 1 reliability and validity test
alpha(finalprojectdata2[5:12],na.rm = TRUE,check.keys = TRUE)
print(finalprojectanalysis<-principal(finalprojectdata2[,5:12],nfactors=2,rotate="varimax",scores=TRUE))

# Updated engagement data excluding invalid items and mean engagement for each employee
updatedprojectdata2<-(finalprojectdata2[,c(1:6,8:11)])
# Retest reliability 
alpha(updatedprojectdata2[5:10],na.rm = TRUE,check.keys = TRUE)
print(updatedprojectanalysis<-principal(updatedprojectdata2[,5:10],nfactors=1,rotate="varimax",scores=TRUE))

# Add a column to show average overall engagement score for each employee
updatedprojectdata2$averageeng<-rowMeans(updatedprojectdata2[,5:10],na.rm = TRUE)                                 

# Load factors and Levels to add proper coding to variables
updatedprojectdata2$Turnover<-as.factor(updatedprojectdata2$Turnover)
updatedprojectdata2$Flexwork<-as.factor(updatedprojectdata2$Flexwork)
updatedprojectdata2$EAP<-as.factor(updatedprojectdata2$EAP)
updatedprojectdata2$Teambuilding<-as.factor(updatedprojectdata2$Teambuilding)
levels(updatedprojectdata2$Turnover)<-list("Yes"=1,"No"=2)
levels(updatedprojectdata2$Flexwork)<-list("No"=1,"Yes"=2)
levels(updatedprojectdata2$EAP)<-list("No"=1,"Yes"=2)
levels(updatedprojectdata2$Teambuilding)<-list("No"=1,"Yes"=2)

updatedprojectdata2$Turnover <- relevel(updatedprojectdata2$Turnover, ref = "No")
str(updatedprojectdata2)

# Sub-task 2 Logistic Regression to calculate relationship between engagement and turnover. Predicting likelihood of turnover
lRegression1<-glm(Turnover~averageeng,data=updatedprojectdata2,family=binomial())
summary(lRegression1)
lRegression1$coefficients
exp(lRegression1$coefficients)

# 95% confidence interval for the odds ratio
exp(confint.default(lRegression1))

# Predicted vs actual turnover at a 50% cutoff
table(predicted = fitted(lRegression1) > 0.5, actual = updatedprojectdata2$Turnover)

# Predicted chance of leaving at engagement scores of 3, 5 and 7
predict(lRegression1, data.frame(averageeng = c(3, 5, 7)), type = "response")

# Sub-task 3
# Engagement ~ Flexwork
yesflexwork<-updatedprojectdata2$averageeng[updatedprojectdata2$Flexwork=="Yes"]
NROW(yesflexwork)/NROW(updatedprojectdata2)
noflexwork<-updatedprojectdata2$averageeng[updatedprojectdata2$Flexwork=="No"]
t.test(x=yesflexwork,y=noflexwork,var.equal=TRUE)
flexdValue<-smd(Group.1=yesflexwork,Group.2=noflexwork,Unbiased=FALSE)
ci.smd(smd=flexdValue,n.1=length(yesflexwork),n.2=length(noflexwork))

# Engagement ~ EAP
yeseap<-updatedprojectdata2$averageeng[updatedprojectdata2$EAP=="Yes"]
noeap<-updatedprojectdata2$averageeng[updatedprojectdata2$EAP=="No"]
NROW(yeseap)/NROW(updatedprojectdata2)
t.test(x=yeseap,y=noeap,var.equal=TRUE)
eapdValue<-smd(Group.1=yeseap,Group.2=noeap,Unbiased=FALSE)
ci.smd(smd=eapdValue,n.1=length(yeseap),n.2=length(noeap))

# Engagement ~ Teambuilding 
yesteambuild<-updatedprojectdata2$averageeng[updatedprojectdata2$Teambuilding=="Yes"]
noteambuild<-updatedprojectdata2$averageeng[updatedprojectdata2$Teambuilding=="No"]
NROW(yesteambuild)/NROW(updatedprojectdata2)
t.test(x=yesteambuild,y=noteambuild,var.equal=TRUE)
teamdValue<-smd(Group.1=yesteambuild,Group.2=noteambuild,Unbiased=FALSE)
ci.smd(smd=teamdValue,n.1=length(yesteambuild),n.2=length(noteambuild))


