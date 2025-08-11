*** Settings ***
Library     SeleniumLibrary
Library    FakerLibrary
Resource    ../CustomLibrary/Common.robot
Resource    Cart.robot
Resource    ../PageObjects/Checkout_Objects.robot

*** Variables ***
${product_count}    3

*** Keywords ***
Checkout
    TRY
        Wait Until Page Contains Element   ${obj_checkout_title}    timeout=7s
        Take Screenshot    checkout_page

        Check Your Cart
        
        Execute Javascript    window.scrollBy(300, 300);
        Sleep    0.2s
        Take Screenshot    summary

        ${subtotal}     Get Text    ${obj_subtotal}
        ${subtotal}     Remove String  ${subtotal}      Item total:
        ${subtotal}     Mask Value   ${subtotal}

        ${order_id}     Get Text    ${obj_orderId}

        ${tax_amount}   Get Text    ${obj_taxAmt}
        ${tax_amount}   Remove String    ${tax_amount}  Tax: 
        ${tax_amount}   Mask Value    ${tax_amount}

        ${shipping_info}    Get Text    ${obj_shippingInfo}

        ${taxPlusSubtotal}   Evaluate    ${subtotal}+${tax_amount}

        ${total}    Get Text    ${obj_totalAmt}
        ${total}    Remove String   ${total}  Total:
        ${total}    Mask Value    ${total}

        Should Be Equal As Numbers    ${subtotal}    ${total_amount}
        Should Be Equal As Numbers    ${total}     ${taxPlusSubtotal}

        Wait Until Element Is Visible    ${obj_finish_btn}
        Click Element    ${obj_finish_btn}

        Wait Until Page Contains Element    ${obj_thankyou_msg}    timeout=7s
        Take Screenshot    order_placed

        ${actualResult}     Catenate    ${actualResult}     | Checkout Successful
        Set Global Variable    ${actualResult}

    EXCEPT  AS  ${error_msg}
        Set Failed Actual Result and VP   Checkout   ${error_msg}
    END



