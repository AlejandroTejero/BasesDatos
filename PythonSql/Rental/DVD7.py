import psycopg as psy
import configparser
import time

def connect_postgres():
    config = configparser.ConfigParser()  # Creamos objeto de la biblioteca de configuracion
    config.read("config.ini")
    config_type = "DVDRENTAL"

    with psy.connect(host = config.get(config_type, "Host"),
                     user = config.get(config_type, "User"),
                     port = config.get(config_type, "Port"),
                     dbname = config.get(config_type, "Dbname"),
                     password = config.get(config_type, "Password")) as conn:
        print("Conectando a la base de datos")
        cur = conn.cursor()

        start = time.time() # Tiempo al empezar la query
        query = 
        '''
            SELECT f.title, count(r.rental_id) as veces_alquiladas
            from film f
            join inventory i on f.film_id = i.film_id
            join rental r on i.inventory_id = r.inventory_id
            group by f.title;
        '''
        # ES LO MISMO QUE EL 5

        data = cur.execute(query)
        for row in data:
            print(row)

    end = time.time() # Tiempo al acabar la query (a la altura del with)

    tiempo_tardado = end - start

    print(f"Consulta ejecutada en {tiempo_tardado}") # Ha tardado 0.04012298583984375

    return cur, conn





if __name__ == "__main__":
    try:
        cur, conn = connect_postgres()

        if conn:
            cur.close()
            conn.close()
            print("Connection to PostgreSQL database is closed")

    except Exception as e:
        print(f"Error al conectar: {e}")