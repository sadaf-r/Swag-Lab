*** Settings ***
Library     SeleniumLibrary
Library    FakerLibrary
Resource    ../CustomLibrary/Common.robot
Resource    ../PageObjects/Login_Objects.robot

*** Variables ***
${url}              https://www.saucedemo.com/
${Browser}          chrome

*** Keywords ***
Login
    TRY
        Open Browser    ${url}    browser=${Browser}
        Maximize Browser Window
        Wait Until Page Contains Element    ${obj_swagLab_heading}

        Input Text    ${obj_username}     ${Username}
        Sleep    0.2s
        Input Password    ${obj_password}      ${Password}
        Sleep    0.2s
        Click Element    ${obj_login_btn}
        Take Screenshot    login

#        ${status}   Run Keyword And Return Status    Alert Should Be Present
#        IF    ${status} == ${True}
#             Handle Alert   ACCEPT
#        END
        Sleep    5s

        ${actualResult}     Catenate    ${actualResult}     | Login Successful
        Set Global Variable    ${actualResult}

    EXCEPT    AS   ${error_msg}
        Set Failed Actual Result and VP   Login    ${error_msg}
    END


    


