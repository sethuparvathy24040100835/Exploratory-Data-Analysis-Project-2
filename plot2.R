NEI <- readRDS("summarySCC_PM25.rds")
baltimore <- NEI[NEI$fips == "24510", ]
total_balt <- aggregate(Emissions ~ year, baltimore, sum)
png("plot2.png")
barplot(total_balt$Emissions, names.arg = total_balt$year,
        xlab = "Year", ylab = "Total PM2.5 Emissions",
        main = "Total PM2.5 Emissions in Baltimore City (1999-2008)",
        col = "tomato")
dev.off()