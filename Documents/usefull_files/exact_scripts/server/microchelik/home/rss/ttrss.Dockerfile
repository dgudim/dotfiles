FROM supahgreg/tt-rss:latest

# af_psql_trgm: look back 5 days
RUN f=/src/tt-rss/plugins/af_psql_trgm/init.php \
 && grep -q "interval '1 day'" "$f" \
 && sed -i "s/interval '1 day'/interval '5 days'/" "$f"
