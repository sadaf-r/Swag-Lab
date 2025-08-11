*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${obj_yourInfo_title}       //*[contains(text(),'Your Information')]
${obj_fname}                //input[@id='first-name']
${obj_lname}                //input[@id='last-name']
${obj_postcode}             //input[@id='postal-code']
${obj_continue_btn}          //input[@value='Continue' and @type='submit']
