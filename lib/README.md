
# Lib Folder Structure 

The provided README file offers a clear and concise overview of the project's directory structure, helping developers and collaborators understand how the project is organized and where to find specific components. Here's an explanation of each section.

## models
##### Contains data models for various entities in the app.
        user.dart
        user.g.dart: Auto Generated code related to the user model.
        item.dart
        review.dart
        category.dart
        subcategory.dart
        ads.dart
        extra.dart
        variation.dart

## generated
##### Contains generated code or assets.
        assets.dart

## utils
##### Houses utility classes and functions.
        app_colors.dart: Defines the color palette used in the app.
        screen_utils.dart: Provides utilities for handling screen sizes.

## components
##### Holds reusable UI components and widgets used across multiple screens.
        header.dart
        app_bar_cart_icon.dart
        app_bar_search_bar.dart
        subcategory_circular_card.dart
        star_rating.dart
        item_card.dart
        button.dart

## services
##### Contains classes responsible for handling data retrieval and manipulation.
        ads_service.dart
        review_service.dart
        category_service.dart
        user_service.dart
        subcategory_service.dart
        item_service.dart

## screens
##### Organizes different screens of the app.

        user:Contains screens related to user profiles and settings.
            components: Contains components specifically related to the screens within the user directory. 
                        These components are meant to be used within user-related screens.
                validate_account_card.dart
            sections: Organizes sections of the post_login_user_screen.
                validation_alert_list.dart
                personal_details.dart
                user_screen_header.dart
                route_list.dart
            pre_login_user_screen.dart
            post_login_user_screen.dart

        home: Contains the home screen and it's parts.
            components: Contains components specifically related to the screens within the home directory. 
                        These components are meant to be used within the home-related screens.
                ads_carousel_item.dart
                subcategory_card.dart
                category_carousel.dart
            sections: Organizes sections of the home screen.
                custom_search_bar.dart
                best_deals.dart
                three_categories.dart
                subcategories_carousel.dart
                ads_carousel.dart
            home_screen.dart

        item: Contains screens related to item details.
            components: Contains components specifically related to the screens within the item directory. 
                        These components are meant to be used within item-related screens.
                variation_radio_group.dart
                review_card.dart
                dropdown_card.dart
            sections: Organizes sections of the item screen.
                extra_info.dart
                item_info.dart
                similar_items_carousel.dart
                variation_list.dart
                image_carousel.dart
                reviews.dart
            item_screen.dart

        ###category: Contains screens related to category and subcategory displays.
            subcategory_screen.dart
            category_screen.dart
            components: Components related to category and subcategory displays. 
                        These components are meant to be used within category-related screens.
                category_side_bar_card.dart

        cart: Contains screens related to the shopping cart.
            cart_screen.dart

        auth: Contains screens related to user authentication and registration. 
            login_screen.dart
            signup_screen1.dart
            reset_password_screen1.dart
            validation_screen.dart
            signup_screen0.dart
            reset_password_screen0.dart
            components: Components related to user authentication. 
                        These components are meant to be used within auth-related screens.
                email_from_field.dart
                custom_dropdown_form_field.dart
                email_phone_number_form_field.dart
                name_form_field.dart
                password_form_field.dart
                phone_form_field.dart
        main_layout_screen.dart 
        spalsh_screen.dart
## main.dart
##### The main entry point of the Flutter app.

# Summary

This organized folder structure promotes code modularity and maintainability by separating concerns and grouping related components together. It allows for easy navigation and collaboration among team members working on different parts of the app.
