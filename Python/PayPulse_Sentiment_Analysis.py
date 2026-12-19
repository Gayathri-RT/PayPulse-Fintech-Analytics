import pandas as pd
import pyodbc
print(pyodbc.drivers())
import nltk
from nltk.sentiment.vader import SentimentIntensityAnalyzer

def fetch_sql_server():
    conn_str = (
    "Driver={ODBC Driver 17 for SQL Server};"
    "Server=GAYATHRI\\SQLEXPRESS;"
    "Database=PayPulse_Fintech;"
    "Trusted_Connection=yes;"
    )
    conn = pyodbc.connect(conn_str)
    
    query = "SELECT * FROM dbo.Fact_CustomerReviews"
    
    df = pd.read_sql(query,conn)
    
    conn.close()
    
    return df

customer_reviews = fetch_sql_server()

print(customer_reviews.head())

sia = SentimentIntensityAnalyzer()

#CALCULATING SENTIMENT SCORES

def calculate_sentiment(review):
    sentiment = sia.polarity_scores(review)
    return sentiment['compound']


#CATEGORIZING SENTIMENT USING SCORE AND RATING

def categorize_sentiment(score,rating):
    if score > 0.05:
        if rating >= 4:
            return 'Positive'
        elif rating == 3:
            return 'Mixed Positive'
        else:
            return 'Mixed Negative'
    elif score < -0.05:
        if rating <= 2:
            return 'Negative'
        elif rating == 3:
            return 'Mixed Negative'
        else:
            return 'Mixed Positive'
    else:
        if rating >= 4:
            return 'Positive'
        elif rating <= 2:
            return 'Negative'
        else:
            return 'Neutral'

#FUCTION TO BUCKET SENTIMENT SCORES INTO RANGES

def sentiment_bucket(score):
    if score >= 0.05:
        return '0.05 to 1.0'
    elif 0.0 <= score < 0.05:
        return '0.0 to 0.049'
    elif -0.05 < score < 0.0:
        return '-0.049 to -0.001'
    else:
        return '-1.0 to -0.05'

#APPLYING SENTIMENT ANALYSIS 

customer_reviews ['SentimentScore'] = customer_reviews ['ReviewText'].apply(calculate_sentiment)

#APPLYING SENTIMENT CATEGORIZATION

customer_reviews ['SentimentCategory'] = customer_reviews.apply(
    lambda row:categorize_sentiment(row['SentimentScore'],row['Rating']),axis=1)

#APPLYING SENTIMENT BUCKETING TO SCORES

customer_reviews ['SentimentBucket'] = customer_reviews['SentimentScore'].apply(sentiment_bucket)

#Display rows

print (customer_reviews.head())

#This data frame with new columns save into csv file

customer_reviews. to_csv('Fact_CustomerReviews_SentimentAnalysis.csv',index=False)



#customer_reviews.to_csv(
    #'Fact_CustomerReviews_SentimentAnalysis.csv',
    #index=False
#)
#print(customer_reviews['SentimentCategory'].value_counts())


