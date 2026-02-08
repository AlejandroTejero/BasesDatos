import psycopg
import configparser

def connect_postgres():
    config = configparser.ConfigParser()  # Instanciar el objeto de la biblioteca de configuracion
    config.read("config.ini")
    config_type = "DVDRENTALEMPLOYEE"

    with psycopg.connect(host=config.get(config_type, "Host"),
                             port=config.get(config_type, "Port"),
                             user=config.get(config_type, "User"),
                             dbname=config.get(config_type, "Dbname"),
                             password=config.get(config_type, "Password")
                             ) as conn:
            print("Conectado a la base de datos")
            cur = conn.cursor()


            query = 
            ''' 
            SELECT f.film_id, f.title
            from film as f
            limit 5
            '''
            # No hace falta ver los permisos, creamos el role , creamos un user que hereda de ahi
            # y ahora estamos viendo la tabla film que es la unica que dimos permisos, si mirasemos
            # otra cosa no podriamos ver la tabla

            conn.commit()

            data = cur.execute(query)
            print(data)
            for row in data:
                print(row)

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
