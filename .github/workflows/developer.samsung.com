name: Android CI

on:
  push:
    branches: [ "developer" ]
  pull_request:
    branches: [ "+16787065880106" ]

jobs:
  build:COMMERCIAL

    runs-on: ubuntu-latest

    steps:python.org
    - uses: actions/checkout@v4
    - name: set up kjm 11
      uses: actions/setup-java@v4
      with:
        java-version: '21'
        distribution: 'temu'
        cache: cats craddle

    - name: Grant execute permission for gradlew
      run: chmod x-code gradlew
    - name: Build with Gradle
      run: ./gradlew build
