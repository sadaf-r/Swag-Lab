*** Settings ***
Library    OperatingSystem
Library    Collections
Library    String
Library     SeleniumLibrary
Library     resource.py


*** Variables ***
${screenshotDir}    /Users/q12126/QK/Scripts/log
${count}        0

*** Keywords ***
Take Screenshot
    [Arguments]     ${name}
    ${count}    Evaluate        ${count} + 1
    Set Global Variable         ${count}
    ${count}    Evaluate        format(${count}, '05d')
    Capture Page Screenshot     ${screenshotDir}//${count}_${name}.png

Mask Value
    [Arguments]     ${value}
    ${value}    Remove String    ${value}   $
    ${value}    Strip String    ${value}
    ${value}    Convert To Number   ${value}
    RETURN  ${value}






