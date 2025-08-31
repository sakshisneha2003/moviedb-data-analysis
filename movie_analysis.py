import mysql.connector
import pandas as pd
import numpy as np

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="yourpassword",
    database="movieDB"
)

movies = pd.read_sql("SELECT * FROM movies", conn)
users = pd.read_sql("SELECT * FROM users", conn)
ratings = pd.read_sql("SELECT * FROM ratings", conn)

df = ratings.merge(users, on="user_id").merge(movies, on="movie_id")

print("Merged Data:")
print(df)

top_movies = df.groupby("title")["rating"].mean().sort_values(ascending=False).head(5)
print("\n⭐ Top 5 Movies by Average Rating:\n", top_movies)

genre_ratings = df.groupby("genre")["rating"].mean()
print("\n🎭 Average Rating by Genre:\n", genre_ratings)

df["month"] = pd.to_datetime(df["rating_date"]).dt.to_period("M")
monthly_trend = df.groupby("month")["rating"].mean()
print("\n📈 Monthly Average Rating Trend:\n", monthly_trend)

active_users = df.groupby("name")["rating_id"].count().sort_values(ascending=False)
print("\n👥 Most Active Users:\n", active_users)

city_ratings = df.groupby("city")["rating"].mean()
print("\n🏙️ City-wise Average Rating:\n", city_ratings)

conn.close()
