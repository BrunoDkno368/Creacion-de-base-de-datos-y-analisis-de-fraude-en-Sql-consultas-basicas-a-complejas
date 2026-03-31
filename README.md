# 🛡️ Fraud Detection & Risk Analysis | Proyecto SQL

## 📌 Descripción General

Proyecto de análisis de datos enfocado en **detección de fraude (Fraud Detection)** utilizando SQL, simulando un entorno real de una fintech/banco.

Se diseñó una base de datos relacional completa y se desarrollaron consultas analíticas para identificar patrones sospechosos, anomalías y comportamientos de riesgo en transacciones financieras.

---

## 🎯 Objetivo

Aplicar técnicas de **Data Analytics** para:

* Detectar transacciones fraudulentas
* Identificar patrones de riesgo
* Analizar comportamiento de clientes
* Generar indicadores clave (KPIs) de fraude
* Simular procesos de monitoreo utilizados en equipos de **Risk & Fraud**

---

## 🧠 Palabras Clave (ATS)

`SQL` `MySQL` `Data Analysis` `Fraud Detection` `Risk Analysis` `Data Analytics` `Fintech` `Banking` `Anomaly Detection` `Behavioral Analysis` `Transactions Monitoring` `Data Modeling` `Business Intelligence`

---

## 🏗️ Modelo de Datos

Base de datos relacional compuesta por:

* **clientes** → información del usuario
* **cuentas** → relación cliente-cuenta
* **transacciones** → actividad financiera (tabla principal)
* **comercios** → entidades donde se realizan compras
* **alertas_fraude** → eventos de fraude detectados

### 🔗 Relaciones

* 1 cliente → N cuentas
* 1 cuenta → N transacciones
* transacciones → comercios
* transacciones → alertas de fraude

---

## 📊 Dataset

* +8000 transacciones simuladas
* Múltiples países y monedas
* Diversidad de dispositivos
* Variables de comportamiento realistas
* Etiqueta de fraude incluida

---

## 🔍 Casos de Análisis Implementados

### 🌍 Análisis Geográfico

* Detección de transacciones en países distintos al de residencia
* Identificación de comportamiento internacional sospechoso

### ⏱️ Análisis Temporal

* Transacciones en intervalos cortos (high frequency fraud)
* Actividad en horarios inusuales

### 📱 Análisis de Dispositivos

* Uso de múltiples dispositivos por cliente
* Posible **Account Takeover (ATO)**

### 💰 Análisis de Montos

* Detección de gastos anómalos
* Comparación contra promedio histórico

### 🏪 Análisis de Comercios

* Comercios con alta tasa de fraude
* Concentración de riesgo

### 📊 Scoring de Riesgo

* Modelo simple basado en:

  * historial de fraude
  * cantidad de dispositivos
  * diversidad geográfica

---

## 🧪 Ejemplo de Query (Detección de Riesgo)

```sql
SELECT 
    cu.id_cliente,
    COUNT(DISTINCT t.pais) AS paises,
    COUNT(DISTINCT t.dispositivo) AS dispositivos,
    SUM(t.fraude) AS fraudes,
    (SUM(t.fraude)*2 + COUNT(DISTINCT t.dispositivo) + COUNT(DISTINCT t.pais)) AS risk_score
FROM transacciones t
JOIN cuentas cu ON t.id_cuenta = cu.id_cuenta
GROUP BY cu.id_cliente
ORDER BY risk_score DESC;
```

---

## 📈 KPIs de Fraude

* **Fraud Rate** = transacciones fraudulentas / total transacciones
* **Clientes de Alto Riesgo** = clientes con múltiples señales de fraude
* **Tasa de fraude por comercio**
* **Diversidad de dispositivos por cliente**
* **Operaciones internacionales por cliente**

---

## 📊 Conclusiones del Análisis

* Los clientes que operan en múltiples países presentan una **mayor probabilidad de fraude**
* El uso de múltiples dispositivos está fuertemente asociado a **accesos no autorizados (ATO)**
* Los comercios de alto riesgo concentran un porcentaje significativo de fraude
* Las transacciones con montos anómalos respecto al historial del cliente son **indicadores clave de riesgo**
* La combinación de variables (país + dispositivo + monto) permite construir un **scoring efectivo de fraude**

---

## ⚙️ Tecnologías Utilizadas

* SQL (MySQL)
* Modelado de datos relacional
* Análisis exploratorio de datos
* Lógica de detección de fraude

---

## 💼 Habilidades Demostradas

* Data Analysis aplicado a fraude
* SQL avanzado (JOINs, agregaciones, subqueries)
* Pensamiento analítico orientado a negocio
* Detección de anomalías
* Construcción de métricas de riesgo

---

## 🚀 Próximos Pasos

* Integración con Python (Pandas, NumPy)
* Visualización en Power BI / Tableau
* Implementación de Machine Learning para fraude
* Automatización de alertas

---

## 👤 Autor

**Bruno Argañaraz**
Data Analyst | Fraud & Risk

🔗 LinkedIn: https://www.linkedin.com
🔗 Email: bruno.r.arganaraz@gmail.com

---

## 💡 Nota Final

Este proyecto demuestra no solo habilidades técnicas en SQL, sino también la capacidad de analizar datos desde una perspectiva de negocio, replicando escenarios reales de detección de fraude en entornos fintech y bancarios.
