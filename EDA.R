library(tidyverse)
library(fabletools)
library(feasts)
library(tsibble)
library(fable)

### Read data####
#I transferred the data so it looks more clear than original one, and also easy to extract data.

births_and_fertility<-read.csv("BirthsAndFertilityRatesAnnual.csv")

#Extract years and TLB
births<-births_and_fertility %>% 
  select(DataSeries,Total.Live.Births) %>% 
  filter(DataSeries<=2012) %>% 
  rename(Year=DataSeries,
         TLB=Total.Live.Births) %>% 
  as_tsibble(index = Year)

#Extract years and TFR
fertility<-births_and_fertility %>% 
  select(DataSeries,Total.Fertility.Rate) %>% 
  filter(DataSeries<=2012) %>% 
  rename(Year=DataSeries,
         TFR=Total.Fertility.Rate) %>% 
  as_tsibble(index = Year)

#Plot the original data
births %>% autoplot()
fertility %>% autoplot()

#Plot the ACF 
births %>% ACF() %>% autoplot()
fertility %>% ACF() %>% autoplot()

#Plot the PACF
births %>% PACF() %>% autoplot()
fertility %>% PACF() %>% autoplot()

#Plot the STL
births %>% model(births_model=STL(TLB)) %>% components() %>% autoplot()
fertility %>% model(fertility_model=STL(TFR)) %>% components() %>% autoplot()


###Linear Regression####
# 
# births_model_cs<-births %>% model(lm1=TSLM(TLB~trend() + I(trend()^2) + I(trend()^3)+
#                                             I(trend()^4)+I(trend()^5)+I(trend()^6)+
#                                             I(trend()^7)+I(trend()^8)+I(trend()^9)))
# tidy(births_model_cs)
# glance(births_model_cs)
# 
# augment(births_model_cs) %>% autoplot(.fitted,color="red")+
#   geom_point(aes(x=Year,y=TLB),color="blue")
# aug_birth<-augment(births_model_cs)
# autoplot(aug_birth,.resid)
# 
# 
# 
# fertility_model_cs<-births %>% model(lm2=TSLM(TLB~trend() + I(trend()^2) + I(trend()^3)+
#                                             I(trend()^4)+I(trend()^5)+I(trend()^6)+
#                                             I(trend()^7)+I(trend()^8)+I(trend()^9)))
# tidy(fertility_model_cs)
# glance(fertility_model_cs)
# 
# augment(fertility_model_cs) %>% autoplot(.fitted,color="red")+
#   geom_point(aes(x=Year,y=TLB),color="blue")
# aug_birth<-augment(fertility_model_cs)
# autoplot(aug_birth,.resid)



###Difference####

births_diff<-births %>% mutate(D_TLB=difference(TLB,lag=1))
births_diff %>% autoplot(D_TLB)

fertility_diff<-fertility %>% mutate(D_TFR=difference(TFR,lag=1))
fertility_diff %>% autoplot(D_TFR)

###Modelling####

births_ar<-births %>% 
  model(bir=ARIMA(TLB~pdq(1,1,0)))

fertility_ar<-fertility %>% 
  model(fer=ARIMA(TFR~pdq(1,1,0)))

augment(births_ar) %>% autoplot(.fitted,color="pink",linewidth=2)+
  geom_point(aes(x=Year,y=TLB),color="red")

augment(fertility_ar) %>% autoplot(.fitted,color="lightblue",linewidth=2)+
  geom_point(aes(X=Year,y=TFR),color="blue")

#Plot of residual of each time series

augment(births_ar) %>% autoplot(.resid)
augment(births_ar) %>% ACF(.resid) %>% autoplot()

augment(fertility_ar) %>% autoplot(.resid)
augment(fertility_ar) %>% ACF(.resid) %>% autoplot()

###Forecast####
# 
# births_fc<-births_ar %>% forecast(h=12)
# births %>% autoplot(TLB)+autolayer(births_fc)
