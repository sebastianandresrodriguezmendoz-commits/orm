import json
import os
import sys
import urllib.request
import urllib.error

API_BASE = "http://localhost:5000"

def post_data(ruta, items):
    url = f"{API_BASE}{ruta}"
    cargados = 0
    for item in items:
        data = json.dumps(item).encode("utf-8")
        req = urllib.request.Request(url, data=data, headers={"Content-Type": "application/json"}, method="POST")
        try:
            with urllib.request.urlopen(req) as resp:
                if resp.status in (200, 201):
                    cargados += 1
        except urllib.error.HTTPError as e:
            print(f"Error {e.code} cargando en {ruta}: {e.read().decode('utf-8', errors='ignore')}")
        except Exception as e:
            print(f"Error de conexión cargando en {ruta}: {e}")
    print(f":: {ruta}: {cargados} registros cargados")

def main():
    base_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    data_dir = os.path.join(base_dir, "backend", "Data")
    
    cat_file = os.path.join(data_dir, "Data_categorias.txt")
    prod_file = os.path.join(data_dir, "Data_productos.txt")
    entra_file = os.path.join(data_dir, "Data_entradas.txt")
    
    if not os.path.exists(cat_file) or not os.path.exists(prod_file) or not os.path.exists(entra_file):
        print("Archivos de datos no encontrados en backend/Data/")
        sys.exit(1)
        
    with open(cat_file, "r", encoding="utf-8") as f:
        categorias = json.load(f)
    with open(prod_file, "r", encoding="utf-8") as f:
        productos = json.load(f)
    with open(entra_file, "r", encoding="utf-8") as f:
        entradas = json.load(f)
        
    print("Iniciando carga de datos...")
    post_data("/categorias", categorias)
    post_data("/products", productos)
    post_data("/entradas", entradas)
    print("Carga finalizada.")

if __name__ == "__main__":
    main()
