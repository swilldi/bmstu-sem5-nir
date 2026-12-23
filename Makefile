PUBLICATION_DIR := publication/src
REPORT_DIR := report/src

.PHONY: publication report check clean help

publication: ## Собрать РПЗ (report/report.pdf)
	cd $(PUBLICATION_DIR) && latexmk

clean: ## Удалить служебные файлы LaTeX (report.pdf остаётся)
	cd $(PUBLICATION_DIR) && latexmk -c

report: ## Собрать РПЗ (report/report.pdf)
	cd $(REPORT_DIR) && latexmk
# 	cpdf report/src/image/title-tz.pdf report/report.pdf -o report/report.pdf
# 	cp report/report.pdf /Users/dmitriy/Library/Containers/com.franke.Whisky/Bottles/57A0BAB1-B31B-4D35-B66F-50DB9FFED0D5/drive_c/report.pdf


help: ## Показать список целей
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-8s %s\n", $$1, $$2}'