build-image:
	mkdir -p ./tmp;
	echo tasks:$$(git rev-parse --short=10 HEAD) > tmp/image-name.txt
	./mvnw spring-boot:build-image -Dspring-boot.build-image.imageName=$$(cat ./tmp/image-name.txt)
