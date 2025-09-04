# Copyright (c) 2025 RahmaBrahem
# Licensed under the MIT License.
# See the LICENSE file in the project root for license information.
*** Settings ***
Documentation    code factorisé 
Library    SeleniumLibrary
Library    Collections
Resource    ../Variables/variables.robot

*** Keywords ***
Filtrer les prix low to high
    Click Element    ${filtre_product}
    Select From List By Label    ${filtre_product}    Price (low to high)
    ${prices}    Create List
    ${elements}    Get WebElements    ${product_prices}
    FOR    ${element}    IN    @{elements}
        ${text}    Get Text    ${element}
        ${price}    Convert To Number    ${text.replace("$", "")}
        Append To List    ${prices}    ${price}   
        
    END

    ${sorted_prices}    Copy List    ${prices} 
    Sort List    ${sorted_prices}
    Lists Should Be Equal    ${prices}    ${sorted_prices}
    Log    "Les produits sont triés par prix croissant."

Add To Cart
    Wait Until Element Is Visible    ${add_to_cart_button}
    Click Button    ${add_to_cart_button}
    Wait Until Element Is Visible    ${number_article_added}
    ${nombre_des_articles_affichés}    Get Text    ${number_article_added}
    Should Be Equal As Strings    ${nombre_des_articles_affichés}    1