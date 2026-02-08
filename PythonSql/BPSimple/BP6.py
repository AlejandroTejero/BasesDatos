import psycopg
import configparser

def connect_postgres():
    config = configparser.ConfigParser()  # Instanciar el objeto de la biblioteca de configuracion
    config.read("config.ini")
    config_type = "BPSIMPLE"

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
            UPDATE orderinfo
            set employee_id = 2
            where orderinfo_id = 1

            UPDATE orderinfo
            set employee_id = 3
            where orderinfo_id = 2

            UPDATE orderinfo
            set employee_id = 3
            where orderinfo_id = 3

            UPDATE orderinfo
            set employee_id = 3
            where orderinfo_id = 5
            '''

            conn.commit()
            data = cur.execute(query)
            print(data)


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
