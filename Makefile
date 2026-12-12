build-image:
	mkdir -p ./tmp;
	echo $$(date +%F)--$$(git rev-parse --short=10 HEAD) > tmp/image-tag.txt
	echo tasks:$$(cat ./tmp/image-tag.txt) > tmp/image-name.txt
	./mvnw spring-boot:build-image -Dspring-boot.build-image.imageName=$$(cat ./tmp/image-name.txt)
