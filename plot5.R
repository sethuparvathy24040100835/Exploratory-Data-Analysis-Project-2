library(ggplot2)
NEI <- readRDS("summarySCC_PM25.rds")
baltimore <- NEI[NEI$fips == "24510" & NEI$type == "ON-ROAD", ]
total_onroad <- aggregate(Emissions ~ year, baltimore, sum)
png("plot5.png")
ggplot(total_onroad, aes(x = factor(year), y = Emissions)) +
  geom_bar(stat = "identity", fill = "darkgreen") +
  labs(x = "Year", y = "Total PM2.5 Emissions",
       title = "Motor Vehicle PM2.5 Emissions in Baltimore City (1999-2008)")
dev.off()