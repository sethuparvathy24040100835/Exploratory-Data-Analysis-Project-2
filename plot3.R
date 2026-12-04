library(ggplot2)
NEI <- readRDS("summarySCC_PM25.rds")
baltimore <- NEI[NEI$fips == "24510", ]
total_type <- aggregate(Emissions ~ year + type, baltimore, sum)
png("plot3.png")
ggplot(total_type, aes(x = factor(year), y = Emissions, fill = type)) +
  geom_bar(stat = "identity") +
  facet_grid(. ~ type) +
  labs(x = "Year", y = "Total PM2.5 Emissions",
       title = "PM2.5 Emissions in Baltimore by Source Type")
dev.off()