FROM gcc:15

WORKDIR /app

COPY . .

RUN g++ -std=c++17 -O2 -pthread main.cpp -o db

EXPOSE 8080

CMD ["./db"]
