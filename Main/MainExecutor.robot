*** Settings ***
Library     SeleniumLibrary
Resource    ../Pages/Login.robot
Resource    ../Pages/ProductSelection.robot
Resource    ../Pages/Cart.robot
Resource    ../Pages/PersonalInfo.robot
Resource    ../Pages/Checkout.robot
Resource    ../Pages/Read_Data.robot


Test Teardown       Close Browser

*** Variables ***


*** Test Cases ***
Executor
    Load Data From Excel
    Login
    Add Products to Cart
    Your Cart
    Add Personal Information
    Checkout


