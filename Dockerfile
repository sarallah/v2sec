FROM teddysun/xray
COPY config.json /etc/xray/config.json.tpl
CMD sh -c 'sed -e "s/PORT_HERE/${PORT:-8080}/" -e "s/UUID_HERE/${UUID}/" -e "s#WS_PATH#${WS_PATH:-/ws}#" /etc/xray/config.json.tpl > /etc/xray/config.json && xray run -c /etc/xray/config.json'