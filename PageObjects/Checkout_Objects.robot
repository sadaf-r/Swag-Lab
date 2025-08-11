*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${obj_checkout_title}        //*[@class='title' and contains(text(),'Checkout: Overview')]
${obj_subtotal}             //*[text()='Price Total']/following-sibling::div[1]
${obj_orderId}              //*[contains(text(),'Payment')]/following-sibling::div[1]
${obj_taxAmt}               //div[starts-with(text(),'Tax: $')]
${obj_shippingInfo}         //*[contains(text(),'Shipping')]/following-sibling::div[1]
${obj_totalAmt}             //div[@class='summary_total_label']
${obj_finish_btn}         //button[@id='finish']
${obj_thankyou_msg}         //*[starts-with(text(),'Thank you')]
