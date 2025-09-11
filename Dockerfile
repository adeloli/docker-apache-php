FROM scratch

COPY . /

ARG USERNAME=usuario
ARG PASSWORD=usuaria

RUN apt-get update && \
    apt-get install -y apache2 php libapache2-mod-php sudo && \
    apt-get clean && \
    useradd -m -s /bin/bash $USERNAME && \
    echo "$USERNAME:$PASSWORD" | chpasswd && \
    adduser $USERNAME sudo

COPY index.php /var/www/html/index.php

EXPOSE 80

CMD ["apachectl", "-D", "FOREGROUND"]
