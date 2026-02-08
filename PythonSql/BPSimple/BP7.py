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
            select o.orderinfo_id, c.customer_id, c.fname, c.lname, e.employee_id, e.name, e.last_name
            from customer as c
            join orderinfo o on c.customer_id = o.customer_id
            join employees e on o.employee_id = e.employee_id
            '''

            conn.commit()
            data = cur.execute(query)
            # Funciona pero no es lo que queremos
            print(data)

            for row in data:
                print(f"El usuario {row[2]} {row[3]} con id: {row[1]}, ha realizado el pedido {row[0]}.
                Entregado por {row[5]} {row[6]} con id: {row[4]}")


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
