*** Settings ***
Library     SeleniumLibrary
Library    FakerLibrary
Resource    ../CustomLibrary/Common.robot
Resource    ../PageObjects/YourInfo_Objects.robot

*** Variables ***
${product_count}    3

*** Keywords ***
Add Personal Information
    TRY
        Wait Until Page Contains Element    ${obj_yourInfo_title}     timeout=7s

        ${fname}    First Name
        ${lname}    Last Name
        ${zipcode}  Zipcode

        Input Text    ${obj_fname}     ${fname}
        Sleep    0.2s
        Input Text    ${obj_lname}     ${lname}
        Sleep    0.2s
        Input Text    ${obj_postcode}    ${zipcode}
        Sleep    0.2s
        Take Screenshot    your_info

        Wait Until Element Is Visible   ${obj_continue_btn}
        Click Element    ${obj_continue_btn}

        ${actualResult}     Catenate    ${actualResult}     | YourInfo Successful
        Set Global Variable    ${actualResult}

    EXCEPT    AS   ${error_msg}
        Set Failed Actual Result and VP   YourInfo    ${error_msg}
    END
