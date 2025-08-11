*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${obj_swagLab_heading}          //div[text()='Swag Labs']
${obj_username}                 //input[contains(@id,'user-name')]
${obj_password}                 //input[starts-with(@id,'password')]
${obj_login_btn}                //input[@name='login-button']