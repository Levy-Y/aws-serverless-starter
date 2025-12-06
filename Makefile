default: bundle

clean:
	@rm -f package.zip
	@rm -rf /tmp/.layer

bundle: clean
	@echo "\033[0;33m Creating temp folder for packaging.. \033[0m"
	@mkdir -p /tmp/.layer/python/lib/python3.12/site-packages

	@echo "\033[0;33m Installing requirements from requirements.txt \033[0m"
	pip install --platform manylinux2014_x86_64 \
			--only-binary=:all: \
			--target=/tmp/.layer/python/lib/python3.13/site-packages -r ./requirements.txt
	
	@echo "\033[0;33m Zipping up the bundle.. \033[0m"
	@(cd /tmp/.layer && zip -qr $(CURDIR)/package.zip python)

	@echo "\033[0;33m Cleaning up leftover temp files. \033[0m"
	@rm -rf /tmp/.layer

	@echo "\033[0;32m Bundling finished successfully. \033[0m"

.PHONY: bundle clean
