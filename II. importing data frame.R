# 1. IMPORTING DATASET

getwd()

library(readr)

data_cv <- read_csv("C:/Users/aqila/Desktop/UTP/DATA SCIENCE/my_covid.csv")

head(data_cv, 5)

summary(data_cv)


# 2. EXPORTING DATASET

newdf<- data_cv[-seq(10, 13),]
View(newdf)
write.csv (newdf, "C:/Users/aqila/Desktop/UTP/DATA SCIENCE/my_covid.csv")



# 3. EFFECT OF MISSING VALUES

#creating a vector of integers having NAs.
a<-c(1:5, rep(NA,3),6:10)
a

#performing sum on the vector
sum(a)

#selecting only integer values
b<-a[!is.na(a)]
b

#performing sum on the new vector
sum(b)


# 4. HADLING MISSING VALUES 

#creating a vector of integers having NAs.
a<-c(seq(1,10,3), rep(NA,4), seq(10,2,-2))
a

#assigning 0 to NAs
a[is.na(a)]<-0
a

#assign with mean
m <- mean(a, na.rm =TRUE)
a[is.na(a)]<-m
a

#import external dataset having NAs
df <- read.csv("C:/Users/aqila/Desktop/UTP/DATA SCIENCE/NAexample.csv")
is.na(df) #whole dataframe
is.na(df["VarA"]) #column
mean(df$VarA) 
mean(na.omit(df$VarA))



# 5. DATA CLEANING - REMOVING BAD VALUES 
library(readr)
df_raw <- read.csv("C:/Users/aqila/Desktop/UTP/DATA SCIENCE/file1.csv")
df_cleaned <- df_raw
df_logrm <- data.frame(TagsValue=character(), Definition=character(),
                       Value=character())
rows_to_remove <- c()
for (i in 1:nrow(df_raw))
{
  if (df_raw[i, 2] == "Bad value" && df_raw[i, 3] == "Garbage")
  {
    rows_to_remove <- c(rows_to_remove, i)
    # Log the removed bad values
    df_logrm <- rbind(df_logrm, c(df_raw[i, 1], df_raw[i, 2],df_raw[i, 3]))
    # Save the index for the rows to be removed
  }
}
df_cleaned <- df_cleaned[-rows_to_remove, ]
View(df_cleaned)
View (df_logrm)

write.csv (df_logrm , file= "df_logrm9.csv")
write.csv (df_cleaned , file= "df_cleaned9.csv")
