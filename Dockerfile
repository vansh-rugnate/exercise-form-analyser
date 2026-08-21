FROM ghcr.io/adrianjagielak/flutter:latest

WORKDIR /app

# Copy dependency specs
COPY pubspec.yaml pubspec.lock ./

# Resolve dependencies
RUN flutter pub get

# Copy source and test code
COPY . .

# Run unit tests directly using pure Dart engine
CMD ["flutter", "test", "--no-pub"]