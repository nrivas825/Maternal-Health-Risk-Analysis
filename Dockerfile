FROM rocker/tidyverse:4.6.1

WORKDIR /project

COPY . .

RUN Rscript -e "renv::restore(prompt = FALSE)"

RUN mkdir -p report

CMD ["Rscript", "-e", "rmarkdown::render('report.Rmd', output_file = 'maternal_health_risk_report.html', output_dir = 'report')"]
