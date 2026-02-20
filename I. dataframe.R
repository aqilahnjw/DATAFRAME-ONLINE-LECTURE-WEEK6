# 1. DATAFRAME &  ACCESSING DATA

names = c("Carol", "Mike", "John")
gender = c("Female", "Male", "Male")
height = c(160, 175, 173)
weight = c(49, 89, 77)
age = c(35,36,41)
df = data.frame(names, gender, height, weight, age)
View(df)

# accessing rows and columns
df[1,3]
df[1:2,1:3]
df[c(1,3)]
df$gender #vector
df["gender"] #matrix


# access data with conditions
df[df$names == "Mike",]
df[df$names == "Fufu",]
df[df$age>=35]




# 2. ADDING NEW DATA
print("Before Adding:\n")
print(df)
newDf = rbind(df, data.frame(names = c("Suuria","Malik"),
                             gender = c("Female","Male"),
                             height = c(156,169),
                             weight = c(56,81),
                             age = c(23, 28)))
print("After Added rows:\n")
print(newDf)




# 3. MERGING DATAFRAMES
gender = c("Female", "Male", "Male","Female","Male")
height = c(160, 175, 173,156,169)
weight = c(49, 89, 77,56,81)
age = c(35, 36, 41,23, 28)
names =c("Carrol","Mike","John","Suuria","Malik")
df1 = data.frame(names,gender,height,weight,age)

states = c("Selangor","Perak","Melaka")
names = c("Carrol","John","Malik")
df2 = data.frame(names, states)

dfMerge= merge(df1, df2, by = "names", all= TRUE)
View(dfMerge)
print(dfMerge)

# remove rows
newDf2 = newDf[-2,]
print(newDf2)

# modidy dataframe
newDf3 = newDf
print(newDf3)

newDf3[1,"age"] <- 30
newDf3[4, "height"] <- 152
print(newDf3)

# create new df to remove column 4
newDf4 = newDf[,-4]
print(newDf4)




