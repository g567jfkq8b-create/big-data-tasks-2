docker images
mkdir StudentProject
cd StudentProject
"Name: Ahmed shaban el bery" | Out-File student.txt -Encoding utf8
"Department: Computer Science" | Out-File student.txt -Append -Encoding utf8
@"
FROM ubuntu:latest

WORKDIR /app

COPY student.txt .

CMD ["cat", "student.txt"]
"@ | Set-Content Dockerfile
docker build -t studentimage .
docker run --name studentcontainer studentimage
