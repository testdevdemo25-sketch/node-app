# Imagen base oficial de Node.js
FROM node:20-alpine

# Establecer directorio de trabajo dentro del contenedor
WORKDIR /usr/src/app

# Copiar solo los archivos necesarios para instalar dependencias
COPY src/package*.json ./

# Instalar dependencias con npm
RUN npm install --production

# Copiar el resto de los archivos de la aplicación
COPY src/ .

# Exponer el puerto de la aplicación
EXPOSE 3000

# Comando por defecto para ejecutar la aplicación
CMD ["node", "index.js"]