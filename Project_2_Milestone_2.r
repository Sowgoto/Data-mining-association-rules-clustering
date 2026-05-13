# Task 1(b): preprocessing
# load libraries
library(tidyverse)
library(cluster)
library(factoextra)

# Load dataset
data <- read.csv("Obesity.csv")

# inspect data
str(data)
summary(data)

# convert categorical variables to numeric

# convert calc to ordinal numeric
data$CALC <- factor(data$CALC,
                    levels = c("no", "Sometimes", "Frequently", "Always"),
                    ordered = TRUE)
data$CALC <- as.numeric(data$CALC)

# convert nObeyesdad to ordinal numeric 
data$NObeyesdad <- factor(data$NObeyesdad,
                          levels = c("Insufficient_Weight",
                                     "Normal_Weight",
                                     "Overweight",
                                     "Obese"),
                          ordered = TRUE)
data$NObeyesdad <- as.numeric(data$NObeyesdad)

# convert remaining categorical variables to numeric

# gender
if ("Gender" %in% colnames(data)) {
  data$Gender <- as.numeric(as.factor(data$Gender))
}

# family history
if ("family_history_with_overweight" %in% colnames(data)) {
  data$family_history_with_overweight <- as.numeric(as.factor(data$family_history_with_overweight))
}

# favc
if ("FAVC" %in% colnames(data)) {
  data$FAVC <- as.numeric(as.factor(data$FAVC))
}

# caec
if ("CAEC" %in% colnames(data)) {
  data$CAEC <- as.numeric(as.factor(data$CAEC))
}

# smoke
if ("SMOKE" %in% colnames(data)) {
  data$SMOKE <- as.numeric(as.factor(data$SMOKE))
}

# scc
if ("SCC" %in% colnames(data)) {
  data$SCC <- as.numeric(as.factor(data$SCC))
}

# mtrans
if ("MTRANS" %in% colnames(data)) {
  data$MTRANS <- as.numeric(as.factor(data$MTRANS))
}


# check missing values
sum(is.na(data))


# scale features for clustering
data_scaled <- scale(data)
data_scaled <- as.data.frame(data_scaled)
print(head(data_scaled))


# Task 2(a): kmeans with k = 2

# apply kmeans
set.seed(123)
k2_model <- kmeans(data_scaled, centers = 2, nstart = 25)

# cluster summary
k2_model

# silhouette analysis
sil_k2 <- silhouette(k2_model$cluster, dist(data_scaled))

# average silhouette width
mean(sil_k2[, 3])

# plot silhouette
fviz_silhouette(sil_k2)


# Task 2(b): optimal k selection

# compute silhouette for multiple k
sil_widths <- c()
k_max <- 10

for (k in 2:k_max) {
  km_model <- kmeans(data_scaled, centers = k, nstart = 25, iter.max = 50)
  sil <- silhouette(km_model$cluster, dist(data_scaled))
  sil_widths[k] <- mean(sil[, 3])
}

# create dataframe
sil_df <- data.frame(
  k = 2:k_max,
  silhouette = sil_widths[2:k_max]
)

# plot silhouette vs k
ggplot(sil_df, aes(x = k, y = silhouette)) +
  geom_line() +
  geom_point() +
  ggtitle("silhouette method for optimal k") +
  xlab("number of clusters (k)") +
  ylab("average silhouette width")

# determine optimal k
optimal_k <- which.max(sil_widths)
optimal_k


# Task 3(a): clustering visualization

# final kmeans model
set.seed(123)
final_model <- kmeans(data_scaled, centers = optimal_k, nstart = 25)

# visualize clusters
fviz_cluster(final_model, data = data_scaled)

# feature contribution plot
centers <- as.data.frame(final_model$centers)
centers$cluster <- as.factor(1:nrow(centers))

centers_long <- pivot_longer(centers, -cluster,
                             names_to = "feature",
                             values_to = "value")

ggplot(centers_long, aes(x = feature, y = value, fill = cluster)) +
  geom_bar(stat = "identity", position = "dodge") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  ggtitle("feature contribution per cluster")