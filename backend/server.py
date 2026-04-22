from flask import Flask, request, jsonify
import sqlite3

app = Flask(__name__)

# إنشاء قاعدة البيانات وإنشاء جدول إذا لم يكن موجودًا
def init_db():
    conn = sqlite3.connect('users.db')
    cursor = conn.cursor()
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id TEXT UNIQUE NOT NULL,
            name TEXT NOT NULL
        )
    ''')
    conn.commit()
    conn.close()

init_db()  # إنشاء القاعدة عند تشغيل السيرفر

@app.route('/register', methods=['POST'])
def register():
    data = request.json
    name = data.get('name')
    user_id = data.get('user_id')

    if not name or not user_id:
        return jsonify({'error': 'Missing name or user_id'}), 400

    try:
        conn = sqlite3.connect('users.db')
        cursor = conn.cursor()
        cursor.execute('INSERT INTO users (user_id, name) VALUES (?, ?)', (user_id, name))
        conn.commit()
        conn.close()
        return jsonify({'message': 'User registered successfully'}), 201
    except sqlite3.IntegrityError:
        return jsonify({'error': 'User ID already exists'}), 409

if __name__ == '__main__':
    app.run(host="0.0.0.0", port=5000, debug=True)
