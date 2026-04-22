*** Settings ***
Library    Browser

*** Test Cases ***
SauceDemo Login Add Item And Verify Cart Badge
    New Browser    chromium    headless=false
    New Context
    New Page    https://saucedemo.com
    Fill Text    id=user-name    standard_user
    Fill Text    id=password    secret_sauce
    Click    id=login-button
    Click    id=add-to-cart-sauce-labs-backpack
    ${CART_BADGE}=    Get Text    .shopping_cart_badge
    Should Be Equal As Strings    ${CART_BADGE}    1
    Close Browser
