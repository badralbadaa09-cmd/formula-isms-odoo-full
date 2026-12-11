#!/usr/bin/env bash
# Formula University ISMS: хуваалцсан Odoo системийг сэргээнэ.
# Хэрэглээ: ./share/restore.sh  (repo-ийн үндсэн хавтаснаас)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="${1:-$(cd "$HERE/.." && pwd)}"
DB=orgil_isms
cd "$REPO/odoo"
[[ -f .env ]] || ./scripts/setup.sh
docker compose up -d
echo "[restore] PostgreSQL бэлэн болохыг хүлээж байна..."
until docker exec isms-db pg_isready -U odoo -d postgres >/dev/null 2>&1; do sleep 2; done
if docker exec isms-db psql -U odoo -d postgres -Atc "select 1 from pg_database where datname='$DB'" | grep -q 1; then
  echo "[restore] '$DB' DB аль хэдийн байна. Дарж бичихгүйн тулд зогслоо." >&2
  echo "          Устгах бол: docker exec isms-db dropdb -U odoo $DB" >&2
  exit 1
fi
docker compose stop odoo
docker exec isms-db createdb -U odoo -O odoo "$DB"
docker exec -i isms-db pg_restore -U odoo -d "$DB" --no-owner --no-acl < "$HERE/orgil_isms.dump"
docker compose run --rm --no-deps -T -u 0 --entrypoint sh odoo -c \
  "mkdir -p /var/lib/odoo/filestore && rm -rf /var/lib/odoo/filestore/$DB && tar -C /var/lib/odoo/filestore -xzf - && chown -R 100:101 /var/lib/odoo" \
  < "$HERE/filestore_orgil_isms.tar.gz"
docker compose start odoo
echo "[restore] Бэлэн: http://127.0.0.1:8069/web/login?db=$DB"
