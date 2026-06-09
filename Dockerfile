FROM node:20-alpine

# Create a project folder 
WORKDIR /app

# copy package.json  
COPY package*.json ./

# Install dependencies
RUN npm install

# copy all files to the container all the source code 
COPY . . 

# Build Application 
# RUN npm run build

EXPOSE 8080

# Start the application 
CMD ["npm", "start"]

