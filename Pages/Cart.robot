*** Settings ***
Library     SeleniumLibrary
Library    FakerLibrary
Resource    ../CustomLibrary/Common.robot
Resource    ../PageObjects/Cart_Objects.robot

*** Variables ***


*** Keywords ***
Your Cart
    TRY
        Wait Until Page Contains Element    ${obj_yourCart_title}    timeout=7s
        Take Screenshot    cart

        Check Your Cart
        
        Wait Until Element Is Visible    ${obj_checkout_btn}
        Click Element    ${obj_checkout_btn}
        Sleep    0.2s

       ${actualResult}     Catenate    ${actualResult}     | Cart Check Successful
       Set Global Variable    ${actualResult}

    EXCEPT  AS  ${error_msg}
        Set Failed Actual Result and VP   Cart Check   ${error_msg}
    END



Check Your Cart

    ${item_count}   Get Element Count    ${obj_cartItem}
    ${total_amount}  Set Variable    ${0}

    IF    ${item_count} == ${product_count}
        ${Index}    Set Variable    0
         FOR    ${counter}    IN RANGE    0    ${item_count}

              ${Index}   Evaluate    ${Index}+1

              ${product_name}   Get Text   (//div[@class='cart_item']//a/div)[${Index}]

              ${status}     Run Keyword And Return Status    Should Contain    ${product_name}    ${product_list}[${counter}]
              IF    ${status} == ${True}
                  ${product_amount}      Get Text    //*[contains(text(),'${product_list}[${counter}]')]/parent::a/following-sibling::div[2]/div
                  ${product_amount}    Mask Value   ${product_amount}
                  ${total_amount}   Evaluate    ${total_amount}+${product_amount}
              ELSE
                   Fail
              END

         END
         Set Global Variable    ${total_amount}
         Should Be Equal As Numbers    ${total_amount}    ${total_price}

    ELSE
        Fail
    END
