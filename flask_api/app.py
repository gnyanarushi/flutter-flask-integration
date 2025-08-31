from flask import Flask , request 
from flask_cors import CORS
app = Flask(__name__)
CORS(app)
@app.route("/api/char" , methods = ['GET'])
def return_ascii():    
    character = str(request.args['query'])
    
    return {"ascii_value" : ord(character)}
    
@app.route("/api/num" , methods = ['GET'])
def return_character():    
    number = int(request.args['query'])
    
    return {"ascii_character" : chr(number)}
    

if __name__ == "__main__":
    app.run()

