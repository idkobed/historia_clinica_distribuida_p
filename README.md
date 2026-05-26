# NexusHealth: Sistema de Historia Clínica Distribuida

![License](https://img.shields.io/badge/license-MIT-blue)
![Docker](https://img.shields.io/badge/docker-ready-blue)
![Architecture](https://img.shields.io/badge/architecture-microservices-success)

NexusHealth es un Sistema de Información Hospitalaria (HIS) Hibrido y tolerante a fallos. Está diseñado con una arquitectura de microservicios orientada a eventos para garantizar el funcionamiento ininterrumpido de sedes hospitalarias incluso ante la pérdida de conectividad, integrando estándares mundiales de interoperabilidad como HL7 FHIR.

## 📋 Características Principales

- **Tolerancia a Fallos (Outbox Pattern):** Mensajería asíncrona mediante RabbitMQ para garantizar la eventual consistencia sin perder datos clínicos ante cortes de red.
- **Topología Descentralizada:** 3 Nodos independientes (Sincelejo, Bogotá, Medellín) con bases de datos PostgreSQL aisladas.
- **Módulo Interactivo:** Formulario clínico completo de 57 campos segmentado por roles (Recepción, Enfermería y Consulta Médica).
- **Interoperabilidad Cloud:** Integración nativa con HAPI FHIR Server, mapeando historias clínicas a recursos estandarizados (`Patient`, `Encounter`, `Observation`, etc.).
- **Dashboard y Chaos Engineering:** Panel híbrido para monitorear el estado en tiempo real y simular la caída de nodos para demostrar resiliencia.
- **Observabilidad:** Monitorización completa con Prometheus, Grafana y Postgres Exporters.

---

## 🏗️ Arquitectura del Proyecto

El ecosistema está compuesto por los siguientes microservicios y herramientas:
- **Gateway Service (API Gateway & UI):** Enruta el tráfico y sirve el frontend (Glassmorphism UI).
- **Patient Service:** Gestiona datos demográficos y búsquedas en red distribuida.
- **Clinical Service:** Registra el núcleo médico (triages, signos vitales, diagnósticos).
- **Sync Service:** Replica silenciosamente la información (Outbox) a otras bases de datos y la nube.
- **HAPI FHIR:** Servidor internacional en la nube.
- **RabbitMQ:** Bus de mensajes (Broker).

---

## 🚀 Instalación y Despliegue

### Prerrequisitos
- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/install/)

### Instrucciones de Ejecución

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/TU_USUARIO/historia-clinica-distribuida.git
   cd historia-clinica-distribuida
   ```

2. **Levantar la infraestructura completa:**
   El proyecto levanta 19 contenedores en paralelo (microservicios, bases de datos y observabilidad).
   ```bash
   docker compose up -d
   ```

3. **Acceder a los servicios:**
   Una vez que todos los contenedores estén en estado *healthy*, puedes acceder a:
   - **Frontend UI / Gateway:** [http://localhost:8000](http://localhost:8000)
   - **Dashboard de Grafana:** [http://localhost:3000](http://localhost:3000)
   - **Prometheus:** [http://localhost:9090](http://localhost:9090)
   - **HAPI FHIR Server Cloud:** [http://localhost:8080](http://localhost:8080)

---

## 📂 Estructura del Repositorio

```text
📦 historia-clinica-distribuida
 ┣ 📂 clinical_service       # Microservicio Clínico (Triage, Diagnósticos)
 ┣ 📂 gateway_service        # API Gateway (Enrutamiento central)
 ┣ 📂 patient_service        # Microservicio de Pacientes (Admisiones)
 ┣ 📂 sync_service           # Sincronización asíncrona y Patrón Outbox
 ┣ 📂 frontend               # Plantillas HTML/JS y estilos (Glassmorphism)
 ┣ 📂 postman                # 📄 Colección de peticiones (Ver sección Postman)
 ┣ 📂 evidencias             # 📸 Capturas de pantalla, videos y reportes del funcionamiento
 ┣ 📜 docker-compose.yml     # Orquestación de contenedores y redes
 ┗ 📜 README.md              # Documentación del proyecto
```

---

## 🛠️ Colección de Postman

Para facilitar la evaluación técnica y la prueba de los endpoints RESTful de los microservicios de forma individual, hemos incluido una colección de Postman en la carpeta `/postman`.

**Uso:**
1. Abre Postman.
2. Ve a `File > Import`.
3. Selecciona el archivo `coleccion_nexushealth.json` ubicado en la carpeta `/postman` del repositorio.

---

## 📸 Evidencias

Dentro de la carpeta `/evidencias` podrás encontrar:
1. Capturas del *Command Center* detectando y solucionando caídas simuladas.
2. Registros de los 57 campos interactivos clínicos.
3. Diagramas arquitectónicos y el Resumen Ejecutivo en PDF/Markdown.
4. Exportaciones de historias clínicas en formato FHIR.

---

## 🛑 Detener el Proyecto

Para detener de forma segura todos los servicios y eliminar los contenedores (conservando los volúmenes de las bases de datos para no perder registros):

```bash
docker compose down
```

*Si deseas borrar los contenedores y resetear las bases de datos por completo:*
```bash
docker compose down -v
```

---
*Desarrollado para resolver la fragmentación clínica y garantizar la continuidad asistencial.*
