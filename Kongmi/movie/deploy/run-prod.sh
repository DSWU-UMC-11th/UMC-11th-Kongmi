#!/bin/bash
set -e

APP_JAR="$HOME/movie-app.jar"
LOG_FILE="$HOME/movie-app.log"

if pgrep -f "$APP_JAR" > /dev/null; then
  echo "기존 서버를 종료합니다."
  pkill -f "$APP_JAR"
  sleep 3
fi

export SPRING_PROFILES_ACTIVE=prod
read -p 'DB host (Cloud SQL private IP): ' DB_HOST
read -p 'DB user: ' DB_USER
read -s -p 'DB password: ' DB_PASSWORD; echo
read -s -p 'JWT secret: ' JWT_SECRET; echo
read -p 'Frontend origin(s), 쉼표 구분 [http://localhost:5173]: ' FRONTEND_ORIGIN
FRONTEND_ORIGIN=${FRONTEND_ORIGIN:-http://localhost:5173}
export DB_HOST DB_USER DB_PASSWORD JWT_SECRET FRONTEND_ORIGIN

nohup java -jar "$APP_JAR" > "$LOG_FILE" 2>&1 &
echo "PID $! 로 실행했어요. 로그: tail -f $LOG_FILE"
