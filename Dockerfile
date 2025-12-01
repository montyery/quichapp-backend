# Build Stage
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /app

# Copy everything from repo root
COPY . .

# Restore and publish
RUN dotnet restore QuickApp.Server.csproj
RUN dotnet publish QuickApp.Server.csproj -c Release -o out

# Runtime Stage
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime
WORKDIR /app
COPY --from=build /app/out .

ENTRYPOINT ["dotnet", "QuickApp.Server.dll"]
