WITH s AS (SELECT COUNT(username) AS number_of_users, country, region, signup_date 
FROM  [mobile_app_performance_analysis].[dbo].[users]
GROUP BY country, region, signup_date)


SELECT s.region, 
       s.country, 
       s.signup_date,
       AVG(post_likes) AS avg_likes, 
       AVG(post_comments) AS avg_cmts, 
       AVG(post_shares) AS avg_shares, 
       ROUND(AVG(watch_time_seconds),2) AS avg_watch_time, 
       ROUND(AVG(session_duration_minutes), 2)
       AS avg_session_durations,
       COUNT(DISTINCT username) AS count_account_type,
       subscription_type,
       p.content_type, 
       ROUND(AVG(p.caption_length), 2) AS avg_caption_length, 
       AVG(p.hashtags_count) AS avg_hashtags_count, 
       AVG(p.views) AS avg_views,
       u.username, 
       u.full_name,
       following_count, 
       followers_count,
       is_sponsored
FROM  [mobile_app_performance_analysis].[dbo].[users] AS u
LEFT JOIN [mobile_app_performance_analysis].[dbo].[engagements] AS e
ON u.user_id = e.user_id
JOIN s 
ON s.country = u.country AND s.region = u.region
LEFT JOIN [mobile_app_performance_analysis].[dbo].[posts] AS p
ON u.user_id = p.user_id 
WHERE u.subscription_type IS NOT NULL AND p.content_type IS NOT NULL AND (followers_count - following_count) > 10000
GROUP BY s.country, s.region, u.subscription_type, s.signup_date, p.content_type, u.username, u.full_name, following_count, 
       followers_count,
       is_sponsored
ORDER BY s.signup_date, u.full_name;

