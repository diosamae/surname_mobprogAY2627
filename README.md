# Laboratory Activity 3

## Project Overview

For this laboratory activity, I enhanced my previous Flutter application by adding a Profile screen and integrating reusable widgets to improve the application's structure and user interface.

The Profile screen includes a profile picture, cover photo, name, followers and following information, Follow and Message buttons, and three tabs: Posts, About, and Photos. I also implemented reusable widgets such as CustomImage, CustomInfo, and NewsfeedCard to make the application more organized and maintainable.

## How I Integrated the Widgets into Another Screen

I integrated reusable widgets into the Profile screen by importing their respective Dart files and calling them inside the screen's widget tree.

- **CustomImage** – Used to display images from local assets or network URLs. It also provides a fallback display when an image cannot be loaded.
- **CustomInfo** – Used in the About tab to display profile information such as work, education, hobbies, and other personal details.
- **NewsfeedCard** – Reused from the Newsfeed screen to display posts in the Posts tab of the Profile screen.
- **GridView** – Used in the Photos tab to arrange images in a two-column grid layout.

By reusing these widgets, I avoided writing the same code repeatedly and made the application easier to organize and update.

## Challenges Encountered and How I Solved Them

One of the challenges I encountered was integrating reusable widgets into the Profile screen while making sure that their properties and layouts worked correctly. I also experienced issues with image loading and organizing the code into separate Dart files.

To solve these problems, I checked the imports, constructor parameters, and widget structures to make sure that each component was properly connected. I also used error handling for images so that a placeholder would appear if an image could not be loaded. I tested the application after making the changes to ensure that the Profile screen and its tabs worked properly.

## Conclusion

Through this activity, I learned how to create and reuse custom Flutter widgets and integrate them into different screens. I also improved my understanding of widget composition, code organization, and layouts using TabBar, TabBarView, and GridView.

Overall, this activity helped me understand how reusable widgets make Flutter applications more organized, consistent, and easier to maintain.

## New Feature