.PHONY: all report clean install docker-run
all: report

report:
	Rscript -e "rmarkdown::render('report.Rmd')"

clean:
	rm -f report.html
	
install:
	Rscript -e 'renv::restore()'
	
docker-run:
	mkdir -p report
	docker run --rm -v "$(CURDIR)/report:/project/report" nrivas825/maternal-health-risk-analysis:latest