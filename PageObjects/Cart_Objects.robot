*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${obj_yourCart_title}       //*[contains(text(),'Your Cart') and @class='title']
${obj_checkout_btn}         //button[@name='checkout']
${obj_cartItem}            //div[@class='cart_item']