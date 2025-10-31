# TCOS Observability

🚀 Stack di Osservabilità per TCOS

## 🔍 Panoramica
Questo modulo fornisce un ambiente completo di monitoraggio e osservabilità per il progetto TCOS, basato su:
- Prometheus
- Grafana
- Blackbox Exporter
- Grok Exporter

## 🛠️ Prerequisiti
- Docker
- Docker Compose
- Almeno 4GB di RAM disponibili

## 📦 Componenti
- Prometheus: Raccolta metriche
- Grafana: Visualizzazione dashboard
- Blackbox Exporter: Monitoraggio servizi esterni
- Grok Exporter: Analisi log

## 🚀 Avvio Rapido

### Preparazione iniziale
```bash
chmod +x scripts/*.sh
```

### Avvio dell'ambiente
```bash
./scripts/observability-lab.sh start
```

### Arresto dell'ambiente
```bash
./scripts/observability-lab.sh stop
```

## 🌐 Servizi Esposti
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000
- Blackbox Exporter: http://localhost:9115

## 🔐 Credenziali di Default
- Grafana: 
  - Username: admin
  - Password: admin123

## 📋 Comandi Disponibili
```bash
./scripts/observability-lab.sh start     # Avvia l'ambiente
./scripts/observability-lab.sh stop      # Ferma l'ambiente
./scripts/observability-lab.sh status    # Mostra lo stato dei servizi
./scripts/observability-lab.sh help      # Mostra i comandi disponibili
```