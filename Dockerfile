# Start from a base image: using the spark image
FROM spark:python3-java17

# permanent environment variable to add and execute spark
ENV PATH=$PATH:/opt/spark/bin 

# set the working directory to /app
WORKDIR /app

# switch to 'root' user for permission to instal; softwares
USER root

# copy the requirements.txt file
COPY requirements.txt .
# Run pip install to install the libraries
RUN pip install -r requirements.txt

# copy the entire content of your buildpoint (pipeline folder) into the /app working directory in the container.
COPY . .

# make the container listen on the host as port
EXPOSE 4040

# switch back to default user
USER spark