#!/bin/bash

# Скрипт для запуска локального сервера SMART-приложения

echo "🚀 Запуск SMART-приложения..."
echo "📁 Рабочая директория: $(pwd)"

# Проверяем наличие Python
if command -v python3 &> /dev/null; then
    echo "✅ Python3 найден"
    echo "🌐 Запуск сервера на http://localhost:8000"
    echo "📝 Для остановки нажмите Ctrl+C"
    echo ""
    
    # Запускаем сервер
    python3 -m http.server 8000
    
elif command -v python &> /dev/null; then
    echo "✅ Python найден"
    echo "🌐 Запуск сервера на http://localhost:8000"
    echo "📝 Для остановки нажмите Ctrl+C"
    echo ""
    
    # Запускаем сервер
    python -m http.server 8000
    
else
    echo "❌ Python не найден!"
    echo "Установите Python для запуска локального сервера"
    exit 1
fi