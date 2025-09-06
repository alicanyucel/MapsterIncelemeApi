# Dockerfile for MapsterInceleme
# Multi-stage build: build with the SDK, run with the ASP.NET runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 80
EXPOSE 443

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy csproj and restore as distinct layers
COPY ["MapsterInceleme/MapsterInceleme.csproj", "MapsterInceleme/"]
RUN dotnet restore "MapsterInceleme/MapsterInceleme.csproj"

# Copy everything else and publish
COPY . .
WORKDIR "/src/MapsterInceleme"
RUN dotnet publish "MapsterInceleme.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "MapsterInceleme.dll"]
