CQL_ON_OMOP_JAR ?= cql-on-omop-1.1.9-SNAPSHOT.jar

.PHONY: all

all: check test

check:
	@echo "Performing syntax checks"
	java -jar $(CQL_ON_OMOP_JAR) terminology -I cql/ Main > /dev/null
	java -jar $(CQL_ON_OMOP_JAR) terminology -I cql/ Debug > /dev/null

test:
	@echo "Running tests"
	@TZ=CET java -jar $(CQL_ON_OMOP_JAR) batch -I cql/ Test         \
          -D"IndicateQiUtilities.OnError='continue'"                    \
          --result-name="Results" --print-results-matching='Results'
