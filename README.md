# 🚚 Backend - Módulo Despachos

Este módulo contiene la API REST desarrollada en Spring Boot para la gestión de despachos de InnovaTech.

## 💾 2. Justificación de la Persistencia de Datos

Para garantizar que la información crítica del backend y de las bases de datos no se pierda al reiniciar, actualizar o destruir los contenedores, se implementó una estrategia de persistencia basada en **Docker Volumes**.

### Elección Tecnológica: Named Volumes vs. Bind Mounts

En el diseño de la infraestructura de este módulo, se optó explícitamente por el uso de **Named Volumes** (Volúmenes con Nombre) administrados por Docker para el servicio de base de datos (`mysql:8.0`), descartando el uso de *Bind Mounts*. Los motivos técnicos que justifican esta decisión son:

1. **Gestión de Permisos y Seguridad (Aislamiento):** Los *Bind Mounts* dependen de las rutas absolutas y los permisos del sistema operativo anfitrión, lo que suele causar conflictos de escritura en Linux (Nobara). Los *Named Volumes* delegan la gestión de permisos a Docker Engine, garantizando que MySQL tenga acceso nativo y seguro a su directorio sin alterar el sistema de archivos del host.
2. **Rendimiento de E/S (I/O Performance):** Al almacenarse en una zona del disco duro dedicada exclusivamente a Docker (`/var/lib/docker/volumes/`), ofrecen una velocidad de lectura y escritura significativamente mayor, crítica para transacciones en bases de datos.
3. **Portabilidad:** Permite que cualquier desarrollador ejecute el archivo `docker-compose.yml` sin necesidad de modificar rutas estáticas locales (como `/home/usuario/datos`).

### Mapeo Implementado
* **Volumen:** `data_despachos_autonoma` (o el nombre definido en tu compose global) montado en `/var/lib/mysql`.
