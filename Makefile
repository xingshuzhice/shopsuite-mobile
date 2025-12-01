.PHONY: help
.PHONY: 

# all: build
# .PHONY: all

ifeq ($(OS),Windows_NT)     # is Windows_NT on XP, 2000, 7, Vista, 10...
 detected_OS := Windows
else
 detected_OS := $(strip $(shell uname))
endif


help: ##@other Show this help
	@perl -e '$(HELP_FUN)' $(MAKEFILE_LIST)


GIT_COMMIT = $(shell git rev-parse --short HEAD)



GREEN  := $(shell echo "\e[32m")
WHITE  := $(shell echo "\e[37m")
YELLOW := $(shell echo "\e[33m")
RESET  := $(shell echo "\e[0m")
HELP_FUN = \
		   %help; \
			 while(<>) { \
				 push @{$$help{$$2 // 'options'}}, [$$1, $$3] if /^([a-zA-Z0-9\-]+)\s*:.*\#\#(?:@([a-zA-Z\-]+))?\s(.*)$$/ \
			 }; \
		   print "Usage: make [target]\n\n"; \
			 print "\n"; \
		   for (sort keys %help) { \
			   print "${WHITE}$$_:${RESET}\n"; \
			   for (@{$$help{$$_}}) { \
				   $$sep = " " x (32 - length $$_->[0]); \
				   print "  ${YELLOW}$$_->[0]${RESET}$$sep${GREEN}$$_->[1]${RESET}\n"; \
			   }; \
			   print "\n"; \
		   }


#  "deploy": "scp -r ./unpackage/dist/build/web ali-shop:/var/www/shopsuite-h5",

deploy: ##@other Deploy shopsuite-h5 to production server
	scp -r ./unpackage/dist/build/web/* ali-shop:/var/www/shopsuite-h5