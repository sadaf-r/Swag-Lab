*** Settings ***
Library     SeleniumLibrary
Library     ../CustomLibrary/resource.py
Library     String

*** Variables ***
${file_path}        /Users/q12126/QK/Scripts/Webapp/excel_data.xlsx
${actualResult}

*** Keywords ***
Load Data From Excel

    ${data}     Read Excel Data    ${file_path}
    ${products}   Set Variable  ${data}[product_list]

    @{product_list}   Split String    ${products}   ,

    ${Username}     Set Variable    ${data}[Username]
    ${Password}     Set Variable    ${data}[Password]


    Set Global Variable    ${Username}
    Set Global Variable    ${Password}
    Set Global Variable    ${product_list}

    Set Global Variable    ${actualResult}      Data Loaded
