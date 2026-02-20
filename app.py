from flask import Flask, render_template, request
import mysql.connector

app = Flask(__name__)

# Database connection
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="0125",  
    database="tourism_db"
)

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/recommend', methods=['POST'])
def recommend():
    budget = request.form['budget']
    climate = request.form['climate']
    interest = request.form['interest']

    cur = db.cursor()
    query = """
        SELECT name, location, type, climate, avg_cost, best_season, rating 
        FROM destinations
        WHERE (climate = %s OR type = %s) AND avg_cost <= %s
        ORDER BY rating DESC
    """
    cur.execute(query, (climate, interest, budget))
    results = cur.fetchall()
    cur.close()

    return render_template('results.html', results=results, budget=budget, climate=climate, interest=interest)

if __name__ == '__main__':
    app.run(debug=True)
