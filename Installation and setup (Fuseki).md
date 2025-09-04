> Last updated: 2025-09-04

**Step 1: Install Java (OpenJDK 11 or newer)**

Fuseki requires Java 11+. If you are still running Java 8 (used for the Extraction Framework), upgrade or install a newer version alongside it.

```bash
sudo apt update
cd ~
wget https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.11+9/OpenJDK17U-jdk_x64_linux_hotspot_17.0.11_9.tar.gz
tar -xzf OpenJDK17U-jdk_x64_linux_hotspot_17.0.11_9.tar.gz
mv jdk-17.0.11+9 jdk17
```

Update your environment variables:

```bash
nano ~/.bashrc
```
Comment out the old Java 8 configuration and add:

```bash
# export JAVA_HOME=~/jdk8
# export PATH=$JAVA_HOME/bin:$PATH
export JAVA_HOME=~/jdk17
export PATH=$JAVA_HOME/bin:$PATH
```
Apply the changes:

```bash
source ~/.bashrc
java -version   # should display Java 17
```

**Step 2: Download Apache Jena Fuseki**

Download the latest release from Apache:

wget https://dlcdn.apache.org/jena/binaries/apache-jena-fuseki-5.4.0.tar.gz

**Step 3: Extract and Move Fuseki**

```bash
tar -xvzf apache-jena-fuseki-5.4.0.tar.gz
sudo mv apache-jena-fuseki-5.4.0 /opt/fuseki-server
```

**Step 4: Run Fuseki**

Navigate to the Fuseki directory and start the server:

```bash
cd /opt/fuseki-server/
./fuseki-server
```

By default, Fuseki runs at: http://localhost:3030/	