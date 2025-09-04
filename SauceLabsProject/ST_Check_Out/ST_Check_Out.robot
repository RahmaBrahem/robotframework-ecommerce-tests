# Copyright (c) 2025 RahmaBrahem
# Licensed under the MIT License.
# See the LICENSE file in the project root for license information.
*** Settings ***
Library    SeleniumLibrary
Metadata    Author    Rahma
Resource    ../ST_Add_To_Cart/Function/function.robot
Resource    ../ST_Connexion/Function/function.robot
Resource    ./Function/function.robot

*** Test Cases ***   
Se connecter
    Ouvrir le navigateur
    Login User    ${valid_user_standard}    ${passwordGeneral}
Remplir le panier 
    Add To Cart
Consulter le panier 
    Go To Cart
Faire le Checkout 
    Go To Checkout Page
    Fill Out The Checkout Form    ${firstName_value}    ${lastName_value}    ${postalCode_value}
    Submit
    Verify Finishing Checkout