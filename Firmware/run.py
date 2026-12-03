import sqlite3
from pathlib import Path
from flask import Flask, jsonify, request, render_template

ROOT=Path(__file__).resolve().parent
DB=ROOT.parent/'Database'/'vestra_catalogue.sqlite3'
app=Flask(__name__,template_folder=str(ROOT/'templates'),static_folder=str(ROOT/'static'))

def db():
    con=sqlite3.connect(DB); con.row_factory=sqlite3.Row
    con.execute('CREATE TABLE IF NOT EXISTS products (id INTEGER PRIMARY KEY AUTOINCREMENT, product_id TEXT UNIQUE NOT NULL, name TEXT NOT NULL, price REAL DEFAULT 0, category TEXT DEFAULT "top", colour TEXT DEFAULT "", size TEXT DEFAULT "", image_path TEXT DEFAULT "", published INTEGER DEFAULT 1, stock INTEGER DEFAULT 0)'); con.commit(); return con

@app.get('/')
def index(): return render_template('index.html')
@app.get('/api/products')
def products():
    con=db(); rows=[dict(x) for x in con.execute('SELECT * FROM products ORDER BY id DESC')]; con.close(); return jsonify(rows)
@app.post('/api/products')
def create():
    p=request.get_json(force=True); con=db()
    try:
        con.execute('INSERT INTO products(product_id,name,price,category,colour,size,image_path,published,stock) VALUES(?,?,?,?,?,?,?,?,?)',(p['product_id'],p['name'],p.get('price',0),p.get('category','top'),p.get('colour',''),p.get('size',''),p.get('image_path',''),int(p.get('published',1)),int(p.get('stock',0)))); con.commit()
    except sqlite3.IntegrityError:return jsonify({'error':'product_id_exists'}),409
    finally: con.close()
    return jsonify({'ok':True})
@app.delete('/api/products/<int:pid>')
def delete(pid):
    con=db(); con.execute('DELETE FROM products WHERE id=?',(pid,)); con.commit(); con.close(); return jsonify({'ok':True})
@app.get('/api/catalogue')
def catalogue():
    con=db(); rows=[dict(x) for x in con.execute('SELECT * FROM products WHERE published=1 AND stock>0')]; con.close(); return jsonify({'version':1,'products':rows})
if __name__=='__main__': app.run(host='127.0.0.1',port=5001,debug=False)
