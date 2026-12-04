NEI <- readRDS("summarySCC_PM25.rds")
total <- aggregate(Emissions ~ year, NEI, sum)
png("plot1.png")
barplot(total$Emissions, names.arg = total$year,
        xlab = "Year", ylab = "Total PM2.5 Emissions",
        main = "Total PM2.5 Emissions in US (1999-2008)",
        col = "steelblue")
dev.off()