import psycopg
import configparser

def connect_postgres():
    config = configparser.ConfigParser()  # Instanciar el objeto de la biblioteca de configuracion
    config.read("config.ini")
    config_type = "UNIVERSIDAD"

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
            INSERT INTO publicacion_profesores(id_publicacion, id_profesores)
            VALUES (1,2003), (1,2001), (1,2002);
            
            INSERT INTO publicacion_profesores(id_publicacion, id_profesores)
            VALUES 2,2004), (2,2007);

            INSERT INTO publicacion_profesores(id_publicacion, id_profesores)
            VALUES (3,2002), (3,2005), (3,2008);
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
