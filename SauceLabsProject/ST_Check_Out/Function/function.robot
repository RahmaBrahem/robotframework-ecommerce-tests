# Copyright (c) 2025 RahmaBrahem
# Licensed under the MIT License.
# See the LICENSE file in the project root for license information.
*** Settings ***
Library    SeleniumLibrary
Resource    ../../ST_Add_To_Cart/Variables/variables.robot
Resource    ../Variables/variables.robot

*** Keywords ***
Go To Cart
    Click Element    ${number_article_added}
    Element Should Be Visible    ${page_title}
Go To Checkout Page
    Click Button    ${checkout_button}
Fill Out The Checkout Form
    [Arguments]    ${firstName}    ${lastName}    ${postalCode}
    Wait Until Element Is Visible    ${champ_firstName}
    Input Text    ${champ_firstName}    ${firstName}
    Input Text    ${champ_lastName}    ${lastName}
    Input Text    ${champ_postalCode}    ${postalCode}
Submit
    Click Element    ${continue_button}
    Wait Until Element Is Visible    ${newPage_title}    10s
    Element Should Be Visible    ${newPage_title}
    Click Button    ${finish_button}
Verify Finishing Checkout
    Wait Until Page Contains    Thank you for your order!    10s
    Page Should Contain    Thank you for your order!