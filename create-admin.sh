docker compose -f docker-compose.prod.yml exec -T api \
node dist/cli/create-school.js \
  --name "PondokHub" \
  --slug "pondokhub" \
  --timezone "Asia/Jakarta" \
  --modules "core,blog,ppdb" \
  --admin-email "admin@pondokhub.com" \
  --admin-name "Administrator" \
  --custom-domain "sekolah.edosan.my.id"