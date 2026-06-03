# Zuno App Growth and Engagement Performance Analysis
This data analysis project is to investigate the performance of a fictional social media app called Zuno. Zuno is a social media platform providing users with different features such as posting text-form blogs, videos, stories or livestream, and facilitating mediated interactions between users and also creativities. 
## Description of the project
### Tools used: SQL, Power BI

The project aims to investigate the performance of activities on Zuno from different angles, for example, performance across regions, subscription types, content types and active users (influencers)
The dataset consists of three tables: users, engagements and posts. All tables were imported to Microsoft SQL Server for data analysis. Then, the query results were imported to Power BI for visualization. 
SOCIAL MEDIA MOBILE APP DATASET

1. users.csv
- user_id (Primary Key)
- username
- full_name
- email
- gender
- age
- country
- region
- platform
- device_type
- subscription_type
- followers_count
- following_count
- signup_date

2. engagements.csv
- engagement_id (Primary Key)
- user_id (Foreign Key -> users.user_id)
- content_type
- post_likes
- post_comments
- post_shares
- watch_time_seconds
- session_duration_minutes
- engagement_date
- app_version

3. posts.csv
- post_id (Primary Key)
- user_id (Foreign Key -> users.user_id)
- content_type
- caption_length
- hashtags_count
- views
- post_created_at
- is_sponsored

## Visualization
![Screenshot of the Power BI dashboard.](https://github.com/phamhamy122-beep/Social-media-mobile-app-analysis/blob/master/Dashboard%20Screenshot.png)
Please download the .pbix file to view the dashboard. 

