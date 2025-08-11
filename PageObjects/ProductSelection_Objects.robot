*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${obj_products_title}        //*[@class='title' and text()='Products']
${obj_cart_btn}             //div[@class='shopping_cart_container']//child::a