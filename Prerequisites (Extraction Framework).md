> Last updated: 2025-09-04

Before installing the framework, ensure the following are available on your system:

---

## 1. Java Development Kit (JDK 8)  
Required to compile and run the framework.

### Step I: Download JDK 8
```bash
cd ~
wget https://github.com/adoptium/temurin8-binaries/releases/download/jdk8u402-b06/OpenJDK8U-jdk_x64_linux_hotspot_8u402b06.tar.gz
```

### Step II: Extract and rename for easier use
```bash
tar -xzf OpenJDK8U-jdk_x64_linux_hotspot_8u402b06.tar.gz
mv jdk8u402-b06 jdk8
```

### Step III: Set Environment Variables
Open or create `.bashrc` in your home directory:
```bash
touch ~/.bashrc
nano ~/.bashrc
```

Add the following lines at the end:
```bash
export JAVA_HOME=$HOME/jdk8
export PATH=$JAVA_HOME/bin:$PATH
```

### Step IV: Apply changes
```bash
source ~/.bashrc
```

### Step V: Verify Java Installation
```bash
java -version
```

**Expected output:**
```
openjdk version "1.8.0_402"
```

---

## 2. Apache Maven (3.6+)  
Used for building the framework.

### Step I: Download Maven
```bash
cd ~
wget https://dlcdn.apache.org/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.tar.gz
```

### Step II: Extract and move for easy use
```bash
tar -xvzf apache-maven-3.9.6-bin.tar.gz
sudo mv apache-maven-3.9.6 /opt/maven
```

### Step III: Set Environment Variables
Add these lines to the end of `.bashrc`:
```bash
export M2_HOME=/opt/maven
export PATH=$M2_HOME/bin:$PATH
```

### Step IV: Apply changes
```bash
source ~/.bashrc
```

### Step V: Verify Maven Installation
```bash
mvn -version
```

**Expected output:**
```
Apache Maven 3.9.6
```

---

## 3. Git  
Used to clone and update the framework’s source code.

### Step I: Update Package List
```bash
sudo apt update
```

### Step II: Install Git
```bash
sudo apt install git -y
```

### Step III: Verify Git Installation
```bash
git --version
```

**Expected output:**
```
git version 2.34.1
```

### Step IV: Configure Git
Set your username and email for commits:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step V: Check configuration
```bash
git config --list
```

---

## 4. Wikipedia Dumps  
For your target language (e.g., Amharic). Dumps can be downloaded from:  
👉 [https://dumps.wikimedia.org/](https://dumps.wikimedia.org/)

**Notes:**
- Ensure `wget` is installed; otherwise:
  ```bash
  sudo apt install wget -y
  ```
- Always run:
  ```bash
  source ~/.bashrc
  ```
  after editing to apply changes immediately.

