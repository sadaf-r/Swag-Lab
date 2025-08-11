*** Settings ***
Library     SeleniumLibrary
Library    FakerLibrary
Resource    ../CustomLibrary/Common.robot
Resource    ../PageObjects/ProductSelection_Objects.robot
Library     ../CustomLibrary/resource.py


*** Variables ***


*** Keywords ***
Add Products to Cart
    TRY
        ${product_count}    Get Length    ${product_list}
        ${total_price}      Set Variable    ${0}

        Set Global Variable    ${product_count}

        Wait Until Page Contains Element    ${obj_products_title}   timeout=7s
        Take Screenshot    products

        FOR    ${counter}    IN RANGE    0    ${product_count}
            Log    ${counter}
            Wait Until Element Is Visible    //*[contains(text(),'${product_list}[${counter}]')]/ancestor::div[@class='inventory_item_label']/following-sibling::div//button
            Click Element    //*[contains(text(),'${product_list}[${counter}]')]/ancestor::div[@class='inventory_item_label']/following-sibling::div//button
            Sleep    0.2s

            ${product_price}    Get Text    //*[contains(text(),'${product_list}[${counter}]')]/ancestor::div[@class='inventory_item_label']/following-sibling::div//div
            ${product_price}    Mask Value    ${product_price}
            ${total_price}   Evaluate    ${total_price}+${product_price}
        END
        Set Global Variable    ${total_price}
        Take Screenshot    products_selected

        Wait Until Element Is Visible    ${obj_cart_btn}
        Click Element    ${obj_cart_btn}

        ${actualResult}     Catenate    ${actualResult}     | Product_selection Successful
        Set Global Variable    ${actualResult}

    EXCEPT    AS   ${error_msg}
        Set Failed Actual Result and VP   Product_selection    ${error_msg}
    END



