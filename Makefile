.PHONY: validate dbt-build dbt-test clean

validate:
	python scripts/validate_csv_sources.py

dbt-build: validate
	dbt build --profiles-dir .

dbt-test:
	dbt test --profiles-dir .

clean:
	rm -rf target dbt_packages logs artifacts/*.json
