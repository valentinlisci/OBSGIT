#!/bin/bash

# TCOS Observability Management Script
# Gestisce l'ambiente di Observability del progetto TCOS

set -e

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Percorso della directory Observability
# Usa il percorso assoluto basato sulla posizione dello script
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
OBSERVABILITY_DIR="$( cd "$SCRIPT_DIR/.." && pwd )"

# Funzione per stampare messaggi colorati
print_message() {
    local color=$1
    local message=$2
    echo -e "${color}${message}${NC}"
}

# Funzione per verificare prerequisiti
check_prerequisites() {
    print_message $BLUE "🔍 Verifica prerequisiti Observability..."

    if ! command -v docker &> /dev/null; then
        print_message $RED "❌ Docker non è installato. Installa Docker prima di continuare."
        exit 1
    fi

    if ! command -v docker-compose &> /dev/null; then
        print_message $RED "❌ Docker Compose non è installato. Installa Docker Compose prima di continuare."
        exit 1
    fi

    print_message $GREEN "✅ Prerequisiti verificati"
}

# Funzione per avviare l'ambiente Observability
start_environment() {
    print_message $BLUE "🚀 Avvio ambiente Observability TCOS..."

    check_prerequisites
   
    # Debug: mostra il percorso della directory
    print_message $YELLOW "📂 Directory Observability: $OBSERVABILITY_DIR"

    # Cambia nella directory Observability
    cd "$OBSERVABILITY_DIR"

    print_message $BLUE "📦 Avvio dei container Observability..."
    docker-compose up -d

    print_message $GREEN "✅ Ambiente Observability avviato!"
    print_message $BLUE ""
    print_message $BLUE "🌐 Servizi disponibili:"
    print_message $BLUE "   • Prometheus: http://localhost:9090"
    print_message $BLUE "   • Grafana: http://localhost:3000"
    print_message $BLUE "   • Blackbox Exporter: http://localhost:9115"
    print_message $BLUE ""
}

# Funzione per fermare l'ambiente Observability
stop_environment() {
    print_message $BLUE "🛑 Arresto ambiente Observability TCOS..."

    # Cambia nella directory Observability
    cd "$OBSERVABILITY_DIR"

    docker-compose down

    print_message $GREEN "✅ Ambiente Observability fermato!"
    print_message $BLUE ""
    print_message $BLUE "💾 I dati sono conservati nella cartella data/"
    print_message $BLUE "   Per rimuovere completamente i dati: docker-compose down -v"
    print_message $BLUE ""
}

# Funzione per aggiornare l'ambiente Observability
update_environment() {
    print_message $BLUE "🔄 Aggiornamento immagini Observability TCOS..."

    check_prerequisites

    # Cambia nella directory Observability
    cd "$OBSERVABILITY_DIR"

    print_message $BLUE "📥 Download nuove immagini..."
    docker-compose pull

    print_message $BLUE "🔁 Riavvio servizi con nuove immagini..."
    docker-compose up -d

    print_message $GREEN "✅ Immagini aggiornate e ambiente riavviato!"
    print_message $BLUE ""
    print_message $BLUE "🌐 Servizi disponibili:"
    print_message $BLUE "   • Prometheus: http://localhost:9090"
    print_message $BLUE "   • Grafana: http://localhost:3000"
    print_message $BLUE "   • Blackbox Exporter: http://localhost:9115"
    print_message $BLUE ""
}

# Funzione per mostrare lo stato
show_status() {
    # Cambia nella directory Observability
    cd "$OBSERVABILITY_DIR"

    print_message $BLUE "📊 Stato ambiente Observability TCOS:"
    docker-compose ps
    print_message $BLUE ""
    print_message $BLUE "📋 Logs recenti:"
    docker-compose logs --tail=10
}

# Funzione per mostrare l'help
show_help() {
    print_message $BLUE "TCOS Observability Management Script"
    print_message $BLUE ""
    print_message $BLUE "Utilizzo:"
    print_message $BLUE "  $0 start    - Avvia l'ambiente Observability"
    print_message $BLUE "  $0 stop     - Ferma l'ambiente Observability"
    print_message $BLUE "  $0 update   - Aggiorna le immagini e riavvia l'ambiente"
    print_message $BLUE "  $0 status   - Mostra lo stato dei servizi"
    print_message $BLUE "  $0 help     - Mostra questo messaggio"
    print_message $BLUE ""
    print_message $BLUE "Esempi:"
    print_message $BLUE "  ./observability-lab.sh start"
    print_message $BLUE "  ./observability-lab.sh stop"
    print_message $BLUE "  ./observability-lab.sh update"
    print_message $BLUE "  ./observability-lab.sh status"
    print_message $BLUE ""
}

# Main script logic
case "${1:-help}" in
    start)
        start_environment
        ;;
    stop)
        stop_environment
        ;;
    update)
        update_environment
        ;;
    status)
        show_status
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        print_message $RED "❌ Comando non riconosciuto: $1"
        print_message $BLUE ""
        show_help
        exit 1
        ;;
esac