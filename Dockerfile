# Etapa de build
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copiar csproj e restaurar dependências
COPY WebFamilyFrontend2/*.csproj ./WebFamilyFrontend2/
RUN dotnet restore ./WebFamilyFrontend2/WebFamilyFrontend2.csproj

# Copiar todo o código
COPY . .
WORKDIR /src/WebFamilyFrontend2
RUN dotnet publish -c Release -o /app/publish

# Etapa de runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "WebFamilyFrontend2.dll"]
