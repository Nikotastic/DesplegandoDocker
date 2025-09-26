#-------------------------------------------------------------------------------------------------------------------------------------------------
    #ETAPA DE CONTRUCCION


# Usamos la imagen oficial del SDK de .NET Core 
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

# Establecemos el directorio de trabajo dentro del contenedor a /app
WORKDIR /src

# Copiamos solo el archivo del proyecto
COPY *.csproj ./

# Restauramos las dependencias 
RUN dotnet restore

# Copiamos todo el código fuente al contenedor
COPY . ./

# Compilamos y publicamos la aplicación en modo Release, poniendo los archivos resultantes en la carpeta publish (mi proyetco final)
RUN dotnet publish -c Release -o publish /p:UseAppHost=false
#-------------------------------------------------------------------------------------------------------------------------------------------------
    #ETAPA DE RUNTIME

# Usamos la imagen oficial de runtime de .NET para ejecutar la aplicación 
FROM mcr.microsoft.com/dotnet/runtime:8.0 AS final

# Creamos una carpeta de trabajo dentro del contenedor
WORKDIR /app

# Copiamos los archivos compilados y publicados desde la etapa 'build' a esta etapa
COPY --from=build /src/publish .

# Exponemos el puerto 80
EXPOSE 80

# Indicamos el comando para ejecutar la aplicación
ENTRYPOINT ["dotnet", "Miapp.dll"]

# FIN DE LA ETAPA RUNTIME   