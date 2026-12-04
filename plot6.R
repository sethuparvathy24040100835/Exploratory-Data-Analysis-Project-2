library(ggplot2)
NEI <- readRDS("summarySCC_PM25.rds")
both <- NEI[NEI$fips %in% c("24510", "06037") & NEI$type == "ON-ROAD", ]
both$city <- ifelse(both$fips == "24510", "Baltimore", "Los Angeles")
total_both <- aggregate(Emissions ~ year + city, both, sum)
png("plot6.png")
ggplot(total_both, aes(x = factor(year), y = Emissions, fill = city)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(x = "Year", y = "Total PM2.5 Emissions",
       title = "Motor Vehicle PM2.5 Emissions: Baltimore vs Los Angeles",
       fill = "City")
dev.off()
