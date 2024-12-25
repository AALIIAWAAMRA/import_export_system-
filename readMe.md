# Crash Guide to Start an Import-Export Project with Maven and JDK 23

## Introduction
In this Guide, we will learn how to set up and start an import-export project using **VSCode**, **Maven**, and **JDK 23.0.1**. We'll cover the basic requirements, environment setup, and steps to start the project, along with any other relevant information.

## Requirements
Before starting, make sure you have the following tools installed on your system:

### 1. Text Editor: **VSCode**
- **VSCode** is a powerful and lightweight editor suitable for Java and Maven projects. 
you  can use any  other devalpoment enveriment such as netbains or eclpise ...

### 2. Package Manager: **Maven**
- **Maven** is a build automation tool for Java projects that helps manage project dependencies and builds. 
  - Install **Maven version 3.9.9** from [Maven Download](https://maven.apache.org/download.cgi).

### 3. Java Development Kit (JDK): **JDK 23.0.1**
- **JDK 23.0.1** is the version we will use for this project. You can download it from [JDK 23 Download](https://jdk.java.net/23/).

## Setting Up the Environment
Follow these steps to set up your development environment.

### 1. Install **VSCode**:
- Download **VSCode** from the official site: [VSCode Download](https://code.visualstudio.com/).
- Once installed, add the **Java Extension Pack** in VSCode to make Java development easier.

### 2. Install **Maven**:
- Download **Maven version 3.9.9** from the official site.
- After installation, add Maven’s `bin` directory to your system’s **PATH**.
  - On **Windows**:
    1. Go to **Control Panel** > **System** > **Advanced system settings**.
    2. Click on **Environment Variables**.
    3. Under **System Variables**, select **Path** and click **Edit**.
    4. Add the path to Maven’s `bin` directory (e.g., `C:\Program Files\Apache\apache-maven-3.9.9\bin`).



### 3. Install **JDK 23.0.1**:
- Download and install **JDK 23.0.1** from the official site.
- Make sure to add the **JAVA_HOME** environment variable to your **PATH**:
  - On **Windows**:
    1. Go to **Control Panel** > **System** > **Advanced system settings**.
    2. Click **Environment Variables**.
    3. Under **System Variables**, click **New** and add:
       - Variable name: `JAVA_HOME`
       - Variable value: The JDK installation path (e.g., `C:\Program Files\Java\jdk-23.0.1`).
  - On **Linux** or **Mac**:
    ```bash
    export JAVA_HOME=/path/to/jdk-23.0.1
    export PATH=$JAVA_HOME/bin:$PATH
    ```

## Starting the Project Step by Step

### 1. Create a New Maven Project
To create a new Maven project, open the terminal in **VSCode** and run the following command:
```bash
mvn archetype:generate -DgroupId=com.example -DartifactId=import-export-project -DarchetypeArtifactId=maven-archetype-quickstart -DinteractiveMode=false
```
### 2. run the project using the next cmd 
```bash
mvn javafx:run
```
it is neccey to run this above cmonde 
```bash
mvn clean #for delete all .class file in the targete package
mvn compile #for compile the project 
```


## 3. important poinet 
don't be affraide about the dependecies such as javaFX jar files or any othe lib like font awoswome because when ypui inserated in the pom.xml file (package.json in node)  maven will atomaticlly download it and build the projet .
my allah bless you deves

# authoer : boulhamhe lahcen nidhal 

