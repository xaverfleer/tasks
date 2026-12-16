build-image:
	mkdir -p ./tmp;
	echo $$(git rev-parse --short=10 HEAD) > tmp/image-tag.txt
	echo tasks:$$(cat ./tmp/image-tag.txt) > tmp/image-name.txt
	make ts-to-js
	./mvnw spring-boot:build-image -Dspring-boot.build-image.imageName=$$(cat ./tmp/image-name.txt)

ts-to-js:
	npx tsc -p src/main/resources/tsconfig.json
