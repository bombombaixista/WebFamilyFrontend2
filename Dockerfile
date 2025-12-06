# Usar imagem oficial do .NET 8 SDK para build
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copiar csproj e restaurar dependências
COPY *.sln .
COPY WebFamilyFrontend2/*.csproj WebFamilyFrontend2/
RUN dotnet restore

# Copiar todo o código e compilar
COPY . .
WORKDIR /src/WebFamilyFrontend2
RUN dotnet publish -c Release -o /app/publish

# Usar imagem oficial do .NET 8 ASP.NET Core para runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "WebFamilyFrontend2.dll"]
