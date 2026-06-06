shared <- c(1, 0, 1, 1, NA, 0, 1, 1)
field  <- c("Psych","Econ","Psych","Bio","Econ","Bio","Psych","Econ")
mean(shared, na.rm = TRUE)
filter
which(shared == 1)

field == "Psych" & shared == 1
which( field == "Psych" & shared == 1 )
field[ which( field == "Psych" & shared == 1 ) ]


papers <- data.frame(
  paper_id    = c("P01", "P02", "P03", "P04"),
  field       = c("Psych", "Econ", "Psych", "Bio"),
  data_shared = c(1, 0, 1, 1)
)
papers
papers$field
mean(papers$data_shared)
papers[1, ]          # row 1, ALL columns  (blank after comma = "all columns")
papers[, "field"]    # ALL rows, the field column  (blank before comma = "all rows")
papers[2, "field"]   # row 2, field column = a single cell -> "Econ"
papers[papers$data_shared == 1, ]

str(papers)       # structure: columns, their types, first values
summary(papers)   # per-column summary stats
nrow(papers)      # number of rows;  ncol() for columns
names(papers)     # the column names

papers <- data.frame(
  paper_id    = c("P01", "P02", "P03", "P04", "P05"),
  field       = c("Psych", "Econ", "Psych", "Bio", "Econ"),
  year        = c(2017, 2018, 2019, 2019, 2020),
  data_shared = c(1, 0, 1, NA, 1)
)
papers
nrow(papers)
str(papers)
names(papers)
names(papers)
str(papers)
papers$year
mean(papers$data_shared, na.rm = TRUE)
papers[papers$field == "Psych" , ]


library(tidyverse)
dat <- read_csv("sharing_data.csv")
glimpse(dat)
mean(dat$data_shared)
mean(dat$data_shared[dat$treated_policy == 0])
mean(dat$data_shared[dat$treated_policy == 1])


