import mysql.connector

db_config = {
    'user': 'u550865904_GreekAdmin',
    'password': 'Ve!QZ9Sc4tn7ub2M3PiYm$sg',
    'host': 'srv929.hstgr.io',
    'database': 'u550865904_GreekDB',
    'port': 3306,
}

try:
    conn = mysql.connector.connect(**db_config)
    if conn.is_connected():
        print('Connected to MySQL database')
    conn.close()
except mysql.connector.Error as err:
    print(f"Error: {err}")
