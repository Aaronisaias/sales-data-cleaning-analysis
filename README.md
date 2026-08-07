# 📊 ETL | Auditoría, Limpieza y Análisis de Ventas

## 📖 Descripción

Este proyecto desarrolla un proceso ETL completo para analizar un conjunto de datos de ventas con problemas reales de calidad.

El objetivo consiste en detectar errores, limpiar la información, estandarizar los datos y obtener métricas confiables para apoyar la toma de decisiones mediante Python, SQL y Pandas.

---

# 🚨 Problema

La empresa recibe un archivo CSV con miles de registros de ventas.

Sin embargo, los datos contienen múltiples problemas que impiden realizar un análisis confiable.

Entre ellos:

- Valores nulos.
- Registros duplicados.
- Inconsistencias en nombres de regiones.
- Métodos de pago escritos de distintas formas.
- Fechas con formatos diferentes.
- Montos negativos.
- Cantidades negativas.
- Valores atípicos (Outliers).

Antes de responder preguntas de negocio, es necesario realizar una auditoría completa de calidad de datos.

---

# 🎯 Objetivo

Construir un proceso profesional de limpieza y análisis de datos que permita transformar un archivo con errores en información confiable para la toma de decisiones.

---

# ⚙️ Flujo del Proyecto

## 1️⃣ Extracción

- Lectura del archivo CSV mediante Pandas.

---

## 2️⃣ Auditoría de Calidad

Se analizó la calidad del conjunto de datos identificando:

- Valores nulos
- Registros duplicados
- Inconsistencias de formato
- Errores de escritura
- Tipos de datos incorrectos

---

## 3️⃣ Limpieza de Datos

Durante esta etapa se realizaron las siguientes tareas:

- Eliminación de duplicados.
- Tratamiento de valores nulos.
- Corrección de formatos.
- Estandarización de regiones.
- Estandarización de métodos de pago.
- Conversión de fechas.
- Eliminación de registros inválidos.

---

## 4️⃣ Detección de Outliers

Se identificaron registros con:

- Montos negativos.
- Ventas extremadamente altas.
- Cantidades negativas.
- Cantidades fuera del comportamiento normal.

---

## 5️⃣ Análisis Exploratorio (EDA)

Luego de limpiar el dataset se respondieron las siguientes preguntas:

### 📌 Ventas Totales

- Ingreso total de la empresa.

### 📌 Ticket Promedio

- Promedio de venta por transacción.

### 📌 Rendimiento por Región

- Región con mayor facturación.

### 📌 Métodos de Pago

- Método de pago más utilizado.

### 📌 Top Clientes

- Clientes con mayor volumen de ventas e ingresos.

---

# 🛠 Tecnologías

- Python
- Pandas
- SQL
- SQL Server
- CSV
- ETL

---

# 📂 Estructura

```
etl-sales-data-quality-analysis/
│
├── data/
│   └── raw/
│       └── desafio_analisis_ventas.csv
│
├── sql/
│   └── consultas.sql
│
├── src/
│   ├── extract.py
│   ├── transform.py
│   ├── analysis.py
│   ├── load.py
│   ├── conexion.py
│   └── main.py
│
├── docs/
│   └── problema_analizar.txt
│
├── requirements.txt
├── README.md
└── .gitignore
```

---

# 📈 Habilidades demostradas

✔ Data Cleaning

✔ Exploratory Data Analysis (EDA)

✔ SQL

✔ Python

✔ Pandas

✔ ETL

✔ Data Quality

✔ Detección de Outliers

✔ Transformación de Datos

✔ Automatización

✔ Business Intelligence

---

# 📊 Consultas SQL

El proyecto incluye un archivo **consultas.sql** con consultas para validar la calidad de los datos y responder preguntas de negocio utilizando SQL Server.

Entre ellas:

- Conteo de registros
- Valores nulos
- Duplicados
- Ventas por región
- Top clientes
- Métodos de pago
- Ticket promedio
- Ingresos totales

---

# 🚀 Resultado

Se obtuvo un conjunto de datos limpio, consistente y preparado para el análisis, permitiendo generar indicadores confiables para la toma de decisiones comerciales.

---

# 💻 Cómo ejecutar

```bash
git clone https://github.com/TU_USUARIO/etl-sales-data-quality-analysis.git

pip install -r requirements.txt

python src/main.py
```

---

# 👨‍💻 Autor

**Aaron Isaias Medina**

**Data Analyst | Python | SQL | ETL | Power BI**
