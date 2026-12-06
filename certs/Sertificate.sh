openssl req -x509 -sha256 -days 1825 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -keyout root.key -out root.crt -subj "/C=RU/ST=Habarovsk/L=Habarovsk/O=Learn/OU=Test/CN=Root_CA"
openssl req -new -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout static_cert.key -out static_cert.csr -subj "/C=RU/ST=Habarovsk/L=Habarovsk/O=Learn/OU=Test/CN=static.learn"
cat > static.cnf <<EOF
subjectAltName=DNS:static.learn.edu
basicConstraints=critical,CA:FALSE
extendedKeyUsage=serverAuth
EOF
openssl x509 -req -in static_cert.csr -CA root.crt -CAkey root.key -CAcreateserial -out static_cert.crt -days 365 -sha256 -extfile static.cnf
openssl req -new -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout python_cert.key -out python_cert.csr -subj "/C=RU/ST=Habarovsk/L=Habarovsk/O=Learn/OU=Test/CN=python.learn"
cat > python.cnf <<EOF
subjectAltName=DNS:python.learn.edu
basicConstraints=critical,CA:FALSE
extendedKeyUsage=serverAuth
EOF
openssl x509 -req -in python_cert.csr -CA root.crt -CAkey root.key -CAcreateserial -out python_cert.crt -days 365 -sha256 -extfile python.cnf
openssl req -new -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout fastapi_cert.key -out fastapi_cert.csr -subj "/C=RU/ST=Habarovsk/L=Habarovsk/O=Learn/OU=Test/CN=fastapi.learn"
cat > fastapi.cnf <<EOF
subjectAltName=DNS:fastapi.learn.edu
basicConstraints=critical,CA:FALSE
extendedKeyUsage=serverAuth
EOF
openssl x509 -req -in fastapi_cert.csr -CA root.crt -CAkey root.key -CAcreateserial -out fastapi_cert.crt -days 365 -sha256 -extfile fastapi.cnf