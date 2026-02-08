import psycopg
import configparser
import time

def connect_postgres():
    config = configparser.ConfigParser()  # Instanciar el objeto de la biblioteca de configuracion
    config.read("config.ini")
    config_type = "DVDRENTAL"

    with psycopg.connect(host=config.get(config_type, "Host"),
                             port=config.get(config_type, "Port"),
                             user=config.get(config_type, "User"),
                             dbname=config.get(config_type, "Dbname"),
                             password=config.get(config_type, "Password")
                             ) as conn:
            print("Conectado a la base de datos")
            cur = conn.cursor()

            time1 = time.time()
            query = 
            '''
            SELECT f.title, count(r.rental_date)
            from film as f
            join inventory i on f.film_id = i.film_id
            join rental r on i.inventory_id = r.inventory_id 
            group by f.title           
            '''

            conn.commit()
            data = cur.execute(query)
            print(data)

    time2 = time.time()
            
    result = time2-time1
    print(result)
 

    return cur, conn

if __name__ == "__main__":
    try:
        cur, conn =connect_postgres()
        if conn:
            cur.close()
            conn.close()
            print(f"Connection to PostgreSQL database is closed")
    except Exception as e:
        print(f"Error al conectar: {e}")
