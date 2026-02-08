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
            INSERT INTO EMPLOYEES(name, last_name, start_date, salary)
            VALUES('William','Turner',2003-01-15,40000.00);
            INSERT INTO EMPLOYEES(name, last_name, start_date, salary)
            VALUES('Charlotte','Anderson','2003-02-01',50000.00);
            INSERT INTO EMPLOYEES(name, last_name, start_date, salary)
            VALUES('James','Parker','2003-03-10',40000.00);
            '''

            conn.commit()
            data = cur.execute(query)
            #print(data)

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
