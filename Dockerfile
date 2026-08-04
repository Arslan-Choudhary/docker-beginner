FROM node:latest

COPY index.js /home/app/index.js
COPY package.json /home/app/package.json

# COPY . /home/app

WORKDIR /home/app

RUN npm install

EXPOSE 9000

CMD [ "node", "index" ]

# docker build -t mynodeapp .
# docker run -p 3000:9000 mynodeapp


# to push on hub.docker.com
# docker build -t arslandaira/mynodeapp .
# docker push arslandaira/mynodeapp

# docker pull arslandaira/mynodeapp
# >docker run -it -p 3000:9000 arslandaira/mynodeapp

# docker run -it [image id or image tag] [cmd]
# docker run -it arslan/posts sh
# create and start container, but also override the default command

# docker exec -it [container id] [cmd]
# docker exec -it c190dded932c sh
# execute the given command in a running container
