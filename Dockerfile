# Multi-stage .NET API image. Replace if the app uses another stack.
# Assumes the API project is at src/<App>.Api/<App>.Api.csproj.

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /source
COPY src/ ./src/
RUN dotnet publish src/<App>.Api/<App>.Api.csproj -c Release -o /app

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app ./
# The aspnet image listens on 8080 and ships a non-root "app" user.
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "<App>.Api.dll"]
