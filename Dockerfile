
#Parte del frontend
FROM node:24-alpine AS build-frontend

WORKDIR /usr/app

COPY frontend/package*.json ./

RUN npm ci

COPY frontend .

RUN npm run build


# El backend
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build-backend

WORKDIR /app

COPY backend .

RUN dotnet publish -c Release -o out


# backend y frontend compilados juntos
FROM mcr.microsoft.com/dotnet/sdk:8.0

WORKDIR /app

COPY --from=build-backend /app/out .
COPY --from=build-frontend /usr/app/dist ./wwwroot

CMD ["dotnet", "MangaApi.dll"]
