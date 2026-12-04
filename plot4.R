library(ggplot2)
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")
coal <- SCC[grepl("coal", SCC$Short.Name, ignore.case = TRUE), ]
coal_NEI <- NEI[NEI$SCC %in% coal$SCC, ]
coal_total <- aggregate(Emissions ~ year, coal_NEI, sum)
png("plot4.png")
ggplot(coal_total, aes(x = factor(year), y = Emissions)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(x = "Year", y = "Total PM2.5 Emissions",
       title = "Coal Combustion-Related PM2.5 Emissions in US (1999-2008)")
dev.off()
